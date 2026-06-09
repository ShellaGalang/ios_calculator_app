//
//  ViewController.swift
//  CalculatorApp
//
//  Created by TRAINING 1 on 6/8/26.
//

import UIKit

class ViewController: UIViewController {
    
    
    @IBOutlet weak var displayLabel: UILabel!
    
    @IBOutlet weak var delBtn: UIButton!
    @IBOutlet weak var acBtn: UIButton!
    @IBOutlet weak var percentBtn: UIButton!
    @IBOutlet weak var divideBtn: UIButton!
    @IBOutlet weak var multiplyBtn: UIButton!
    @IBOutlet weak var equalsBtn: UIButton!
    @IBOutlet weak var plusBtn: UIButton!
    @IBOutlet weak var minusBtn: UIButton!
    @IBOutlet weak var pointBtn: UIButton!
    @IBOutlet weak var absBtn: UIButton!
    @IBOutlet weak var zeroBtn: UIButton!
    @IBOutlet weak var oneBtn: UIButton!
    @IBOutlet weak var twoBtn: UIButton!
    @IBOutlet weak var threeBtn: UIButton!
    @IBOutlet weak var fourBtn: UIButton!
    @IBOutlet weak var fiveBtn: UIButton!
    @IBOutlet weak var sixBtn: UIButton!
    @IBOutlet weak var sevenBtn: UIButton!
    @IBOutlet weak var eightBtn: UIButton!
    @IBOutlet weak var nineBtn: UIButton!
    
    // Arrays of buttons
    lazy var allButtons = [
        oneBtn, twoBtn, threeBtn, fourBtn, fiveBtn, sixBtn, sevenBtn, eightBtn, nineBtn, zeroBtn,
        plusBtn, minusBtn,multiplyBtn, divideBtn, equalsBtn, pointBtn, acBtn, delBtn, absBtn, percentBtn
    ]
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        
        // Display label UI
        displayLabel.layer.cornerRadius = 12
        displayLabel.clipsToBounds = true
        displayLabel.layer.borderWidth = 1
        displayLabel.layer.borderColor = UIColor.black.cgColor
        displayLabel.textAlignment = .center
        displayLabel.numberOfLines = 0
        displayLabel.contentMode = .center
        displayLabel.font = UIFont.systemFont(ofSize: 32)
        
        // Calculator buttons UI
        allButtons.forEach {
            buttonStyle($0!)
        }
     
    }
    
    // 1 IBAction for all keys. This will display the key that was tapped in the displayLabele
    @IBAction func numberTapped(_ sender: UIButton) {
        let number = sender.titleLabel?.text ?? ""
        displayLabel.text = number
    }
    
    @IBAction func tableViewNavigation(_ sender: Any) {
        
        let storyBoard = UIStoryboard(name: "Main", bundle: nil)
        
        if let tableViewVC = storyBoard.instantiateViewController(withIdentifier: "TouristSpotViewController") as? TouristSpotViewController {
            
            navigationController?.pushViewController(tableViewVC, animated: true)
        }
        
    }
    
    // This function is used to style the buttons of the calculator
    func buttonStyle(_ button: UIButton) {
        
        let buttonSize = button.frame.width
        var config = button.configuration // Copy button current configuration to temporary var
        
        // config? safety check, just like null check. If config doesn't exist it won't crash
        config?.background.cornerRadius = buttonSize / 2 // make buttons circle
        
        // This a closure, a mini function inside the code
        // "incoming" the buttons current attribute
        // "outgoing" copy of incoming that we will modify
        config?.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming // copy current attribute
            outgoing.font = UIFont.systemFont(ofSize: 28, weight: UIFont.Weight.semibold) // change font size
            return outgoing // apply changes
        }
        config?.titleAlignment = .center
        button.configuration = config // apply the changes back to the actual button
        button.clipsToBounds = true
    }


}

