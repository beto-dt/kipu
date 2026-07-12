import SwiftUI

extension Color {
    init(hex: UInt){
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
    
    static let kipuBg = Color(hex: 0x0E1024)      // background
    static let kipuSurface = Color(hex: 0x181B33) // cards
    static let kipuGold = Color(hex: 0xD9A441)    // accent (quipu gold)
    static let kipuInk = Color(hex: 0xF2F1EC)     // text
    static let kipuInkSoft = Color(hex: 0x8B8FA8) // secondary text
    static let kipuLine = Color(hex: 0x262A47)    // borders
    static let kipuUp = Color(hex: 0x4CC38A)      // income
    static let kipuDown = Color(hex: 0xE5647A)
}

extension Font {
    /// Big money figures — rounded digits read "friendly banking".
    static func kipuAmount(_ size: CGFloat) -> Font {
        .system(size: size, weight: .bold, design: .rounded)
    }

    static let kipuTitle = Font.system(size: 26, weight: .semibold)
    static let kipuBody = Font.system(size: 15)
    static let kipuLabel = Font.system(size: 12, weight: .medium)
}
