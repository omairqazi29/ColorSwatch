import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ColorPaletteViewModel()

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Color Palette Display
                VStack(spacing: 0) {
                    ForEach(viewModel.currentPalette) { colorSwatch in
                        ColorSwatchRow(colorSwatch: colorSwatch)
                    }
                }

                Spacer()

                // Controls
                VStack(spacing: 16) {
                    Button(action: {
                        viewModel.generateNewPalette()
                    }) {
                        HStack {
                            Image(systemName: "arrow.clockwise")
                            Text("Generate New Palette")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                    }

                    Picker("Palette Type", selection: $viewModel.paletteType) {
                        ForEach(PaletteType.allCases, id: \.self) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
                .padding()
            }
            .navigationTitle("ColorSwatch")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct ColorSwatchRow: View {
    let colorSwatch: ColorSwatchModel
    @State private var showCopied = false

    var body: some View {
        HStack {
            Rectangle()
                .fill(colorSwatch.color)
                .frame(width: 60, height: 60)
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 4) {
                Text(colorSwatch.hexString)
                    .font(.system(.body, design: .monospaced))
                    .fontWeight(.semibold)

                Text(colorSwatch.rgbString)
                    .font(.system(.caption, design: .monospaced))
                    .foregroundColor(.gray)
            }

            Spacer()

            if showCopied {
                Text("Copied!")
                    .font(.caption)
                    .foregroundColor(.green)
                    .transition(.opacity)
            }

            Button(action: {
                copyToClipboard(colorSwatch.hexString)
            }) {
                Image(systemName: "doc.on.doc")
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .background(Color(UIColor.systemBackground))
    }

    private func copyToClipboard(_ text: String) {
        UIPasteboard.general.string = text
        withAnimation {
            showCopied = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation {
                showCopied = false
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
