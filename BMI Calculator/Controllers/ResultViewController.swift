//
//  ResultViewController.swift
//  BMI Calculator
//
//  Created by Musah Ibrahim Ali on 1/6/26.
//  Copyright © 2026 Angela Yu. All rights reserved.
//

import UIKit

class ResultViewController: UIViewController {
    
    var bmiValue: BMI?

    @IBOutlet weak var bmiLable: UILabel!
    @IBOutlet weak var adviceLabel: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let bmiValue = bmiValue {
//            print(bmiValue)
            self.bmiLable.text = String(format: "%.1f", bmiValue.value)
            self.adviceLabel.text = bmiValue.advice
            // change the background color to bmiValue.color
            view.backgroundColor = bmiValue.color
        }
    }
    
    @IBAction func recalculatePressed(_ sender: UIButton) {
        // dismiss the seque
        self.dismiss(animated: true, completion: nil)
    }

    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
