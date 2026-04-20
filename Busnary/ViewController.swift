//
//  ViewController.swift
//  AeroFly
//
//  Created by XCODE on 9/04/26.
//

import UIKit
import FirebaseAuth

class ViewController: UIViewController {

    
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    
    @IBOutlet weak var registerLabel: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(goToRegister))
            registerLabel.isUserInteractionEnabled = true
            registerLabel.addGestureRecognizer(tap)
    }
    
    @IBAction func btnLogin(_ sender: UIButton) {

            let email = emailTextField.text ?? ""
            let password = passwordTextField.text ?? ""

            AuthService.shared.login(email: email, password: password) { result in

                switch result {
                case .success:

                    DispatchQueue.main.async {
                        self.performSegue(withIdentifier: "goHome", sender: nil)
                    }

                case .failure(let error):
                    DispatchQueue.main.async {
                        self.showAlert(title: "Error de inicio de sesión",
                                       message: self.getAuthErrorMessage(error))
                    }
                }
        }
    }
    
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title,
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    func getAuthErrorMessage(_ error: Error) -> String {

        guard let err = AuthErrorCode(rawValue: (error as NSError).code) else {
            return "Ocurrió un error inesperado."
        }

        switch err {

        case .wrongPassword:
            return "Contraseña incorrecta."

        case .userNotFound:
            return "No existe una cuenta con este correo."

        case .invalidEmail:
            return "El correo no es válido."

        case .networkError:
            return "Error de conexión a internet."

        case .tooManyRequests:
            return "Demasiados intentos. Intenta más tarde."

        default:
            return "Error"
        }
    }
    
    @objc func goToRegister() {
        performSegue(withIdentifier: "goRegister", sender: nil)
    }
}
    
    




