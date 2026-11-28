//
//  PrototypeSettingsView.swift
//  Prism
//
//  Toggles for customizing individual prototype views.
//
//  To add a toggle: define a key in PrototypeSettings, add a Toggle
//  here bound to @AppStorage(key), and read the same @AppStorage
//  wherever the view should react.
//

import Prism
import SwiftUI

/// AppStorage keys for prototype toggles, namespaced by tab/view
enum PrototypeSettings {
    static let showHomeFeed = "proto.home.showFeed"
    static let showActivityBadge = "proto.activity.showBadge"
    static let showProfileContent = "proto.profile.showContent"
}

struct PrototypeSettingsView: View {
    @AppStorage(PrototypeSettings.showHomeFeed) private var showHomeFeed = true
    @AppStorage(PrototypeSettings.showActivityBadge) private var showActivityBadge = true
    @AppStorage(PrototypeSettings.showProfileContent) private var showProfileContent = true

    var body: some View {
        List {
            Section {
                Toggle("Sample feed", isOn: $showHomeFeed)
            } header: {
                Text("Home")
            } footer: {
                Text("Off shows the empty state.")
            }

            Section {
                Toggle("Unread badge on tab icon", isOn: $showActivityBadge)
            } header: {
                Text("Activity")
            }

            Section {
                Toggle("Sample profile", isOn: $showProfileContent)
            } header: {
                Text("Profile")
            } footer: {
                Text("Toggles here customize specific prototype views. Each one is backed by AppStorage, so it persists across launches.")
            }
        }
        .navigationTitle("Prototype Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        PrototypeSettingsView()
    }
}
