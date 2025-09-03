//
//  CarousalView.swift
//  CarTest
//
//  Created by Mohd Zuber Rehmani on 03/09/25.
//

import SwiftUI

struct CarouselView: View {
    let images: [String] = ["adImage", "adImage", "adImage", "adImage"]
    @State private var currentIndex: Int = 0
    @State private var offset: CGFloat = 0
    @GestureState private var dragOffset: CGFloat = 0

    let cardSpacing: CGFloat = 16
    let cardWidthScale: CGFloat = 0.85

    var body: some View {
        VStack {
            GeometryReader { geo in
                let cardWidth = geo.size.width * cardWidthScale
                let totalSpacing = cardSpacing * CGFloat(images.count - 1)
                let totalWidth = cardWidth * CGFloat(images.count) + totalSpacing
                let xOffset = (geo.size.width - cardWidth) / 2
                
                HStack(spacing: cardSpacing) {
                    ForEach(images, id: \.self) { img in
                        Image(img)
                            .resizable()
                            .scaledToFit()
                            .frame(width: cardWidth, height: 180)
                            .clipped()
                            .cornerRadius(16)
                            .shadow(radius: 4)
                    }
                }
                .frame(width: totalWidth)
                .offset(x: -CGFloat(currentIndex) * (cardWidth + cardSpacing) + xOffset)
                .offset(x: dragOffset)
                .animation(.easeInOut(duration: 0.3), value: currentIndex)
                .gesture(
                    DragGesture()
                        .updating($dragOffset) { value, state, _ in
                            state = value.translation.width
                        }
                        .onEnded { value in
                            let threshold = geo.size.width / 4
                            if value.translation.width < -threshold, currentIndex < images.count - 1 {
                                currentIndex += 1
                            }
                            if value.translation.width > threshold, currentIndex > 0 {
                                currentIndex -= 1
                            }
                        }
                )
            }
            .frame(height: 180)
            
            HStack(spacing: 8) {
                ForEach(images.indices, id: \.self) { index in
                    Capsule()
                        .fill(index == currentIndex ? Color.white : Color.indicator)
                        .frame(
                            width: index == currentIndex ? 40 : 10,
                            height: 10
                        )
                        .animation(.spring(), value: currentIndex)
                }
            }

        }
    }
}
