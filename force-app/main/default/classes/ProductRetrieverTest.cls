@isTest
private class ProductRetrieverTest {
    
    // Test for getProducts method
	@isTest
    static void getProductsCategoriesTest() {
        // Set the mock callout class
        Test.setMock(HttpCalloutMock.class, new ProductRetrieverCalloutMock());
        // Make the callout
        ProductRetriever retriever = new ProductRetriever();
        HttpResponse response = retriever.getProductCategories();
        
        // Verify values
        Assert.areEqual('application/json', response.getHeader('Content-Type'));
        Assert.areEqual(200, response.getStatusCode());
        Assert.areEqual('{"Fake products": ["Fake Shirts","Fake Pants","Fake Shoes","Fake Hats"]}', response.getBody());
    }
    
    // Test for getSingleProduct method
    @isTest
    static void getSingleProductCategoryTest() {
        // Set the mock callout class
        Test.setMock(HttpCalloutMock.class, new SingleProductRetrieverCalloutMock());
        // Make the callout
        ProductRetriever retriever = new ProductRetriever();
        HttpResponse response = retriever.getSingleProductCategory('shirts');
        
        // Verify values
        Assert.areEqual('application/json', response.getHeader('Content-Type'));
        Assert.areEqual(200, response.getStatusCode());
        Assert.areEqual('{"Fake Shirts": [{"Brand": "Caselli", "Size": "L", "Fit": "Slim", "Id": "001"},{"Brand": "Fernando", "Size": "M", "Fit": "Regular", "Id": "002"},{"Brand": "Tonelli", "Size": "S", "Fit": "Comfort", "Id": "003"}]}', response.getBody());
    }
}