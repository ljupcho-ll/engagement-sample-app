import EngagementSDK
import UIKit

class CustomTextPredictionFollowUpWidgetViewController: Widget {
    private let model: PredictionFollowUpWidgetModel

    private var optionsToShow: [PredictionFollowUpWidgetModel.Option?]
    
    override init(model: PredictionFollowUpWidgetModel) {
        self.model = model
        let selectedOption = model.options.first(where: { $0.id == model.mostRecentVote?.optionID})
        let correctOption = model.options.first(where: { $0.isCorrect == true })
        self.optionsToShow = [selectedOption, correctOption]
        super.init(model: model)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func loadView() {
        let voteCorrect = model.options.first(where: { $0.id == model.mostRecentVote?.optionID })?.isCorrect ?? false
        let choiceView = CustomPredictionFollowUpView(title: model.question, optionAmount: optionsToShow.count, voteCorrect: voteCorrect)
        choiceView.choicesCollectionView.delegate = self
        choiceView.choicesCollectionView.dataSource = self
        view = choiceView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        model.registerImpression()
        DispatchQueue.main.asyncAfter(deadline: .now() + model.interactionTimeInterval) { [weak self] in
            guard let self = self else { return }
            self.delegate?.widgetDidEnterState(widget: self, state: .finished)
        }
    }
}

extension CustomTextPredictionFollowUpWidgetViewController: UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return optionsToShow.count
    }

    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "myCell", for: indexPath) as? CustomImagePredictionOptionCell {
            
            let option = optionsToShow[indexPath.row]
            cell.configure(option: option)
            
            if let mostRecentVote = model.mostRecentVote,
               let option,
               indexPath.row == 0,
               mostRecentVote.optionID == option.id{
                cell.setMode(mode: option.isCorrect ? .correct : .incorrect)
            }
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

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 15
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }

}
