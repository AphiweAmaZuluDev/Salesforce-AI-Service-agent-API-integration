@isTest
global class SingleProductRetrieverCalloutMock implements HttpCalloutMock{
    // Implement the interface method
    global HttpResponse respond(HttpRequest request) {
		HttpResponse response = new HttpResponse();
        response.setHeader('Content-Type', 'application/json');
        response.setBody('{"Fake Shirts": [{"Brand": "Caselli", "Size": "L", "Fit": "Slim", "Id": "001"},{"Brand": "Fernando", "Size": "M", "Fit": "Regular", "Id": "002"},{"Brand": "Tonelli", "Size": "S", "Fit": "Comfort", "Id": "003"}]}');
        response.setStatusCode(200);
        
        return response;
    }
}