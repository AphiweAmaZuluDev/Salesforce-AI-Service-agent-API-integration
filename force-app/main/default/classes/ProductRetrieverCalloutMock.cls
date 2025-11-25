@isTest
global class ProductRetrieverCalloutMock implements HttpCalloutMock{
    // Implement the interface method
    global HttpResponse respond(HttpRequest request) {
        // Create a fake response
        HttpResponse response = new HttpResponse();
        response.setHeader('Content-Type', 'application/json');
        response.setBody('{"Fake products": ["Fake Shirts","Fake Pants","Fake Shoes","Fake Hats"]}');
        response.setStatusCode(200);
        return response;
    }
}