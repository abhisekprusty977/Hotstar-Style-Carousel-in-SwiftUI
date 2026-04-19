//
//  ContentView.swift
//  hotstar
//
//  Created by Abhisek Prusty on 19/04/26.
//

import SwiftUI

struct HotstarCarouselView: View {
    
    @State private var currentIndex: Int = 0
    @GestureState private var dragOffset: CGFloat = 0
    
    let shows: [Show] = [
        Show(title: "Show 1", image: "ImageOne"),
        Show(title: "Show 2", image: "ImageTwo"),
        Show(title: "Show 3", image: "ImageThree"),
        Show(title: "Show 4", image: "ImageFour"),
        Show(title: "Show 5", image: "ImageFive"),
        Show(title: "Show 6", image: "ImageSix"),
        Show(title: "Show 7", image: "ImageSeven"),
        Show(title: "Show 8", image: "ImageEight"),
        Show(title: "Show 9", image: "ImageNine"),
        Show(title: "Show 10", image: "ImageTen")
    ]
    
    var body: some View {
        GeometryReader { geo in
            
            // 👇 ADD HERE (inside GeometryReader)
            let cardWidth = geo.size.width * 0.8
            let spacing: CGFloat = 16
            let totalMovement = cardWidth + spacing
            
            ZStack {
                Color.black.ignoresSafeArea()
                
                // 👇 REPLACE your old HStack with THIS
                HStack(spacing: spacing) {
                    ForEach(shows.indices, id: \.self) { index in
                        CarouselCard(
                            show: shows[index],
                            width: cardWidth,
                            isActive: index == currentIndex,
                            index: index,
                            currentIndex: currentIndex
                        )
                    }
                }
                // 👇 THIS IS THE MOST IMPORTANT LINE (centering)
                .padding(.horizontal, (geo.size.width - cardWidth) / 2)
                
                // 👇 movement logic
                .offset(x: -CGFloat(currentIndex) * totalMovement + dragOffset)
                
                .frame(width: geo.size.width, alignment: .leading)
                
                // 👇 swipe gesture
                .gesture(
                    DragGesture()
                        .updating($dragOffset) { value, state, _ in
                            state = value.translation.width
                        }
                        .onEnded { value in
                            let threshold = totalMovement / 2
                            
                            var newIndex = currentIndex
                            
                            if value.translation.width < -threshold {
                                newIndex += 1
                            } else if value.translation.width > threshold {
                                newIndex -= 1
                            }
                            
                            currentIndex = min(max(newIndex, 0), shows.count - 1)
                        }
                )
                .animation(.easeInOut, value: currentIndex)
            }
        }
    }
}

