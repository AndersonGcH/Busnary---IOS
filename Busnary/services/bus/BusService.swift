//
//  BusService.swift
//  Busnary
//
//  Created by XCODE on 20/04/26.
//

import UIKit
import FirebaseFirestore

class BusService {
    static let shared = BusService()
        private init() {}

        private let db = Firestore.firestore()
        private let collection = "buses"

        func listenBuses(completion: @escaping (Result<[Bus], Error>) -> Void) -> ListenerRegistration {
            db.collection(collection)
                .order(by: "createdAt", descending: true)
                .addSnapshotListener { snapshot, error in
                    if let error = error {
                        completion(.failure(error))
                        return
                    }

                    let buses = snapshot?.documents.compactMap { Bus.from(document: $0) } ?? []
                    completion(.success(buses))
                }
        }

        func addBus(_ bus: Bus, completion: @escaping (Error?) -> Void) {
            db.collection(collection).addDocument(data: bus.toDictionary, completion: completion)
        }

        func updateBus(_ bus: Bus, completion: @escaping (Error?) -> Void) {
            guard let id = bus.id else {
                completion(NSError(domain: "BusService", code: 400, userInfo: [NSLocalizedDescriptionKey: "Bus sin ID"]))
                return
            }

            db.collection(collection).document(id).updateData([
                "placa": bus.placa,
                "marca": bus.marca,
                "modelo": bus.modelo,
                "anio": bus.anio
            ], completion: completion)
        }

        func deleteBus(id: String, completion: @escaping (Error?) -> Void) {
            db.collection(collection).document(id).delete(completion: completion)
        }
}
