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

// MARK: - Action Card Page

struct ActionCardPage: View {

    @StateObject private var configurationModel: ActionCardConfigurationModel

    init() {
        _configurationModel = StateObject(wrappedValue: ActionCardConfigurationModel())
    }

    var body: some View {
        ComponentConfigurationView(configuration: configurationModel) {
            ActionCardDemo(configurationModel: configurationModel)
        } configurationView: {
            CardConfigurationView(configurationModel: configurationModel, isLoadingStateSupported: true)
        }
    }
}

// MARK: - Action Card Demo

struct ActionCardDemo: View {

    // MARK: Properties

    @StateObject var configurationModel: ActionCardConfigurationModel

    // MARK: Body

    var body: some View {
        CommonCardDemo(configurationModel: configurationModel) {
            OUDSActionCard(style: configurationModel.cardStyle,
                           loader: configurationModel.loader,
                           action: performCardAction)
            { _ in
                CommonCardContent(configurationModel: configurationModel)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel(Text(verbatim:
                        "\(CommonCardContent.title), \(CommonCardContent.tagLabel), \(CommonCardContent.bodyText), \(CommonCardContent.actionLabel)"))
            }
        }
    }

    private func performCardAction() {}
}
