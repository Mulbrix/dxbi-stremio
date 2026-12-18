// dx.bi — Copyright (C) 2026 dx.bi. GNU General Public License, version 3 or later (see LICENSE).
import Foundation
import Observation

/**
 * What happened as videos were started and closed, newest first, for Profile → Playback Log: the TV
 * script's own notes (the page starting a player, giving up on one, going back past an old one) and
 * the app's (a stream handed over, the player shown or not, closed). For when a video doesn't start.
 */
@MainActor
@Observable
final class PlaybackLog {
    static let shared = PlaybackLog()

    struct Line: Identifiable {
        let id = UUID()
        let at: Date
        let text: String
    }

    private(set) var lines: [Line] = []

    static func add(_ text: String) {
        shared.lines.insert(Line(at: Date(), text: text), at: 0)
        if shared.lines.count > 80 { shared.lines.removeLast(shared.lines.count - 80) }
    }
}
