import AppKit

/// Light or dark look for SwiftExile's windows and panels that follow the system: the Settings
/// window, the notices, and the experience tracker. The price check, item check, overlay bar, and
/// in-overlay settings stay dark (they're drawn for the game's dark screen).
enum AppearanceMode: String, CaseIterable, Identifiable {
    case system, light, dark

    static let defaultsKey = "appearanceMode"

    var id: String { rawValue }

    var label: String {
        switch self {
        case .system: return "Automatic"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }

    static var current: AppearanceMode {
        UserDefaults.standard.string(forKey: defaultsKey).flatMap(AppearanceMode.init) ?? .system
    }

    /// Sets the app-wide appearance; windows and panels without their own appearance follow it right away.
    @MainActor
    func apply() {
        switch self {
        case .system: NSApp.appearance = nil
        case .light: NSApp.appearance = NSAppearance(named: .aqua)
        case .dark: NSApp.appearance = NSAppearance(named: .darkAqua)
        }
    }
}
