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
struct CardContent: View {

    // MARK: Properties

    @StateObject var configurationModel: CommonCardConfigurationModel
    @Environment(\.theme) private var theme

    // MARK: Body

    var body: some View {
        Group {
            switch configurationModel.contentExample {
            case .empty:
                Rectangle().fill(.clear).frame(height: 124)

            case .useCase:
                VStack(alignment: .leading, spacing: theme.spaces.fixedNone) {
                    OUDSTag(label: "New", status: .warning(leading: .none), shape: .square)

                    VStack(spacing: 0) {
                        OUDSHeading(text: "Card content")
                        OUDSLabel(text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore", weight: .moderate)
                        OUDSButton(text: "Action", appearance: .strong, isFullWidth: true) {}
                            .padding(.top, theme.spaces.fixedLarge)
                    }
                    .gridMargin()
                }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text("Card content"))
    }
}
