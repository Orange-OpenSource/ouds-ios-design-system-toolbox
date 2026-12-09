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

/// Content used by CardDemo and ActionCardDemo
struct CommonCardContent: View {

    static let title = "Card content"
    static let tagLabel = "New"
    static let bodyText = "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore"
    static let actionLabel = "Action"

    // MARK: Properties

    @StateObject var configurationModel: CommonCardConfigurationModel
    var buttonAllowsHitTesting = true

    @Environment(\.theme) private var theme

    // MARK: Body

    var body: some View {
        switch configurationModel.contentExample {
        case .empty:
            Rectangle().fill(.clear).frame(height: 124)

        case .useCase:
            VStack(alignment: .leading, spacing: theme.spaces.fixedNone) {
                OUDSTag(label: Self.tagLabel, status: .warning(leading: .none), shape: .square)
                    .accessibilitySortPriority(2)

                VStack(alignment: .leading, spacing: theme.spaces.fixedNone) {
                    // VoiceOver reads the heading before the tag, even though the tag is visually above it.
                    OUDSHeading(text: Self.title)
                        .accessibilitySortPriority(3)
                    OUDSLabel(text: Self.bodyText, weight: .moderate)
                        .accessibilitySortPriority(1)
                    OUDSButton(text: Self.actionLabel, appearance: .strong, isFullWidth: true) {}
                        .allowsHitTesting(buttonAllowsHitTesting)
                        .padding(.top, theme.spaces.fixedLarge)
                }
                .gridMargin()
            }
        }
    }
}
