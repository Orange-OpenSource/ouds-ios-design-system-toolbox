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
import SnapshotTesting
import SwiftUI
import XCTest

// swiftlint:disable required_deinit

// MARK: - Test Cases

/// Tests the UI rendering of the `OUDSCard` for each parameter
///
open class CardSnapshotsTestsTestCase: XCTestCase {

    /// Fixed size applied to each cell of the grid, so the resulting image has a stable, reproducible size.
    private static let gridCellSize = CGSize(width: 280, height: 230)

    /// All states available for a card
    enum CardState: CaseIterable { case enabled, disabled, loading }

    /// This function tests all Card configuration for the given theme and color schemes on a standard surface.
    ///
    /// It iterates through all elements of configuration of a `CardStyle` and the  `CardState`.
    /// For each of these combinations, a single grid image gathers the `OUDSCardStyle` variations.
    ///
    /// - Parameters:
    ///   - theme: The theme (`OUDSTheme`).
    ///   - interfaceStyle: The user interface style (light or dark).
    @MainActor func testAllCards(theme: OUDSTheme, interfaceStyle: UIUserInterfaceStyle) {
        for styleOption in CardStyle.allCases {
            testStyledCard(theme: theme, interfaceStyle: interfaceStyle, styleOption: styleOption)
        }
    }

    /// This function tests the `OUDSCard` skeleton state (default configuration) for the given theme and color scheme.
    ///
    /// - Parameters:
    ///   - theme: The theme (`OUDSTheme`).
    ///   - interfaceStyle: The user interface style (light or dark).
    @MainActor func testCardSkeleton(theme: OUDSTheme, interfaceStyle: UIUserInterfaceStyle) {
        // Generate the illustration for the specified configuration
        let illustration = OUDSThemeableView(theme: theme) {
            OUDSCard(style: .outlined) {
                Rectangle().fill(.clear).frame(height: 150)
            }
            .showSkeleton(isVisible: true, isAnimated: false)
            .background(theme.colors.bgPrimary.color(for: interfaceStyle == .light ? .light : .dark))
        }

        // Create a unique snapshot name based on the current configuration
        let testName = "test_\(theme.name)Theme_\(interfaceStyle == .light ? "Light" : "Dark")"
        let name = "CardSkeleton"

        // Capture the snapshot of the illustration with the correct user interface style and save it with the snapshot name
        assertIllustration(illustration,
                           on: interfaceStyle,
                           named: name,
                           testName: testName)
    }

    /// This fuction iterates through all elements of configuration of a `CardStyle`.
    /// For each of these combinations, a single grid image gathers the `OUDSCardStyle` variations.
    ///
    /// The snapshot is saved with a name based on the parameters which are not folded into the grid:
    ///    test_<themeName><colorScheme>.<styleName>
    ///
    /// - Parameters:
    ///   - theme: The theme (OUDSTheme)
    ///   - interfaceStyle: The user interface style (light or dark)
    ///   - styleOption: the style option to test
    @MainActor private func testStyledCard(theme: OUDSTheme, interfaceStyle: UIUserInterfaceStyle, styleOption: CardStyle) {
        let variant = CardVariant(styleOption: styleOption)

        let cells = CardState.allCases.flatMap { state in
            variant.cardStyles.map { cardCell(theme: theme, style: $0, state: state) }
        }

        // Create a unique snapshot name based on the current configuration :
        //    test_<themeName>_<colorScheme>.<style>
        let testName = "test_\(theme.name)Theme_\(interfaceStyle == .light ? "Light" : "Dark")"

        let grid = SnapshotGrid(
            columns: variant.columns,
            cellSize: Self.gridCellSize,
            cells: cells,
            title: testName)

        // Generate the illustration for the specified configuration
        let illustration = OUDSThemeableView(theme: theme) {
            grid
                .background(theme.colors.bgPrimary.color(for: interfaceStyle == .light ? .light : .dark))
        }

        // Capture the snapshot of the grid with the correct user interface style and save it with the snapshot name
        assertIllustration(illustration,
                           on: interfaceStyle,
                           named: variant.name,
                           testName: testName)
    }

    /// A single configuration of `style` to fold into a grid cell.
    private struct CardVariant {
        let styleOption: CardStyle

        // swiftlint:disable switch_case_on_newline
        /// Number of columns according to style
        var columns: Int {
            switch styleOption {
            case .filled: 4
            case .outlined: 1
            case .elevated: OUDSElevatedCardOnBackgroundColor.allCases.count
            }
        }

        // swiftlint:enable switch_case_on_newline

        /// The name of the test for the styled card
        var name: String {
            styleOption.formattedName
        }

        /// All the available configuration (i.e. OUDSCardStyle) for a style option
        var cardStyles: [OUDSCardStyle] {
            switch styleOption {
            case .filled:
                [false, true].flatMap { hasDivider in
                    [false, true].map { useDefaultBackground in
                        .filled(hasDivider: hasDivider, useDefaultBackground: useDefaultBackground)
                    }
                }
            case .outlined:
                [.outlined]
            case .elevated:
                [false, true].flatMap { alternativeBackground in
                    OUDSElevatedCardOnBackgroundColor.allCases.map { onBackground in
                        .elevated(useAlternativeBackground: alternativeBackground, onBackground: onBackground)
                    }
                }
            }
        }
    }

    /// Builds the grid cell for a given style variant.
    @MainActor private func cardCell(
        theme: OUDSTheme,
        style: OUDSCardStyle,
        state: CardState) -> SnapshotGridCell<AnyView>
    {
        let model = ActionCardConfigurationModel()
        var components = [String]()
        switch style {
        case let .filled(hasDivider, useDefaultBackground):
            model.style = .filled
            model.hasDivider = hasDivider
            model.useDefaultBackground = useDefaultBackground

            components.append(hasDivider ? "hasDivider" : "noDivider")
            components.append(useDefaultBackground ? "useDefaultBackground" : "noBackground")

        case .outlined:
            model.style = .outlined

        case let .elevated(useAlternativeBackground, onBackground):
            model.style = .elevated
            model.useAlternativeBackground = useAlternativeBackground
            model.elevatedOnBackground = onBackground

            components.append(useAlternativeBackground ? "useAlternativeBackground" : "noAlternativeBackground")
            components.append("onBg\(onBackground.technicalDescription)")
        }

        model.enabled = state != .disabled
        model.isLoading = state == .loading
        model.progressValue = 0.75
        model.progressVariant = .determinate
        model.contentExample = .useCase

        switch state {
        case .enabled:
            break
        case .disabled:
            components.append("disabled")
        case .loading:
            components.append("loading")
        }

        return SnapshotGridCell(caption: components.joined(separator: ".")) {
            // Reduce motion to see the loader
            AnyView(ActionCardDemo(configurationModel: model)
                .environment(\._accessibilityReduceMotion, true))
        }
    }
}

// swiftlint:enable required_deinit
