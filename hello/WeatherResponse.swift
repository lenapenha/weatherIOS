//
//  WeatherResponse.swift
//  hello
//
//  Created by Helena Penha on 6/7/26.
//

struct WeatherResponse: Codable {
    let temperature: String
    let shortForecast: String
    let characterization: String
    let city: String
}
