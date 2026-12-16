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

// MARK: Chat Input page

struct ChatInputPage: View {

    @StateObject private var configurationModel: ChatInputConfigurationModel

    init() {
        _configurationModel = StateObject(wrappedValue: ChatInputConfigurationModel())
    }

    var body: some View {
        ComponentConfigurationView(configuration: configurationModel) {
            ChatInputDemo(configurationModel: configurationModel)
        } configurationView: {
            ChatInputConfigurationView(configurationModel: configurationModel)
        }
    }
}

// MARK: - Chat Input Demo

struct ChatInputDemo: View {

    @StateObject var configurationModel: ChatInputConfigurationModel

    @Environment(\.theme) private var theme
    @Environment(\.openURL) private var openUrl

    var body: some View {
        OUDSChatInput(label: configurationModel.label,
                      text: $configurationModel.text,
                      placeholder: configurationModel.placeholderText,
                      helperText: configurationModel.computedHelperText,
                      helperLink: configurationModel.helperLink(openUrlAction: openUrl),
                      bottomButtons: configurationModel.bottomButtons(from: theme),
                      bottomSlot: bottomSlot,
                      isOutlined: configurationModel.isOutlined,
                      constrainedMaxWidth: configurationModel.constrainedMaxWidth,
                      numberOfLinesBeforeScroll: configurationModel.numberOfLinesBeforeScroll,
                      status: configurationModel.computedStatus)
        {
            // Send action here
        }
        .showSkeleton(isVisible: configurationModel.showSkeleton)
    }

    private var bottomSlot: AnyView? {
        if configurationModel.hasBottomContent {
            AnyView(OUDSLabel(text: "Content"))
        } else {
            nil
        }
    }
}
#endif
