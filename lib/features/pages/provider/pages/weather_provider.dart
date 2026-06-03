import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/features/pages/api/pages/api_service.dart';
import 'package:weather_app/features/pages/model/pages/weather_model.dart';


final WeatherProvider = FutureProvider.family<WeatherModel,String>((ref,cityName)async{

  final service = ApiService();

  return service.getweather(cityName);

});