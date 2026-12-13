import AppKit
import SwiftUI

/// A short banner over the game: `BannerReady` when SwiftExile finds the game (in place of Exiled
/// Exchange 2's notice, LoadingAnimation.vue), and `BannerWineClipboard` while a stash search waits
/// for Wine's clipboard. Click-through; fades out by itself.
@MainActor
final class BannerController {
    enum Kind {
        case ready
        case wineClipboard

        @ViewBuilder
        var view: some View {
            switch self {
            case .ready: BannerReady()
            case .wineClipboard: BannerWineClipboard()
            }
        }
    }

    private let panel: NSPanel
    private var hideWork: DispatchWorkItem?

    init() {
        panel = NSPanel(contentRect: NSRect(x: 0, y: 0, width: 360, height: 72),
                        styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = true
        panel.ignoresMouseEvents = true
        panel.collectionBehavior = [.fullScreenAuxiliary, .stationary, .ignoresCycle]
        panel.hidesOnDeactivate = false
        panel.isFloatingPanel = true
        panel.animationBehavior = .none
        panel.level = NSWindow.Level(rawValue: NSWindow.Level.screenSaver.rawValue + 1) // after isFloatingPanel
    }

    /// Shows the banner centered over the game, a fifth of the way up.
    /// - Parameter game: the game's area, Cocoa coordinates.
    func show(_ kind: Kind, over game: CGRect, for seconds: TimeInterval) {
        let hosting = NSHostingView(rootView: kind.view)
        hosting.sizingOptions = [.intrinsicContentSize]
        panel.contentView = hosting
        let size = hosting.fittingSize
        panel.setFrame(NSRect(x: (game.midX - size.width / 2).rounded(), y: (game.minY + game.height * 0.2).rounded(),
                              width: size.width, height: size.height), display: true)
        if !panel.isVisible {
            panel.alphaValue = 0
            panel.orderFrontRegardless()
        }
        NSAnimationContext.runAnimationGroup { $0.duration = 0.2; panel.animator().alphaValue = 1 }
        hideWork?.cancel()
        let work = DispatchWorkItem { [weak self] in self?.hide() }
        hideWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + seconds, execute: work)
    }

    func hide() {
        hideWork?.cancel()
        hideWork = nil
        guard panel.isVisible else { return }
        NSAnimationContext.runAnimationGroup({ $0.duration = 0.3; self.panel.animator().alphaValue = 0 },
                                             completionHandler: { [weak self] in
                                                 MainActor.assumeIsolated {
                                                     guard let self, self.hideWork == nil else { return }
                                                     self.panel.orderOut(nil)
                                                 }
                                             })
    }

    /// Renders a banner to a PNG (development checks).
    func snapshot(_ kind: Kind, to url: URL) -> Bool {
        let view = NSHostingView(rootView: kind.view)
        view.setFrameSize(view.fittingSize)
        let window = NSWindow(contentRect: NSRect(origin: CGPoint(x: -4000, y: 0), size: view.fittingSize),
                              styleMask: [.borderless], backing: .buffered, defer: false)
        window.contentView = view
        view.layoutSubtreeIfNeeded()
        guard let rep = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { return false }
        view.cacheDisplay(in: view.bounds, to: rep)
        return (try? rep.representation(using: .png, properties: [:])?.write(to: url)) != nil
    }
}

/// SwiftExile found the game.
struct BannerReady: View {
    var body: some View {
        Banner(title: "SwiftExile", message: "Ready and running in the background") {
            Image(nsImage: NSApp.applicationIconImage).resizable()
        }
    }
}

/// A stash search waits for Wine to hand the copied item to the game (about 2 s).
struct BannerWineClipboard: View {
    var body: some View {
        Banner(title: "Waiting for Wine's clipboard", message: "It takes about 2 seconds") {
            ProgressView().controlSize(.small)
        }
    }
}
