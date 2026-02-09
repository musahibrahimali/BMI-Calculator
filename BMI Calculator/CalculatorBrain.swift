//
//  CalculatorBrain.swift
//  BMI Calculator
//
//  Created by Musah Ibrahim Ali on 2/6/26.
//  Copyright © 2026 Angela Yu. All rights reserved.
//

import UIKit

struct CalculatorBrain {
    // hold the bmi value
    var bmi: BMI? = nil
    
    
    func getBMI() -> BMI {
        let roundedBMI = Float(round(bmi?.value ?? 0.0 * 10) / 10.0);
        let bmiValue = BMI(value: roundedBMI, advice: valueAdvice(for: roundedBMI), color: valueColor(for: roundedBMI))
        return bmiValue
    }
    
    func getBMIValue() -> Float {
        let roundedBMI = Float(round(bmi?.value ?? 0.0 * 10) / 10.0);
        return roundedBMI
    }
    
    func getBMIAdvice() -> String {
        return bmi?.advice ?? "No BMI Value"
    }
    
    func getBMIColor() -> UIColor {
        return bmi?.color ?? #colorLiteral(red: 0.4745098054, green: 0.8392156959, blue: 0.9764705896, alpha: 1)
    }
    
    mutating func calculateBMI(height: Float, weight: Float) {
        // bmi = weight / (height^2) -> pow(height, 2)
        let bmiValue = weight / pow(height, 2)
        bmi = BMI(value: bmiValue, advice: valueAdvice(for: bmiValue), color: valueColor(for: bmiValue))
    }
    
    func valueColor(for bmi: Float) -> UIColor {
        switch bmi {
            case 0..<18.5:
                return #colorLiteral(red: 0.4745098054, green: 0.8392156959, blue: 0.9764705896, alpha: 1)
            case 18.5..<24.9:
                return #colorLiteral(red: 0.721568644, green: 0.8862745166, blue: 0.5921568871, alpha: 1)
            case 25..<29.9:
                return #colorLiteral(red: 0.9764705896, green: 0.850980401, blue: 0.5490196347, alpha: 1)
            default:
                return #colorLiteral(red: 0.9098039269, green: 0.4784313738, blue: 0.6431372762, alpha: 1)
        }
    }
    
    func valueAdvice(for bmi: Float) -> String {
        switch bmi {
            case 0..<18.5:
                return "Underweight, Eat more fruits and vegetables"
            case 18.5..<24.9:
                return "Normal, Keep up the good work!"
            case 25..<29.9:
                return "Overweight, Exercise more! and control your diet"
            default:
                return "Obese, Get help ASAP!"
        }
    }
}
