//
//  NetworkService.swift
//  BatteryChecker
//
//  Created by MaxK on 08.08.2025.
//

import Foundation

/// Service for sending battery data to a remote server
final class NetworkService {
    
    /// Sends battery data encoded in base64 format
    func sendBatteryData(_ data: BatteryData, completion: @escaping (Bool) -> Void) {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts") else {
            print("Invalid URL")
            completion(false)
            return
        }
        
        let encoder = JSONEncoder()
        
        do {
            let jsonData = try encoder.encode(data)
            let base64String = jsonData.base64EncodedString()
            let body = ["payload": base64String]
            let httpBody = try JSONSerialization.data(withJSONObject: body)
            
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = httpBody
            
            // Send POST request
            URLSession.shared.dataTask(with: request) { _, response, error in
                if let error = error {
                    print("Network error: \(error.localizedDescription)")
                    completion(false)
                    return
                }
                
                guard let httpResponse = response as? HTTPURLResponse else {
                    print("Invalid response")
                    completion(false)
                    return
                }
                
                completion(httpResponse.statusCode == 201)
            }.resume()
        } catch {
            print("Error: \(error)")
            completion(false)
        }
    }
}
