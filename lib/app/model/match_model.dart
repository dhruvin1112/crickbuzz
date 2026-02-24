class MatchModel {
  final String team1;
  final String team2;
  final String status;
  final String date;
  final String venue;
  final String matchDesc;
  final String team1Score;
  final String team2Score;

  MatchModel({
    required this.team1,
    required this.team2,
    required this.status,
    required this.date,
    required this.venue,
    required this.matchDesc,
    required this.team1Score,
    required this.team2Score,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    String rawDate = json["startDate"]?.toString() ?? "0";
    int timestamp = int.tryParse(rawDate) ?? 0;
    String formattedDate = "";

    if (timestamp != 0) {
      DateTime dt = DateTime.fromMillisecondsSinceEpoch(timestamp);
      formattedDate = "${dt.day}-${dt.month}-${dt.year}";
    }

    var score = json["scorecard"];
    String t1S = "No score";
    String t2S = "No score";

    if (score != null) {
      var t1 = score["team1Score"]?["inngs1"];
      var t2 = score["team2Score"]?["inngs1"];
      if (t1 != null) {
        t1S = "${t1["runs"] ?? 0}/${t1["wickets"] ?? 0} (${t1["overs"] ?? 0})";
      }
      if (t2 != null) {
        t2S = "${t2["runs"] ?? 0}/${t2["wickets"] ?? 0} (${t2["overs"] ?? 0})";
      }
    }

    return MatchModel(
      team1: json["team1"]?["teamName"]?.toString() ?? "TBC",
      team2: json["team2"]?["teamName"]?.toString() ?? "TBC",
      status: json["status"]?.toString() ?? "",
      date: formattedDate,
      venue: json["venueInfo"]?["ground"]?.toString() ?? "Unknown Venue",
      matchDesc: json["matchDesc"]?.toString() ?? "Match Info",
      team1Score: t1S,
      team2Score: t2S,
    );
  }
}
