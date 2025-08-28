import Foundation

struct WeatherData: Codable {
    let weather: [Weather]
    let main: MainWeather
    let wind: Wind
    let name: String
    let sys: System
    let dt: Int
    let timezone: Int
}

struct Weather: Codable {
    let id: Int
    let main: String
    let description: String
    let icon: String
}

struct MainWeather: Codable {
    let temp: Double
    let feelsLike: Double
    let tempMin: Double
    let tempMax: Double
    let pressure: Int
    let humidity: Int
    
    enum CodingKeys: String, CodingKey {
        case temp
        case feelsLike = "feels_like"
        case tempMin = "temp_min"
        case tempMax = "temp_max"
        case pressure
        case humidity
    }
}

struct Wind: Codable {
    let speed: Double
    let deg: Int
}

struct System: Codable {
    let country: String
    let sunrise: Int
    let sunset: Int
}

struct City: Codable {
    let id: String
    let name: String
    let country: String
    var isFavorite: Bool
}
