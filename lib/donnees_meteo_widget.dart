import 'package:flutter/material.dart';

class DonneesMeteoWidget extends StatelessWidget {
  final Map<String, dynamic> donneesMeteo;

  const DonneesMeteoWidget({super.key, required this.donneesMeteo});

  IconData _getWeatherIcon(String description) {
    description = description.toLowerCase();
    if (description.contains('nuage')) return Icons.cloud;
    if (description.contains('pluie')) return Icons.water_drop;
    if (description.contains('orage')) return Icons.thunderstorm;
    if (description.contains('neige')) return Icons.ac_unit;
    if (description.contains('clair') || description.contains('dégagé')) {
      return Icons.wb_sunny;
    }
    if (description.contains('brume') || description.contains('brouillard')) {
      return Icons.cloud_queue;
    }
    return Icons.wb_cloudy;
  }

  Color _getGradientColor(double temp) {
    if (temp < 0) return Colors.blue.shade900;
    if (temp < 10) return Colors.blue.shade400;
    if (temp < 20) return Colors.orange.shade300;
    if (temp < 30) return Colors.orange.shade600;
    return Colors.red.shade600;
  }

  @override
  Widget build(BuildContext context) {
    final temperature = donneesMeteo['main']['temp'];
    final description = donneesMeteo['weather'][0]['description'];
    final ville = donneesMeteo['name'];
    final pays = donneesMeteo['sys']['country'];
    final humidity = donneesMeteo['main']['humidity'];
    final feelsLike = donneesMeteo['main']['feels_like'];
    final tempMin = donneesMeteo['main']['temp_min'];
    final tempMax = donneesMeteo['main']['temp_max'];
    final windSpeed = donneesMeteo['wind']['speed'];

    final gradientColor = _getGradientColor(temperature.toDouble());

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            gradientColor.withOpacity(0.8),
            gradientColor.withOpacity(0.4),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: gradientColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // En-tête avec ville
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_on, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Text(
                  "$ville, $pays",
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Icône météo et température principale
            Icon(
              _getWeatherIcon(description),
              size: 100,
              color: Colors.white,
            ),
            const SizedBox(height: 16),
            Text(
              "${temperature.round()}°",
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description.toUpperCase(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                letterSpacing: 2,
                fontWeight: FontWeight.w300,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // Grille d'informations supplémentaires
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildInfoCard(
                        icon: Icons.thermostat,
                        label: "Ressenti",
                        value: "${feelsLike.round()}°C",
                      ),
                      _buildInfoCard(
                        icon: Icons.water_drop_outlined,
                        label: "Humidité",
                        value: "$humidity%",
                      ),
                      _buildInfoCard(
                        icon: Icons.air,
                        label: "Vent",
                        value: "${windSpeed.round()} m/s",
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.arrow_downward,
                          color: Colors.white70, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        "${tempMin.round()}°",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 20),
                      const Icon(Icons.arrow_upward,
                          color: Colors.white70, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        "${tempMax.round()}°",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}