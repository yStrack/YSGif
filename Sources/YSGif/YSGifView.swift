import SwiftUI
import UIKit

public struct YSGifView: UIViewRepresentable {
    
    private let gifName: String
    private let helper: YSGifLoaderProtocol
    
    public init(gifName: String) {
        self.init(gifName: gifName, helper: YSGifLoader())
    }
    
    internal init(
        gifName: String,
        helper: YSGifLoaderProtocol = YSGifLoader()
    ) {
        self.gifName = gifName
        self.helper = helper
    }

    public func makeUIView(context: Context) -> UIView {
        let containerView: UIView = UIView()
        let imageView: UIImageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        imageView.image = helper.loadGIF(named: gifName, in: .main)
        containerView.addSubview(imageView)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: containerView.topAnchor),
            imageView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            imageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor)
        ])
        
        return containerView
    }
    
    public func updateUIView(_ uiView: UIView, context: Context) {}
}
