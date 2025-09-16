//
//  UIColorExtension.swift
//  aibednovaPW1
//
//  Created by loxxy on 16.09.2025.
//

import UIKit

// MARK: UIColor class extension for converting hex to UIColor
extension UIColor {
    
    // MARK: contsants for hex to UIColor conversion
    private enum hexConstants {
        static let maxColorValue: CGFloat = 255
                
        // bit masks for each color
        static let redMask: Int = 0xFF0000
        static let greenMask: Int = 0x00FF00
        static let blueMask: Int = 0x0000FF
                
        // bit shift for each color
        static let redShift: Int = 16
        static let greenShift: Int = 8
        static let blueShift: Int = 0
    }
    
    convenience init(hex: Int) {
        // extract color parts from input hex value
        let red = CGFloat((hex & hexConstants.redMask) >> hexConstants.redShift) / hexConstants.maxColorValue
        let green = CGFloat((hex & hexConstants.greenMask) >> hexConstants.greenShift) / hexConstants.maxColorValue
        let blue = CGFloat((hex & hexConstants.blueMask) >> hexConstants.blueShift) / hexConstants.maxColorValue
        
        // initialize UIColor with extracted color values
        self.init(red: red, green: green, blue: blue, alpha: 1.0)
    }
}
