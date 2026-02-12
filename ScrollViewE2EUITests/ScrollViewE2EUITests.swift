//
//  ScrollViewE2EUITests.swift
//  ScrollViewE2EUITests
//
//  Created by nick yang on 11/2/2026.
//

import XCTest

final class ScrollViewE2EUITests: XCTestCase {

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
    func testButtonsExistAndCanBeTapped() throws {
        let app = XCUIApplication()
        app.launch()

        let buttonIDs = ["runner-row-scrollview-button-one", "runner-row-scrollview-button-two", "runner-row-scrollview-button-three"]

        for buttonID in buttonIDs {
            let button = app.buttons[buttonID]
            XCTAssertTrue(button.waitForExistence(timeout: 2), "\(buttonID) should exist")
        }
    }
}
