//
//  ListarBusesViewController.swift
//  Busnary
//
//  Created by XCODE on 20/04/26.
//

import UIKit
import FirebaseFirestore

class ListarBusesViewController: UIViewController {

    @IBOutlet weak var tvBuses: UITableView!
    var listaBuses: [Bus] = []
    var listener: ListenerRegistration?


    override func viewDidLoad() {
        super.viewDidLoad()
        tvBuses.dataSource = self
        tvBuses.delegate = self
        tvBuses.rowHeight = 150
        cargarBuses()
    
    }
    
    deinit {
           listener?.remove()
       }

       func cargarBuses() {
           listener = BusService.shared.listenBuses { [weak self] result in
               DispatchQueue.main.async {
                   switch result {
                   case .success(let buses):
                       self?.listaBuses = buses
                       self?.tvBuses.reloadData()
                   case .failure(let error):
                       self?.mostrarAlerta("Error al listar: \(error.localizedDescription)")
                   }
               }
           }
       }
    
    @IBAction func btnAgregarBuses(_ sender: UIButton) {
        performSegue(withIdentifier: "goToAgregarBus", sender: nil)
    }
    
    
    @IBAction func btnVolver(_ sender: UIButton) {
        dismiss(animated: true)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
            if segue.identifier == "goToEditarBus",
               let destino = segue.destination as? ModificarBusViewController,
               let bus = sender as? Bus {
                destino.busSeleccionado = bus
            }
        }

        func mostrarAlerta(_ mensaje: String) {
            let alert = UIAlertController(title: "Aviso", message: mensaje, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        }
    
}

extension ListarBusesViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaBuses.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let bus = listaBuses[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "BusCell", for: indexPath) as! CeldaBuses

        cell.lblPlaca.text = "Placa: \(bus.placa)"
        cell.lblMarca.text = "Marca: \(bus.marca)"
        cell.lblModelo.text = "Modelo: \(bus.modelo)"
        cell.lblAnio.text = "Año: \(bus.anio)"

        return cell
    }

    // tocar celda => ir a editar
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let bus = listaBuses[indexPath.row]
        performSegue(withIdentifier: "goToEditarBus", sender: bus)
    }
}


