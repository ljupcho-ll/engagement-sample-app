//
//  CustomImagePredictionWidget.swift
//  Sample App
//
//  Created by Mike Moloksher on 1/12/21.
//  Copyright © 2021 LiveLike. All rights reserved.
//

import EngagementSDK
import Lottie
import UIKit

class CustomImagePredictionWidget: Widget, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    private let model: PredictionWidgetModel

    private var selectedChoice: PredictionWidgetModel.Option?

    private var choices = [CustomImagePredictionOptionCell]()

    private var widgetView: CustomImagePredictionOptionsView {
        return view as! CustomImagePredictionOptionsView
    }

    // MARK: - Lifecycle

    override init(model: PredictionWidgetModel) {
        self.model = model
        super.init(model: model)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func loadView() {
        view = CustomImagePredictionOptionsView(title: model.question,
                                             optionAmount: model.options.count)
        widgetView.choicesCollectionView.delegate = self
        widgetView.choicesCollectionView.dataSource = self
        widgetView.delegate = self
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        model.markAsInteractive()
        model.registerImpression()
        
        /**
            Checks for previous votes, renders them and dissables user interaction
         */
        if model.mostRecentVote != nil {
            self.widgetView.submitButton.isEnabled = false
            self.widgetView.isUserInteractionEnabled = false
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + model.interactionTimeInterval) { [weak self] in
            guard let self = self else { return }
            self.delegate?.widgetDidEnterState(widget: self, state: .finished)
        }

    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return model.options.count
    }

    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "myCell", for: indexPath) as? CustomImagePredictionOptionCell {
            cell.configure(option: model.options[indexPath.row])
            if model.mostRecentVote?.optionID == model.options[indexPath.row].id {
                cell.setMode(mode: .selected)
            }
            choices.append(cell)
            return cell
        } else {
            return UICollectionViewCell()
        }
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(
            width: (collectionView.frame.size.width / 2) - (15 / 2),
            height: 90
        )
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        // Reset all selected cells
        choices.forEach { $0.setMode(mode: .unselected) }

        // Mark a cell selected
        guard let pressedCell = collectionView.cellForItem(at: indexPath) as? CustomImagePredictionOptionCell else { return }
        pressedCell.setMode(mode: .selected)
        selectedChoice = model.options.first(where: { $0.id == pressedCell.choiceID })
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 15
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
}

extension CustomImagePredictionWidget: CustomImagePredictionOptionsViewDelegate {
    func optionsViewdidPressSubmit() {
        guard let selectedChoice else { return }
        self.widgetView.submitButton.isEnabled = false
        self.widgetView.isUserInteractionEnabled = false
        model.submitVote(optionID: selectedChoice.id) {_ in }
    }
}
