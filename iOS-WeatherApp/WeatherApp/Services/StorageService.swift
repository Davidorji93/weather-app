import Foundation

protocol StorageServiceProtocol {
    func saveFavoriteCity(_ city: City)
    func getFavoriteCity() -> City?
    func removeFavoriteCity()
    func saveLastSearchedCity(_ cityName: String)
    func getLastSearchedCity() -> String?
}

class StorageService: StorageServiceProtocol {
    private let userDefaults = UserDefaults.standard
    private let favoriteCityKey = "favorite_city"
    private let lastSearchedCityKey = "last_searched_city"
    
    func saveFavoriteCity(_ city: City) {
        if let encoded = try? JSONEncoder().encode(city) {
            userDefaults.set(encoded, forKey: favoriteCityKey)
        }
    }
    
    func getFavoriteCity() -> City? {
        guard let data = userDefaults.data(forKey: favoriteCityKey),
              let city = try? JSONDecoder().decode(City.self, from: data) else {
            return nil
        }
        return city
    }
    
    func removeFavoriteCity() {
        userDefaults.removeObject(forKey: favoriteCityKey)
    }
    
    func saveLastSearchedCity(_ cityName: String) {
        userDefaults.set(cityName, forKey: lastSearchedCityKey)
    }
    
    func getLastSearchedCity() -> String? {
        return userDefaults.string(forKey: lastSearchedCityKey)
    }
}
