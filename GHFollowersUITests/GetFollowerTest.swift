//
//  GetFollowerTest.swift
//  GHFollowersUITests
//
//  Created by Minh Duong on 9/7/25.
//

import XCTest

final class GetFollowerTest: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    @MainActor
    func testGetNormalGithubUser() throws {
        let app = XCUIApplication()
        app.activate()
        let usernameField = app/*@START_MENU_TOKEN@*/.textFields["Enter a Github username"]/*[[".otherElements.textFields[\"Enter a Github username\"]",".textFields.firstMatch",".textFields[\"Enter a Github username\"]"],[[[-1,2],[-1,1],[-1,0]]],[0]]@END_MENU_TOKEN@*/
        XCTAssert(usernameField.exists, "Username field must exist")
        
        usernameField.tap()
        usernameField.typeText("mykeduong\n")
        
        let thirdElement = app.images.element(boundBy: 3)
        XCTAssert(thirdElement.waitForExistence(timeout: 10), "The user has more than 3 followers")
        thirdElement.tap()
        
        let doneButton = app/*@START_MENU_TOKEN@*/.buttons["Done"]/*[[".navigationBars",".buttons.firstMatch",".buttons[\"Done\"]"],[[[-1,2],[-1,0,1]],[[-1,2],[-1,1]]],[0]]@END_MENU_TOKEN@*/
        XCTAssert(doneButton.waitForExistence(timeout: 10), "Done button must exist")
        doneButton.tap()
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
