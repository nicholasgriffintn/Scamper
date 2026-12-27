import AppKit

@MainActor
final class Artwork {
    private struct Key: Hashable {
        let look: RunnerLook
        let frame: Int
        let template: Bool
    }

    let background = Landscape.draw()
    private var images: [Key: NSImage] = [:]

    func image(_ look: RunnerLook, frame: Int, template: Bool = false) -> NSImage {
        let key = Key(look: look, frame: frame, template: template)
        if let image = images[key] { return image }
        let sprite = look.sprite(frame: frame)
        let image = PixelImage.render(width: sprite.width, height: sprite.height,
                                      pixels: sprite.colours(template: template), template: template)
        images[key] = image
        return image
    }
}
