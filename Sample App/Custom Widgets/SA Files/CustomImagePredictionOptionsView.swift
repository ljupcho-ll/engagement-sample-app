//
//  CustomImagePredictionOptionsView.swift
//  Sample App
//
//  Created by Ljupco Nastevski on 31.10.25.
//  Copyright © 2025 LiveLike. All rights reserved.
//

import UIKit

protocol CustomImagePredictionOptionsViewDelegate: AnyObject {
    func optionsViewdidPressSubmit()
}

class CustomImagePredictionOptionsView: UIView {
    
    weak var delegate: CustomImagePredictionOptionsViewDelegate?
    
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

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textColor = UIColor(red: 2/255, green: 35/255, blue: 92/255, alpha: 1.0)
        label.textAlignment = .left
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    let bodyView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    var choicesCollectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.register(CustomImagePredictionOptionCell.self, forCellWithReuseIdentifier: "myCell")
        collectionView.backgroundColor = .white
        return collectionView
    }()

    let submitButton: UIButton = {
        let button = CustomGradientButton()
        button.setTitle("SUBMIT >", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 12)
        button.layer.cornerRadius = 20.0
        return button
    }()
    
    init() {
        super.init(frame: .zero)
    }

    init(
        title: String,
        optionAmount: Int
    ) {
        super.init(frame: .zero)
        
        self.submitButton.addTarget(self, action: #selector(submitPressed), for: .touchUpInside)
        
        layer.borderWidth = 1.0
        layer.borderColor = UIColor(white: 0, alpha: 0.1).cgColor
        
        backgroundColor = .white
        
        addSubview(stackView)
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: self.topAnchor, constant: 16),
            stackView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -16)
        ])

        stackView.addArrangedSubview(headerView)

        headerView.addSubview(titleLabel)
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: headerView.topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: headerView.trailingAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: headerView.bottomAnchor),
            titleLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: 18)
        ])

        stackView.addArrangedSubview(bodyView)
        bodyView.addSubview(choicesCollectionView)
        NSLayoutConstraint.activate([
            choicesCollectionView.topAnchor.constraint(equalTo: bodyView.topAnchor),
            choicesCollectionView.widthAnchor.constraint(equalTo: bodyView.widthAnchor),
            choicesCollectionView.centerXAnchor.constraint(equalTo: bodyView.centerXAnchor),
            choicesCollectionView.bottomAnchor.constraint(equalTo: bodyView.bottomAnchor)
        ])

        titleLabel.text = title

        if optionAmount > 2 {
            bodyView.heightAnchor.constraint(equalToConstant: 180).isActive = true
        } else {
            bodyView.heightAnchor.constraint(equalToConstant: 90).isActive = true
        }

        stackView.addArrangedSubview(submitButton)
        NSLayoutConstraint.activate([
            submitButton.heightAnchor.constraint(equalToConstant: 40),
        ])

        layoutIfNeeded()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    @objc
    private func submitPressed() {
        delegate?.optionsViewdidPressSubmit()
    }
}

