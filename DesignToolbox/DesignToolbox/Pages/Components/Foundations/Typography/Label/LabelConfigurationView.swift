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

// MARK: - Label Configuration Model

/// The model shared between `LabelPage` and `LabelConfigurationView` views.
final class LabelConfigurationModel: ComponentConfiguration {

    // MARK: Published properties

    @Published var text: String {
        didSet { updateCode() }
    }

    @Published var isEnabled = true {
        didSet { updateCode() }
    }

    @Published var size: OUDSLabel.Size {
        didSet { updateCode() }
    }

    @Published var weight: OUDSLabel.Weight {
        didSet { updateCode() }
    }

    // MARK: Initializer

    override init() {
        text = "Label"
        size = .xLarge
        weight = .default
        super.init()
    }

    deinit {}

    // MARK: Component Configuration

    private var sizePattern: String {
        "size: \(size.technicalDescription)"
    }

    private var weightPattern: String {
        "weight: \(weight.technicalDescription)"
    }

    private var isEnabledPattern: String {
        isEnabled ? "" : ".disabled(true)"
    }

    override func updateCode() {
        code = """
        OUDSLabel(text: "\(text)", \(sizePattern), \(weightPattern))\(isEnabledPattern)
        """
    }
}

// MARK: - Label Configuration View

struct LabelConfigurationView: View {

    // MARK: Stored properties

    @StateObject var configurationModel: LabelConfigurationModel
    @Environment(\.theme) private var theme

    // MARK: Body

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaces.fixedMedium) {
            VStack(alignment: .leading, spacing: theme.spaces.fixedNone) {
                OUDSSwitchItem("app_common_enabled_tech", isOn: $configurationModel.isEnabled)

                OUDSChipPicker(title: "app_components_common_size_tech",
                               selection: $configurationModel.size,
                               chips: OUDSLabel.Size.chips)

                OUDSChipPicker(title: "app_components_common_weight_tech",
                               selection: $configurationModel.weight,
                               chips: OUDSLabel.Weight.chips)
            }

            DesignToolboxEditContentDisclosure {
                DesignToolboxTextField(text: $configurationModel.text, label: "app_components_common_label_tech")
            }
        }
    }
}

// MARK: - Label Size extension

extension OUDSLabel.Size: @retroactive CaseIterable, DesignToolboxEnumRepresentable {
    public static let allCases: [OUDSLabel.Size] = [.xLarge, .large, .medium, .small]
}

// MARK: - Label Weight extension

extension OUDSLabel.Weight: @retroactive CaseIterable, DesignToolboxEnumRepresentable {
    public static let allCases: [OUDSLabel.Weight] = [.default, .moderate, .strong]
}
