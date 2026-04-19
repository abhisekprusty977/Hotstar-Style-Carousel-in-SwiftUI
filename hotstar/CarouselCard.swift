//
//  CarouselCard.swift
//  hotstar
//
//  Created by Abhisek Prusty on 19/04/26.
//

import SwiftUI

struct CarouselCard: View {
    
    let show: Show
    let width: CGFloat
    let isActive: Bool
    let index: Int
    let currentIndex: Int
    
    var body: some View {
        ZStack(alignment: .bottom) {
            
            Image(show.image)
                .resizable()
                .scaledToFill()
                .frame(width: width)
                .clipped()
            
            LinearGradient(
                gradient: Gradient(colors: [.clear, .black.opacity(0.9)]),
                startPoint: .center,
                endPoint: .bottom
            )
            
            VStack(spacing: 8) {
                Text(show.title)
                    .font(.title3)
                    .bold()
                    .foregroundColor(.white)
                
                Text("Watch Now")
                    .padding(.horizontal, 16)
                    .padding(.vertical, 6)
                    .background(Color.blue)
                    .cornerRadius(6)
                    .foregroundColor(.white)
            }
            .padding(.bottom, 25)
        }
        .cornerRadius(14)
        .scaleEffect(isActive ? 1 : 0.9)
        .opacity(isActive ? 1 : 0.6)
        .animation(.easeInOut, value: currentIndex)
        .frame(width: width, height: 420)
    }
}
