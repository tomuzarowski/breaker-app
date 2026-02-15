import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let a, r, g, b: UInt64
        switch hex.count {
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (r, g, b, a) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

enum DS {
    // MARK: - Colors
    enum Colors {
        static let gradientTop = Color(hex: "F2F2F7")
        static let gradientBottom = Color(hex: "ECEEF3")

        static let cardFill = Color(hex: "FFFFFFB8")
        static let cardBorder = Color(hex: "DDE1E7")

        static let greenAccent = Color(hex: "34C759")
        static let greenBorder = Color(hex: "2CAB4C")

        static let grayFill = Color(hex: "F2F2F7")
        static let progressCircleFill = Color(hex: "F8FFFB")

        static let primaryText = Color(hex: "1C1C1E")
        static let secondaryText = Color(hex: "3C3C43")
        static let mutedText = Color(hex: "8A8A8E")
    }

    // MARK: - Radii
    enum Radii {
        static let section: CGFloat = 12
        static let timerCard: CGFloat = 18
        static let preset: CGFloat = 8
        static let playButton: CGFloat = 28
        static let resetButton: CGFloat = 20
    }

    // MARK: - Sizing
    enum Sizing {
        static let progressCircle: CGFloat = 200
        static let progressStroke: CGFloat = 6
        static let playButton: CGFloat = 56
        static let resetButton: CGFloat = 40
        static let presetWidth: CGFloat = 74
        static let presetHeight: CGFloat = 38
        static let dotMin: CGFloat = 10
        static let dotMax: CGFloat = 200
    }

    // MARK: - Typography
    enum Typography {
        static let timerSize: CGFloat = 70
        static let timerLetterSpacing: CGFloat = -1.6
    }

    // MARK: - Shadows
    enum Shadows {
        static let playButtonBlur: CGFloat = 14
    }
}
