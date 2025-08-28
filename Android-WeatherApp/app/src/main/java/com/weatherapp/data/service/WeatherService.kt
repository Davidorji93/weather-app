package com.weatherapp.data.service

import com.weatherapp.data.model.WeatherData
import retrofit2.http.GET
import retrofit2.http.Query

interface WeatherService {
    @GET("weather")
    suspend fun getWeather(
        @Query("q") cityName: String,
        @Query("appid") apiKey: String,
        @Query("units") units: String = "metric"
    ): WeatherData
}

class WeatherServiceImpl @Inject constructor(
    private val retrofit: Retrofit
) : WeatherService {
    
    private val weatherApi = retrofit.create(WeatherService::class.java)
    
    override suspend fun getWeather(
        cityName: String,
        apiKey: String,
        units: String
    ): WeatherData {
        return weatherApi.getWeather(cityName, apiKey, units)
    }
}
