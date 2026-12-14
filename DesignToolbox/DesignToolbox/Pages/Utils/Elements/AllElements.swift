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

#if canImport(UIKit)
import UIKit
#endif

// swiftlint:disable function_body_length

/// Central registry for all `DesignToolboxElement` instances.
/// Use these helpers instead of re-declaring the lists in each page.
enum AllElements {

    // MARK: - Tokens

    /// All design-token elements. Requires the current theme name because
    /// `ColorTokenElement` and `GridTokenElement` are theme-aware.
    @MainActor static func tokenElements(themeName: String) -> [DesignToolboxElement] {
        [
            BorderTokenElement(),
            ColorTokenElement(themeName: themeName),
            DimensionTokenElement(),
            ElevationTokenElement(),
            GridTokenElement(themeName: themeName),
            OpacityTokenElement(),
            FontTokenElement(),
        ]
    }

    // MARK: - Components

    /// All component elements, filtered for the current platform / device.
    /// - `PinCodeInputElement`, `ToolBarBottomElement`, `ToolBarTopElement` are iOS/non-visionOS only.
    /// - `TabBarElement` is removed on macOS and iPad (navigation conflicts).
    /// - On tvOS, text-input based components (`PasswordInput`, `PinCodeInput`, `TextInput`,
    ///   `TextArea`) are excluded because their UX (full-screen keyboard) is inadequate for
    ///   showcasing tokens on a TV screen. `TabBarElement`, `ToolBarBottomElement`,
    ///   `ToolBarTopElement` are also excluded because the underlying components are iOS-only.
    @MainActor static func componentElements() -> [DesignToolboxElement] {
        #if os(tvOS)
        var elements: [DesignToolboxElement] = [
            AlertElements(),
            BadgeElements(),
            BulletListElement(),
            ButtonElement(),
            CardElements(),
            CheckboxElements(),
            ChipElements(),
            ColoredSurfaceElement(),
            DividerElements(),
            LinkElement(),
            ProgressIndicatorElements(),
            ListItemElements(),
            RadioElements(),
            SkeletonElement(),
            SwitchElements(),
            TagElements(),
            TypographyElements(),
        ]
        #elseif !os(macOS) && !os(visionOS)
        var elements: [DesignToolboxElement] = [
            AlertElements(),
            BadgeElements(),
            BulletListElement(),
            ButtonElement(),
<<<<<<< HEAD
            CardElements(),
=======
            ChatInputElement(),
>>>>>>> 8329f7849 (feat: add configuraito of chat input)
            CheckboxElements(),
            ChipElements(),
            ColoredSurfaceElement(),
            DividerElements(),
            LinkElement(),
            ListItemElements(),
            PasswordInputElement(),
            PinCodeInputElement(),
            ProgressIndicatorElements(),
            RadioElements(),
            SkeletonElement(),
            SwitchElements(),
            TabBarElement(),
            TagElements(),
            TextAreaElement(),
            TextInputElement(),
            ToolBarBottomElement(),
            ToolBarTopElement(),
            TypographyElements(),
        ]
        #else
        var elements: [DesignToolboxElement] = [
            AlertElements(),
            BadgeElements(),
            BulletListElement(),
            ButtonElement(),
<<<<<<< HEAD
            CardElements(),
=======
            ChatInputElement(),
>>>>>>> 8329f7849 (feat: add configuraito of chat input)
            CheckboxElements(),
            ChipElements(),
            ColoredSurfaceElement(),
            DividerElements(),
            LinkElement(),
            ListItemElements(),
            PasswordInputElement(),
            ProgressIndicatorElements(),
            RadioElements(),
            SkeletonElement(),
            SwitchElements(),
            TabBarElement(),
            TagElements(),
            TextAreaElement(),
            TextInputElement(),
            TypographyElements(),
        ]
        #endif

        // Tab bar element demo designed for iOS / iPhones.
        // Demo is broken for other platforms (navigation troubles with this tab view integrated elsewhere).
        #if os(macOS)
        elements.removeAll(where: { $0 is TabBarElement })
        #elseif os(tvOS)
        // TabBarElement is not in the tvOS list; nothing to do.
        #elseif canImport(UIKit)
        if UIDevice.current.userInterfaceIdiom == .pad {
            elements.removeAll(where: { $0 is TabBarElement })
        }
        #endif

        return elements
    }
}

// swiftlint:enable function_body_length
