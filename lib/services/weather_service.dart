import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';
import '../models/forecast_day.dart';


class WeatherService {
final String apiKey = '1701fa2626f0c4e2f056399bd5312d72';


Future<Weather> getCurrentWeather(String city) async {
final url = Uri.parse(
'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric');
final response = await http.get(url);


final data = jsonDecode(response.body);
return Weather.fromJson(data);
}


Future<List<ForecastDay>> getForecast(String city) async {
final url = Uri.parse(
'https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=$apiKey&units=metric');
final response = await http.get(url);


final data = jsonDecode(response.body);
final List list = data['list'];


return list.take(5).map((e) => ForecastDay.fromJson(e)).toList();
}
}