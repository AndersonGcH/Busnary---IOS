
import UIKit
import FirebaseFirestore

class RegistroViewController: UIViewController {

    
    @IBOutlet weak var nombreTextField: UITextField!
    @IBOutlet weak var dniTextField: UITextField!
    @IBOutlet weak var telefonoTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    @IBAction func btnRegistro(_ sender: UIButton) {
        let nombre = nombreTextField.text ?? ""
                let dni = dniTextField.text ?? ""
                let telefono = telefonoTextField.text ?? ""
                let email = emailTextField.text ?? ""
                let password = passwordTextField.text ?? ""

                if nombre.isEmpty || dni.isEmpty || telefono.isEmpty || email.isEmpty || password.isEmpty {
                    print("Completa todos los campos")
                    return
                }

                AuthService.shared.register(email: email, password: password) { result in

                    switch result {

                    case .success(let uid):

                        let db = Firestore.firestore()

                        let usuarioData: [String: Any] = [
                            "uid": uid,
                            "nombre": nombre,
                            "dni": dni,
                            "telefono": telefono,
                            "email": email,
                            "rol": "user"
                        ]

                        db.collection("usuario").document(uid).setData(usuarioData) { error in

                            if let error = error {
                                print("Error Firestore:", error.localizedDescription)
                                return
                            }

                            print("Usuario registrado correctamente")
                        }

                    case .failure(let error):
                        print("Error Auth:", error.localizedDescription)
                    }
                }
    }
    
    
    @IBAction func btnVolver(_ sender: UIButton) {
        dismiss(animated: true)
    }
    


}
