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

// MARK: - Design Toolbox Colored Surface Modifier

/// Use the background modifier to place a view on a colored surface.
/// Defines a debug flag to display in logs some warnigns about WCAG 2.1 contrast ratios made in components definitions.
struct DesignToolboxColoredSurfaceModifier: ViewModifier {

    @Environment(\.theme) private var theme

    let coloredSurface: Bool
    var colorMode: NamedColorMode = .onBrandPrimary

    func body(content: Content) -> some View {
        if coloredSurface {
            content
                .coloredSurface(colorMode.toSurfaceColor(from: theme))
                .modifier(DebugWCAG21RatiosModifier())
        } else {
            content
                .background(theme.colors.bgPrimary)
        }
    }
}

extension View {
    func designToolboxColoredSurface(_ coloredSurface: Bool, colorMode: NamedColorMode = .onBrandPrimary) -> some View {
        modifier(DesignToolboxColoredSurfaceModifier(coloredSurface: coloredSurface, colorMode: colorMode))
    }
}

// MARK: - Debug WCAG 2.1 Ratios Modifier

struct DebugWCAG21RatiosModifier: ViewModifier {

    func body(content: Content) -> some View {
        content
            .onAppear {
                OUDSWCAG21Ratio.oudsDebugWCAG21Colors = true
            }
            .onDisappear {
                OUDSWCAG21Ratio.oudsDebugWCAG21Colors = false
            }
    }
}
