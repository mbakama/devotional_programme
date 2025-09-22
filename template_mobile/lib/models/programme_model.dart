class Programme {
  final int id;
  final String title;
  final String date;
  final String timeStart;
  final String timeEnd;
  final String time; // Format "10:00 - 11:30"
  final String location;
  final String? description;

  Programme({
    required this.id,
    required this.title,
    required this.date,
    required this.timeStart,
    required this.timeEnd,
    required this.time,
    required this.location,
    this.description,
  });

  factory Programme.fromJson(Map<String, dynamic> json) {
    return Programme(
      id: json['id'] as int,
      title: json['title'] as String,
      date: json['date'] as String,
      timeStart: json['time_start'] as String,
      timeEnd: json['time_end'] as String,
      time: json['time'] as String,
      location: json['location'] as String,
      description: json['description'] as String?,
    );
  }

  String get formattedDate {
    // Convertir de yyyy-MM-dd vers dd/MM/yyyy
    final parts = date.split('-');
    if (parts.length == 3) {
      return '${parts[2]}/${parts[1]}/${parts[0]}';
    }
    return date; // Retourner la date originale si le format est incorrect
  }

  String get dateTime => '$formattedDate de $time';
}

class ProgrammeOfDay {
  final String status;
  final bool today;
  final List<Programme> programmes;

  ProgrammeOfDay({
    required this.status,
    required this.today,
    required this.programmes,
  });

  factory ProgrammeOfDay.fromJson(Map<String, dynamic> json) {
    final List<dynamic> programsJson = json['data'] as List<dynamic>;
    final programmes = programsJson
        .map((programJson) => Programme.fromJson(programJson as Map<String, dynamic>))
        .toList();

    return ProgrammeOfDay(
      status: json['status'] as String,
      today: json['today'] as bool,
      programmes: programmes,
    );
  }

  // Getter pour compatibilité avec l'ancien code
  Programme? get firstProgramme => programmes.isNotEmpty ? programmes.first : null;
}
