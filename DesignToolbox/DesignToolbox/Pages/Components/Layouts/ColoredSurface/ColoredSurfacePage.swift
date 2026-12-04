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

// MARK: Colored Surface Page

struct ColoredSurfacePage: View {

    @StateObject private var configurationModel: ColoredSurfaceConfigurationModel

    init() {
        _configurationModel = StateObject(wrappedValue: ColoredSurfaceConfigurationModel())
    }

    var body: some View {
        ComponentConfigurationView(configuration: configurationModel) {
            ColoredSurfaceDemo(configurationModel: configurationModel)
        } configurationView: {
            ColoredSurfaceConfiguration(configurationModel: configurationModel)
        }
    }
}

// MARK: - Colored Surface Demo

private struct ColoredSurfaceDemo: View {

    @ObservedObject var configurationModel: ColoredSurfaceConfigurationModel
    @Environment(\.theme) private var theme

    var body: some View {
        OUDSColoredSurface(color: configurationModel.selectedColor.toSurfaceColor(from: theme)) {
            VStack(alignment: .center, spacing: theme.spaces.fixedMedium) {
                OUDSButton("app_components_button_tech",
                           appearance: .default,
                           style: .default) {}

                OUDSLink("app_components_link_tech", indicator: .next) {}

                OUDSCircularProgressIndicator(helperText: "app_components_common_helperText_tech".localized())

                OUDSLinearProgressIndicator(helperText: "app_components_common_helperText_tech".localized())

                OUDSActionCard(style: .elevated(onBackground: .coloredSurface)) {} content: { _ in
                    Text("app_components_card_card_tech".localized())
                        .bodyStrongLarge(theme)
                        .frame(maxWidth: .infinity, minHeight: 100, alignment: .center)
                }
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(.all, theme.spaces.fixedMedium)
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .padding(.all, theme.spaces.fixedMedium)
    }
}
