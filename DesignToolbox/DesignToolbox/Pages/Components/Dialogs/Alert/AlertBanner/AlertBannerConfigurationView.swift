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

// MARK: - Alert Banner Configuration Model

/// The model shared between `AlertBannerConfigurationView` view and `AlertBannerDemo` view.
final class AlertBannerConfigurationModel: AlertConfigurationModel {

    enum HorizontalAlignment: CaseIterable, DesignToolboxEnumRepresentable {
        case center, start
    }

    // MARK: Published properties

    @Published var horizontalAlignment: HorizontalAlignment {
        didSet { updateCode() }
    }

    @Published var descriptionText: String {
        didSet { updateCode() }
    }

    @Published var closeButton: Bool {
        didSet { updateCode() }
    }

    @Published var hasActionLink: Bool {
        didSet { updateCode() }
    }

    @Published var actionPosition: OUDSAlertBanner.ActionLink.Position {
        didSet { updateCode() }
    }

    @Published var textMode: TextualContentMode {
        didSet { updateCode() }
    }

    @Published var verticalAlignment: OUDSAlertBanner.VerticalAlignment {
        didSet { updateCode() }
    }

    @Published var actionLinkText: String {
        didSet { updateCode() }
    }

    let availableStatusIconChips: [OUDSChipPickerData<StatusIcons>]

    // MARK: Computed properties

    var richDescriptionText: AttributedString {
        do {
            return try AttributedString(markdown: descriptionText)
        } catch {
            return AttributedString("Supposed to be valid Markdown")
        }
    }

    var richLabelText: AttributedString {
        do {
            return try AttributedString(markdown: text)
        } catch {
            return AttributedString("Supposed to be valid Markdown")
        }
    }

    // MARK: Initializer

    override init() {
        horizontalAlignment = .start

        actionPosition = .topTrailing
        closeButton = false
        verticalAlignment = .center

        descriptionText = ""
        textMode = .raw

        hasActionLink = false
        actionLinkText = "Action"

        availableStatusIconChips = [StatusIcons.none.chipData, StatusIcons.tintedIcon.chipData]

        super.init(isEdgeToEdgeComponent: true)

        status = .warning
        statusIcon = .tintedIcon
        flipIcon = false
    }

    deinit {}

    // MARK: Component Configuration

    var centerAction: (label: String, onClick: () -> Void)? {
        hasActionLink ? (label: actionLinkText, onClick: {}) : nil
    }

    var startActionLink: OUDSAlertBanner.ActionLink? {
        hasActionLink ? .init(text: actionLinkText, position: actionPosition, action: {}) : nil
    }

    var onClose: (() -> Void)? {
        closeButton ? {} : nil
    }

    var labelContent: OUDSTextualContent {
        switch textMode {
        case .raw:
            .raw(text)
        case .rich:
            .rich(richLabelText)
        }
    }

    var descriptionContent: OUDSTextualContent {
        switch textMode {
        case .raw:
            .raw(descriptionText)
        case .rich:
            .rich(richDescriptionText)
        }
    }

    // MARK: Component Code snippet

    private func textualContentPattern(for value: String) -> String {
        let literal = String(reflecting: value)
        switch textMode {
        case .raw:
            return ".raw(\(literal))"
        case .rich:
            return ".rich((try? AttributedString(markdown: \(literal))) ?? AttributedString(\"Supposed to be valid Markdown\"))"
        }
    }

    private var bannerStatusPattern: String {
        if iconPattern.isEmpty, status == .neutral || status == .accent {
            return "\(statusPattern)()"
        }
        return statusPattern
    }

    private var descriptionPattern: String {
        if descriptionText.isEmpty {
            return ""
        }

        return ", description: \(textualContentPattern(for: descriptionText))"
    }

    private var actionLinkPattern: String {
        hasActionLink ? ", actionLink: .init(text: \(String(reflecting: actionLinkText)), position: \(actionPosition.technicalDescription), action: {})" : ""
    }

    private var centerActionPattern: String {
        hasActionLink ? ", action: (label: \(String(reflecting: actionLinkText)), onClick: {})" : ""
    }

    private var onClosePattern: String {
        closeButton ? ", onClose: {}" : ""
    }

    private var verticalAlignmentPattern: String {
        ", alignment: \(verticalAlignment.technicalDescription)"
    }

    override func updateCode() {
        let labelAndStatus = "label: \(textualContentPattern(for: text))\(bannerStatusPattern)"
        switch horizontalAlignment {
        case .center:
            code =
                """
                OUDSAlertBanner(layout: .center(\(labelAndStatus)\(centerActionPattern)))
                """

        case .start:
            code =
                """
                OUDSAlertBanner(layout: .start(\(labelAndStatus)\(descriptionPattern)\(actionLinkPattern)\(verticalAlignmentPattern)\(onClosePattern)))
                """
        }
    }
}

// MARK: - Alert Banner Configuration View

struct AlertBannerConfigurationView: View {

    @StateObject var configurationModel: AlertBannerConfigurationModel

    @Environment(\.theme) private var theme

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaces.fixedMedium) {
            VStack(alignment: .leading, spacing: theme.spaces.fixedNone) {
                OUDSChipPicker(title: "app_components_alert_alertBanner_horizontalAlignment_tech",
                               selection: $configurationModel.horizontalAlignment,
                               chips: AlertBannerConfigurationModel.HorizontalAlignment.chips)

                if configurationModel.horizontalAlignment == .start {
                    OUDSChipPicker(title: "app_components_alert_actionLinkPosition_tech",
                                   selection: $configurationModel.actionPosition,
                                   chips: OUDSAlertBanner.ActionLink.Position.chips)
                        .disabled(!configurationModel.hasActionLink)

                    OUDSSwitchItem("app_components_common_closeButton_tech", isOn: $configurationModel.closeButton)

                    OUDSChipPicker(title: "app_components_alert_alertBanner_verticalAlignment_tech",
                                   selection: $configurationModel.verticalAlignment,
                                   chips: OUDSAlertBanner.VerticalAlignment.chips)

                    OUDSChipPicker(title: "app_components_common_textMode_tech",
                                   selection: $configurationModel.textMode,
                                   chips: TextualContentMode.chips)
                }

                OUDSChipPicker(title: "app_components_common_status_tech",
                               selection: $configurationModel.status,
                               chips: AlertStatus.chips)

                OUDSChipPicker(title: "app_components_common_statusIcon_tech",
                               selection: $configurationModel.statusIcon,
                               chips: configurationModel.availableStatusIconChips)
                    .disabled(!configurationModel.hasIcon)

                OUDSSwitchItem("app_components_common_flipIcon_tech", isOn: $configurationModel.flipIcon)
                    .disabled(!configurationModel.enableFlipIcon)

                OUDSSwitchItem("app_components_alert_actionLink_tech", isOn: $configurationModel.hasActionLink)
            }

            DesignToolboxEditContentDisclosure {
                DesignToolboxTextField(text: $configurationModel.text, label: "app_components_common_label_tech")

                if configurationModel.horizontalAlignment == .start {
                    DesignToolboxTextField(text: $configurationModel.descriptionText, label: "app_components_common_description_tech")
                }

                if configurationModel.hasActionLink {
                    DesignToolboxTextField(text: $configurationModel.actionLinkText, label: "app_components_alert_actionLink_tech")
                }
            }
        }
    }
}

// MARK: - OUDSAlertBanner extension

extension OUDSAlertBanner.ActionLink.Position: @retroactive CaseIterable, DesignToolboxEnumRepresentable {
    public static let allCases: [OUDSAlertBanner.ActionLink.Position] = [.bottom, .topTrailing]
}

extension OUDSAlertBanner.VerticalAlignment: @retroactive CaseIterable, DesignToolboxEnumRepresentable {
    public static let allCases: [OUDSAlertBanner.VerticalAlignment] = [.center, .top]
}
