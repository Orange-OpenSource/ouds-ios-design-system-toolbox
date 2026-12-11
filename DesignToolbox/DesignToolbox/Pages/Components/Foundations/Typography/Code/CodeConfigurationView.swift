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

// MARK: - Code Configuration Model

/// The model shared between `CodePage` and `CodeConfigurationView` views.
///
/// `OUDSCode` only defines a single (medium) typography style.
final class CodeConfigurationModel: ComponentConfiguration {

    // MARK: Published properties

    @Published var text: String {
        didSet { updateCode() }
    }

    @Published var isEnabled = true {
        didSet { updateCode() }
    }

    // MARK: Initializer

    override init() {
        text = "Code"
        super.init()
    }

    deinit {}

    // MARK: Component Configuration

    private var isEnabledPattern: String {
        isEnabled ? "" : ".disabled(true)"
    }

    override func updateCode() {
        code = """
        OUDSCode(text: "\(text)")\(isEnabledPattern)
        """
    }
}

// MARK: - Code Configuration View

struct CodeConfigurationView: View {

    // MARK: Stored properties

    @StateObject var configurationModel: CodeConfigurationModel
    @Environment(\.theme) private var theme

    // MARK: Body

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaces.fixedMedium) {
            OUDSSwitchItem("app_common_enabled_tech", isOn: $configurationModel.isEnabled)

            DesignToolboxEditContentDisclosure {
                DesignToolboxTextField(text: $configurationModel.text, label: "app_components_common_label_tech")
            }
        }
    }
}
