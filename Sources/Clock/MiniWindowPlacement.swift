import AppKit

struct MiniWindowPlacement: Codable {
    let displayID: UUID
    private let rightInset: CGFloat
    private let bottomInset: CGFloat
    private let size: CGSize

    init(displayID: UUID, frame: CGRect, visibleFrame: CGRect) {
        self.displayID = displayID
        rightInset = visibleFrame.maxX - frame.maxX
        bottomInset = frame.minY - visibleFrame.minY
        size = frame.size
    }

    func frame(on screens: [(id: UUID?, visibleFrame: CGRect)]) -> CGRect? {
        guard let area = (screens.first { $0.id == displayID } ?? screens.first)?.visibleFrame else { return nil }
        let width = min(size.width, area.width)
        let height = min(size.height, area.height)
        return CGRect(
            x: max(area.minX, area.maxX - width - max(0, rightInset)),
            y: min(area.maxY - height, area.minY + max(0, bottomInset)),
            width: width,
            height: height
        )
    }
}

extension NSScreen {
    var displayUUID: UUID? {
        guard let number = deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? NSNumber,
              let uuid = CGDisplayCreateUUIDFromDisplayID(number.uint32Value)?.takeRetainedValue() else { return nil }
        return UUID(uuidString: CFUUIDCreateString(nil, uuid) as String)
    }
}
