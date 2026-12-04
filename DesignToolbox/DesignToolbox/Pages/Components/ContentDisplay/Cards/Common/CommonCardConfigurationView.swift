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

// MARK: - Card Configuration Model

/// The model shared between `CardPageConfiguration` view and `CardPage` views.
class CommonCardConfigurationModel: ComponentConfiguration {

    // MARK: Published properties

    @Published var enabled: Bool {
        didSet { updateCode() }
    }

    @Published var style: CardStyle {
        didSet { updateCode() }
    }

    @Published var useAlternativeBackground: Bool {
        didSet { updateCode() }
    }

    @Published var elevatedOnBackground: OUDSElevatedCardOnBackgroundColor {
        didSet { updateCode() }
    }

    @Published var hasDivider: Bool {
        didSet { updateCode() }
    }

    @Published var useDefaultBackground: Bool {
        didSet { updateCode() }
    }

    @Published var isLoading: Bool {
        didSet { updateCode() }
    }

    @Published var progressVariant: CircularProgressIndicatorConfigurationModel.Variant {
        didSet { updateCode() }
    }

    @Published var progressValue: Double {
        didSet { updateCode() }
    }

    @Published var showSkeleton: Bool {
        didSet { updateCode() }
    }

    @Published var contentExample: ContentExample {
        didSet { updateCode() }
    }

    // MARK: - Computed properties

    // MARK: Initializer

    override init() {
        enabled = true
        showSkeleton = false
        style = .filled
        hasDivider = false
        useDefaultBackground = true
        contentExample = .useCase

        elevatedOnBackground = .primary
        useAlternativeBackground = false

        isLoading = false
        progressValue = 0.75
        progressVariant = .indeterminate

        super.init()
    }

    deinit {}

    var cardStyle: OUDSCardStyle {
        switch style {
        case .filled:
            .filled(hasDivider: hasDivider, useDefaultBackground: useDefaultBackground)
        case .outlined:
            .outlined
        case .elevated:
            .elevated(useAlternativeBackground: useAlternativeBackground,
                      onBackground: .coloredSurface)
        }
    }

    // MARK: Component Configuration

    var stylePattern: String {
        switch style {
        case .filled:
            "style: .filled(divider: \(hasDivider), useDefaultBackground: \(useDefaultBackground)"
        case .outlined:
            "style: .outlined"
        case .elevated:
            """
            style: .elevated(useAlternativeBackground: \(useAlternativeBackground), onBackground: \(elevatedOnBackground.technicalDescription))
            """
        }
    }

    var disabledPattern: String {
        !enabled ? ".disabled(true)" : ""
    }

    var skeletonPattern: String {
        showSkeleton ? ".showSkeleton(isVisible: true)" : ""
    }
}

// MARK: - Card Configuration View

struct CardConfigurationView: View {

    @StateObject var configurationModel: CommonCardConfigurationModel
    let isLoadingStateSupported: Bool
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaces.fixedMedium) {
            VStack(alignment: .leading, spacing: theme.spaces.fixedNone) {
                OUDSChipPicker(title: "app_components_common_style_tech",
                               selection: $configurationModel.style,
                               chips: CardStyle.chips)

                if configurationModel.style == .filled {
                    OUDSSwitchItem("app_components_divider_tech", isOn: $configurationModel.hasDivider)

                    OUDSSwitchItem("app_components_common_background_tech", isOn: $configurationModel.useDefaultBackground)
                }

                if configurationModel.style == .elevated {
                    ElevatedBackgroundColorPicker(selectedColor: $configurationModel.elevatedOnBackground)

                    OUDSSwitchItem("app_components_card_alternativeBackground_tech", isOn: $configurationModel.useAlternativeBackground)
                }

                OUDSSwitchItem("app_components_common_skeleton_tech", isOn: $configurationModel.showSkeleton)
                    .disabled(configurationModel.isLoading)

                OUDSSwitchItem("app_common_enabled_tech", isOn: $configurationModel.enabled)
                    .disabled(configurationModel.isLoading)

                if isLoadingStateSupported {
                    OUDSSwitchItem("app_components_common_loader_tech", isOn: $configurationModel.isLoading)
                        .disabled(!configurationModel.enabled)

                    if configurationModel.isLoading {
                        OUDSChipPicker(title: "app_components_progressIndicator_variant_tech",
                                       selection: $configurationModel.progressVariant,
                                       chips: CircularProgressIndicatorConfigurationModel.Variant.chips)

                        if configurationModel.progressVariant == .determinate {
                            DesignToolboxProgressControl(progress: $configurationModel.progressValue)
                        }
                    }
                }

                OUDSChipPicker(title: "app_components_common_contentExample_tech",
                               selection: $configurationModel.contentExample,
                               chips: ContentExample.chips)
            }
        }
    }
}

enum CardStyle: DesignToolboxEnumRepresentable {
    case filled, outlined, elevated
}

enum ContentExample: DesignToolboxEnumRepresentable {
    case empty, useCase
}

extension OUDSElevatedCardOnBackgroundColor: @retroactive CaseIterable, DesignToolboxEnumRepresentable {
    public static let allCases: [OUDSElevatedCardOnBackgroundColor] = [
        .primary, .secondary, .tertiary, inverseLow, inverseHigh, modalSheet,
    ]
}

private struct ElevatedBackgroundColorPicker: View {

    var selectedColor: Binding<OUDSElevatedCardOnBackgroundColor>
    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        DesignToolboxColorPicker(title: "app_components_card_onBackgroundColor_tech") {
            ForEach(OUDSElevatedCardOnBackgroundColor.allCases, id: \.hashValue) { onBackgroundColor in
                Button {
                    selectedColor.wrappedValue = onBackgroundColor
                } label: {
                    colorEntry(for: theme.surfaceColor(from: onBackgroundColor))
                }
            }
        } selectedColor: {
            colorEntry(for: theme.surfaceColor(from: selectedColor.wrappedValue))
        }
    }

    private func colorEntry(for color: MultipleColorModeSemanticToken) -> some View {
        DesignToolboxColorEntry(colorName: color.name) {
            OUDSColoredSurface(color: color) {
                Rectangle().fill(Color.clear)
            }
        }
    }
}

extension OUDSTheme {
    func surfaceColor(from onBackgroundColor: OUDSElevatedCardOnBackgroundColor) -> MultipleColorModeSemanticToken {
        switch onBackgroundColor {
        case .primary:
            colorModes.onBgPrimary
        case .secondary:
            colorModes.onBgSecondary
        case .tertiary:
            colorModes.onBgTertiary
        case .inverseLow:
            colorModes.onBgInverseLow
        case .inverseHigh:
            colorModes.onBgInverseHigh
        case .modalSheet:
            colorModes.onOverlayModal
        case .coloredSurface:
            colorModes.onBgPrimary
        }
    }
}
