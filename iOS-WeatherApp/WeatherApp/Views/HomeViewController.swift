import UIKit
import Combine

class HomeViewController: UIViewController {
    
    @IBOutlet weak var searchTextField: UITextField!
    @IBOutlet weak var searchButton: UIButton!
    @IBOutlet weak var weatherCardView: UIView!
    @IBOutlet weak var cityNameLabel: UILabel!
    @IBOutlet weak var temperatureLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var favoriteButton: UIButton!
    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var loadingIndicator: UIActivityIndicatorView!
    @IBOutlet weak var recentSearchesStackView: UIStackView!
    @IBOutlet weak var favoriteCityView: UIView!
    
    private let viewModel = WeatherViewModel(
        weatherService: WeatherService(apiKey: "YOUR_API_KEY_HERE"),
        storageService: StorageService()
    )
    private var cancellables = Set<AnyCancellable>()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
        loadInitialData()
    }
    
    private func setupUI() {
        searchTextField.placeholder = "Enter city name..."
        searchTextField.delegate = self
        
        weatherCardView.isHidden = true
        favoriteCityView.isHidden = true
        errorLabel.isHidden = true
        
        searchButton.addTarget(self, action: #selector(searchButtonTapped), for: .touchUpInside)
        favoriteButton.addTarget(self, action: #selector(favoriteButtonTapped), for: .touchUpInside)
    }
    
    private func bindViewModel() {
        viewModel.$weatherData
            .receive(on: DispatchQueue.main)
            .sink { [weak self] weatherData in
                self?.updateWeatherUI(with: weatherData)
            }
            .store(in: &cancellables)
        
        viewModel.$isLoading
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isLoading in
                self?.loadingIndicator.isHidden = !isLoading
                self?.searchButton.isEnabled = !isLoading
            }
            .store(in: &cancellables)
        
        viewModel.$errorMessage
            .receive(on: DispatchQueue.main)
            .sink { [weak self] errorMessage in
                self?.showError(errorMessage)
            }
            .store(in: &cancellables)
        
        viewModel.$favoriteCity
            .receive(on: DispatchQueue.main)
            .sink { [weak self] favoriteCity in
                self?.updateFavoriteCityUI(with: favoriteCity)
            }
            .store(in: &cancellables)
    }
    
    private func loadInitialData() {
        if let lastCity = viewModel.storageService.getLastSearchedCity() {
            searchTextField.text = lastCity
        }
    }
    
    @objc private func searchButtonTapped() {
        guard let cityName = searchTextField.text else { return }
        viewModel.searchCity(cityName)
    }
    
    @objc private func favoriteButtonTapped() {
        viewModel.toggleFavoriteCity()
    }
    
    private func updateWeatherUI(with weatherData: WeatherData?) {
        guard let weatherData = weatherData else {
            weatherCardView.isHidden = true
            return
        }
        
        weatherCardView.isHidden = false
        cityNameLabel.text = "\(weatherData.name), \(weatherData.sys.country)"
        temperatureLabel.text = "\(Int(round(weatherData.main.temp)))°C"
        descriptionLabel.text = weatherData.weather.first?.description.capitalized
        
        updateFavoriteButtonState()
    }
    
    private func updateFavoriteButtonState() {
        let isFavorite = viewModel.favoriteCity?.name == viewModel.weatherData?.name
        favoriteButton.setImage(
            UIImage(systemName: isFavorite ? "heart.fill" : "heart"),
            for: .normal
        )
        favoriteButton.tintColor = isFavorite ? .systemRed : .systemGray
    }
    
    private func updateFavoriteCityUI(with favoriteCity: City?) {
        favoriteCityView.isHidden = favoriteCity == nil
        
        if let favoriteCity = favoriteCity {
            // Update favorite city UI
        }
    }
    
    private func showError(_ message: String?) {
        errorLabel.isHidden = message == nil
        errorLabel.text = message
    }
}

extension HomeViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        searchButtonTapped()
        textField.resignFirstResponder()
        return true
    }
}
