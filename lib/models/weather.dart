class Weather {
final String cityName;
final double temperature;
final String condition;
final double windSpeed;
final double humidity;


Weather({
required this.cityName,
required this.temperature,
required this.condition,
required this.windSpeed,
required this.humidity,
});


factory Weather.fromJson(Map<String, dynamic> json) {
return Weather(
cityName: json['name'],
temperature: json['main']['temp'].toDouble(),
condition: json['weather'][0]['description'],
windSpeed: json['wind']['speed'].toDouble(),
humidity: json['main']['humidity'].toDouble(),
);
}
}