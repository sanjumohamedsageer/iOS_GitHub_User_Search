//
//  ImageCache.swift
//  iOS_GitHub_User_Search_SanjuKM
//
//  Created by Sanju K Mohamed Sageer on 12/08/25.
//

import UIKit

final class ImageCache {
    static let shared = ImageCache()
    private init() {}
    private let cache = NSCache<NSURL, UIImage>()

    func image(for url: URL) -> UIImage? {
        return cache.object(forKey: url as NSURL)
    }

    func store(_ image: UIImage, for url: URL) {
        cache.setObject(image, forKey: url as NSURL)
    }

    func load(url: URL, completion: @escaping (UIImage?) -> Void) {
        if let cached = image(for: url) { completion(cached); return }
        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data, let img = UIImage(data: data) else {
                DispatchQueue.main.async { completion(nil) }
                return
            }
            self.store(img, for: url)
            DispatchQueue.main.async { completion(img) }
        }.resume()
    }
}

extension UIImageView {
    func setImage(from url: URL?, placeholder: UIImage? = nil) {
        self.image = placeholder
        guard let url = url else { return }
        if let cached = ImageCache.shared.image(for: url) {
            self.image = cached
            return
        }
        ImageCache.shared.load(url: url) { [weak self] image in
            if let img = image { self?.image = img }
        }
    }
}


