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

struct ComonnCardDemo<Card: View>: View {

    // MARK: Properties

    @ObservedObject var configurationModel: CommonCardConfigurationModel
    let card: () -> Card
    @Environment(\.theme) private var theme

    // MARK: body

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
        let color: MultipleColorModeSemanticToken? = switch configurationModel.elevatedOnBackground {
        case .primary:
            theme.colorModes.onBgPrimary
        case .secondary:
            theme.colorModes.onBgSecondary
        case .tertiary:
            theme.colorModes.onBgTertiary
        case .inverseLow:
            theme.colorModes.onBgInverseLow
        case .inverseHigh:
            theme.colorModes.onBgInverseHigh
        case .modalSheet:
            theme.colorModes.onOverlayModal
        case .coloredSurface:
            nil
        }

        return configurationModel.style == .elevated ? color : nil
    }
}
