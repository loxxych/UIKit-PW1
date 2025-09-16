//
//  ViewController.swift
//  aibednovaPW1
//
//  Created by loxxy on 11.09.2025.
//

import UIKit

class ViewController: UIViewController {

    // MARK: outlets
    @IBOutlet var housesViews: [UIView]!
   
    @IBOutlet weak var switchLightsButton: UIButton!
    
    @IBOutlet weak var changeCornersButton: UIButton!
    
    @IBOutlet var windowsViews: [UIView]!
   
    @IBOutlet var starsViews: [UIView]!
    
    // MARK: viewDidLoad
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.switchLightsButton.setTitle("Change lights", for: .normal)
        changeStarsCornerRadius()
    }
    
    // MARK: constants
    private enum constants {
        static let animationDuration: CGFloat = 2
        static let minHexValue: Int = 0xFFD700 // golden yellow
        static let maxHexValue: Int = 0xFFFFE0 // light yellow
    }
    
    // MARK: auxiliary functions
    private func getUniqueYellowColors(count: Int) -> Set<UIColor> {
        var colors: Set<UIColor> = Set<UIColor>()
        
        while colors.count < count {
            let randomHexValue = Int.random(in: constants.minHexValue...constants.maxHexValue)

            let hexString = String(format: "%06X", randomHexValue)
            let color = UIColor(hex: hexString)
            
            colors.insert(color)
        }
        
        return colors
    }
    
    
    // MARK: corner related functions
    private func changeStarsCornerRadius(radius: CGFloat = 5) {
        for star in starsViews {
            star.layer.cornerRadius = radius
        }
    }
    
    private func changeHouseCornersRadius(minRadius: CGFloat = 0, maxRadius: CGFloat = 15) {
        self.changeCornersButton.isEnabled = false
        self.changeCornersButton.setTitle("Changing...", for: .normal)
        
            UIView.animate(
                withDuration: constants.animationDuration,
                animations: {
                    for house in self.housesViews {
                        house.layer.cornerRadius = .random(in: minRadius...maxRadius)
                    }
                },
                completion: { [weak self] _ in
                    self?.changeCornersButton.isEnabled = true
                    self?.changeCornersButton.setTitle("Change building corners", for: .normal)
                }
            )
    }
    
    // MARK: window related functions
    private func generateWindowColors(n: Int) -> Array<UIColor> {
        var colors: Array<UIColor> = Array<UIColor>(repeating: .black, count: n)
        
        var lightsOffCount: Int = Int.random(in: 1...n/2)
        var lightsOnCount: Int = n - lightsOffCount
        
        var yellows: Set<UIColor> = getUniqueYellowColors(count: lightsOnCount)
        
        for i in 0..<n {
            var color: UIColor
            if (Bool.random() && lightsOffCount > 0) { // window will be black (lights off)
                color = .darkGray
                lightsOffCount -= 1
                
            } else if (lightsOnCount > 0){ // window will be a random yellow color
                color = yellows.popFirst()!
                lightsOnCount -= 1
            } else { // lights off
                color = .darkGray
                lightsOffCount -= 1
            }
            colors[i] = color
        }
        return colors
    }

    
    private func changeWindowColors() {
        self.switchLightsButton.isEnabled = false
        self.switchLightsButton.setTitle("Switching...", for: .normal)
        
        var windowColors: Array<UIColor> = generateWindowColors(n: windowsViews.count)

            UIView.animate(
                withDuration: constants.animationDuration,
                animations: {
                    for window in self.windowsViews{
                        window.backgroundColor = windowColors.popLast()
                    }
                },
                completion: { [weak self] _ in
                    self?.switchLightsButton.isEnabled = true
                    self?.switchLightsButton.setTitle("Change lights", for: .normal)
                }
            )
    }
    
    // MARK: button functions
    @IBAction func switchLightsButtonWasPressed(_ sender: Any) {
        changeWindowColors()
    }
    
    @IBAction func changeCornersButtonWasPressed(_ sender: Any) {
        changeHouseCornersRadius()
    }
}

