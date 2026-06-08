//
//  Untitled.swift
//  hello
//
//  Created by Helena Penha on 6/7/26.
//
import SwiftUI

struct WeatherView: View {
    
    @StateObject private var viewModel = WeatherViewModel()
    
    @State private var characterizationIcon: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Weather Today")
                    .font(.largeTitle.bold())
                Text("Type in your location to get the weather")
                    .font(.subheadline)
            }
            
            VStack {
                Form {
                    TextField("Latitude", text: $viewModel.lat)
                    TextField("Longitude", text: $viewModel.lon)
                }
                .frame(height: 180)
                
                Section {
                    if viewModel.isLoading {
                        ProgressView()
                    }
                    
                    if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                    }
                    
                    if let weather = viewModel.weather {
                        VStack {
                            Text("\(weather.temperature)")
                                .font(.system(size: 60, weight: .black))
                            Text("\(weather.city)")
                                .font(.system(size: 20, weight: .black))
                            Text(weather.shortForecast)
                                .font(.system(size: 20, weight: .black))
                            HStack {
                                Text(weather.characterization)
                                    .font(.system(size: 20, weight: .black))
                                switch weather.characterization {
                                case "Hot":
                                    Image(systemName: "sun.max")
                                        .foregroundColor(.yellow)
                                case "Moderate":
                                    Image(systemName: "cloud.sun.fill")
                                        .foregroundColor(.gray)
                                default:
                                    Image(systemName: "wind.snow")
                                        .foregroundColor(.blue)
                                }
                            }
                            
                        }
                        
                    }
                }
            }
            .padding(24)
            
            Spacer()
            
            Button("Get Weather") {
                Task {
                    await viewModel.getWeather()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .background(Color(.systemBackground))
    }
}

#Preview {
    WeatherView()
}
