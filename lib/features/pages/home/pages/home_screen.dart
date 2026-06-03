import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/features/pages/provider/pages/weather_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController cityController = TextEditingController();

  String cityName = "Lahore";

  @override
  Widget build(BuildContext context) {
    final variableprovider = ref.watch(WeatherProvider(cityName));

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 50,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: cityController,
                decoration: const InputDecoration(
                  hintText: "Enter city name",
                  border: OutlineInputBorder(),
                ),
                onFieldSubmitted: (value) {
                  if (value.trim().isNotEmpty) {
                    setState(() {
                      cityName = value.trim();
                    });
                  }
                },
              ),

              const SizedBox(height: 50),

              variableprovider.when(
                data: (weather) {
                  return Column(
                    children: [
                      Image.network(
                        "https://openweathermap.org/img/wn/${weather.icon}@2x.png",
                        width: 150,
                        height: 150,
                      ),

                      const SizedBox(height: 10),

                      Text(
                        weather.cityName,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "${weather.temperature.toStringAsFixed(1)} °C",
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        weather.description,
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 20,
                        ),
                      ),

                      const SizedBox(height: 50),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Humidity : ",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("${weather.humidity}%"),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Wind : ",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("${weather.windSpeed} km/h"),
                        ],
                      ),
                    ],
                  );
                },

                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),

                error: (error, stackTrace) {
                  return Center(
                    child: Text(
                      error.toString(),
                      textAlign: TextAlign.center,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}