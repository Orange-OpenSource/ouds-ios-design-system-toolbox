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

// MARK: - Control Item Configuration Model

/// The model shared between `ControlItemConfigurationModel` view and `ControlItemConfiguration` view.
class ControlItemConfigurationModel: ComponentConfiguration {

    typealias OutlinedConfiguration = (value: Bool, outlinedConfigurationLabel: String)
    typealias ExtraLabelConfiguration = String

    // MARK: - Properties

    var componentInitCode: String = ""
    var bindingInitCode: String = ""
    var extraLabelConfiguration: ExtraLabelConfiguration?
    var outlinedConfiguration: OutlinedConfiguration?

    let defaultIsReversed: Bool

    @Published var enabled: Bool {
        didSet { updateCode() }
    }

    @Published var icon: Bool {
        didSet { updateCode() }
    }

    @Published var flipIcon: Bool {
        didSet { updateCode() }
    }

    @Published var rawImage: Bool {
        didSet { updateCode() }
    }

    @Published var isError: Bool {
        didSet { updateCode() }
    }

    @Published var isReadOnly: Bool {
        didSet { updateCode() }
    }

    @Published var constrainedMaxWidth: Bool {
        didSet { updateCode() }
    }

    @Published var hasDivider: Bool {
        didSet { updateCode() }
    }

    @Published var isReversed: Bool {
        didSet { updateCode() }
    }

    @Published var labelText: String {
        didSet { updateCode() }
    }

    @Published var descriptionText: String {
        didSet { updateCode() }
    }

    @Published var errorText: String {
        didSet { updateCode() }
    }

    @Published var outlined: Bool {
        didSet {
            if outlined {
                isEdgeToEdgeComponent = false
            }
            updateCode()
        }
    }

    @Published var extraLabelText: String {
        didSet { updateCode() }
    }

    @Published var textMode: TextualContentMode {
        didSet { updateCode() }
    }

    @Published var showSkeleton: Bool {
        didSet { updateCode() }
    }

    // MARK: - Computed properties

    var richErrorText: AttributedString {
        do {
            return try AttributedString(markdown: errorText)
        } catch {
            return AttributedString("Supposed to be valid Markdown")
        }
    }

    // MARK: - Initializer

    // NOTE: "unused" false-positive for periphery (https://github.com/peripheryapp/periphery/issues/957)
    init(componentInitCode: String,
         bindingInitCode: String,
         defaultIsReversed: Bool = false,
         outlinedConfiguration: OutlinedConfiguration? = nil,
         extraLabelConfiguration: ExtraLabelConfiguration? = nil)
    {
        self.componentInitCode = componentInitCode
        self.bindingInitCode = bindingInitCode
        self.defaultIsReversed = defaultIsReversed
        isError = false
        isReadOnly = false
        enabled = true
        icon = false
        rawImage = false
        flipIcon = false
        isReversed = false
        hasDivider = false
        constrainedMaxWidth = false
        labelText = String(localized: "app_components_common_label_label")
        descriptionText = ""
        errorText = String(localized: "app_components_common_errorMessage_tech")
        self.outlinedConfiguration = outlinedConfiguration
        self.extraLabelConfiguration = extraLabelConfiguration
        outlined = outlinedConfiguration?.value ?? false
        extraLabelText = extraLabelConfiguration ?? ""
        textMode = .raw

        showSkeleton = false

        super.init(isEdgeToEdgeComponent: true)
    }

    deinit {}

    // MARK: - Component Configuration

    // swiftlint:disable line_length
    override func updateCode() {
        code =
            """
            \(componentInitCode)"\(labelText)", \(bindingInitCode)\(extraLabelTextPattern)\(descriptionTextPattern)\(iconPattern)\(outlinedPattern)\(isReversedPattern)\(isErrorPattern)\(errorTextPattern)\(isReadOnlyPattern)\(hasDividerPattern)\(constrainedMaxWidthPattern))
            \(edgeToEdgePattern)
            \(disableCodePattern)
            \(skeletonPattern)
            """
    }

    // swiftlint:enable line_length

    private var skeletonPattern: String {
        showSkeleton ? ".showSkeleton(isVisible: true)" : ""
    }

    private var edgeToEdgePattern: String {
        ".isEdgeToEdge(\(isEdgeToEdgeComponent))"
    }

    private var disableCodePattern: String {
        !enabled ? ".disabled(true)" : ""
    }

    private var descriptionTextPattern: String {
        descriptionText.isEmpty ? "" : ", description: \"\(descriptionText)\""
    }

    private var iconPattern: String {
        guard icon else { return "" }
        let imageSampleFragment = rawImage ? "\(Image.placeholderImageSample())" : "\(Image.defaultImageSample())"
        let modeFragment = rawImage ? ", renderingMode: .original" : ""
        let flipFragment = (!isError && flipIcon) ? ", flipped: true" : ""
        return ", image: OUDSImage(asset: \(imageSampleFragment)\(flipFragment)\(modeFragment))"
    }

    private var isReversedPattern: String {
        isReversed ? ", isReversed: \(!defaultIsReversed)" : ""
    }

    private var isErrorPattern: String {
        isError ? ", isError: true" : ""
    }

    private var errorTextPattern: String {
        if isError, !errorText.isEmpty {
            if textMode == .rich {
                ", errorText: .rich(yourAttributedString)"
            } else {
                ", errorText: .raw(\"\(errorText)\")"
            }
        } else {
            ""
        }
    }

    private var isReadOnlyPattern: String {
        isReadOnly ? ", isReadOnly: true" : ""
    }

    private var hasDividerPattern: String {
        hasDivider ? ", hasDivider: true" : ""
    }

    private var constrainedMaxWidthPattern: String {
        constrainedMaxWidth ? ", constrainedMaxWidth: true" : ""
    }

    private var extraLabelTextPattern: String {
        !extraLabelText.isEmpty ? ", extraLabel: \"\(extraLabelText)\"" : ""
    }

    private var outlinedPattern: String {
        outlined == true ? ", isOutlined: true" : ""
    }
}

// MARK: - ControlItem Configuration View (Bool selection)

final class BooleanControlItemConfigurationModel: ControlItemConfigurationModel {
    @Published var isOn: Bool = false

    deinit {}
}

// MARK: - ControlItem Configuration View (Indeterminate checkbox selection)

final class IndicatorControlItemConfigurationModel: ControlItemConfigurationModel {
    @Published var selection: OUDSCheckboxIndicatorState = .unselected

    deinit {}
}
