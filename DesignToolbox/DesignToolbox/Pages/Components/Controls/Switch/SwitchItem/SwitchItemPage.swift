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

// MARK: - Switch Item Page

struct SwitchItemPage: View {

    @StateObject private var configurationModel: BooleanControlItemConfigurationModel

    init() {
        let model = BooleanControlItemConfigurationModel(componentInitCode: "OUDSSwitchItem(",
                                                         bindingInitCode: "isOn: $isOn",
                                                         defaultIsReversed: true)
        _configurationModel = StateObject(wrappedValue: model)
    }

    var body: some View {
        ControlItemElementPage(configurationModel: configurationModel) {
            SwitchItemDemo(configurationModel: configurationModel)
        }
    }
}

// MARK: - Switch Item Demo

private struct SwitchItemDemo: View {

    @ObservedObject var configurationModel: BooleanControlItemConfigurationModel
    @Environment(\.theme) private var theme

    var body: some View {
        OUDSSwitchItem(configurationModel.labelText,
                       isOn: $configurationModel.isOn,
                       description: configurationModel.descriptionText,
                       image: image,
                       isReversed: !configurationModel.isReversed,
                       isError: configurationModel.isError,
                       errorText: errorContent,
                       isReadOnly: configurationModel.isReadOnly,
                       hasDivider: configurationModel.hasDivider,
                       constrainedMaxWidth: configurationModel.constrainedMaxWidth)
            .disabled(!configurationModel.enabled)
            .accessibilityIdentifier(A11YIdentifiers.componentSwitchItem)
            .isEdgeToEdge(configurationModel.isEdgeToEdgeComponent)
            .showSkeleton(isVisible: configurationModel.showSkeleton)
    }

    private var errorContent: OUDSTextualContent? {
        switch configurationModel.textMode {
        case .rich:
            .rich(configurationModel.richErrorText)
        case .raw:
            .raw(configurationModel.errorText)
        }
    }

    private var image: OUDSImage? {
        guard configurationModel.icon else { return nil }
        let asset: Image = configurationModel.rawImage ? Image.placeholderImage() : Image.defaultImage(prefixedBy: theme.name)
        let renderingMode: Image.TemplateRenderingMode = configurationModel.rawImage ? .original : .template
        return OUDSImage(asset: asset, flipped: configurationModel.flipIcon, renderingMode: renderingMode)
    }
}
