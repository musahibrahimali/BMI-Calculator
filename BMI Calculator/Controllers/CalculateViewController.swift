
import UIKit

class CalculateViewController: UIViewController {
    
    var calculatorBrain: CalculatorBrain = CalculatorBrain()
    
    @IBOutlet weak var HeightLabel: UILabel!
    @IBOutlet weak var WeightLabel: UILabel!
    
    @IBOutlet weak var heightSlider: UISlider!
    @IBOutlet weak var weightSlider: UISlider!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }

    
    @IBAction func heightSliderChanged(_ sender: UISlider) {
        let roundedHeight = round(sender.value * 100.0) / 100.0;
        HeightLabel.text = "\(roundedHeight)m"
    }
    
    @IBAction func weightSliderChanged(_ sender: UISlider) {
        WeightLabel.text = "\(Int(sender.value))Kg"
    }
    
    
    @IBAction func calculateBtnTapped(_ sender: Any) {
        let height: Float = heightSlider.value
        let weight: Float = weightSlider.value
        
        calculatorBrain.calculateBMI(height: height, weight: weight)
        self.performSegue(withIdentifier: "goToResult", sender: self)
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResult" {
            let destinationVC = segue.destination as! ResultViewController
            destinationVC.bmiValue = calculatorBrain.getBMI()
        }
    }
}

