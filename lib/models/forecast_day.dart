class ForecastDay {
final String date;
final double temp;
final String condition;


ForecastDay({required this.date, required this.temp, required this.condition});


factory ForecastDay.fromJson(Map<String, dynamic> json) {
return ForecastDay(
date: json['dt_txt'],
temp: json['main']['temp'].toDouble(),
condition: json['weather'][0]['description'],
);
}
}