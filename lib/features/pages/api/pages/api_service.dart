import 'dart:convert';

import'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/features/pages/model/pages/weather_model.dart';

class ApiService {

  final String baseUrl = "https://api.openweathermap.org/data/2.5/weather";
  final String apiKey = "7e1426238faa5a08a4a3b665d0ff9c3f";


  Future<WeatherModel> getweather(String cityname)async{

    final url = Uri.parse("$baseUrl?q=$cityname&appid=$apiKey&units=metric",);

    final response = await http.get(url);

    if(response.statusCode == 200){

      final data = jsonDecode(response.body);

      return WeatherModel.fromJson(data);
    }
    else{
      throw Exception("Failed to load data");
    }

  }
}