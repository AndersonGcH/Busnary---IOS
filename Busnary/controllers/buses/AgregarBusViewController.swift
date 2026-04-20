
import UIKit
import FirebaseFirestore


class AgregarBusViewController: UIViewController {

    
    @IBOutlet weak var txtPlaca: UITextField!
    @IBOutlet weak var txtMarca: UITextField!
    @IBOutlet weak var txtModelo: UITextField!
    @IBOutlet weak var txtAnio: UITextField!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    

    
    @IBAction func btnAgregar(_ sender: UIButton) {
        guard let placa = txtPlaca.text?.trimmingCharacters(in: .whitespacesAndNewlines), !placa.isEmpty,
                      let marca = txtMarca.text?.trimmingCharacters(in: .whitespacesAndNewlines), !marca.isEmpty,
                      let modelo = txtModelo.text?.trimmingCharacters(in: .whitespacesAndNewlines), !modelo.isEmpty,
                      let anioStr = txtAnio.text?.trimmingCharacters(in: .whitespacesAndNewlines),
                      let anio = Int(anioStr) else {
                    mostrarAlerta("Completa todos los campos.")
                    return
                }

                let bus = Bus(placa: placa, marca: marca, modelo: modelo, anio: anio)

        BusService.shared.addBus(bus) { [weak self] error in
            DispatchQueue.main.async {
                if let error = error {
                    self?.mostrarAlerta("Error al agregar: \(error.localizedDescription)")
                } else {
                    let alert = UIAlertController(title: "Éxito", message: "Bus agregado correctamente.", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "Aceptar", style: .default, handler: { [weak self] _ in
                        self?.dismiss(animated: true, completion: nil)
                    }))
                    self?.present(alert, animated: true)
                }
            }
        }
    }
    
    
    
    @IBAction func btnVolver(_ sender: UIButton) {
        dismiss(animated: true)
    }
    
    func mostrarAlerta(_ mensaje: String) {
        let alert = UIAlertController(title: "Aviso", message: mensaje, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    
}
