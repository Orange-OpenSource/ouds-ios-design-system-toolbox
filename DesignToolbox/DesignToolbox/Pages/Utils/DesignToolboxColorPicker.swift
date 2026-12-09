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

// MARK: - Design Toolbox Color Picker

struct DesignToolboxColorPicker<Content: View, SelectedColor: View>: View {

    // MARK: Properties

    let title: String?
    let content: () -> Content
    let selectedColor: () -> SelectedColor
    @State private var isExpanded: Bool = false

    @Environment(\.theme) private var theme

    // MARK: Initializer

    init(title: String? = nil,
         isExpanded: Bool = false,
         content: @escaping () -> Content,
         selectedColor: @escaping () -> SelectedColor)
    {
        self.title = title
        self.content = content
        self.selectedColor = selectedColor
        self.isExpanded = isExpanded
    }

    // MARK: Body

    var body: some View {
        DesignToolboxDisclosureGroup(isExpanded: $isExpanded, accessibilityLabel: "app_components_common_color_label_a11y") {
            VStack(alignment: .leading) {
                content()
            }
        } label: {
            VStack(alignment: .leading) {
                OUDSHeading(text: (title ?? "app_components_common_color_tech").localized(), size: .small)
                    .headingMedium(theme)
                    .foregroundColor(theme.colors.contentDefault)

                selectedColor()

                if isExpanded {
                    OUDSHorizontalDivider()
                }
            }
        }
        .gridMargin(.horizontal)
    }
}

// MARK: Design Toolbox Color Entry

struct DesignToolboxColorEntry<ColorIcon: View>: View {

    let colorName: String
    let colorIcon: () -> ColorIcon

    @Environment(\.theme) private var theme

    var body: some View {
        Label {
            Text(colorName)
                .foregroundColor(theme.colors.contentDefault)
        } icon: {
            colorIcon()
                .frame(width: 30, height: 30, alignment: .leading)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
