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

struct TabsDemo: View {

    @ObservedObject var configuration: TabsConfigurationModel

    @State private var selection = 0

    @Environment(\.theme) private var theme

    var body: some View {
        VStack(spacing: theme.spaces.fixedMedium) {
            Group {
                if configuration.contained {
                    OUDSContainedTabs(
                        selection: $selection,
                        layout: configuration.layout.value,
                        distribution: configuration.tabsDistribution,
                        hasDivider: configuration.hasDivider,
                        hasStrongLabel: configuration.strongLabel,
                        hasGridMargin: configuration.gridMargin,
                        hasStickyBackground: configuration.stickyBackground)
                    {
                        configuration.items(for: theme)
                    }
                } else {
                    OUDSLineTabs(
                        selection: $selection,
                        layout: configuration.layout.value,
                        distribution: configuration.tabsDistribution,
                        hasDivider: configuration.hasDivider,
                        hasStrongLabel: configuration.strongLabel,
                        hasGridMargin: configuration.gridMargin,
                        hasStickyBackground: configuration.stickyBackground)
                    {
                        configuration.items(for: theme)
                    }
                }
            }
            .disabled(!configuration.enabled)
            .showSkeleton(isVisible: configuration.showSkeleton)

            OUDSBody(text: "app_components_tabs_selected" <- "\(selection + 1)")
                .padding(.horizontal, theme.spaces.paddingInlineLarge)
        }
        .onReceive(configuration.$count) { count in
            if selection >= count { selection = 0 }
        }
    }
}
#endif
