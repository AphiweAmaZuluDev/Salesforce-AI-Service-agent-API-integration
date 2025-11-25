public class ProductRetriever {
    public HttpResponse getProductCategories() {
        // Declare method variables
        Map<String, Object> results;
        Integer statusCode;
        
        // Create and send the request.
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://pseudo-e-commerce-store.free.beeceptor.com/products');
        request.setMethod('GET');
        HttpResponse response = http.send(request);
        statusCode = response.getStatusCode();
        
        // Parse response.
        if(statusCode != 200) {
            System.debug('Error: Status code = ' + statusCode);
        } else {
            results = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
            System.debug(results);
        }
        
        return response;
    }
    
    public HttpResponse getSingleProductCategory(String product) {
        // Declare method variables.
        Integer statusCode;
        Map<String, Object> results;
        
        // Create and send the request.
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://pseudo-e-commerce-store.free.beeceptor.com/products/' + product);
        request.setMethod('GET');
        
        HttpResponse response = http.send(request);
        statusCode = response.getStatusCode();
        
        // Parse response.
        if(statusCode != 200) {
            System.debug('Error: Status code = ' + statusCode);
        } else {
            results = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
            System.debug(results);
        }
        
        return response;
    }
}