//
//  CheckBoxUITests.swift
//  CheckBoxUITests
//
//  Created by Boris Emorine on 9/2/16.
//  Copyright © 2016 Boris Emorine. All rights reserved.
//

import XCTest

class CheckBoxUITests: XCTestCase {

    override func setUp() {
        super.setUp()

        continueAfterFailure = false
        XCUIApplication().launch()
    }

    override func tearDown() {
        super.tearDown()
    }

    func testOn() {
        let app = XCUIApplication()

        // Find checkbox by accessibility label with a more reliable query
        let checkbox = app.buttons.matching(identifier: "Checkbox").firstMatch

        // Wait for the element to be hittable
        XCTAssertTrue(checkbox.waitForExistence(timeout: 5))
        XCTAssertTrue(checkbox.isHittable, "Checkbox should be hittable")

        // Test tapping on checkbox
        checkbox.tap()
        XCTAssertTrue(checkbox.isHittable, "Checkbox should remain hittable after first tap")

        // Test tapping again
        checkbox.tap()
        XCTAssertTrue(checkbox.isHittable, "Checkbox should remain hittable after second tap")
    }
}
