import SwiftUI

struct ColorSwatchModel: Identifiable {
    let id = UUID()
    let color: Color

    var hexString: String {
        let uiColor = UIColor(color)
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0

        uiColor.getRed(&red, green: &green, blue: &blue, alpha: &alpha)

        let r = Int(red * 255.0)
        let g = Int(green * 255.0)
        let b = Int(blue * 255.0)

        return String(format: "#%02X%02X%02X", r, g, b)
    }

    var rgbString: String {
        let uiColor = UIColor(color)
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0

        uiColor.getRed(&red, green: &green, blue: &blue, alpha: &alpha)

        let r = Int(red * 255.0)
        let g = Int(green * 255.0)
        let b = Int(blue * 255.0)

        return "RGB(\(r), \(g), \(b))"
    }
}

enum PaletteType: String, CaseIterable {
    case monochromatic = "Mono"
    case analogous = "Analogous"
    case complementary = "Complementary"
    case triadic = "Triadic"
}
