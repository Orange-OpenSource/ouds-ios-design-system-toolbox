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

struct ChatInputElement: DesignToolboxElement {
    let name: String
    let illustration: AnyView
    let pageDescription: AnyView

    init() {
        name = "app_components_chatInput_tech".localized()
        illustration = AnyView(ChatInputIllustration())
        pageDescription = AnyView(DesignToolboxElementPage(
            name: name,
            description: "app_components_chatInput_description_text",
            version: OUDSVersions.componentChatInputVersion,
            demoScreen: AnyView(ChatInputPage())))
    }
}

private struct ChatInputIllustration: View {

    @State private var text: String = "" // NOTE: Seen as unused by Periphery, but is not

    var body: some View {
        OUDSChatInput("app_components_common_label_label",
                      text: $text,
                      placeholder: "Chat input") {}
            .padding()
    }
}
#endif
