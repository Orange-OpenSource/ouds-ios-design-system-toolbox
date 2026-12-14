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

// MARK: - Component Colored Surface Picker

/// A color picker used in component demo configuration views to let the user choose which
/// `NamedColorMode` is applied to the colored surface shown behind the component.
struct ComponentColoredSurfacePicker: View {

    // MARK: Properties

    @Binding var selection: NamedColorMode

    @Environment(\.theme) private var theme

    // MARK: Body

    var body: some View {
        DesignToolboxColorPicker {
            ForEach(NamedColorMode.allCases, id: \.id) { color in
                if !color.toSurfaceColor(from: theme).hasUndefinedValue() {
                    Button {
                        selection = color
                    } label: {
                        ComponentColoredSurfacePickerEntry(color: color)
                    }
                }
            }
        } selectedColor: {
            ComponentColoredSurfacePickerEntry(color: selection)
        }
    }
}

// MARK: - Component Colored Surface Picker Entry

private struct ComponentColoredSurfacePickerEntry: View {

    @Environment(\.theme) private var theme
    let color: NamedColorMode

    var body: some View {
        DesignToolboxColorEntry(colorName: color.formattedName) {
            OUDSColoredSurface(color: color.toSurfaceColor(from: theme)) {
                Rectangle()
                    .fill(Color.clear)
            }
        }
    }
}
