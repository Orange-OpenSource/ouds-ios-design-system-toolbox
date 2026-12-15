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

#if !os(watchOS)
import OUDSSwiftUI
import SwiftUI

struct TabsConfigurationView: View {

    @ObservedObject var configuration: TabsConfigurationModel

    @Environment(\.theme) private var theme

    var body: some View {
        VStack {
            OUDSChipPicker(title: "app_components_common_layout_tech", selection: $configuration.layout, chips: TabsDemoLayout.chips)
            if configuration.layout.hasAsset {
                OUDSChipPicker(title: "app_components_tabs_assetType", selection: $configuration.assetType, chips: [
                    .init(tag: .tintedIcon, layout: .text(text: "app_components_common_icon_tech".localized())),
                    .init(tag: .image, layout: .text(text: "app_components_common_rawImage_tech".localized())),
                ])
            }
            OUDSChipPicker(title: "app_components_tabs_distribution", selection: $configuration.distribution, chips: TabsDemoDistribution.chips)
            OUDSSwitchItem("app_common_enabled_tech", isOn: $configuration.enabled)
            if configuration.distribution == .startAligned {
                OUDSSwitchItem("app_components_tabs_showPrevious", isOn: $configuration.showsPreviousButton)
                    .accessibilityIdentifier("tabs_config_show_previous")
                OUDSSwitchItem("app_components_tabs_showNext", isOn: $configuration.showsNextButton)
                    .accessibilityIdentifier("tabs_config_show_next")
            }
            OUDSSwitchItem("app_components_common_skeleton_tech", isOn: $configuration.showSkeleton)
            OUDSSwitchItem("app_components_tabs_gridMargin", isOn: $configuration.gridMargin)
            if configuration.gridMargin {
                OUDSSwitchItem("app_components_tabs_sticky", isOn: $configuration.stickyBackground)
            }
            OUDSSwitchItem("app_components_tabs_divider", isOn: $configuration.hasDivider)
            if configuration.layout.hasText {
                OUDSSwitchItem("app_components_tabs_strongLabel", isOn: $configuration.strongLabel)
                OUDSChipPicker(title: "app_components_common_textMode_tech", selection: $configuration.textMode, chips: TextualContentMode.chips)
            }
            OUDSChipPicker(title: "app_components_tabs_indicator", selection: $configuration.indicator, chips: TabsDemoIndicator.chips)
            editContent
            indicatorOptions
            #if !os(tvOS)
            Stepper(
                "app_components_common_itemCount_label" <- "\(configuration.count)",
                value: $configuration.count,
                in: 1 ... 8,
                step: 1)
                .padding(.vertical, theme.spaces.fixedMedium)
                .gridMargin(.horizontal)
                .labelStrongMedium(theme)
            #endif
        }
    }

    private var editContent: some View {
        DesignToolboxEditContentDisclosure {
            DesignToolboxTextField(text: $configuration.label, label: "app_components_common_label_tech", prompt: "app_components_common_label_label")
            DesignToolboxTextField(text: $configuration.descriptionText, label: "app_components_common_description_tech")

            switch configuration.indicator {
            case .none:
                EmptyView()
            case .standardBadge, .countBadge:
                DesignToolboxTextField(text: $configuration.badgeAccessibilityLabel,
                                       label: "app_components_tabs_badgeAccessibilityLabel",
                                       prompt: "app_components_tabs_notifications")
                if configuration.indicator == .countBadge {
                    DesignToolboxTextField(text: $configuration.badgeCountText, label: "app_components_badge_count_tech")
                        .numberPadKeyboard()
                }
            case .tag:
                let tag = configuration.tagModel
                DesignToolboxTextField(text: Binding(get: { tag.label }, set: { tag.label = $0 }), label: "app_components_tabs_tagLabelField")
            }
        }
    }

    @ViewBuilder private var indicatorOptions: some View {
        switch configuration.indicator {
        case .none:
            EmptyView()
        case .standardBadge, .countBadge:
            OUDSChipPicker(title: "app_components_common_status_tech", selection: $configuration.badgeStatus, chips: OUDSBadgeStandard.Status.chips)
            let hint = configuration.indicator == .standardBadge ? "app_components_tabs_standardBadgeOptions" : "app_components_tabs_countBadgeOptions"
            Text(verbatim: hint.localized())
                .bodyDefaultSmall(theme)
                .frame(maxWidth: .infinity, alignment: .leading)
                .gridMargin(.horizontal)
        case .tag:
            TabsTagOptions(model: configuration.tagModel)
        }
    }
}

// MARK: - Tabs Tag Options

private struct TabsTagOptions: View {
    @ObservedObject var model: TagConfigurationModel

    var body: some View {
        OUDSSwitchItem("app_components_common_loader_tech", isOn: $model.isLoading)
        if model.isLoading {
            OUDSChipPicker(title: "app_components_progressIndicator_variant_tech",
                           selection: $model.progressVariant,
                           chips: CircularProgressIndicatorConfigurationModel.Variant.chips)
            if model.progressVariant == .determinate {
                DesignToolboxProgressControl(progress: $model.progressValue)
            }
        } else {
            OUDSChipPicker(title: "app_components_common_status_tech", selection: $model.statusCategory, chips: OUDSTag.Status.Category.chips)
            OUDSChipPicker(title: "app_components_common_appearance_tech", selection: $model.appearance, chips: OUDSTag.Appearance.chips)
            OUDSChipPicker(title: "app_components_common_layout_tech", selection: $model.layout, chips: TagLayout.chips)
            if model.enableFlipIcon {
                OUDSChipPicker(title: "app_components_common_statusIcon_tech", selection: $model.iconType, chips: DefinedStatusIcons.chips)
                OUDSSwitchItem("app_components_common_flipIcon_tech", isOn: $model.flipIcon)
            }
        }
        OUDSChipPicker(title: "app_components_tag_shape_tech", selection: $model.shape, chips: OUDSTag.Shape.chips)
        OUDSChipPicker(title: "app_components_common_size_tech", selection: $model.size, chips: OUDSTag.Size.chips)
    }
}
#endif
