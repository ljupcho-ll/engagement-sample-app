//
//  CustomPredictionFollowUpView.swift
//  Sample App
//
//  Created by Ljupco Nastevski on 4.11.25.
//  Copyright © 2025 LiveLike. All rights reserved.
//

import UIKit

class CustomPredictionFollowUpView: UIView {
    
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
    
    
    let resultLabelsStackView: UIStackView = {
        let leadingLabel = UILabel()
        leadingLabel.textAlignment = .center
        leadingLabel.font = .systemFont(ofSize: 12)
        leadingLabel.text = "You said:"
       
        let trailinglabel = UILabel()
        trailinglabel.textAlignment = .center
        trailinglabel.font = .systemFont(ofSize: 12)
        trailinglabel.text = "The result was"

        let stackView = UIStackView(arrangedSubviews: [leadingLabel, trailinglabel])
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    let resultPointsLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .boldSystemFont(ofSize: 14)
        return label
    }()


    init() {
        super.init(frame: .zero)
    }

    init(
        title: String,
        optionAmount: Int,
        voteCorrect: Bool
    ) {
        super.init(frame: .zero)
        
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
        
        stackView.addArrangedSubview(resultLabelsStackView)

        stackView.addArrangedSubview(bodyView)
        bodyView.addSubview(choicesCollectionView)
        NSLayoutConstraint.activate([
            choicesCollectionView.topAnchor.constraint(equalTo: bodyView.topAnchor),
            choicesCollectionView.widthAnchor.constraint(equalTo: bodyView.widthAnchor),
            choicesCollectionView.centerXAnchor.constraint(equalTo: bodyView.centerXAnchor),
            choicesCollectionView.bottomAnchor.constraint(equalTo: bodyView.bottomAnchor)
        ])

        titleLabel.text = title

        if voteCorrect == true {
            resultPointsLabel.text = "Correct! +10"
            resultPointsLabel.textColor = UIColor(red: 0, green: 190/255, blue: 54/255, alpha: 1)
        } else {
            resultPointsLabel.text = "Incorrect! +5"
            resultPointsLabel.textColor = UIColor(red: 235/255, green: 0/255, blue: 0/255, alpha: 1)
        }
        stackView.addArrangedSubview(resultPointsLabel)
        
        if optionAmount > 2 {
            bodyView.heightAnchor.constraint(equalToConstant: 180).isActive = true
        } else {
            bodyView.heightAnchor.constraint(equalToConstant: 90).isActive = true
        }

        layoutIfNeeded()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
