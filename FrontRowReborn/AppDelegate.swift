//
//  AppDelegate.swift
//  FrontRowReborn
//
//  Created by Alex Vysokai on 30/09/2025.
//

import Cocoa
import SwiftUI

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem!
    private var window: NSWindow?

    func applicationDidFinishLaunching(_ notification: Notification) {
        // Create a status bar item with variable length and no menu
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        if let button = statusItem.button {
            button.image = NSImage(systemSymbolName: "chair.lounge", accessibilityDescription: "FrontRow")
            button.action = #selector(toggleFullScreen)
            button.target = self
        }

        // Optionally hide dock icon and app switcher if desired
        NSApp.setActivationPolicy(.accessory)
    }

    @objc private func toggleFullScreen() {
        if let window = window, window.isVisible {
            closeFullScreen()
        } else {
            openFullScreen()
        }
    }

    private func openFullScreen() {
        // Create the SwiftUI view that provides the window contents.
        let contentView = FullScreenView(onClose: { [weak self] in
            self?.closeFullScreen()
        })

        // Create the window and set the content view.
        let hostingController = NSHostingController(rootView: contentView)
        let window = NSWindow(contentViewController: hostingController)
        window.styleMask = [.borderless]
        window.level = .mainMenu + 1 // Above menubar to ensure full-screen overlay
        window.collectionBehavior = [.fullScreenAuxiliary, .canJoinAllSpaces]
        window.isOpaque = false
        window.backgroundColor = .clear
        window.ignoresMouseEvents = false

        // Set frame to cover the main screen
        if let screen = NSScreen.main {
            window.setFrame(screen.frame, display: true)
        }

        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)

        self.window = window
    }

    private func closeFullScreen() {
        window?.orderOut(nil)
        window = nil
    }
}
