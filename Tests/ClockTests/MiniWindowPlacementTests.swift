#if compiler(>=6.0)
import Foundation
import Testing
@testable import Clock

struct MiniWindowPlacementTests {
    @Test func restoresPreferredDisplayAfterItReturns() throws {
        let primary = (id: Optional(UUID()), visibleFrame: CGRect(x: 0, y: 24, width: 1440, height: 852))
        let secondaryID = UUID()
        let secondary = (id: Optional(secondaryID), visibleFrame: CGRect(x: 1440, y: 0, width: 1920, height: 1056))
        let original = CGRect(x: 3168, y: 12, width: 176, height: 54)
        let placement = MiniWindowPlacement(displayID: secondaryID, frame: original, visibleFrame: secondary.visibleFrame)
        let saved = try JSONDecoder().decode(MiniWindowPlacement.self, from: JSONEncoder().encode(placement))

        #expect(saved.frame(on: [primary, secondary]) == original)
        #expect(saved.frame(on: []) == nil)
        #expect(saved.frame(on: [primary]) == CGRect(x: 1248, y: 36, width: 176, height: 54))

        let rearranged = (id: Optional(secondaryID), visibleFrame: CGRect(x: -1920, y: -200, width: 1920, height: 1056))
        #expect(saved.frame(on: [primary, rearranged]) == CGRect(x: -192, y: -188, width: 176, height: 54))
    }

    @Test func keepsFallbackInsideSmallerDisplay() {
        let secondaryID = UUID()
        let secondary = CGRect(x: 1440, y: 0, width: 1920, height: 1056)
        let original = CGRect(x: 1500, y: 900, width: 176, height: 54)
        let placement = MiniWindowPlacement(displayID: secondaryID, frame: original, visibleFrame: secondary)
        let primary = (id: Optional(UUID()), visibleFrame: CGRect(x: 0, y: 24, width: 1280, height: 752))

        #expect(placement.frame(on: [primary]) == CGRect(x: 0, y: 722, width: 176, height: 54))
        #expect(placement.frame(on: [primary, (secondaryID, secondary)]) == original)
    }
}
#endif
