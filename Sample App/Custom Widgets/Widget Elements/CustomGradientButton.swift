//
//  CustomGradientButton.swift
//  Sample App
//
//  Created by Ljupco Nastevski on 31.10.25.
//  Copyright © 2025 LiveLike. All rights reserved.
//

import UIKit

class CustomGradientButton: UIButton {
    
    override var isEnabled: Bool {
        didSet {
            super.isEnabled = isEnabled
            alpha = isEnabled ? 1 : 0.6
        }
    }
    
    private let gradientLayer = CAGradientLayer()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupGradient()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupGradient()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
        gradientLayer.cornerRadius = layer.cornerRadius
    }

    // MARK: - Gradient Setup
    private func setupGradient() {
        // Example gradient colors: Blue → Purple
        gradientLayer.colors = [
            UIColor(red: 23/255, green: 29/255, blue: 136/255, alpha: 1).cgColor,
            UIColor(red: 0/255, green: 91/255, blue: 255/255, alpha: 1).cgColor,
        ]
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 0.5)
        layer.insertSublayer(gradientLayer, at: 0)

    }

    // MARK: - Public Method to Customize Gradient
    func setGradient(colors: [UIColor], startPoint: CGPoint = CGPoint(x: 0.0, y: 0.5), endPoint: CGPoint = CGPoint(x: 1.0, y: 0.5)) {
        gradientLayer.colors = colors.map { $0.cgColor }
        gradientLayer.startPoint = startPoint
        gradientLayer.endPoint = endPoint
    }
}
