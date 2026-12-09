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

import OUDSComponents
import OUDSThemesContract
import OUDSTokensSemantic
import SwiftUI

struct CommonCardDemo<Card: View>: View {

    // MARK: Properties

    @ObservedObject var configurationModel: CommonCardConfigurationModel
    let card: () -> Card

    @Environment(\.theme) private var theme

    // MARK: Body

    var body: some View {
        if let surfaceColor {
            OUDSColoredSurface(color: surfaceColor) {
                demoCard.padding()
            }
        } else {
            demoCard.padding()
        }
    }

    // MARK: Helpers

    private var demoCard: some View {
        card()
            .disabled(!configurationModel.enabled)
            .showSkeleton(isVisible: configurationModel.showSkeleton)
    }

    private var surfaceColor: MultipleColorModeSemanticToken? {
        guard configurationModel.style == .elevated else { return nil }
        return configurationModel.elevatedOnBackground.surfaceColorMode?.toSurfaceColor(from: theme)
    }
}
