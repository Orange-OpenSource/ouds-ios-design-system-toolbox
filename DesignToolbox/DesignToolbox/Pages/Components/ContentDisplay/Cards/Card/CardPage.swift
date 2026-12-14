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

// MARK: Card Page

struct CardPage: View {

    @StateObject private var configurationModel: CardConfigurationModel

    init() {
        _configurationModel = StateObject(wrappedValue: CardConfigurationModel())
    }

    var body: some View {
        ComponentConfigurationView(configuration: configurationModel) {
            CardDemo(configurationModel: configurationModel)
        } configurationView: {
            CardConfigurationView(configurationModel: configurationModel, isLoadingStateSupported: false)
        }
    }
}

// MARK: - Card Demo

struct CardDemo: View {

    @StateObject var configurationModel: CardConfigurationModel

    var body: some View {
        CommonCardDemo(configurationModel: configurationModel) {
            OUDSCard(style: configurationModel.cardStyle) {
                CommonCardContent(configurationModel: configurationModel)
                    .accessibilityElement(children: .contain)
                    .accessibilityHidden(configurationModel.contentExample == .empty)
            }
        }
    }
}
