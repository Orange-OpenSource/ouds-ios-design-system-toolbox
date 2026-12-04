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

import Combine
import OUDSComponents

/// The model shared between `CardPageConfiguration` view and `ActionCardPage` views.
/// Used to overwide the code snipet generation
final class ActionCardConfigurationModel: CommonCardConfigurationModel {

    override func updateCode() {
        code = """
        OUDSActionCard(\(super.stylePattern)\(loaderPattern)) {
             // Do some staff
         } content: {
             CardContent()
         }
         \(disabledPattern)
         \(skeletonPattern)
        """
    }

    deinit {}

    private var progessValuePattern: String {
        progressVariant == .indeterminate ? "nil" : String(format: "%.2f", progressValue)
    }

    private var loaderPattern: String {
        isLoading ? ", loader: .init(progress: \(progessValuePattern))" : ""
    }

    @MainActor
    var loader: OUDSActionCardLoader? {
        let progress: Double? = progressVariant == .determinate ? progressValue : nil
        return isLoading ? OUDSActionCardLoader(progress: progress) : nil
    }
}
