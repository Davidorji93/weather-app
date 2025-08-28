import UIKit

class WeatherDetailViewController: UIViewController {
    
    @IBOutlet weak var cityNameLabel: UILabel!
    @IBOutlet weak var countryLabel: UILabel!
    @IBOutlet weak var temperatureLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var feelsLikeLabel: UILabel!
    @IBOutlet weak var humidityLabel: UILabel!
    @IBOutlet weak var windSpeedLabel: UILabel!
    @IBOutlet weak var pressureLabel: UILabel!
    @IBOutlet weak var favoriteButton: UIButton!
    
    var weatherData: WeatherData?
    var isFavorite: Bool = false
    var onToggleFavorite: (() -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        updateUI()
    }
    
    private func setupUI() {
        title = "Weather Details"
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .close,
            target: self,
            action: #selector(closeButtonTapped)
        )
        
        favoriteButton.addTarget(self, action: #selector(favoriteButtonTapped), for: .touchUpInside)
    }
    
    private func updateUI() {
        guard let weatherData = weatherData else { return }
        
        cityNameLabel.text = weatherData.name
        countryLabel.text = weatherData.sys.country
        temperatureLabel.text = "\(Int(round(weatherData.main.temp)))°C"
        descriptionLabel.text = weatherData.weather.first?.description.capitalized
        feelsLikeLabel.text = "Feels like \(Int(round(weatherData.main.feelsLike)))°C"
        humidityLabel.text = "Humidity: \(weatherData.main.humidity)%"
        windSpeedLabel.text = "Wind: \(Int(round(weatherData.wind.speed))) m/s"
        pressureLabel.text = "Pressure: \(weatherData.main.pressure) hPa"
        
        updateFavoriteButtonState()
    }
    
    private func updateFavoriteButtonState() {
        let imageName = isFavorite ? "heart.fill" : "heart"
        favoriteButton.setImage(UIImage(systemName: imageName), for: .normal)
        favoriteButton.tintColor = isFavorite ? .systemRed : .systemGray
    }
    
    @objc private func closeButtonTapped() {
        dismiss(animated: true)
    }
    
    @objc private func favoriteButtonTapped() {
        isFavorite.toggle()
        updateFavoriteButtonState()
        onToggleFavorite?()
    }
}
