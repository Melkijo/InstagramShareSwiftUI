//
//  GenerateShareImage.swift
//  InstagramShareSwiftUI
//
//  Created by Melki Jonathan Andara on 29/11/25.
//

import SwiftUI

protocol ShareImageGenerating {
    func generateShareImage(name: String) -> UIImage
}


final class ShareImageService:  ShareImageGenerating {

    func generateShareImage(name: String) -> UIImage {
        let shareView = InstagramShare(name: name)
        let renderer = ImageRenderer(content: shareView)

        if let uiImage = renderer.uiImage {
            return uiImage
        }

        let fallback = UIImage(named: "test_share") ?? UIImage()
        return  fallback
    }
}
