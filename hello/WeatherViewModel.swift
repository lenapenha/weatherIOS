//
//  WeatherViewModel.swift
//  hello
//
//  Created by Helena Penha on 6/7/26.
//

import Foundation
import Combine

@MainActor
final class WeatherViewModel: ObservableObject {
    @Published var lat = ""
    @Published var lon = ""
    @Published var weather: WeatherResponse?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let service = WeatherService()

    func getWeather() async {
        guard let lat = Double(lat),
              let lon = Double(lon) else {
              errorMessage = "Latitude and longitude must be filled with valid numbers."
              return
           }
        isLoading = true
        errorMessage = nil

        do {
            weather = try await service.getWeather(lat: lat, lon: lon)
        } catch {
            errorMessage = "Could not fetch weather."
        }

        isLoading = false
    }
}
