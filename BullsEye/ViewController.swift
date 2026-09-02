//
//  ViewController.swift
//  BullsEye
//
//  Created by Madison Eibell on 8/24/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var slider: UISlider!
    
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet weak var roundLabel: UILabel!
    @IBOutlet weak var targetLabel: UILabel!
    var currentValue: Int=0
    var targetValue: Int=0
    var score: Int = 0
    var round: Int = 0
    @IBAction func showAlert(_ sender: Any) {
        currentValue = lroundf(slider.value)
        let difference = abs(targetValue - currentValue)
        let points = 100 - difference
        score += points
        round += 1
        scoreLabel.text = "\(score)"
        roundLabel.text = "\(round)"
        let alert = UIAlertController(
            title: "The target value is \(targetValue)",
            message: "You scored \(points) points",
            preferredStyle: .alert
        )
        let action = UIAlertAction(
            title: "OK",
            style: .default,
            handler: { _ in
                self.targetValue = Int.random(in: 1...100)
                self.targetLabel.text = "\(self.targetValue)"
                self.slider.value = 50
                
            }
        )
        alert.addAction(action)
        present(alert, animated: true, completion: nil)
    }
    @IBAction func startOver(_ sender: Any) {
        score = 0
        round = 0
        scoreLabel.text = "\(score)"
        roundLabel.text = "\(round)"
        targetValue = Int.random(in: 1...100)
        targetLabel.text = "\(targetValue)"
        slider.value = 50
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        targetValue = Int.random(in: 1...100)
        targetLabel.text = "\(targetValue)"
        // Do any additional setup after loading the view.
    }


}

