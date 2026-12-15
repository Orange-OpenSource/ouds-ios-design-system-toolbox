//
// Software Name: OUDS iOS
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.
//
// Authors: See CONTRIBUTORS.txt
// Software description: A SwiftUI components library with code examples for Orange Unified Design System
//

import XCTest

// swiftlint:disable required_deinit

final class TabsUITests: AppTestCase {
    @MainActor func testStartAlignedControlsScrollWithoutChangingSelection() {
        let app = launchApp()
        goToComponentsSheet(app)
        let tabs = app.buttons["Tabs"].firstMatch
        for _ in 0 ..< 8 where !tabs.isHittable {
            swipeFromDownToUp(app)
        }
        XCTAssertTrue(tabs.isHittable)
        tabs.tap()
        tapButton(withWording: "Tabs contained", app)
        tapButton(withWording: "app_components_tabs_startAligned", app)

        let previous = app.buttons[wording(for: "core_tabs_previous_a11y")].firstMatch
        let next = app.buttons[wording(for: "core_tabs_next_a11y")].firstMatch
        XCTAssertFalse(previous.exists)
        XCTAssertFalse(next.exists)
        tapOtherElement(withA11yIdentifier: "tabs_config_show_previous", app)
        tapOtherElement(withA11yIdentifier: "tabs_config_show_next", app)

        XCTAssertTrue(previous.waitForExistence(timeout: 5))
        XCTAssertFalse(previous.isEnabled)
        XCTAssertTrue(next.isEnabled)
        for _ in 0 ..< 4 where next.isEnabled {
            next.tap()
        }
        XCTAssertFalse(next.isEnabled)
        XCTAssertTrue(previous.isEnabled)

        for _ in 0 ..< 4 where previous.isEnabled {
            previous.tap()
        }
        XCTAssertFalse(previous.isEnabled)
        XCTAssertTrue(next.isEnabled)

        let labelFormat = wording(for: "app_components_tabs_scrollLabel")
        let first = app.buttons[String(format: labelFormat, "1")].firstMatch
        let second = app.buttons[String(format: labelFormat, "2")].firstMatch
        XCTAssertTrue(first.isSelected)
        second.tap()
        XCTAssertTrue(second.isSelected)
        XCTAssertFalse(first.isSelected)
    }
}

// swiftlint:enable required_deinit
