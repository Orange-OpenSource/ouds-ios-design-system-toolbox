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

struct CardsView: View {

    @Environment(\.theme) private var theme

    var body: some View {
        WatchScrollLayoutView(title: "Cards",
                              layout: { watchOSVerticalLayout })
    }

    private var watchOSVerticalLayout: some View {
        WatchVerticalLayout {
            Text("Card")
                .font(.headline)
                .accessibilityAddTraits(.isHeader)

            OUDSCard(style: .outlined) {
                cardContent("Next bill", detail: "Due on the 15th")
            }

            OUDSCard(style: .elevated(onBackground: .primary)) {
                cardContent("Network status", detail: "All services operational")
            }

            Text("Action card")
                .font(.headline)
                .accessibilityAddTraits(.isHeader)

            OUDSActionCard(style: .filled()) {} content: { _ in
                cardContent("Data plan", detail: "8 GB left this month")
            }
        }
    }

    private func cardContent(_ title: LocalizedStringKey, detail: LocalizedStringKey) -> some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.headline)
            Text(detail)
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .multilineTextAlignment(.leading)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(theme.spaces.scaledXsmallMobile)
    }
}
