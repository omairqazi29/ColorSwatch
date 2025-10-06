import SwiftUI

class ColorPaletteViewModel: ObservableObject {
    @Published var currentPalette: [ColorSwatchModel] = []
    @Published var paletteType: PaletteType = .monochromatic {
        didSet {
            generateNewPalette()
        }
    }

    init() {
        generateNewPalette()
    }

    func generateNewPalette() {
        let baseHue = Double.random(in: 0...360)

        switch paletteType {
        case .monochromatic:
            currentPalette = generateMonochromaticPalette(baseHue: baseHue)
        case .analogous:
            currentPalette = generateAnalogousPalette(baseHue: baseHue)
        case .complementary:
            currentPalette = generateComplementaryPalette(baseHue: baseHue)
        case .triadic:
            currentPalette = generateTriadicPalette(baseHue: baseHue)
        }
    }

    private func generateMonochromaticPalette(baseHue: Double) -> [ColorSwatchModel] {
        let saturations: [Double] = [0.8, 0.6, 0.5, 0.4, 0.3]
        let brightnesses: [Double] = [0.3, 0.5, 0.65, 0.8, 0.95]

        return (0..<5).map { index in
            let color = Color(hue: baseHue / 360.0,
                            saturation: saturations[index],
                            brightness: brightnesses[index])
            return ColorSwatchModel(color: color)
        }
    }

    private func generateAnalogousPalette(baseHue: Double) -> [ColorSwatchModel] {
        let hueOffsets: [Double] = [-30, -15, 0, 15, 30]

        return hueOffsets.map { offset in
            let hue = (baseHue + offset).truncatingRemainder(dividingBy: 360)
            let color = Color(hue: hue / 360.0,
                            saturation: 0.7,
                            brightness: 0.8)
            return ColorSwatchModel(color: color)
        }
    }

    private func generateComplementaryPalette(baseHue: Double) -> [ColorSwatchModel] {
        let complementaryHue = (baseHue + 180).truncatingRemainder(dividingBy: 360)

        let hues = [
            baseHue,
            baseHue,
            (baseHue + complementaryHue) / 2,
            complementaryHue,
            complementaryHue
        ]

        let saturations: [Double] = [0.8, 0.5, 0.6, 0.8, 0.5]
        let brightnesses: [Double] = [0.7, 0.9, 0.75, 0.7, 0.9]

        return (0..<5).map { index in
            let color = Color(hue: hues[index] / 360.0,
                            saturation: saturations[index],
                            brightness: brightnesses[index])
            return ColorSwatchModel(color: color)
        }
    }

    private func generateTriadicPalette(baseHue: Double) -> [ColorSwatchModel] {
        let hue1 = baseHue
        let hue2 = (baseHue + 120).truncatingRemainder(dividingBy: 360)
        let hue3 = (baseHue + 240).truncatingRemainder(dividingBy: 360)

        let hues = [hue1, hue1, hue2, hue3, hue3]
        let saturations: [Double] = [0.8, 0.5, 0.7, 0.8, 0.5]
        let brightnesses: [Double] = [0.7, 0.9, 0.75, 0.7, 0.9]

        return (0..<5).map { index in
            let color = Color(hue: hues[index] / 360.0,
                            saturation: saturations[index],
                            brightness: brightnesses[index])
            return ColorSwatchModel(color: color)
        }
    }
}
