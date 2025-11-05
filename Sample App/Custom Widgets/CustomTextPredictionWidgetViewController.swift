import EngagementSDK
import UIKit

class CustomTextPredictionWidgetViewController: Widget {
    private let model: PredictionWidgetModel

    private var choiceView: CustomTextPredictionWidgetView {
        return view as! CustomTextPredictionWidgetView
    }

    override init(model: PredictionWidgetModel) {
        self.model = model
        super.init(model: model)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func loadView() {
        let choiceView = CustomTextPredictionWidgetView(options: model.options)
        choiceView.delegate = self
        choiceView.titleLabel.text = model.question
        view = choiceView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        model.markAsInteractive()
        model.registerImpression()
        
        if let mostRecentVote = model.mostRecentVote,
           let selectedOption = model.options.first(where: {$0.id == mostRecentVote.optionID})
        {
            self.choiceView.submitButton.isEnabled = false
            self.choiceView.isUserInteractionEnabled = false

            choiceView.preselectOption(option: selectedOption)
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + model.interactionTimeInterval) { [weak self] in
            guard let self = self else { return }
            self.delegate?.widgetDidEnterState(widget: self, state: .finished)
        }

    }
}

extension CustomTextPredictionWidgetViewController: CustomTextPredictionWidgetViewDelegate {
    func widgetViewSubmitPressed(optionID: String) {
        self.choiceView.submitButton.isEnabled = false
        self.choiceView.isUserInteractionEnabled = false

        model.submitVote(optionID: optionID) { _ in }
    }
}
