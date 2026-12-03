//
// Software Name: OUDS iOS
// SPDX-FileCopyrightText: Copyright (c) Wireframe SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.
//
// Authors: See CONTRIBUTORS.txt
// Software description: A SwiftUI components library with code examples for Wireframe Unified Design System
//

import OUDSSwiftUI
import SwiftUI

// swiftlint:disable required_deinit
// swiftlint:disable type_name

// MARK: - Test Cases

/// Tests the UI rendering of the `OUDSCard` components for each parameter with `WireframeTheme`
final class WireframeThemeCardSnapshotsTests: CardSnapshotsTestsTestCase {

    // swiftlint:disable implicitly_unwrapped_optional
    private var theme: OUDSTheme!
    // swiftlint:enable implicitly_unwrapped_optional

    override func setUp() {
        theme = WireframeTheme()
    }

    /// Tests all bullet lists configuration in the `WireframeTheme` with the `light` color schemes.
    @MainActor func testAllCardsWireframeThemeLight() {
        let interfaceStyle = UIUserInterfaceStyle.light
        testAllCards(theme: theme, interfaceStyle: interfaceStyle)
    }

    /// Tests all bullet lists configuration in the `WireframeTheme` with the `dark` color schemes.
    @MainActor func testAllCardsWireframeThemeDark() {
        let interfaceStyle = UIUserInterfaceStyle.dark
        testAllCards(theme: theme, interfaceStyle: interfaceStyle)
    }

    /// Tests the `OUDSCard` skeleton state in the `WireframeTheme` with the `light` color scheme.
    @MainActor func testCardSkeletonWireframeThemeLight() {
        testCardSkeleton(theme: theme, interfaceStyle: .light)
    }

    /// Tests the `OUDSCard` skeleton state in the `WireframeTheme` with the `dark` color scheme.
    @MainActor func testCardSkeletonWireframeThemeDark() {
        testCardSkeleton(theme: theme, interfaceStyle: .dark)
    }
}

// swiftlint:enable required_deinit
// swiftlint:enable type_name
