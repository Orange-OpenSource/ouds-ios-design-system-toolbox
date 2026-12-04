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
import OUDSSwiftUI
import SwiftUI

// swiftlint:disable type_name

// MARK: - Linear Progress Indicator Configuration Model

/// The model shared between `LinearProgressIndicatorConfigurationView` and `LinearProgressIndicatorDemo`.
final class LinearProgressIndicatorConfigurationModel: ComponentConfiguration {

    // MARK: Published properties

    @Published var variant: Variant {
        didSet { updateCode() }
    }

    @Published var progress: Double {
        didSet { updateCode() }
    }

    @Published var status: OUDSProgressIndicatorStatus {
        didSet { updateCode() }
    }

    @Published var track: Bool {
        didSet { updateCode() }
    }

    @Published var stopIndicator: Bool {
        didSet { updateCode() }
    }

    @Published var determinateHelperTextType: DeterminateProgressIndicatorHelperType {
        didSet { updateCode() }
    }

    @Published var helperTextAlignment: OUDSLinearProgressIndicator.HelperTextAlignment {
        didSet { updateCode() }
    }

    @Published var helperText: String {
        didSet { updateCode() }
    }

    @Published var gapSize: OUDSProgressIndicatorGapSize {
        didSet { updateCode() }
    }

    @Published var animated: Bool {
        didSet { updateCode() }
    }

    @Published var accessibilityName: String {
        didSet { updateCode() }
    }

    @Published var accessibilityState: String {
        didSet { updateCode() }
    }

    // MARK: Initializer

    override init() {
        variant = .indeterminate
        progress = 0.75
        status = .neutral
        track = true
        stopIndicator = false
        gapSize = .default
        animated = true

        determinateHelperTextType = .none
        helperTextAlignment = .start
        helperText = ""
        helperTextAlignment = .center

        accessibilityName = ""
        accessibilityState = ""

        super.init()
    }

    deinit {}

    // MARK: Helper text

    /// The actual `String?` value passed to the indeterminet component: nil when the field is empty,
    /// the user-entered text otherwise.
    var helperTextValue: String? {
        helperText.isEmpty ? nil : helperText
    }

    /// The `OUDSLinearProgressIndicator.HelperTextType?` passed to the determinate
    /// progress indicator.
    var determinateHelperTextValue: OUDSLinearProgressIndicator.HelperTextType? {
        switch determinateHelperTextType {
        case .none:
            nil
        case .percent:
            .percent(description: helperTextValue, alignment: helperTextAlignment)
        case .description:
            .description(helperText, alignment: helperTextAlignment)
        }
    }

    var accessibilityConfiguration: OUDSAccessibilityConfiguration? {
        if accessibilityName.isEmpty, accessibilityState.isEmpty {
            return nil
        }
        return OUDSAccessibilityConfiguration(name: accessibilityName.isEmpty ? nil : accessibilityName,
                                              state: accessibilityState.isEmpty ? nil : accessibilityState)
    }

    // MARK: Component Configuration

    override func updateCode() {
        switch variant {
        case .determinate:
            code = """
            OUDSLinearProgressIndicator(progress: \(String(format: "%.2f", progress)), \
            \(statusPattern), \(trackPattern), \(stopIndicatorPattern), \
            \(accessibilityPattern)\(determinateHelperTextPattern), \
            \(gapSizePattern), \(animatedPattern))\(coloredSurfacePattern)
            """
        case .indeterminate:
            code = """
            OUDSLinearProgressIndicator(\(statusPattern), \(trackPattern), \
            \(accessibilityPattern)\(indeterminateHelperTextPattern), \(gapSizePattern))\(coloredSurfacePattern)
            """
        }
    }

    private var statusPattern: String {
        "status: \(status.technicalDescription)"
    }

    private var trackPattern: String {
        "track: \(track)"
    }

    private var stopIndicatorPattern: String {
        "stopIndicator: \(stopIndicator)"
    }

    private var determinateHelperTextPattern: String {
        switch determinateHelperTextType {
        case .none:
            return ""
        case .percent:
            let descriptionPattern = helperText.isEmpty ? "" : "description: \"\(helperText)\", "
            return ", helperText: .percent(\(descriptionPattern)alignment: \(helperTextAlignment.technicalDescription))"
        case .description:
            return ", helperText: .description(\"\(helperText)\", alignment: \(helperTextAlignment.technicalDescription))"
        }
    }

    private var indeterminateHelperTextPattern: String {
        if let value = helperTextValue {
            return "helperText: \"\(value)\", helperTextAlignment: \(helperTextAlignment.technicalDescription)"
        }
        return "helperText: nil"
    }

    private var gapSizePattern: String {
        "gapSize: \(gapSize.technicalDescription)"
    }

    private var animatedPattern: String {
        "animated: \(animated)"
    }

    private var coloredSurfacePattern: String {
        onColoredSurface ? "\n    .coloredSurface(theme.colorModes.\(selectedColorMode.description))" : ""
    }

    private var accessibilityPattern: String {
        if let config = accessibilityConfiguration {
            let namePart = config.name.map { "\"\($0)\"" } ?? "nil"
            let statePart = config.state.map { "\"\($0)\"" } ?? "nil"
            return ", accessibility: .init(name: \(namePart), state: \(statePart))"
        }
        return ""
    }

    // MARK: - Variant

    enum Variant: CaseIterable, Hashable, DesignToolboxEnumRepresentable {
        case determinate
        case indeterminate
    }
}

// MARK: - Linear Progress Indicator Configuration View

struct LinearProgressIndicatorConfigurationView: View {

    // MARK: Properties

    @StateObject var configurationModel: LinearProgressIndicatorConfigurationModel

    @Environment(\.theme) private var theme

    // MARK: Body

    // swiftlint:disable closure_body_length
    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaces.fixedMedium) {
            VStack(alignment: .leading, spacing: theme.spaces.fixedNone) {
                OUDSChipPicker(title: "app_components_progressIndicator_variant_tech",
                               selection: $configurationModel.variant,
                               chips: LinearProgressIndicatorConfigurationModel.Variant.chips)

                OUDSSwitchItem("app_components_common_onColoredSurface_tech",
                               isOn: $configurationModel.onColoredSurface)

                if configurationModel.onColoredSurface {
                    ComponentColoredSurfacePicker(selection: $configurationModel.selectedColorMode)
                }

                if configurationModel.variant == .determinate {
                    DesignToolboxProgressControl(progress: $configurationModel.progress)
                }

                OUDSChipPicker(title: "app_components_common_status_tech",
                               selection: $configurationModel.status,
                               chips: OUDSProgressIndicatorStatus.chips)
                    .disabled(configurationModel.onColoredSurface)

                OUDSSwitchItem("app_components_progressIndicator_track_tech",
                               isOn: $configurationModel.track)

                OUDSChipPicker(title: "app_components_progressIndicator_gapSize_tech",
                               selection: $configurationModel.gapSize,
                               chips: OUDSProgressIndicatorGapSize.chips)

                if configurationModel.variant == .determinate {
                    OUDSSwitchItem("app_components_common_animated_tech",
                                   isOn: $configurationModel.animated)

                    OUDSSwitchItem("app_components_progressIndicator_stopIndicator_tech",
                                   isOn: $configurationModel.stopIndicator)

                    OUDSHorizontalDivider()

                    OUDSChipPicker(title: "app_components_progressIndicator_helperText_type_tech",
                                   selection: $configurationModel.determinateHelperTextType,
                                   chips: DeterminateProgressIndicatorHelperType.chips)
                }

                if configurationModel.variant == .indeterminate && configurationModel.helperTextValue != nil
                    || configurationModel.variant == .determinate && configurationModel.determinateHelperTextType != .none
                {
                    OUDSChipPicker(title: "app_components_common_contentAlignment_tech",
                                   selection: $configurationModel.helperTextAlignment,
                                   chips: OUDSLinearProgressIndicator.HelperTextAlignment.chips)
                }
            }

            if configurationModel.variant == .indeterminate ||
                (configurationModel.variant == .determinate &&
                    ((configurationModel.determinateHelperTextType == .percent && configurationModel.helperTextAlignment != .center)
                        || configurationModel.determinateHelperTextType == .description))
            {
                DesignToolboxTextField(text: $configurationModel.helperText,
                                       label: "app_components_progressIndicator_helperText_tech")
            }

            OUDSHorizontalDivider()

            DesignToolboxEditContentDisclosure(isContentVisible: true) {
                VStack(spacing: theme.spaces.fixedSmall) {
                    DesignToolboxTextField(text: $configurationModel.accessibilityName,
                                           label: "app_components_a11y_name_tech")
                    DesignToolboxTextField(text: $configurationModel.accessibilityState,
                                           label: "app_components_a11y_state_tech")
                }
            }
        }
    }

    // swiftlint:enable closure_body_length
}

// MARK: - OUDS enum representable extensions

extension OUDSLinearProgressIndicator.HelperTextAlignment: @retroactive CaseIterable, DesignToolboxEnumRepresentable {
    public static let allCases: [OUDSLinearProgressIndicator.HelperTextAlignment] = [.center, .start, .end]
}

enum DeterminateProgressIndicatorHelperType: DesignToolboxEnumRepresentable {
    case none
    case percent
    case description
}

// swiftlint:enable type_name
