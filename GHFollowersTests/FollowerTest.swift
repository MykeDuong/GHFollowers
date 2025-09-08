//
//  FollowerTest.swift
//  GHFollowersTests
//
//  Created by Minh Duong on 9/7/25.
//

import XCTest
@testable import GHFollowers

final class FollowerTest: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    
    func testHappyGetFollowerTest() {
        // Arrange
        let username = "mykeduong"
        // Act
        Task {
            do {
                let followers = try await NetworkManager.shared.getFollowers(for: username, page: 1)
                // Assert
                XCTAssert(followers.count <= 100, "The followers length cannot be larger than 100")
            } catch {
                // Assert
                XCTFail("Username should have followers")
            }
        }
    }
    
    func testInvalidNameGetFollowerTest() {
        // Arrange
        let username = "182340-asdfkjkla01341____jaskl$3"
        // Act
        Task {
            do {
                let _ = try await NetworkManager.shared.getFollowers(for: username, page: 1)
                XCTFail("This username should not exist as it does not complies with GitHub's username")
            } catch {
                guard let error = error as? GithubFollowerError else {
                    AppLogger.error(error.localizedDescription, log: AppLogger.network)
                    XCTFail("This error should be a GithubFollowerError")
                    return
                }
                // Assert
                XCTAssert(error == GithubFollowerError.invalidUsername, "This is a invalid username issue")
            }
        }
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }

}
