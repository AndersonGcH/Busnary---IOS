
import UIKit
import FirebaseAuth


class AuthService {
    static let shared = AuthService()

        // MARK: - LOGIN
        func login(email: String,
                   password: String,
                   completion: @escaping (Result<Void, Error>) -> Void) {

            Auth.auth().signIn(withEmail: email, password: password) { result, error in

                if let error = error {
                    completion(.failure(error))
                    return
                }

                completion(.success(()))
            }
        }

        // MARK: - REGISTER
    func register(email: String,
                  password: String,
                  completion: @escaping (Result<String, Error>) -> Void) {

        Auth.auth().createUser(withEmail: email, password: password) { result, error in

            if let error = error {
                completion(.failure(error))
                return
            }

            guard let uid = result?.user.uid else { return }

            completion(.success(uid))
        }
    }

        // MARK: - LOGOUT
        func logout() {
            try? Auth.auth().signOut()
        }
}
