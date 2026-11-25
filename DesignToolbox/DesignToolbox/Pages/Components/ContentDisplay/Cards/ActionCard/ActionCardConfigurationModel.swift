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

/// The model shared between `CardPageConfiguration` view and `ActionCardPage` views.
/// Used to overwide the code snipet generation
final class ActionCardConfigurationModel: CommonCardConfigurationModel {

    override func updateCode() {
        code = """
        OUDSActionCard(\(super.stylePattern)) {
             // Do some staff
         } content: {
             CardContent()
         }
         \(disabledPattern)
         \(skeletonPattern)
        """
    }
}
