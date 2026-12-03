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

import OUDSSwiftUI
import SwiftUI

// swiftlint:disable required_deinit
// swiftlint:disable type_name

// MARK: - Test Cases

/// Tests the UI rendering of the `OUDSCard` components for each parameter with `OrangeCompactTheme`
final class OrangeCompactThemeCardSnapshotsTests: CardSnapshotsTestsTestCase {

    // swiftlint:disable implicitly_unwrapped_optional
    private var theme: OUDSTheme!
    // swiftlint:enable implicitly_unwrapped_optional

    override func setUp() {
        theme = OrangeCompactTheme()
    }

    /// Tests all bullet lists configuration in the `OrangeCompactTheme` with the `light` color schemes.
    @MainActor func testAllCardsOrangeCompactThemeLight() {
        let interfaceStyle = UIUserInterfaceStyle.light
        testAllCards(theme: theme, interfaceStyle: interfaceStyle)
    }

    /// Tests all bullet lists configuration in the `OrangeCompactTheme` with the `dark` color schemes.
    @MainActor func testAllCardsOrangeCompactThemeDark() {
        let interfaceStyle = UIUserInterfaceStyle.dark
        testAllCards(theme: theme, interfaceStyle: interfaceStyle)
    }

    /// Tests the `OUDSCard` skeleton state in the `OrangeCompactTheme` with the `light` color scheme.
    @MainActor func testCardSkeletonOrangeCompactThemeLight() {
        testCardSkeleton(theme: theme, interfaceStyle: .light)
    }

    /// Tests the `OUDSCard` skeleton state in the `OrangeCompactTheme` with the `dark` color scheme.
    @MainActor func testCardSkeletonOrangeCompactThemeDark() {
        testCardSkeleton(theme: theme, interfaceStyle: .dark)
    }
}

// swiftlint:enable required_deinit
// swiftlint:enable type_name
