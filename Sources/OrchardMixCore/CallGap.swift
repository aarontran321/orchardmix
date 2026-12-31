import Foundation

/// A call goes quiet for a moment when its input or output changes: macOS stops its audio and starts it on
/// the new device. That gap isn't the end of the call, so its row and its route have to outlast it.
public struct CallGap {
    /// AirPods can take a few seconds to change profile before the call is heard again.
    public static let limit: TimeInterval = 5

    /// When the current gap ends. Nil while the call plays, or when there is none.
    private var end: TimeInterval?

    public init() {}

    /// How much longer to keep a call that is quiet now. Zero once it is playing again or really over.
    /// - Parameters:
    ///   - playing: some call is making sound right now.
    ///   - listed: a call was playing, or already being kept, at the last look.
    public mutating func remaining(playing: Bool, listed: Bool, now: TimeInterval) -> TimeInterval {
        guard !playing, listed else {
            end = nil
            return 0
        }
        let end = self.end ?? now + Self.limit
        guard now < end else {
            self.end = nil
            return 0
        }
        self.end = end
        return end - now
    }
}
