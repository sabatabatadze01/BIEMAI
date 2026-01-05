//
//  ViewController.swift
//  BIEMAI
//
//  Created by Saba Tabatadze on 05.01.26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var heightTextField: UITextField!
    @IBOutlet weak var weightTextField: UITextField!
    @IBOutlet weak var resultTextField: UITextField!  // ახალი Outlet
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "BMI კალკულატორი"
        view.backgroundColor = .systemBackground
        
        // თავიდან შედეგის TextField
        resultTextField.text = "შეიყვანეთ მონაცემები და დააჭირეთ 'გამოთვლა'-ს"
        resultTextField.textAlignment = .center
        resultTextField.font = UIFont.systemFont(ofSize: 22)
        resultTextField.isUserInteractionEnabled = false // რომ ვეღარ შეცვალოს
        resultTextField.textColor = .label
        resultTextField.backgroundColor = UIColor.systemBackground
        resultTextField.borderStyle = .roundedRect  // მომხმარებელი ვეღარ შეცვლის
    }
    
    @IBAction func calculateButtonTapped(_ sender: UIButton) {
        // შეყვანის მიღება და გადაყვანა Double-ად
        guard let heightText = heightTextField.text,
              let weightText = weightTextField.text,
              let heightCm = Double(heightText),
              let weightKg = Double(weightText),
              heightCm > 0,
              weightKg > 0 else {
            showAlert(message: "გთხოვთ შეიყვანოთ სწორი რიცხვები სიმაღლისა და წონისთვის!")
            return
        }
        
        // BMI გამოთვლა
        let heightMeters = heightCm / 100.0
        let bmi = weightKg / (heightMeters * heightMeters)
        
        // BMI-ის ფორმატირება
        let bmiString = String(format: "%.1f", bmi)
        
        // კატეგორია და ფერი
        let (category, color) = getBMICategory(bmi: bmi)
        
        // შედეგის ჩვენება TextField-ში
        resultTextField.text = "თქვენი BMI: \(bmiString)\n\(category)"
        resultTextField.textColor = color
    }
    
    // BMI კატეგორია და ფერი
    private func getBMICategory(bmi: Double) -> (String, UIColor) {
        switch bmi {
        case ..<18.5:
            return ("დაბალი წონა", .systemBlue)
        case 18.5..<25.0:
            return ("ნორმალური წონა", .systemGreen)
        case 25.0..<30.0:
            return ("ზედმეტი წონა", .systemOrange)  // systemYellow ზოგჯერ ძალიან ღიაა
        default:
            return ("სიმსუქნე", .systemRed)
        }
    }
    
    // Alert შეცდომისთვის
    private func showAlert(message: String) {
        let alert = UIAlertController(title: "შეცდომა", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "კარგი", style: .default))
        present(alert, animated: true)
    }
}
