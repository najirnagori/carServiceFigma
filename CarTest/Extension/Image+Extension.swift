//
//  Image+Extension.swift
//  CarTest
//
//  Created by Mohd Zuber Rehmani on 03/09/25.
//

import SwiftUI

enum Images: String {
    case locations
    case car
    case profileImage
}

extension Image {
    
    init(_ asset: Images) { self.init(asset.rawValue) }
    
    func assetImageStyle(
        size: CGFloat = 50,
        cornerRadius: CGFloat = 12,
        contentMode: ContentMode = .fit
    ) -> some View {
        self
            .resizable()
            .aspectRatio(contentMode: contentMode)
            .frame(width: size, height: size)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
}



