//
//  NetworkManager.swift
//  FocusFlow
//
//  Created by Vincent Hunter on 6/15/26.
//

import Foundation

class NetworkManager {
    static let shared = NetworkManager()
    
    private init() {}
    
    private let baseURL = "http://localhost:3000"
    var authToken: String? = nil
    
    func login(email:String, password: String, completion: @escaping(Result<String, Error>) -> Void) {
        
        guard let url = URL(string: "\(baseURL)/auth/login") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        let body = ["email": email, "password": password]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            
            //Case 1 - The network fails / network error
            if let error = error {
                completion(.failure(error))
            }
            
            //Case 2 - The call succeeds but no data is returned
            guard let data = data else { return }
            
            //Case 3 - The network call is successful and data is returned
            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let token = json["token"] as? String{
                completion(.success(token))
                return
            }
           
        }.resume()
    
    }
    
}
