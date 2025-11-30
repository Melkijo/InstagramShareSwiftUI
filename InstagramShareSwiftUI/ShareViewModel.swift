//
//  ShareViewModel.swift
//  InstagramShareSwiftUI
//
//  Created by Melki Jonathan Andara on 29/11/25.
//
import SwiftUI
import Combine

@MainActor
final class ShareViewModel: ObservableObject {
    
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
