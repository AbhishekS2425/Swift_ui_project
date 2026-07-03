//
//  Meals_Type_ProjectTests.swift
//  Meals_Type_ProjectTests
//
//  Created by Manisha Sinha on 19/06/26.
//

import XCTest
@testable import Meals_Type_Project

class MockURLProtocol: URLProtocol {

    static var mockData: Data?
    static var mockResponse: URLResponse?
    static var mockError: Error?

    override class func canInit(
        with request: URLRequest
    ) -> Bool {
        return true
    }

    override class func canonicalRequest(
        for request: URLRequest
    ) -> URLRequest {
        return request
    }

    override func startLoading() {

        if let error = MockURLProtocol.mockError {
            client?.urlProtocol(
                self,
                didFailWithError: error
            )
            return
        }

        if let response = MockURLProtocol.mockResponse {
            client?.urlProtocol(
                self,
                didReceive: response,
                cacheStoragePolicy: .notAllowed
            )
        }

        if let data = MockURLProtocol.mockData {
            client?.urlProtocol(
                self,
                didLoad: data
            )
        }

        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}

final class NetworkingManagerTests: XCTestCase {

    var networkingManager: NetworkingManager!

    override func setUp() {
        super.setUp()

        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [MockURLProtocol.self]

        let session = URLSession(configuration: configuration)

        networkingManager = NetworkingManager(
            session: session
        )
    }

    override func tearDown() {

        MockURLProtocol.mockData = nil
        MockURLProtocol.mockResponse = nil
        MockURLProtocol.mockError = nil

        networkingManager = nil

        super.tearDown()
    }

    @MainActor
    func testNetworkRequestSuccess() {

        let expectation = expectation(
            description: "API Success"
        )

        let json = """
        {
            "categories": [
                {
                    "idCategory": "1",
                    "strCategory": "Beef",
                    "strCategoryThumb": "https://www.themealdb.com/images/category/beef.png",
                    "strCategoryDescription": "Beef category description"
                }
            ]
        }
        """

        MockURLProtocol.mockData = json.data(
            using: .utf8
        )

        MockURLProtocol.mockResponse = HTTPURLResponse(
            url: URL(
                string: "https://www.themealdb.com/api/json/v1/1/categories.php"
            )!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )

        networkingManager.networkRequest(
            urn: "api/json/v1/1/categories.php"
        ) {
            (result: Result<MealsCategoriesResponse, Error>) in

            switch result {

            case .success(let response):

                XCTAssertEqual(
                    response.categories.count,
                    1
                )

                XCTAssertEqual(
                    response.categories[0].category,
                    "Beef"
                )

            case .failure(let error):
                XCTFail(
                    "Expected success but got \(error)"
                )
            }

            expectation.fulfill()
        }

        waitForExpectations(timeout: 2)
    }

    @MainActor
    func testNetworkRequestFailure() {

        let expectation = expectation(
            description: "API Failure"
        )

        MockURLProtocol.mockError =
        URLError(.notConnectedToInternet)

        networkingManager.networkRequest(
            urn: "api/json/v1/1/categories.php"
        ) {
            (result: Result<MealsCategoriesResponse, Error>) in

            switch result {

            case .success:
                XCTFail("Expected failure")

            case .failure:
                XCTAssertTrue(true)
            }

            expectation.fulfill()
        }

        waitForExpectations(timeout: 2)
    }
}
