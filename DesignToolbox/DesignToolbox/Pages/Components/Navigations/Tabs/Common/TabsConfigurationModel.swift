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

// MARK: - Tabs Configuration Model

final class TabsConfigurationModel: ComponentConfiguration {

    private let variant: TabsVariant

    let tagModel: TagConfigurationModel

    // MARK: Published properties

    @Published var layout = TabsDemoLayout.textOnly {
        didSet { updateCode() }
    }

    @Published var assetType = DefinedStatusIcons.tintedIcon {
        didSet { updateCode() }
    }

    @Published var distribution = TabsDemoDistribution.justified {
        didSet { updateCode() }
    }

    @Published var showsPreviousButton = false {
        didSet { updateCode() }
    }

    @Published var showsNextButton = false {
        didSet { updateCode() }
    }

    @Published var indicator = TabsDemoIndicator.none {
        didSet { updateCode() }
    }

    @Published var label = "app_components_common_label_label".localized() {
        didSet { updateCode() }
    }

    @Published var descriptionText = "" {
        didSet { updateCode() }
    }

    @Published var textMode = TextualContentMode.raw {
        didSet { updateCode() }
    }

    @Published var badgeAccessibilityLabel = "app_components_tabs_notifications_tech".localized() {
        didSet { updateCode() }
    }

    @Published var badgeCountText = "3" {
        didSet { updateCode() }
    }

    @Published var badgeStatus = OUDSBadgeStandard.Status.negative {
        didSet { updateCode() }
    }

    @Published var showSkeleton = false {
        didSet { updateCode() }
    }

    @Published var gridMargin = true {
        didSet { updateCode() }
    }

    @Published var stickyBackground = false {
        didSet { updateCode() }
    }

    @Published var enabled = true {
        didSet { updateCode() }
    }

    @Published var hasDivider = true {
        didSet { updateCode() }
    }

    @Published var strongLabel = true {
        didSet { updateCode() }
    }

    @Published var count = 3 {
        didSet { updateCode() }
    }

    // MARK: Initializer

    init(variant: TabsVariant) {
        self.variant = variant
        tagModel = TagConfigurationModel()
        tagModel.label = "app_components_tabs_tagLabel".localized()
        tagModel.appearance = .muted
        tagModel.size = .small
        super.init(isEdgeToEdgeComponent: true)
        register(tagModel)
    }

    deinit {}

    // MARK: - Preview

    var contained: Bool { variant == .contained }

    var tabsDistribution: OUDSTabsDistribution {
        switch distribution {
        case .justified:
            .justified
        case .startAligned:
            .startAligned(showsPreviousButton: showsPreviousButton, showsNextButton: showsNextButton)
        }
    }

    @MainActor private var tabImage: OUDSImage {
        switch assetType {
        case .tintedIcon:
            OUDSImage(asset: Image(decorative: "ic_heart"))
        case .image:
            OUDSImage(asset: Image.placeholderImage(decorative: true), renderingMode: .original)
        }
    }

    private var usesRichLabel: Bool { textMode == .rich && layout.hasText }

    private var tabLabel: String {
        label.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "app_components_common_label_label".localized() : label
    }

    private var tabDescription: String? {
        descriptionText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? nil : descriptionText
    }

    private var badgeLabel: String {
        badgeAccessibilityLabel.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            ? "app_components_tabs_notifications_tech".localized()
            : badgeAccessibilityLabel
    }

    private var badgeCount: UInt8? {
        let digits = badgeCountText.trimmingCharacters(in: .whitespacesAndNewlines).map { character in
            character.wholeNumberValue.map(String.init) ?? String(character)
        }
        return UInt8(digits.joined())
    }

    // MARK: Helpers

    @MainActor private func trailing(for theme: OUDSTheme) -> OUDSTabItemTrailing? {
        switch indicator {
        case .none:
            nil
        case .standardBadge:
            .badge(.standard(accessibilityLabel: badgeLabel, status: badgeStatus))
        case .countBadge:
            badgeCount.map { .badge(.count($0, accessibilityLabel: badgeLabel, status: badgeStatus)) }
        case .tag:
            .tag(tagModel.isLoading
                ? OUDSTag(loadingLabel: tagModel.label, progress: tagModel.progress, shape: tagModel.shape, size: tagModel.size)
                : OUDSTag(label: tagModel.label, status: tagModel.status(from: theme), appearance: tagModel.appearance, shape: tagModel.shape, size: tagModel.size))
        }
    }

    @MainActor func items(for theme: OUDSTheme) -> [OUDSTabItem<Int>] {
        let label: OUDSTextualContent = usesRichLabel
            // swiftlint:disable:next force_try
            ? .rich(try! AttributedString(markdown: tabLabel))
            : .raw(tabLabel)
        let description = tabDescription.map(OUDSTextualContent.raw)
        let image = layout.hasAsset ? tabImage : nil
        let trailing = trailing(for: theme)

        return (0 ..< count).map { index in
            OUDSTabItem(
                tag: index,
                label: label,
                description: description,
                image: image,
                trailing: index == 0 ? trailing : nil)
        }
    }

    // MARK: - Code example

    override func updateCode() {
        let component = contained ? "OUDSContainedTabs" : "OUDSLineTabs"
        let layoutCode = layout == .textOnly ? "" : ", layout: .\(layout.rawValue)"
        let distributionCode = distribution == .justified
            ? ""
            : ", distribution: .startAligned(showsPreviousButton: \(showsPreviousButton), showsNextButton: \(showsNextButton))"
        let divider = hasDivider ? "" : ", hasDivider: false"
        let strong = strongLabel ? "" : ", hasStrongLabel: false"
        let margin = gridMargin ? "" : ", hasGridMargin: false"
        let sticky = stickyBackground ? ", hasStickyBackground: true" : ""
        let itemLines = (0 ..< count).map(itemCode).joined(separator: "\n")
        code = """
        @State private var selection = 0

        VStack {
            \(component)(selection: $selection\(layoutCode)\(distributionCode)\(divider)\(strong)\(margin)\(sticky)) {
        \(itemLines)
            }
            \(enabled ? "" : ".disabled(true)")
            \(showSkeleton ? ".showSkeleton(isVisible: true)" : "")
            OUDSInlineAlert(label: "Tab \\(selection + 1) displayed", status: .neutral())
                .id(selection)
        }
        """
    }

    private func itemCode(at index: Int) -> String {
        let description = tabDescription.map { ", description: \(String(reflecting: $0))" } ?? ""
        let image = layout.hasAsset ? ", image: \(imageCode)" : ""
        let trailing = index == 0 ? trailingCode : ""
        let text = String(reflecting: tabLabel)
        let label = usesRichLabel ? ".rich(AttributedString.from(text: \(text), foregroundColor: .blue))" : text
        return "        OUDSTabItem(tag: \(index), label: \(label)\(description)\(image)\(trailing))"
    }

    private var imageCode: String {
        switch assetType {
        case .tintedIcon:
            "OUDSImage(asset: Image(decorative: \"ic_heart\"))"
        case .image:
            "OUDSImage(asset: \(Image.placeholderImageSample()), renderingMode: .original)"
        }
    }

    private var trailingCode: String {
        let badgeArguments = "accessibilityLabel: \(String(reflecting: badgeLabel)), status: \(badgeStatus.technicalDescription)"
        return switch indicator {
        case .none:
            ""
        case .standardBadge:
            ", trailing: .badge(.standard(\(badgeArguments)))"
        case .countBadge:
            badgeCount.map { ", trailing: .badge(.count(\($0), \(badgeArguments)))" } ?? ""
        case .tag:
            ", trailing: .tag(\(tagModel.listItemTagCode))"
        }
    }
}

// MARK: - Tabs Variant

enum TabsVariant {
    case line, contained
}

// MARK: - Tabs Demo Distribution

enum TabsDemoDistribution: DesignToolboxEnumLocalizedRepresentable {
    case justified, startAligned

    var wordingKey: String {
        switch self {
        case .justified:
            "app_components_tabs_justified_tech"
        case .startAligned:
            "app_components_tabs_startAligned_tech"
        }
    }
}

// MARK: - Tabs Demo Layout

enum TabsDemoLayout: String, DesignToolboxEnumRepresentable {
    case textOnly, textLeadingAsset, textTopAsset, assetOnly

    var hasAsset: Bool { self != .textOnly }
    var hasText: Bool { self != .assetOnly }

    var value: OUDSTabsLayout {
        switch self {
        case .textOnly:
            .textOnly
        case .textLeadingAsset:
            .textLeadingAsset
        case .textTopAsset:
            .textTopAsset
        case .assetOnly:
            .assetOnly
        }
    }
}

// MARK: - Tabs Demo Indicator

enum TabsDemoIndicator: String, DesignToolboxEnumLocalizedRepresentable {
    case none, standardBadge, countBadge, tag

    var wordingKey: String {
        switch self {
        case .none:
            "app_components_tabs_noIndicator_tech"
        case .standardBadge:
            "app_components_tabs_standardBadge_tech"
        case .countBadge:
            "app_components_tabs_countBadge_tech"
        case .tag:
            "app_components_tabs_tag_tech"
        }
    }
}
#endif
