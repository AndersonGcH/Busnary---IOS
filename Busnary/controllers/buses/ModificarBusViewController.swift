
import UIKit
import FirebaseFirestore

class ModificarBusViewController: UIViewController {

    
    @IBOutlet weak var txtPlaca: UITextField!
    @IBOutlet weak var txtMarca: UITextField!
    @IBOutlet weak var txtModelo: UITextField!
    @IBOutlet weak var txtAnio: UITextField!
    
    var busSeleccionado: Bus!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        cargarDatos()
    }
    
    func cargarDatos() {
        txtPlaca.text = busSeleccionado.placa
        txtMarca.text = busSeleccionado.marca
        txtModelo.text = busSeleccionado.modelo
        txtAnio.text = "\(busSeleccionado.anio)"
    }
    
    @IBAction func btnActualizar(_ sender: UIButton) {
        guard let id = busSeleccionado.id else {
            mostrarAlerta("No existe ID del bus.")
            return
        }

        guard let placa = txtPlaca.text?.trimmingCharacters(in: .whitespacesAndNewlines), !placa.isEmpty,
              let marca = txtMarca.text?.trimmingCharacters(in: .whitespacesAndNewlines), !marca.isEmpty,
              let modelo = txtModelo.text?.trimmingCharacters(in: .whitespacesAndNewlines), !modelo.isEmpty,
              let anioStr = txtAnio.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              let anio = Int(anioStr) else {
            mostrarAlerta("Completa todos los campos.")
            return
        }

        let busActualizado = Bus(
            id: id,
            placa: placa,
            marca: marca,
            modelo: modelo,
            anio: anio,
            createdAt: busSeleccionado.createdAt
        )

        BusService.shared.updateBus(busActualizado) { [weak self] error in
                    DispatchQueue.main.async {
                        if let error = error {
                            self?.mostrarAlerta("Error al actualizar: \(error.localizedDescription)")
                        } else {
                            let alert = UIAlertController(title: "Éxito", message: "Bus actualizado correctamente.", preferredStyle: .alert)
                            alert.addAction(UIAlertAction(title: "Aceptar", style: .default, handler: { _ in
                                self?.dismiss(animated: true)
                            }))
                            self?.present(alert, animated: true)
                        }
                    }
                }
    }
    
    
    
    
    @IBAction func btnEliminar(_ sender: UIButton) {
        guard let id = busSeleccionado.id else {
                    mostrarAlerta("No existe ID del bus.")
                    return
                }

                let alert = UIAlertController(title: "Eliminar", message: "¿Deseas eliminar este bus?", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
                alert.addAction(UIAlertAction(title: "Eliminar", style: .destructive, handler: { _ in
                    BusService.shared.deleteBus(id: id) { error in
                          DispatchQueue.main.async {
                              if let error = error {
                                  self.mostrarAlerta("Error al eliminar: \(error.localizedDescription)")
                              } else {
                                  let ok = UIAlertController(title: "Éxito", message: "Bus eliminado correctamente.", preferredStyle: .alert)
                                  ok.addAction(UIAlertAction(title: "Aceptar", style: .default, handler: { _ in
                                      self.dismiss(animated: true)
                                  }))
                                  self.present(ok, animated: true)
                              }
                          }
                      }
                }))
                present(alert, animated: true)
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
