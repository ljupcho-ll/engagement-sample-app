//
//  CustomImagePredictionCustomCell.swift
//  Sample App
//
//  Created by Ljupco Nastevski on 31.10.25.
//  Copyright © 2025 LiveLike. All rights reserved.
//

import EngagementSDK
import UIKit

class CustomImagePredictionOptionCell: UICollectionViewCell {
    private let optionRepresentationHolder: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private weak var optionRepreprentationView: UIView?

    private var progressView: UIView = {
        var view = UIView(frame: .zero)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .gray
        view.isHidden = true
        return view
    }()

    private var progressViewWidth: NSLayoutConstraint = NSLayoutConstraint()
    var choiceID: String = ""

    enum ProgressColors {
        case gray
        case green
        case red

        var color: UIColor {
            switch self {
            case .gray:
                return UIColor(red: 230/255, green: 230/255, blue: 230/255, alpha: 1.0)
            case .green:
                return UIColor(red: 0/255, green: 255/255, blue: 120/255, alpha: 1.0)
            case .red:
                return UIColor(red: 255/255, green: 60/255, blue: 60/255, alpha: 1.0)
            }
        }
    }

    enum CustomImageQuizCellMode {
        case unselected
        case selected
        case correct
        case incorrect
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.layer.cornerRadius = 4.0
        contentView.backgroundColor = UIColor(red: 248/255, green: 244/255, blue: 241/255, alpha: 1)

        contentView.addSubview(optionRepresentationHolder)
        addSubview(progressView)

        contentView.clipsToBounds = true

        NSLayoutConstraint.activate([
            optionRepresentationHolder.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10.0),
            optionRepresentationHolder.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10.0),
            optionRepresentationHolder.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10.0),
            optionRepresentationHolder.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10.0),

            progressView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            progressView.heightAnchor.constraint(equalToConstant: 4.0),
            progressView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
        ])

        progressViewWidth = progressView.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.8)
        progressViewWidth.isActive = true

        setMode(mode: .unselected)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
    }

    /// Configure the way the cell looks
    func configure(option: PredictionWidgetModel.Option) {
        if let imageURL = option.imageURL {
            if optionRepreprentationView == nil {
                let imageView = UIImageView()
                imageView.translatesAutoresizingMaskIntoConstraints = false
                imageView.backgroundColor = .clear
                imageView.contentMode = .scaleAspectFit
                optionRepreprentationView = imageView
                
                optionRepresentationHolder.addSubview(imageView)
                
                NSLayoutConstraint.activate([
                    imageView.leadingAnchor.constraint(equalTo: optionRepresentationHolder.leadingAnchor),
                    imageView.trailingAnchor.constraint(equalTo: optionRepresentationHolder.trailingAnchor),
                    imageView.topAnchor.constraint(equalTo: optionRepresentationHolder.topAnchor),
                    imageView.bottomAnchor.constraint(equalTo: optionRepresentationHolder.bottomAnchor),
                ])
            }
            
            if let imageView = optionRepreprentationView as? UIImageView {
                WidgetViewHelpers.setImage(imageURL, on: imageView)
            }
        }
        
        choiceID = option.id
    }

    func configure(option: PredictionFollowUpWidgetModel.Option?) {
        addOptionRepresentationView(option: option)
    }
    
    private func addOptionRepresentationView(option: PredictionFollowUpWidgetModel.Option?) {
        if let imageURL = option?.imageURL {
            if optionRepreprentationView == nil {
                let imageView = UIImageView()
                imageView.translatesAutoresizingMaskIntoConstraints = false
                imageView.backgroundColor = .clear
                imageView.contentMode = .scaleAspectFit
                optionRepreprentationView = imageView
                
                optionRepresentationHolder.addSubview(imageView)
                
                NSLayoutConstraint.activate([
                    imageView.leadingAnchor.constraint(equalTo: optionRepresentationHolder.leadingAnchor),
                    imageView.trailingAnchor.constraint(equalTo: optionRepresentationHolder.trailingAnchor),
                    imageView.topAnchor.constraint(equalTo: optionRepresentationHolder.topAnchor),
                    imageView.bottomAnchor.constraint(equalTo: optionRepresentationHolder.bottomAnchor),
                ])
            }
            
            if let imageView = optionRepreprentationView as? UIImageView {
                WidgetViewHelpers.setImage(imageURL, on: imageView)
            }
        } else {
            if optionRepreprentationView == nil {
                let optionLabel = UILabel()
                optionLabel.translatesAutoresizingMaskIntoConstraints = false
                optionLabel.font = .boldSystemFont(ofSize: 30)
                optionLabel.textColor = .init(red: 2/255, green: 35/255, blue: 92/255, alpha: 1)
                optionLabel.textAlignment = .center
                optionRepreprentationView = optionLabel
                
                optionRepresentationHolder.addSubview(optionLabel)
                
                NSLayoutConstraint.activate([
                    optionLabel.leadingAnchor.constraint(equalTo: optionRepresentationHolder.leadingAnchor),
                    optionLabel.trailingAnchor.constraint(equalTo: optionRepresentationHolder.trailingAnchor),
                    optionLabel.topAnchor.constraint(equalTo: optionRepresentationHolder.topAnchor),
                    optionLabel.bottomAnchor.constraint(equalTo: optionRepresentationHolder.bottomAnchor),
                ])
            }
            
            if let optionLabel = optionRepreprentationView as? UILabel {
                optionLabel.text = option?.text ?? " - "
            }
        }
    }


    /// Set the mode of the cell to change it's UI
    func setMode(mode: CustomImageQuizCellMode) {
        switch mode {
        case .unselected:
            contentView.layer.borderColor = UIColor.clear.cgColor
            contentView.layer.borderWidth = 0.0
        case .selected:
            contentView.layer.borderColor = UIColor(red: 0, green: 91/255, blue: 1, alpha: 1).cgColor
            contentView.layer.borderWidth = 2.0
        case .correct:
            contentView.layer.borderColor = UIColor(red: 0, green: 190/255, blue: 54/255, alpha: 1).cgColor
            contentView.layer.borderWidth = 2.0
        case .incorrect:
            contentView.layer.borderColor = UIColor(red: 235/255, green: 0/255, blue: 0/255, alpha: 1).cgColor
            contentView.layer.borderWidth = 2.0
        }
    }
}
