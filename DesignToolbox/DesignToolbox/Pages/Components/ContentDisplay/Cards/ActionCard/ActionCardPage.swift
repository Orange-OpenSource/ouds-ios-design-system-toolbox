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

// MARK: ActionCard page

struct ActionCardPage: View {

    @StateObject private var configurationModel: ActionCardConfigurationModel

    init() {
        _configurationModel = StateObject(wrappedValue: ActionCardConfigurationModel())
    }

    var body: some View {
        ComponentConfigurationView(configuration: configurationModel) {
            ActionCardDemo(configurationModel: configurationModel)
        } configurationView: {
            CardConfigurationView(configurationModel: configurationModel)
        }
    }
}

// MARK: - ActionCard Demo

struct ActionCardDemo: View {

    // MARK: Properties

    @StateObject var configurationModel: ActionCardConfigurationModel
    @State var isPressed: Bool = false

    // MARK: Body

    var body: some View {
        ComonnCardDemo(configurationModel: configurationModel) {
            OUDSActionCard(style: configurationModel.cardStyle) {
                isPressed.toggle()
            } content: { _ in
                CardContent(configurationModel: configurationModel, isInActionCard: true)
            }
            .alert("Action Pressed", isPresented: $isPressed) {
                Button("OK") {}
            }
        }
    }
}
