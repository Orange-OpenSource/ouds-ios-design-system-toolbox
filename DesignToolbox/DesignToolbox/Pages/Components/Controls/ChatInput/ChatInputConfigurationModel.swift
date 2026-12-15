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

#if !os(tvOS)
import OUDSSwiftUI
import SwiftUI

// MARK: - Chat Input Configuration Model

/// The model shared between `ChatInputConfigurationView` and `ChatInputPage` view.
final class ChatInputConfigurationModel: TextAreaConfigurationModel {

    static let minBottomIconButtonCount = 0
    static let maxBottomIconButtonCount = 3

    @Published var hasBottomContent: Bool {
        didSet { updateCode() }
    }

    @Published var bottomIconButtonCount: Int {
        didSet { updateCode() }
    }

    @Published var lastBottomIconAppearance: DefinedStatusIcons {
        didSet { updateCode() }
    }

    @Published var numberOfLinesBeforeScroll: Int {
        didSet { updateCode() }
    }

    // MARK: Initializer

    override init() {
        hasBottomContent = false
        bottomIconButtonCount = Self.minBottomIconButtonCount
        lastBottomIconAppearance = .tintedIcon
        numberOfLinesBeforeScroll = OUDSChatInput.MaxLines

        super.init()
        placeholderText = ""
    }

    deinit {}

    // MARK: Helpers

    // swiftlint:disable line_length
    override func updateCode() {
        code =
            """
            OUDSChatInput(\(labelPattern)\(textPattern)\(placeholderPattern)\(helperTextPattern)\(helperLinkPattern)\(bottomIconPattern)\(bottomSlotPattern)\(outlinedPattern)\(constrainedMaxWidthPattern)\(constrainedMaxHeightPattern)\(statusPattern)) {
                snedMessage(text)
            }
            \(skeletonPattern)
            """
    }

    // swiftlint:enable line_length

    private var bottomIconPattern: String {
        let buttonPättern =
            """
            , bottomIconButton:
               [ OUDSChatInput.BottomIconButton(image: asset1) {},
                 OUDSChatInput.BottomIconButton(image: asset2) {},
               ]
            """

        return bottomIconButtonCount > 0 ? buttonPättern : ""
    }

    private var bottomSlotPattern: String {
        hasBottomContent ? ", bottomSlot: someView()" : ""
    }

    @MainActor
    func bottomIconButtons(from theme: OUDSTheme) -> [OUDSChatInput.BottomIconButton] {
        if bottomIconButtonCount > 0 {
            var buttons = [OUDSChatInput.BottomIconButton]()
            for i in 0 ... bottomIconButtonCount - 1 {

                let isTinted = i != bottomIconButtonCount - 1 || lastBottomIconAppearance == .tintedIcon
                let renderingMode: Image.TemplateRenderingMode = (isTinted ? .template : .original)
                let asset = (isTinted ? Image.defaultImage(prefixedBy: theme.name) : Image.placeholderImage())

                let accessibilityLabel: String? = switch i {
                case 0:
                    String(localized: "app_components_chatInput_firstBottomIconButton_a11y")
                case 1:
                    String(localized: "app_components_chatInput_secondBottomIconButton_a11y")
                case 2:
                    String(localized: "app_components_chatInput_thirdBottomIconButton_a11y")
                default:
                    nil
                }

                let image = OUDSImage(asset: asset,
                                      accessibilityLabel: accessibilityLabel,
                                      renderingMode: renderingMode)
                let button = OUDSChatInput.BottomIconButton(image: image) {}
                buttons.append(button)
            }

            return buttons
        }

        return []
    }
}

struct ChatInputConfigurationView: View {

    @StateObject var configurationModel: ChatInputConfigurationModel

    @Environment(\.theme) private var theme

    // swiftlint:disable closure_body_length
    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaces.fixedMedium) {
            VStack(alignment: .leading, spacing: theme.spaces.fixedNone) {
                OUDSSwitchItem("app_components_common_skeleton_tech", isOn: $configurationModel.showSkeleton)

                OUDSSwitchItem("app_components_common_outlined_tech", isOn: $configurationModel.isOutlined)

                OUDSSwitchItem("app_components_common_constrainedMaxWidth_tech", isOn: $configurationModel.constrainedMaxWidth)

                Stepper("app_components_chatInput_maxLines_tech" <- "\($configurationModel.numberOfLinesBeforeScroll.wrappedValue)",
                        value: $configurationModel.numberOfLinesBeforeScroll,
                        in: 2 ... OUDSChatInput.MaxLines,
                        step: 1)
                    .padding(.vertical, theme.spaces.fixedMedium)
                    .gridMargin(.horizontal)
                    .labelStrongMedium(theme)

                Stepper("app_components_chatInput_bottomIconButtonCount_tech" <- "\($configurationModel.bottomIconButtonCount.wrappedValue)",
                        value: $configurationModel.bottomIconButtonCount,
                        in: ChatInputConfigurationModel.minBottomIconButtonCount ... ChatInputConfigurationModel.maxBottomIconButtonCount,
                        step: 1)
                    .padding(.vertical, theme.spaces.fixedMedium)
                    .gridMargin(.horizontal)
                    .labelStrongMedium(theme)

                OUDSChipPicker(title: "app_components_chatInput_lastBottomIconAction_tech",
                               selection: $configurationModel.lastBottomIconAppearance,
                               chips: DefinedStatusIcons.chips)
                    .disabled(configurationModel.bottomIconButtonCount == 0)

                OUDSSwitchItem("app_components_common_bottomSlot_tech", isOn: $configurationModel.hasBottomContent)

                OUDSChipPicker(title: "app_components_common_status_tech",
                               selection: $configurationModel.status,
                               chips: TextAreaStatus.chips)

                if configurationModel.status == .loading {
                    OUDSChipPicker(title: "app_components_progressIndicator_variant_tech",
                                   selection: $configurationModel.progressVariant,
                                   chips: CircularProgressIndicatorConfigurationModel.Variant.chips)

                    if configurationModel.progressVariant == .determinate {
                        DesignToolboxProgressControl(progress: $configurationModel.progressValue)
                    }
                }

                OUDSChipPicker(title: "app_components_common_helperText_tech",
                               selection: $configurationModel.helperMode,
                               chips: TextAreaHelperMode.chips)

                DesignToolboxEditContentDisclosure {
                    DesignToolboxTextField(text: $configurationModel.label, label: "app_components_common_label_tech")

                    switch configurationModel.status {
                    case .error, .richError:
                        DesignToolboxTextField(text: $configurationModel.errorText, label: "app_components_textArea_errorDescription_label")
                    default:
                        switch configurationModel.helperMode {
                        case .plain, .rich:
                            DesignToolboxTextField(text: $configurationModel.helperText, label: "app_components_common_helperText_tech")
                        case .charactersMaxCount:
                            Stepper(value: $configurationModel.maxCharacters, in: 10 ... 500, step: 10) {
                                HStack {
                                    OUDSLabel("app_components_textArea_maxCharacters_tech", size: .medium, weight: .strong)
                                        .foregroundColor(theme.colors.contentDefault)
                                    Spacer()
                                    OUDSLabel(text: String(configurationModel.maxCharacters), size: .medium, weight: .strong)
                                        .foregroundColor(theme.colors.contentDefault)
                                }
                            }
                            .padding(.horizontal, theme.spaces.fixedMedium)
                        case .none:
                            EmptyView()
                        }
                    }

                    DesignToolboxTextField(text: $configurationModel.placeholderText, label: "app_components_common_placeholder_tech")
                    DesignToolboxTextField(text: $configurationModel.helperLinkText, label: "app_components_textArea_helperLink_tech")
                }
            }
        }
    }
    // swiftlint:enable closure_body_length
}
#endif
