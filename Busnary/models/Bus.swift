//
//  Bus.swift
//  Busnary
//
//  Created by XCODE on 20/04/26.
//

import UIKit
import FirebaseFirestore

struct Bus{
    var id: String?
        var placa: String
        var marca: String
        var modelo: String
        var anio: Int
        var createdAt: Timestamp?

        init(id: String? = nil, placa: String, marca: String, modelo: String, anio: Int, createdAt: Timestamp? = nil) {
            self.id = id
            self.placa = placa
            self.marca = marca
            self.modelo = modelo
            self.anio = anio
            self.createdAt = createdAt
        }

        var toDictionary: [String: Any] {
            [
                "placa": placa,
                "marca": marca,
                "modelo": modelo,
                "anio": anio,
                "createdAt": createdAt ?? FieldValue.serverTimestamp()
            ]
        }

        static func from(document: DocumentSnapshot) -> Bus? {
            guard let data = document.data(),
                  let placa = data["placa"] as? String,
                  let marca = data["marca"] as? String,
                  let modelo = data["modelo"] as? String,
                  let anio = data["anio"] as? Int else { return nil }

            return Bus(
                id: document.documentID,
                placa: placa,
                marca: marca,
                modelo: modelo,
                anio: anio,
                createdAt: data["createdAt"] as? Timestamp
            )
        }
}
