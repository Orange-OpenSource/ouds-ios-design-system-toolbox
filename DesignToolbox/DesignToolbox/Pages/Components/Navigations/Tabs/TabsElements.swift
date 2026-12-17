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

#if !os(watchOS)
import OUDSSwiftUI
import SwiftUI

// MARK: - Tabs Elements

struct TabsElements: DesignToolboxElement {
    let name: String
    let illustration: AnyView
    let pageDescription: AnyView

    init() {
        let variants: [DesignToolboxElement] = [
            LineTabsElement(),
            ContainedTabsElement(),
        ]

        name = "app_components_tabs_tech".localized()
        illustration = AnyView(TabsIllustration())
        pageDescription = AnyView(DesignToolboxElementPage(
            name: name,
            illustration: illustration,
            description: "app_components_tabs_description",
            demoScreen: AnyView(DesignToolboxVariantElement(elements: variants))))
    }
}

// MARK: - Tabs Illustration

private struct TabsIllustration: View {

    var body: some View {
        VStack {
            OUDSLineTabs(selection: .constant(0), hasDivider: true) {
                OUDSTabItem(tag: 0, label: .raw("Label"))
                OUDSTabItem(tag: 1, label: .raw("Label"))
                OUDSTabItem(tag: 2, label: .raw("Label"))
            }
        }
    }
}
#endif
