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

/// A single-column lazy grid that renders a list of `DesignToolboxElement` items as `OUDSActionCard` views.
///
/// Used by both `DesignToolboxElementsPage` (Tokens / Components tabs) and `SearchPage`
/// so the grid layout is defined in one place only.
///
/// - Note: Only available on iOS and macOS — visionOS uses a distinct `LazyVStack` pill layout
///   that remains inside `DesignToolboxElementsPage`. tvOS and watchOS are in another project (the light version).
#if !os(visionOS)
struct ElementsGridView: View {

    // MARK: - Properties

    let elements: [DesignToolboxElement]

    @AccessibilityFocusState private var requestFocus: AccessibilityFocusable?
    @Environment(\.theme) private var theme

    // MARK: - Navigation

    #if os(iOS) || os(tvOS)
    @State private var selectedElement: DesignToolboxElement?

    private var isShowingDetail: Binding<Bool> {
        Binding(get: { selectedElement != nil }, set: { isPresented in
            if !isPresented {
                selectedElement = nil
            }
        })
    }
    #else
    /// On macOS, selection updates the parent `NavigationSplitView` detail pane.
    var onSelect: ((DesignToolboxElement) -> Void)?
    #endif

    // MARK: - Body

    var body: some View {
        #if os(iOS) || os(tvOS)
        if #available(iOS 16, tvOS 16, *) {
            grid.navigationDestination(isPresented: isShowingDetail) {
                selectedElement?.pageDescription
            }
        } else {
            // OUDSNavigationStack uses NavigationView on iOS 15.
            grid.background {
                NavigationLink(isActive: isShowingDetail) {
                    selectedElement?.pageDescription
                } label: {
                    EmptyView()
                }
                .hidden()
                .accessibilityHidden(true)
            }
        }
        #else
        grid
        #endif
    }

    // MARK: - Private

    private var grid: some View {
        LazyVGrid(
            columns: [GridItem(.flexible(), alignment: .topLeading)],
            spacing: theme.spaces.fixedMedium)
        {
            ForEach(elements, id: \.id) { element in
                cardView(for: element)
            }
        }
        .gridMargin(.horizontal)
        .padding(.vertical, theme.spaces.fixedMedium)
        #if os(tvOS)
            // Declare the grid as a focus region so the focus engine can route focus
            // out of it (upward) toward the top controls bar and the tab bar.
            .focusSection()
        #endif
    }

    @ViewBuilder private func cardView(for element: DesignToolboxElement) -> some View {
        let card = OUDSActionCard(style: .elevated(onBackground: .primary)) {
            #if os(iOS) || os(tvOS)
            selectedElement = element
            #else
            onSelect?(element)
            #endif
        } content: { _ in
            VStack(alignment: .leading, spacing: theme.spaces.fixedNone) {
                CardIllustration(illustration: element.illustration, status: element.status)
                OUDSHeading(LocalizedStringKey(element.name), size: .medium)
                    .multilineTextAlignment(.leading)
                    .padding(theme.spaces.fixedMedium)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(theme.colors.contentDefault)
            }
        }
        .accessibilityHint(element.status.accessibilityKey?.localized() ?? "")
        .accessibilityFocused($requestFocus, equals: .some(id: element.id))
        if let firstElementID = elements.first?.id {
            card.requestAccessibleFocus(_requestFocus, for: .some(id: firstElementID))
        } else {
            card
        }
    }
}
#endif
