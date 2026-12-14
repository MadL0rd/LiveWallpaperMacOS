/*
 * This file is part of LiveWallpaper – LiveWallpaper App for macOS.
 * Copyright (C) 2025 Bios thusvill
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

import SwiftUI
import AppKit
import Combine
import ServiceManagement

@MainActor
final class LaunchAtLogin: ObservableObject {
    static let shared = LaunchAtLogin()
    @Published private(set) var status = SMAppService.mainApp.status
    @Published var errorMessage: String?

    func refresh() {
        status = SMAppService.mainApp.status
    }

    func setEnabled(_ enabled: Bool) {
        refresh()
        guard enabled != (status == .enabled) else { return }
        if enabled && status == .requiresApproval {
            SMAppService.openSystemSettingsLoginItems()
            return
        }
        do {
            if enabled {
                try SMAppService.mainApp.register()
            } else {
                try SMAppService.mainApp.unregister()
            }
        } catch {
            errorMessage = error.localizedDescription
            NSLog("Login item update failed: %@", error.localizedDescription)
        }
        refresh()
    }
}

let sharedEngine = WallpaperEngine.shared()

@main
struct LiveWallpaperApp: App {
    
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
            Settings { EmptyView() }
    }
        
}


@MainActor
final class WallpaperWindowState: ObservableObject {
    @Published var showingSettings = false
}

class AppDelegate: NSObject, NSApplicationDelegate, NSWindowDelegate {
    var statusItem: NSStatusItem!
    var window: NSWindow?
    private let windowState = WallpaperWindowState()
    
    let engine = sharedEngine

    func applicationDidFinishLaunching(_ notification: Notification) {
        
        NSApp.setActivationPolicy(.accessory)

        
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        if let button = statusItem.button {
            button.image = NSImage(systemSymbolName: "play.desktopcomputer", accessibilityDescription: "Live Wallpaper")
        }

        
        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: NSLocalizedString("Show window", comment: ""), action: #selector(showWindow), keyEquivalent: "s"))
        menu.addItem(NSMenuItem(title: NSLocalizedString("Hide window", comment: ""), action: #selector(hideWindow), keyEquivalent: "h"))
        menu.addItem(NSMenuItem(title: NSLocalizedString("Settings", comment: "") + "…",
                                action: #selector(showSettings), keyEquivalent: ","))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: NSLocalizedString("Quit", comment: ""), action: #selector(quit), keyEquivalent: "q"))
        statusItem.menu = menu

        let login = LaunchAtLogin.shared
        if CommandLine.arguments.contains("--enable-launch-at-login") {
            login.setEnabled(true)
        }
        NSLog("Launch at login status = %ld", login.status.rawValue)
    }

    private func makeWindow() -> NSWindow {
        let w = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 800, height: 600),
            styleMask: [.titled, .closable, .resizable],
            backing: .buffered,
            defer: false
        )
        w.toolbarStyle = .unifiedCompact
        w.contentMinSize = NSSize(width: 600, height: 440)
        w.center()
        w.contentView = NSHostingView(rootView: ContentView(windowState: windowState))
        w.title = "LiveWallpaper"
        w.isReleasedWhenClosed = false
        w.delegate = self
        return w
    }

    @objc func showWindow() {
        if window == nil { window = makeWindow() }
        window?.makeKeyAndOrderFront(nil)
        NSApp.activate()
    }

    @objc func showSettings() {
        showWindow()
        windowState.showingSettings = true
    }

    @objc func hideWindow() {
        window?.close()
    }

    func windowWillClose(_ notification: Notification) {
        windowState.showingSettings = false
        window?.contentView = nil
        window = nil
        ThumbnailCache.shared.clearCache()
        ThumbnailCache.shared.tearDownObservers()
    }

    func applicationWillTerminate(_ notification: Notification) {
        engine?.terminateApplication()
    }

    @objc func quit() {
        NSApp.terminate(nil)
    }
}
