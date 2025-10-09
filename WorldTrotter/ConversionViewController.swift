//
//  ViewController.swift
//  WorldTrotter
//
//  Created by April on 9/4/25.
//

import UIKit

<<<<<<< HEAD
class ConversionViewController: UIViewController {

=======
class ConversionViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet var celsiusLabel: UILabel!
    @IBOutlet var textField: UITextField!
    
    var fahrenheitValue: Measurement<UnitTemperature>? {
        didSet {
            updateCelsiusLabel()
        }
    }
    
    let numberFormatter: NumberFormatter = {
        let nf = NumberFormatter()
        nf.numberStyle = .decimal
        nf.minimumFractionDigits = 0
        nf.maximumFractionDigits = 1
        return nf
    }()
    
    var celsiusValue: Measurement<UnitTemperature>? {
        if let fahrenheitValue = fahrenheitValue {
            return fahrenheitValue.converted(to: .celsius)
        } else {
            return nil
        }
    }
    
>>>>>>> abf468a (Stage2 baseline (includes Chapter 5 & 6 class updates))
    override func viewDidLoad()
    {
        super.viewDidLoad()
        print("ConversionViewController loaded its view.")
        
<<<<<<< HEAD
=======
        updateCelsiusLabel()
        
    }
    
    @IBAction func fahrenheitFieldEditingChanged(_ textField: UITextField) {
        //set text field
        if let text = textField.text, let value = Double(text) {
            fahrenheitValue = Measurement(value: value, unit: .fahrenheit)
        } else {
            fahrenheitValue = nil
        }
    }
    
    @IBAction func dismissKeyboard(_ sender: UITapGestureRecognizer) {
        textField.resignFirstResponder()
    }
    
    func updateCelsiusLabel() {
        if let celsiusValue = celsiusValue {
            celsiusLabel.text =
                        numberFormatter.string(from: NSNumber(value: celsiusValue.value))
        } else {
            celsiusLabel.text = "???"
        }
    }
    
    func textField(_ textField: UITextField,
                   shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {

        let existingTextHasDecimalSeparator = textField.text?.range(of: ".")
          let replacementTextHasDecimalSeparator = string.range(of: ".")

          if existingTextHasDecimalSeparator != nil,
              replacementTextHasDecimalSeparator != nil {
              return false
          } else {
              return true
          }
>>>>>>> abf468a (Stage2 baseline (includes Chapter 5 & 6 class updates))
    }
}

