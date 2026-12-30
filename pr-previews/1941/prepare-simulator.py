#!/usr/bin/env python3
from pathlib import Path

app = Path("DesignToolbox/DesignToolbox/DesignToolbox.swift")
code = Path("DesignToolbox/DesignToolbox/Pages/Utils/DesignToolboxCode.swift")


def replace_once(path, old, new):
    text = path.read_text()
    assert text.count(old) == 1, f"Unexpected source in {path}"
    path.write_text(text.replace(old, new))


replace_once(app, """        WindowGroup {
            ContentView()
        }""", """        WindowGroup {
            #if os(iOS)
            if #available(iOS 26, *), let capture = ProcessInfo.processInfo.environment["TOOLBAR_CAPTURE"] {
                ToolbarCaptureView(capture: capture)
            } else {
                ContentView()
            }
            #else
            ContentView()
            #endif
        }""")
with app.open("a") as out:
    out.write("\n#if os(iOS)\n// Temporary screenshot-only launch route. Uses the production configuration\n// model, item style picker and code sample disclosure on an actual simulator.\n@available(iOS 26, *)\nprivate struct ToolbarCaptureView: View {\n    @StateObject private var themeProvider = ThemeProvider()\n    @StateObject private var model: ToolBarConfigurationModel\n    let title: String\n\n    init(capture: String) {\n        let isTop = capture.hasPrefix(\"top-\")\n        title = isTop ? \"Toolbar Top\" : \"Toolbar Bottom\"\n        let model: ToolBarConfigurationModel\n        if isTop {\n            let top = ToolBarTopConfigurationModel()\n            top.principalType = .none\n            top.title = \"Title\"\n            model = top\n        } else {\n            model = ToolBarBottomConfigurationModel()\n        }\n\n        // Focus on the trailing item: the original reported issue.\n        model.leading = .none\n        model.trailing = .icon\n        model.numberOfTrailingItems = 1\n        model.isTrailingEnabled = true\n        model.isTrailingEmphasized = false\n        model.badgeType = .none\n\n        if capture.hasSuffix(\"-prominent\") {\n            model.ios26ButtonStyle = .prominent\n        } else if capture.hasSuffix(\"-tinted\") {\n            model.ios26ButtonStyle = .tinted\n        } else {\n            model.ios26ButtonStyle = .default\n        }\n        model.updateCode()\n\n        _model = StateObject(wrappedValue: model)\n    }\n\n    var body: some View {\n        OUDSThemeableView(theme: themeProvider.currentTheme) {\n            NavigationStack {\n                ScrollView {\n                    VStack(alignment: .leading, spacing: 24) {\n                        ToolBarItemStyle(configurationModel: model)\n                        DesignToolboxCode(code: model.code,\n                                          titleText: \"app_components_common_viewCodeExample_label\")\n                    }\n                    .padding(24)\n                }\n                .navigationTitle(title)\n                .navigationBarTitleDisplayMode(.inline)\n            }\n        }\n        .preferredColorScheme(.light)\n    }\n}\n#endif\n")
replace_once(code,
             "@State private var isCodeVisible = false",
             '@State private var isCodeVisible = ProcessInfo.processInfo.environment["TOOLBAR_CAPTURE"] != nil')
