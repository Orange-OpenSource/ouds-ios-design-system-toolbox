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
    @MainActor func testAssetOnlyCanUseRawImage() throws {
        let app = openTabs("app_components_tabs_lineTabs_title_tech")
        let rawImage = app.buttons[wording(for: "app_components_common_rawImage_tech")].firstMatch
        XCTAssertFalse(rawImage.exists)

        revealConfiguration(app.buttons["Text only"].firstMatch, in: app)
        let layoutPicker = try XCTUnwrap(app.scrollViews.containing(.button, identifier: "Asset only").allElementsBoundByIndex.last)
        layoutPicker.swipeLeft()
        tapButton(withWording: "Asset only", app)
        revealConfiguration(rawImage, in: app)
        XCTAssertTrue(app.buttons[wording(for: "app_components_common_icon_tech")].firstMatch.isSelected)
        rawImage.tap()
        XCTAssertTrue(rawImage.isSelected)

        let codeTitle = wording(for: "app_components_common_viewCodeExample_label")
        let codeDisclosure = app.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", codeTitle)).firstMatch
        revealConfiguration(codeDisclosure, in: app)
        codeDisclosure.coordinate(withNormalizedOffset: CGVector(dx: 0.1, dy: 0.5)).tap()
        let rawImageCode = "Image(decorative: \"il_placeholder\"), renderingMode: .original"
        let example = app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS %@", rawImageCode)).firstMatch
        XCTAssertTrue(example.waitForExistence(timeout: 5))
    }

    @MainActor func testStartAlignedControlsScrollWithoutChangingSelection() {
        let app = openTabs("app_components_tabs_containedTabs_title_tech")
        tapButton(withWording: "app_components_tabs_startAligned", app)
        let label = "Activity overview"
        editContent(label: label, in: app)
        let tabs = app.buttons.matching(identifier: label)
        let first = tabs.element(boundBy: 0)
        let second = tabs.element(boundBy: 1)
        revealTab(first, in: app)

        let previous = app.buttons[wording(for: "core_tabs_previous_a11y")].firstMatch
        let next = app.buttons[wording(for: "core_tabs_next_a11y")].firstMatch
        XCTAssertFalse(previous.exists)
        XCTAssertFalse(next.exists)
        tapOtherElement(withA11yIdentifier: "tabs_config_show_previous", app)
        tapOtherElement(withA11yIdentifier: "tabs_config_show_next", app)

        revealTab(first, in: app)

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

        XCTAssertTrue(first.isSelected)
        second.tap()
        XCTAssertTrue(second.isSelected)
        XCTAssertFalse(first.isSelected)
    }

    @MainActor func testJustifiedOverflowScrollsWithoutButtons() {
        let app = openTabs("app_components_tabs_lineTabs_title_tech")
        let rich = app.buttons["Rich"].firstMatch
        revealConfiguration(rich, in: app)
        rich.tap()
        XCTAssertTrue(rich.isSelected)

        let label = "Account activity overview"
        let description = "Shared details"
        editContent(label: label, in: app, description: description)
        let tabs = app.buttons.matching(identifier: "\(label), \(description)")
        let first = tabs.element(boundBy: 0)
        let last = tabs.element(boundBy: 2)
        revealTab(first, in: app)
        XCTAssertEqual(tabs.count, 6, "Each of the two previews should have three tabs with the same label and description.")
        XCTAssertTrue(first.isSelected)
        XCTAssertFalse(last.isHittable)
        XCTAssertFalse(app.buttons[wording(for: "core_tabs_previous_a11y")].firstMatch.exists)
        XCTAssertFalse(app.buttons[wording(for: "core_tabs_next_a11y")].firstMatch.exists)

        let origin = app.coordinate(withNormalizedOffset: .zero)
        let rowY = first.frame.midY - app.frame.minY
        let start = origin.withOffset(CGVector(dx: app.frame.width - 40, dy: rowY))
        let end = origin.withOffset(CGVector(dx: 40, dy: rowY))
        for _ in 0 ..< 2 where !last.isHittable {
            start.press(forDuration: 0.05, thenDragTo: end)
        }
        XCTAssertTrue(last.isHittable)
        XCTAssertFalse(last.isSelected)
        last.tap()
        XCTAssertTrue(last.isSelected)
    }

    @MainActor private func openTabs(_ variantKey: String) -> XCUIApplication {
        let app = launchApp()
        goToComponentsSheet(app)
        let tabs = app.buttons[wording(for: "app_components_tabs_tech")].firstMatch
        for _ in 0 ..< 8 where !tabs.exists || !tabs.isHittable {
            swipeFromDownToUp(app)
        }
        XCTAssertTrue(tabs.isHittable)
        tabs.tap()
        tapButton(withWording: variantKey, app)
        return app
    }

    @MainActor private func editContent(label: String, in app: XCUIApplication, description: String? = nil) {
        let disclosure = app.buttons[wording(for: "app_components_common_editContent_label")].firstMatch
        revealConfiguration(disclosure, in: app)
        // Tap the title of the plain button, whose frame also includes an empty spacer.
        disclosure.coordinate(withNormalizedOffset: CGVector(dx: 0.1, dy: 0.5)).tap()

        let labelField = app.textFields[wording(for: "app_components_common_label_tech")].firstMatch
        XCTAssertTrue(labelField.waitForExistence(timeout: 5))
        revealConfiguration(labelField, in: app)
        labelField.tap()
        let oldLabel = labelField.value as? String ?? ""
        let delete = String(repeating: XCUIKeyboardKey.delete.rawValue, count: oldLabel.count)
        labelField.typeText(delete + label + "\n")
        if let description {
            let descriptionField = app.textFields[wording(for: "app_components_common_description_tech")].firstMatch
            revealConfiguration(descriptionField, in: app)
            descriptionField.tap()
            descriptionField.typeText(description + "\n")
        }
    }

    @MainActor private func revealConfiguration(_ element: XCUIElement, in app: XCUIApplication) {
        for _ in 0 ..< 6 where !element.isHittable {
            swipeFromDownToUp(app)
        }
        XCTAssertTrue(element.isHittable)
    }

    @MainActor private func revealTab(_ tab: XCUIElement, in app: XCUIApplication) {
        let navigationBar = app.navigationBars.firstMatch
        // A tab can be hittable while most of its frame is behind the navigation bar.
        for _ in 0 ..< 5 {
            if tab.isHittable, !navigationBar.exists || tab.frame.minY >= navigationBar.frame.maxY {
                return
            }
            swipeFromUpToDown(app)
        }
        XCTFail("Could not scroll the tab row clear of the navigation bar.")
    }
}

// swiftlint:enable required_deinit
