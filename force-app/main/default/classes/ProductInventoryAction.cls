public with sharing class ProductInventoryAction {

    // Define the Input Variables
    public class AgentInput {
        @InvocableVariable(
            label='Product Category' 
            description='The specific category to retrieve (e.g., Shirts). The category name (if provided) should ALWAYS be lowercase because it is used for the API endpoint. Leave empty to retrieve a list of all available product categories.'
            required=false
        )
        public String categoryName;
    }

    // Define the Output Variables
    public class AgentOutput {
        @InvocableVariable(label='API Response Body' description='The JSON data returned from the store API')
        public String responseBody;

        @InvocableVariable(label='Status Code' description='The HTTP status code (200 means success)')
        public Integer statusCode;
    }

    // Define the Invocable Method 
    @InvocableMethod(
        label='Retrieve Product Information' 
        description='Connects to the external store to fetch either a list of categories or details about a specific product type.'
    )
    public static List<AgentOutput> getProductData(List<AgentInput> inputs) {
        List<AgentOutput> outputs = new List<AgentOutput>();

        for (AgentInput input : inputs) {
            AgentOutput output = new AgentOutput();
            
            // Instantiate ProductRetriever class.
            ProductRetriever retriever = new ProductRetriever();
            HttpResponse resp;

            // Check if the AI provided a category or if it wants the full list
            if (String.isBlank(input.categoryName)) {
                // Case A: Get all categories
                resp = retriever.getProductCategories();
            } else {
                // Case B: Get specific category (e.g., "Shirts")
                resp = retriever.getSingleProductCategory(input.categoryName);
            }

            // Map the HTTP response to the Output structure
            if (resp != null) {
                output.statusCode = resp.getStatusCode();
                output.responseBody = resp.getBody();
            } else {
                output.statusCode = 500;
                output.responseBody = '{"error": "No response from API"}';
            }
            
            outputs.add(output);
        }

        return outputs;
    }
}