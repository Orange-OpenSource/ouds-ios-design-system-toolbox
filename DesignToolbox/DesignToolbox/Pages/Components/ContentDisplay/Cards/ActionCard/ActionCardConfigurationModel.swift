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

/// Generates the code sample for `ActionCardPage`.
final class ActionCardConfigurationModel: CommonCardConfigurationModel {

    @MainActor
    var loader: OUDSActionCardLoader? {
        let progress: Double? = progressVariant == .determinate ? progressValue : nil
        return isLoading ? OUDSActionCardLoader(progress: progress) : nil
    }

    deinit {}

    override func updateCode() {
        code = cardCode(openingLines: [
            "OUDSActionCard(style: \(stylePattern)\(loaderPattern)) {",
            "    // Handle the card action.",
            "} content: { _ in",
        ])
    }

    private var loaderPattern: String {
        guard isLoading else { return "" }
        let progress = progressVariant == .determinate ? String(progressValue) : "nil"
        return ", loader: .init(progress: \(progress))"
    }
}
