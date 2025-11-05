//
//  CustomTextPredictionWidgetView.swift
//  Sample App
//
//  Created by Ljupco Nastevski on 31.10.25.
//  Copyright © 2025 LiveLike. All rights reserved.
//

import UIKit
import EngagementSDK

protocol CustomTextPredictionWidgetViewDelegate: AnyObject {
    func widgetViewSubmitPressed(optionID: String)
}

class CustomTextPredictionWidgetView: UIView {
    
    weak var delegate: CustomTextPredictionWidgetViewDelegate?
    
    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.distribution = .equalSpacing
        stackView.spacing = 16
        return stackView
    }()

    private let headerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textColor = UIColor(red: 2/255, green: 35/255, blue: 92/255, alpha: 1.0)
        label.textAlignment = .left
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let bodyView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let optionTextLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textColor = UIColor(red: 2/255, green: 35/255, blue: 92/255, alpha: 1.0)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    let submitButton: UIButton = {
        let button = CustomGradientButton()
        button.setTitle("SUBMIT >", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 12)
        button.layer.cornerRadius = 20.0
        return button
    }()

    private lazy var circularSlider: MSCircularSlider = {
        let slider = MSCircularSlider()
        slider.translatesAutoresizingMaskIntoConstraints = false
        slider.rotationAngle = 0
        slider.maximumAngle = 360
        slider.lineWidth = 10
        slider.sliderPadding = 0
        slider.unfilledColor = UIColor(red: 238 / 255.0, green: 238 / 255.0, blue: 238 / 255.0, alpha: 1.0)
        slider.filledColor = UIColor(red: 0 / 255.0, green: 232 / 255.0, blue: 218 / 255.0, alpha: 1.0)
        slider.handleType = .largeCircle
        slider.handleColor = UIColor(red: 23 / 255.0, green: 46 / 255.0, blue: 255 / 255.0, alpha: 1.0)
        slider.handleEnlargementPoints = 16
        slider.markerCount = options.count
        slider.snapToMarkers = true
        slider.markerColor = .clear
        slider.snapToLabels = true
        slider.delegate = self
        return slider
    }()
    
    private let options: [PredictionWidgetModel.Option]
    
    private var selectedOption: PredictionWidgetModel.Option?
    
    init(options: [PredictionWidgetModel.Option]) {
        self.options = options
        
        super.init(frame: .zero)

        layer.borderWidth = 1.0
        layer.borderColor = UIColor(white: 0, alpha: 0.1).cgColor
        backgroundColor = .white

        submitButton.addTarget(self, action: #selector(submitPressed), for: .touchUpInside)
        
        addSubview(stackView)
        stackView.addArrangedSubview(headerView)
        stackView.addArrangedSubview(bodyView)

        stackView.topAnchor.constraint(equalTo: topAnchor, constant: 16).isActive = true
        stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16).isActive = true
        stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16).isActive = true
        stackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16).isActive = true

        headerView.addSubview(titleLabel)
        titleLabel.topAnchor.constraint(equalTo: headerView.topAnchor).isActive = true
        titleLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor).isActive = true
        titleLabel.trailingAnchor.constraint(equalTo: headerView.trailingAnchor).isActive = true
        titleLabel.bottomAnchor.constraint(equalTo: headerView.bottomAnchor).isActive = true
        titleLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: 18).isActive = true

        bodyView.addSubview(circularSlider)
        bodyView.addSubview(optionTextLabel)
        
        circularSlider.topAnchor.constraint(equalTo: bodyView.topAnchor).isActive = true
        circularSlider.centerXAnchor.constraint(equalTo: bodyView.centerXAnchor).isActive = true
        circularSlider.centerYAnchor.constraint(equalTo: bodyView.centerYAnchor).isActive = true
        circularSlider.bottomAnchor.constraint(equalTo: bodyView.bottomAnchor).isActive = true
        circularSlider.heightAnchor.constraint(equalToConstant: 160).isActive = true
        circularSlider.widthAnchor.constraint(equalToConstant: 160).isActive = true

        optionTextLabel.topAnchor.constraint(equalTo: bodyView.topAnchor).isActive = true
        optionTextLabel.centerXAnchor.constraint(equalTo: bodyView.centerXAnchor).isActive = true
        optionTextLabel.centerYAnchor.constraint(equalTo: bodyView.centerYAnchor).isActive = true
        optionTextLabel.bottomAnchor.constraint(equalTo: bodyView.bottomAnchor).isActive = true
        optionTextLabel.heightAnchor.constraint(equalToConstant: 160).isActive = true
        optionTextLabel.widthAnchor.constraint(equalToConstant: 160).isActive = true

        stackView.addArrangedSubview(submitButton)
        NSLayoutConstraint.activate([
            submitButton.heightAnchor.constraint(equalToConstant: 40),
        ])

        if let firstOption = options.first {
            preselectOption(option: firstOption)
        }
    }
    
    func preselectOption(option: PredictionWidgetModel.Option) {
        optionTextLabel.text = options.first?.text
        self.selectedOption = options.first
        
        if let indexOfOption = options.firstIndex(where: {$0.id == option.id}) {
            circularSlider.currentValue = (100.0/Double(options.count)) * Double(indexOfOption)
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    @objc
    private func submitPressed() {
        guard let selectedOption else { return }
        delegate?.widgetViewSubmitPressed(optionID: selectedOption.id)
    }
}

extension CustomTextPredictionWidgetView: MSCircularSliderDelegate {
    func circularSlider(_ slider: MSCircularSlider, valueChangedTo value: Double, fromUser: Bool) {
        let step: Double = 100.0/Double(options.count)
        let index = max(0, min(Int(round(value / step)), options.count - 1))
        optionTextLabel.text = options[index].text
    }
    
    func circularSlider(_ slider: MSCircularSlider, endedTrackingWith value: Double) {
        let step: Double = 100.0/Double(options.count)
        let index = max(0, min(Int(round(value / step)), options.count - 1))
        self.selectedOption = options[index]
    }
}
