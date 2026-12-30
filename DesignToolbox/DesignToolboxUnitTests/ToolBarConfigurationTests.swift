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

@testable import Design_System_Toolbox
import Foundation
import Testing

@MainActor
struct ToolBarConfigurationTests {

    @Test func topCodeReflectsSelectedActionStyle() {
        let model = ToolBarTopConfigurationModel()
        model.principalType = .none
        model.leading = .label
        model.trailing = .icon
        model.isLeadingEmphasized = true
        model.isTrailingEnabled = false
        model.badgeType = .number

        let label = ".label(\"Label\", emphasized: true, action: {})"
        let icon = ".icon(asset: Image(\"ic_heart\"), accessibilityLabel: \"dumb_label_key\", badgeType: .number(count: 5))"
        let defaultCode = model.code

        #expect(defaultCode.contains("OUDSToolBarItem(action: \(label))"))
        #expect(defaultCode.contains("OUDSToolBarItem(action: \(icon))"))
        #expect(!defaultCode.contains("style:"))

        model.ios26ButtonStyle = .prominent
        #expect(model.code.contains("OUDSToolBarItem(action: \(label), style: .prominent)"))
        #expect(model.code.contains("OUDSToolBarItem(action: \(icon), style: .prominent)"))
        #expect(model.code.contains("if #available(iOS 26, *)"))
        #expect(model.code.contains("OUDSToolBarItem(action: \(label))"))
        #expect(model.code.contains("OUDSToolBarItem(action: \(icon))"))

        model.ios26ButtonStyle = .tinted
        #expect(model.code.contains("OUDSToolBarItem(action: \(label), style: .tinted)"))
        #expect(model.code.contains("OUDSToolBarItem(action: \(icon), style: .tinted)"))
        #expect(!model.code.contains("style: .prominent"))

        model.ios26ButtonStyle = .default
        #expect(model.code == defaultCode)
    }

    @Test func topCodeOmitsMissingItems() {
        let model = ToolBarTopConfigurationModel()
        model.principalType = .none
        model.leading = .none
        model.trailing = .none
        model.ios26ButtonStyle = .tinted

        #expect(!model.code.contains("leadingItems:"))
        #expect(!model.code.contains("trailingItems:"))
        #expect(!model.code.contains("style:"))
    }

    @Test func bottomCodeReflectsSelectedActionStyle() {
        let model = ToolBarBottomConfigurationModel()
        model.leading = .icon
        model.trailing = .label
        let defaultCode = model.code

        model.ios26ButtonStyle = .prominent
        #expect(model.code.contains("leadingItems: {"))
        #expect(model.code.contains("trailingItems: {"))
        #expect(model.code.contains("OUDSToolBarItem(action: .icon(asset: Image(\"ic_heart\"), accessibilityLabel: \"dumb_label_key\", action: {}), style: .prominent)"))
        #expect(model.code.contains("OUDSToolBarItem(action: .label(\"Label\", action: {}), style: .prominent)"))

        model.ios26ButtonStyle = .tinted
        #expect(model.code.contains("style: .tinted"))
        #expect(!model.code.contains("style: .prominent"))

        model.ios26ButtonStyle = .default
        #expect(model.code == defaultCode)
    }

    @Test func bottomGroupedCodeReflectsSelectedActionStyle() {
        let model = ToolBarBottomConfigurationModel()
        model.leading = .label
        model.groupedItems = true
        model.ios26ButtonStyle = .tinted

        #expect(model.code.contains("groupedItems: {"))
        #expect(model.code.contains("if #available(iOS 26, *)"))
        #expect(model.code.contains("OUDSToolBarItem(action: .label(\"Label\", action: {}), style: .tinted)"))
        #expect(!model.code.contains("trailingItems:"))
        #expect(!model.code.contains("leadingItems:"))
    }
}
