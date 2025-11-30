//
//  InstagramShare.swift
//  InstagramShareSwiftUI
//
//  Created by Melki Jonathan Andara on 29/11/25.
//

import SwiftUI

struct InstagramShare: View {
    let name: String
    
    var body: some View {
        ZStack{
            Color.blue
                .ignoresSafeArea()
            
            VStack{
                Text("Hello Instagram")
                    .font(.title2.weight(.semibold))
                    .padding(.bottom,4)
                Text("this is me \(name)")
            }
            .frame(width:300, height: 300)
            .background(Color.white)
            .cornerRadius(60)
         
        }
        .frame(width: 720, height: 1280)
    }
}

#Preview {
    InstagramShare(name: "John")
}
