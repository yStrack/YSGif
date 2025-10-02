import UIKit

protocol YSGifLoaderProtocol {
    func loadGIF(named name: String, in bundle: Bundle) -> UIImage?
}

struct YSGifLoader: YSGifLoaderProtocol {
    func loadGIF(named name: String, in bundle: Bundle) -> UIImage? {
        guard
            let path: String = bundle.path(forResource: name, ofType: "gif"),
            let data: Data = try? Data(contentsOf: URL(fileURLWithPath: path))
        else {
            return nil
        }
        
        guard let source: CGImageSource = CGImageSourceCreateWithData(data as CFData, nil) else {
            return nil
        }
        
        let frameCount: Int = CGImageSourceGetCount(source)
        var images: [UIImage] = []
        var duration: Double = 0
        
        for i in 0..<frameCount {
            guard let cgImage: CGImage = CGImageSourceCreateImageAtIndex(source, i, nil) else { continue }
            
            let frameDuration: Double = getFrameDuration(from: source, at: i)
            duration += frameDuration
            images.append(UIImage(cgImage: cgImage))
        }
        
        return UIImage.animatedImage(with: images, duration: duration)
    }
    
    private func getFrameDuration(from source: CGImageSource, at index: Int) -> Double {
        guard
            let properties: [CFString: Any] = CGImageSourceCopyPropertiesAtIndex(source, index, nil) as? [CFString: Any],
            let gifProperties: [CFString: Any] = properties[kCGImagePropertyGIFDictionary] as? [CFString: Any]
        else {
            return 0.1
        }
        
        let unclampedDelayTime: Double? = gifProperties[kCGImagePropertyGIFUnclampedDelayTime] as? Double
        let delayTime: Double? = gifProperties[kCGImagePropertyGIFDelayTime] as? Double
        
        return unclampedDelayTime ?? delayTime ?? 0.1
    }
}
