package com.weatherapp.presentation.screen

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.weatherapp.data.model.WeatherData

@Composable
fun WeatherDetailScreen(
    weatherData: WeatherData,
    isFavorite: Boolean,
    onToggleFavorite: () -> Unit,
    onBackPressed: () -> Unit
) {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
    ) {
        // Header
        TopAppBar(
            title = { Text("Weather Details") },
            navigationIcon = {
                IconButton(onClick = onBackPressed) {
                    Icon(Icons.Default.ArrowBack, contentDescription = "Back")
                }
            },
            actions = {
                IconButton(onClick = onToggleFavorite) {
                    Icon(
                        imageVector = if (isFavorite) Icons.Filled.Favorite else Icons.Filled.FavoriteBorder,
                        contentDescription = "Toggle favorite",
                        tint = if (isFavorite) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.onSurface
                    )
                }
            }
        )
        
        // Content
        Column(
            modifier = Modifier.padding(16.dp)
        ) {
            // Main Weather Info
            Card(
                modifier = Modifier.fillMaxWidth(),
                elevation = CardDefaults.cardElevation(defaultElevation = 4.dp)
            ) {
                Column(
                    modifier = Modifier.padding(24.dp),
                    horizontalAlignment = Alignment.CenterHorizontally
                ) {
                    Text(
                        text = weatherData.name,
                        style = MaterialTheme.typography.headlineMedium,
                        fontWeight = FontWeight.Bold
                    )
                    
                    Text(
                        text = weatherData.sys.country,
                        style = MaterialTheme.typography.bodyLarge,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                    
                    Spacer(modifier = Modifier.height(16.dp))
                    
                    Text(
                        text = "${weatherData.main.temp.toInt()}°C",
                        style = MaterialTheme.typography.displayLarge,
                        color = MaterialTheme.colorScheme.primary,
                        fontWeight = FontWeight.Bold
                    )
                    
                    Text(
                        text = weatherData.weather.firstOrNull()?.description?.capitalize() ?: "",
                        style = MaterialTheme.typography.bodyLarge,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                    
                    Spacer(modifier = Modifier.height(8.dp))
                    
                    Text(
                        text = "Feels like ${weatherData.main.feelsLike.toInt()}°C",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
            }
            
            Spacer(modifier = Modifier.height(16.dp))
            
            // Weather Details Grid
            LazyVerticalGrid(
                columns = androidx.compose.foundation.layout.ArrangedGridItem.Fixed(2),
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                verticalArrangement = Arrangement.spacedBy(8.dp),
                modifier = Modifier.height(200.dp)
            ) {
                item {
                    WeatherDetailCard(
                        icon = Icons.Default.Thermostat,
                        label = "Temperature",
                        value = "${weatherData.main.tempMin.toInt()}°C - ${weatherData.main.tempMax.toInt()}°C"
                    )
                }
                
                item {
                    WeatherDetailCard(
                        icon = Icons.Default.Opacity,
                        label = "Humidity",
                        value = "${weatherData.main.humidity}%"
                    )
                }
                
                item {
                    WeatherDetailCard(
                        icon = Icons.Default.Air,
                        label = "Wind Speed",
                        value = "${weatherData.wind.speed.toInt()} m/s"
                    )
                }
                
                item {
                    WeatherDetailCard(
                        icon = Icons.Default.Compass,
                        label = "Wind Direction",
                        value = "${weatherData.wind.deg}°"
                    )
                }
                
                item {
                    WeatherDetailCard(
                        icon = Icons.Default.Speed,
                        label = "Pressure",
                        value = "${weatherData.main.pressure} hPa"
                    )
                }
                
                item {
                    WeatherDetailCard(
                        icon = Icons.Default.Schedule,
                        label = "Timezone",
                        value = "UTC${if (weatherData.timezone >= 0) "+" else ""}${weatherData.timezone / 3600}"
                    )
                }
            }
            
            Spacer(modifier = Modifier.height(16.dp))
            
            // Additional Information
            Card(
                modifier = Modifier.fillMaxWidth()
            ) {
                Column(
                    modifier = Modifier.padding(16.dp)
                ) {
                    Text(
                        text = "Additional Information",
                        style = MaterialTheme.typography.titleMedium,
                        fontWeight = FontWeight.Bold
                    )
                    
                    Spacer(modifier = Modifier.height(12.dp))
                    
                    WeatherInfoRow("Weather ID", "${weatherData.weather.firstOrNull()?.id}")
                    WeatherInfoRow("Weather Main", weatherData.weather.firstOrNull()?.main ?: "")
                    WeatherInfoRow("Data Time", java.text.SimpleDateFormat("MMM dd, yyyy HH:mm").format(java.util.Date(weatherData.dt * 1000)))
                }
            }
        }
    }
}

@Composable
fun WeatherDetailCard(
    icon: androidx.compose.ui.graphics.vector.ImageVector,
    label: String,
    value: String
) {
    Card(
        elevation = CardDefaults.cardElevation(defaultElevation = 2.dp)
    ) {
        Column(
            modifier = Modifier.padding(16.dp),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Icon(
                imageVector = icon,
                contentDescription = null,
                modifier = Modifier.size(24.dp),
                tint = MaterialTheme.colorScheme.primary
            )
            
            Spacer(modifier = Modifier.height(8.dp))
            
            Text(
                text = label,
                style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant
            )
            
            Text(
                text = value,
                style = MaterialTheme.typography.bodyMedium,
                fontWeight = FontWeight.Medium
            )
        }
    }
}

@Composable
fun WeatherInfoRow(
    label: String,
    value: String
) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(vertical = 4.dp),
        horizontalArrangement = Arrangement.SpaceBetween
    ) {
        Text(
            text = label,
            style = MaterialTheme.typography.bodyMedium,
            color = MaterialTheme.colorScheme.onSurfaceVariant
        )
        Text(
            text = value,
            style = MaterialTheme.typography.bodyMedium
        )
    }
}
