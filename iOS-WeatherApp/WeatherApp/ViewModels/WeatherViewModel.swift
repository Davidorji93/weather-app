import Foundation
import Combine

class WeatherViewModel: ObservableObject {
    @Published var weatherData: WeatherData?
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var favoriteCity: City?
    
    private let weatherService: WeatherServiceProtocol
    private let storageService: StorageServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    
    init(weatherService: WeatherServiceProtocol, storageService: StorageServiceProtocol) {
        self.weatherService = weatherService
        self.storageService = storageService
        loadFavoriteCity()
    }
    
    func searchCity(_ cityName: String) {
        guard !cityName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            errorMessage = "Please enter a city name"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        weatherService.fetchWeather(for: cityName) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                switch result {
                case .success(let weatherData):
                    self?.weatherData = weatherData
                    self?.storageService.saveLastSearchedCity(cityName)
                    
                    // Update favorite city if it matches
                    if let favoriteCity = self?.favoriteCity,
                       favoriteCity.name.lowercased() == cityName.lowercased() {
                        let updatedCity = City(
                            id: "\(weatherData.name)-\(weatherData.sys.country)",
                            name: weatherData.name,
                            country: weatherData.sys.country,
                            isFavorite: true
                        )
                        self?.storageService.saveFavoriteCity(updatedCity)
                        self?.favoriteCity = updatedCity
                    }
                    
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
    
    func toggleFavoriteCity() {
        guard let weatherData = weatherData else { return }
        
        if let favoriteCity = favoriteCity,
           favoriteCity.name == weatherData.name {
            // Remove from favorites
            storageService.removeFavoriteCity()
            self.favoriteCity = nil
        } else {
            // Add to favorites
            let newFavoriteCity = City(
                id: "\(weatherData.name)-\(weatherData.sys.country)",
                name: weatherData.name,
                country: weatherData.sys.country,
                isFavorite: true
            )
            storageService.saveFavoriteCity(newFavoriteCity)
            self.favoriteCity = newFavoriteCity
        }
    }
    
    private func loadFavoriteCity() {
        favoriteCity = storageService.getFavoriteCity()
    }
    
    func clearError() {
        errorMessage = nil
    }
}
