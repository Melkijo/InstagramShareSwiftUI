//
//  ContentView.swift
//  InstagramShareSwiftUI
//
//  Created by Melki Jonathan Andara on 29/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var showShareSheet = false
    @StateObject private var viewModel = ShareViewModel()
    
    let urlToShare = URL(string: "https://www.apple.com/id/app-store/")!
    
    var body: some View {
        VStack {
            
            Text("Instagram Share")
                .font(.title.weight(.bold))
            Button {
                showShareSheet = true
            } label: {
                Image(systemName: "square.and.arrow.up")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 35, height: 35)
                    .padding()
                    .background(Color.green.opacity(0.8))
                    .cornerRadius(20)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.white)
            }
        }
        .sheet(isPresented: $showShareSheet) {
            
            let shareImage = viewModel.generateShareImage(name: "John Doe")
            ActivityViewRepresentable(activityItems: [
                shareImage,
                "Hello let's connect : \(urlToShare.absoluteString)"
            ])
            
        }
    }
}

#Preview {
    ContentView()
}
