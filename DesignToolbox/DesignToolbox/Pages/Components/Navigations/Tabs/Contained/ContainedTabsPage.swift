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

#if !os(watchOS)
import SwiftUI

struct ContainedTabsPage: View {

    @StateObject private var configuration: TabsConfigurationModel

    init() {
        _configuration = StateObject(wrappedValue: TabsConfigurationModel(variant: .contained))
    }

    var body: some View {
        ComponentConfigurationView(configuration: configuration) {
            TabsDemo(configuration: configuration)
        } configurationView: {
            TabsConfigurationView(configuration: configuration)
        }
    }
}
#endif
