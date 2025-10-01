//
//  FrontRowRebornApp.swift
//  FrontRowReborn
//
//  Created by Alex Vysokai on 30/09/2025.
//

import SwiftUI
import AppKit

@main
struct FrontRowRebornApp: App {
    // Use an AppDelegate to manage the status bar item and full-screen window
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        // No default window; the app is driven by the status bar item
        // Provide a minimal Settings scene to satisfy the App protocol without opening a window
        Settings {
            EmptyView()
        }
    }
}
