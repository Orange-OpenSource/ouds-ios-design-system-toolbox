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

// MARK: - Test Cases

// swiftlint:disable required_deinit

/// Tests the UI rendering of the `OUDSChatInput` focusing on `numberOfLinesBeforeScroll`, bottom icon buttons and bottom slot.
///
/// Axes kept as separate files (= filename):
///   - `numberOfLinesBeforeScroll`: 1 grid with one cell per number of lines.
///   - `bottomContent`: 1 grid with `bottomButtons` and `bottomSlot` combinations.
///
/// Axes folded into the `bottomContent` grid:
///   - `outlined` (2 columns) × bottom content (4 rows).
///
/// **/!\ It does not test the hover and pressed states.**
open class ChatInputSnapshotsTestsTestCase: XCTestCase {

    // MARK: - Entry Point

    /// Tests all chat input configurations for the given theme and color scheme.
    ///
    /// - Parameters:
    ///   - theme: The theme (`OUDSTheme`).
    ///   - interfaceStyle: The user interface style (light or dark).
    @MainActor func testAllChatInputs(theme: OUDSTheme, interfaceStyle: UIUserInterfaceStyle) {
        testChatInputNumberOfLinesBeforeScroll(theme: theme, interfaceStyle: interfaceStyle)
        testChatInputBottomContent(theme: theme, interfaceStyle: interfaceStyle)
    }

    // MARK: - Grid Tests

    /// Tests the `numberOfLinesBeforeScroll` parameter with a long text.
    @MainActor private func testChatInputNumberOfLinesBeforeScroll(theme: OUDSTheme, interfaceStyle: UIUserInterfaceStyle) {
        let lines = [1, 3, OUDSChatInput.maxLines]
        let cells: [SnapshotGridCell<AnyView>] = lines.map { numberOfLines in
            SnapshotGridCell(caption: "numberOfLinesBeforeScroll: \(numberOfLines)") {
                AnyView(
                    OUDSThemeableView(theme: theme) {
                        TestChatInputView(numberOfLinesBeforeScroll: numberOfLines,
                                          outlined: false,
                                          bottomContent: .none)
                    })
            }
        }

        assertGrid(cells: cells,
                   columns: 1,
                   cellSize: CGSize(width: 400, height: 260),
                   theme: theme,
                   interfaceStyle: interfaceStyle,
                   testPrefix: "testChatInput_numberOfLines",
                   name: "NumberOfLinesBeforeScroll")
    }

    /// Tests the `bottomButtons` and `bottomSlot` parameters.
    @MainActor private func testChatInputBottomContent(theme: OUDSTheme, interfaceStyle: UIUserInterfaceStyle) {
        var cells: [SnapshotGridCell<AnyView>] = []
        for bottomContent in TestChatInputView.BottomContent.allCases {
            for outlined in [false, true] {
                cells.append(SnapshotGridCell(caption: "\(bottomContent.rawValue)\n\(outlined ? "outlined" : "filled")") {
                    AnyView(
                        OUDSThemeableView(theme: theme) {
                            TestChatInputView(numberOfLinesBeforeScroll: OUDSChatInput.maxLines,
                                              outlined: outlined,
                                              bottomContent: bottomContent)
                        })
                })
            }
        }

        assertGrid(cells: cells,
                   columns: 2,
                   cellSize: CGSize(width: 400, height: 200),
                   theme: theme,
                   interfaceStyle: interfaceStyle,
                   testPrefix: "testChatInput_bottomContent",
                   name: "BottomContent")
    }

    // MARK: - Helpers

    // swiftlint:disable function_parameter_count
    @MainActor private func assertGrid(cells: [SnapshotGridCell<AnyView>],
                                       columns: Int,
                                       cellSize: CGSize,
                                       theme: OUDSTheme,
                                       interfaceStyle: UIUserInterfaceStyle,
                                       testPrefix: String,
                                       name: String)
    {
        let testName = "\(testPrefix)_\(theme.name)Theme_\(interfaceStyle == .light ? "Light" : "Dark")"

        let grid = SnapshotGrid(columns: columns,
                                cellSize: cellSize,
                                cells: cells,
                                title: "\(testName).\(name)",
                                cellSpacing: 24,
                                rowSpacing: 24)

        let illustration = OUDSThemeableView(theme: theme) {
            grid
                .background(theme.colors.bgPrimary.color(for: interfaceStyle == .light ? .light : .dark))
        }

        assertIllustration(illustration,
                           on: interfaceStyle,
                           named: name,
                           testName: testName)
    }
    // swiftlint:enable function_parameter_count
}

// swiftlint:enable required_deinit

// MARK: - Test Chat Input View

private struct TestChatInputView: View {

    /// Combinations of bottom icon buttons and bottom slot.
    enum BottomContent: String, CaseIterable {
        case none
        case icons
        case slot
        case iconsAndSlot
    }

    // MARK: - Properties

    let numberOfLinesBeforeScroll: Int
    let outlined: Bool
    let bottomContent: BottomContent

    @State private var text = "Line 1\nLine 2\nLine 3\nLine 4\nLine 5\nLine 6\nLine 7\nLine 8"

    // MARK: - Body

    var body: some View {
        OUDSChatInput(label: "Label",
                      text: $text,
                      bottomButtons: bottomButtons,
                      bottomSlot: bottomSlot,
                      isOutlined: outlined,
                      numberOfLinesBeforeScroll: numberOfLinesBeforeScroll) {}
            .padding(.horizontal, 12)
    }

    // MARK: - Helpers

    private var hasIcons: Bool {
        bottomContent == .icons || bottomContent == .iconsAndSlot
    }

    private var hasSlot: Bool {
        bottomContent == .slot || bottomContent == .iconsAndSlot
    }

    private var bottomButtons: [OUDSChatInput.IconButton] {
        guard hasIcons else { return [] }
        return (0 ..< 3).map { index in
            let image = OUDSImage(asset: Image.defaultImage(), accessibilityLabel: "Action \(index + 1)")
            return OUDSChatInput.IconButton(image: image) {}
        }
    }

    private var bottomSlot: AnyView? {
        hasSlot ? AnyView(OUDSLabel(text: "Content")) : nil
    }
}
