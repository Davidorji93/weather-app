package com.weatherapp.data.model

import com.google.gson.annotations.SerializedName

data class WeatherData(
    val weather: List<Weather>,
    val main: MainWeather,
    val wind: Wind,
    val name: String,
    val sys: System,
    val dt: Long,
    val timezone: Int
)

data class Weather(
    val id: Int,
    val main: String,
    val description: String,
    val icon: String
)

data class MainWeather(
    val temp: Double,
    @SerializedName("feels_like")
    val feelsLike: Double,
    @SerializedName("temp_min")
    val tempMin: Double,
    @SerializedName("temp_max")
    val tempMax: Double,
    val pressure: Int,
    val humidity: Int
)

data class Wind(
    val speed: Double,
    val deg: Int
)

data class System(
    val country: String,
    val sunrise: Long,
    val sunset: Long
)

data class City(
    val id: String,
    val name: String,
    val country: String,
    var isFavorite: Boolean
)
