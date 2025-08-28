package com.weatherapp.presentation.viewmodel

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.weatherapp.data.model.City
import com.weatherapp.data.model.WeatherData
import com.weatherapp.domain.repository.WeatherRepository
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class WeatherViewModel @Inject constructor(
    private val weatherRepository: WeatherRepository
) : ViewModel() {
    
    private val _uiState = MutableStateFlow(WeatherUiState())
    val uiState: StateFlow<WeatherUiState> = _uiState.asStateFlow()
    
    fun searchCity(cityName: String) {
        if (cityName.isBlank()) {
            _uiState.update { it.copy(error = "Please enter a city name") }
            return
        }
        
        viewModelScope.launch {
            _uiState.update { it.copy(isLoading = true, error = null) }
            
            try {
                val weatherData = weatherRepository.getWeather(cityName)
                _uiState.update { 
                    it.copy(
                        weatherData = weatherData,
                        isLoading = false
                    )
                }
                weatherRepository.saveLastSearchedCity(cityName)
            } catch (e: Exception) {
                _uiState.update { 
                    it.copy(
                        error = e.message ?: "An error occurred",
                        isLoading = false
                    )
                }
            }
        }
    }
    
    fun toggleFavoriteCity() {
        val currentWeather = _uiState.value.weatherData ?: return
        
        viewModelScope.launch {
            try {
                if (_uiState.value.favoriteCity?.name == currentWeather.name) {
                    weatherRepository.removeFavoriteCity()
                    _uiState.update { it.copy(favoriteCity = null) }
                } else {
                    val city = City(
                        id = "${currentWeather.name}-${currentWeather.sys.country}",
                        name = currentWeather.name,
                        country = currentWeather.sys.country,
                        isFavorite = true
                    )
                    weatherRepository.saveFavoriteCity(city)
                    _uiState.update { it.copy(favoriteCity = city) }
                }
            } catch (e: Exception) {
                _uiState.update { it.copy(error = "Failed to update favorite city") }
            }
        }
    }
    
    fun clearError() {
        _uiState.update { it.copy(error = null) }
    }
    
    init {
        loadFavoriteCity()
    }
    
    private fun loadFavoriteCity() {
        viewModelScope.launch {
            try {
                val favoriteCity = weatherRepository.getFavoriteCity()
                _uiState.update { it.copy(favoriteCity = favoriteCity) }
            } catch (e: Exception) {
                // Handle error silently
            }
        }
    }
}

data class WeatherUiState(
    val weatherData: WeatherData? = null,
    val isLoading: Boolean = false,
    val error: String? = null,
    val favoriteCity: City? = null
)
