import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../model/match_model.dart';

class HomeScreenController extends GetxController {
  var isLoading = true.obs;
  var allData = <Map<String, dynamic>>[].obs;
  var selectedCategory = "All".obs;

  @override
  void onInit() {
    fetchSeries();
    super.onInit();
  }

  void fetchSeries() async {
    try {
      isLoading(true);
      var response = await http.get(
        Uri.parse("https://cricbuzz-cricket.p.rapidapi.com/matches/v1/recent"),
        headers: {
          'x-rapidapi-host': 'cricbuzz-cricket.p.rapidapi.com',
          'x-rapidapi-key':
              '439093bc63mshf6f4bb1062b0489p1e3954jsn8ebd15384c46',
        },
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        List<Map<String, dynamic>> tempData = [];

        if (data["typeMatches"] != null) {
          for (var type in data["typeMatches"]) {
            String matchType = type["matchType"] ?? "";
            for (var series in type["seriesMatches"] ?? []) {
              var wrapper = series["seriesAdWrapper"];
              String sName = wrapper != null
                  ? wrapper["seriesName"]
                  : series["seriesName"] ?? "";
              var matchesRaw = wrapper != null
                  ? wrapper["matches"]
                  : series["matches"];

              List<MatchModel> matchModels = [];
              if (matchesRaw != null) {
                for (var m in matchesRaw) {
                  if (m["matchInfo"] != null) {
                    var combinedData = Map<String, dynamic>.from(
                      m["matchInfo"],
                    );
                    if (m["matchScore"] != null) {
                      combinedData["scorecard"] = m["matchScore"];
                    }
                    matchModels.add(MatchModel.fromJson(combinedData));
                  }
                }
              }

              if (sName.isNotEmpty) {
                tempData.add({
                  "name": sName,
                  "type": matchType,
                  "matches": matchModels,
                });
              }
            }
          }
        }
        allData.assignAll(tempData);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  List<Map<String, dynamic>> get filteredSeries {
    if (selectedCategory.value == "All") return allData;
    return allData
        .where((item) => item["type"] == selectedCategory.value)
        .toList();
  }
}
