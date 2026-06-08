//
//  WeatherService.swift
//  hello
//
//  Created by Helena Penha on 6/7/26.
//

import Foundation

final class WeatherService {
    let weatherBaseURL = "http://localhost:8080/forecast/today"
    
    func getWeather(lat: Double, lon: Double) async throws -> WeatherResponse {
        
        let urlString = "\(weatherBaseURL)/\(lat),\(lon)"

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        
        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }
}
