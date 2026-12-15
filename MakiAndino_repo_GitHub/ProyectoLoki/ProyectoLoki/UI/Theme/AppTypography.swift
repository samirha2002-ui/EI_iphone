//
//  AppTypography.swift
//  ProyectoLoki
//
//  Created by David Abel Chura Olazabal on 9/09/26.
//

import SwiftUI

public enum UrbanistToken {
    static let extraLight = "Urbanist-ExtraLight"
    static let regular = "Urbanist-Regular"
    static let bold = "Urbanist-Bold"
    static let black = "Urbanist-Black"
}

struct AppTypography {
    static let body: Font = .custom(UrbanistToken.regular, size: 16, relativeTo: .body)
    static let title: Font = .custom(UrbanistToken.bold, size: 24, relativeTo: .title)
    static let title2: Font = .custom(UrbanistToken.bold, size: 20, relativeTo: .title2)
    static let title3: Font = .custom(UrbanistToken.bold, size: 16, relativeTo: .title3)
    static let headline: Font = .custom(UrbanistToken.bold, size: 18, relativeTo: .headline)
    static let largeTitle: Font = .custom(UrbanistToken.black, size: 36, relativeTo: .largeTitle)
    static let largeDisplay: Font = .custom(UrbanistToken.extraLight, size: 72, relativeTo: .largeTitle)
    
}
