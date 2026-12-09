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
            accessibleCard
        }
    }

    @ViewBuilder
    private var accessibleCard: some View {
        if configurationModel.contentExample == .useCase, !configurationModel.isLoading, !configurationModel.showSkeleton {
            // Replace the card's single button in VoiceOver without changing the visual layout.
            card.accessibilityRepresentation {
                VStack {
                    Text(verbatim: CommonCardContent.title)
                        .accessibilityAddTraits(.isHeader)
                    Text(verbatim: CommonCardContent.tagLabel)
                    Text(verbatim: CommonCardContent.bodyText)
                    Button(action: performCardAction) {
                        Text(verbatim: CommonCardContent.actionLabel)
                    }
                }
                .accessibilityElement(children: .contain)
            }
        } else {
            card
        }
    }

    private var card: some View {
        OUDSActionCard(style: configurationModel.cardStyle,
                       loader: configurationModel.loader,
                       action: performCardAction)
        { _ in
            // Taps on the visual CTA belong to the enclosing card, not to the sample button.
            CommonCardContent(configurationModel: configurationModel, buttonAllowsHitTesting: false)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(Text(verbatim: "Card content"))
        }
    }

    private func performCardAction() {}
}
