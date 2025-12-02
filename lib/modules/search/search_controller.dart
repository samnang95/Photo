import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchController extends GetxController {
  final searchFieldController = TextEditingController();
  final RxInt selectedSegment = 0.obs;
  final RxString query = ''.obs;
  final RxList<String> recentSearches = <String>[
    "modern interiors",
    "street portraits",
    "desert landscapes",
  ].obs;

  final List<String> segments = const ["Photos", "Collections", "Users"];

  final List<List<SearchResult>> _dataSets = const [
    [
      SearchResult(
        title: "Sunlit loft",
        subtitle: "Photo by Miriam Shea",
        detail: "Photos · 1.2k saves",
        imagePath: "assets/images/s1.jpg",
      ),
      SearchResult(
        title: "Concrete reflections",
        subtitle: "Photo by Hugo Matilla",
        detail: "Photos · 980 saves",
        imagePath: "assets/images/s2.jpg",
      ),
      SearchResult(
        title: "Muted palettes",
        subtitle: "Photo by Ana Naito",
        detail: "Photos · 730 saves",
        imagePath: "assets/images/s3.png",
      ),
    ],
    [
      SearchResult(
        title: "Nordic corners",
        subtitle: "12 curated shots",
        detail: "Collections · Updated weekly",
        imagePath: "assets/images/s4.jpg",
      ),
      SearchResult(
        title: "Color study",
        subtitle: "18 curated shots",
        detail: "Collections · 4 contributors",
        imagePath: "assets/images/s5.jpg",
      ),
      SearchResult(
        title: "Rainy cities",
        subtitle: "9 curated shots",
        detail: "Collections · 650 followers",
        imagePath: "assets/images/s6.jpg",
      ),
    ],
    [
      SearchResult(
        title: "Sasha Lane",
        subtitle: "Portrait & lifestyle",
        detail: "12.4k followers",
        imagePath: "assets/images/s2.jpg",
      ),
      SearchResult(
        title: "Jun Park",
        subtitle: "Architecture",
        detail: "8.1k followers",
        imagePath: "assets/images/s5.jpg",
      ),
      SearchResult(
        title: "Eva Morales",
        subtitle: "Travel & culture",
        detail: "6.6k followers",
        imagePath: "assets/images/s1.jpg",
      ),
    ],
  ];

  final List<String> trendingTopics = const [
    "color blocking",
    "editorial portrait",
    "brutalist lines",
    "moody lighting",
    "slow mornings",
  ];

  void onQueryChanged(String value) {
    query.value = value;
  }

  void onSubmit(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return;
    query.value = trimmed;
    _addToRecent(trimmed);
  }

  void clearQuery() {
    searchFieldController.clear();
    query.value = "";
  }

  void selectSegment(int index) {
    if (index == selectedSegment.value) return;
    selectedSegment.value = index;
  }

  void useSuggestion(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return;
    searchFieldController
      ..text = trimmed
      ..selection = TextSelection.collapsed(offset: trimmed.length);
    onSubmit(trimmed);
  }

  List<SearchResult> get filteredResults {
    final normalized = query.value.trim().toLowerCase();
    final currentList = _dataSets[selectedSegment.value];
    if (normalized.isEmpty) return currentList;
    return currentList
        .where((item) => item.matches(normalized))
        .toList(growable: false);
  }

  bool get hasQuery => query.value.trim().isNotEmpty;

  bool get showEmptyState => hasQuery && filteredResults.isEmpty;

  void _addToRecent(String value) {
    recentSearches.remove(value);
    recentSearches.insert(0, value);
    if (recentSearches.length > 6) {
      recentSearches.removeRange(6, recentSearches.length);
    }
  }

  @override
  void onClose() {
    searchFieldController.dispose();
    super.onClose();
  }
}

class SearchResult {
  final String title;
  final String subtitle;
  final String detail;
  final String imagePath;

  const SearchResult({
    required this.title,
    required this.subtitle,
    required this.detail,
    required this.imagePath,
  });

  bool matches(String normalizedQuery) {
    final haystack = "$title $subtitle $detail".toLowerCase();
    return haystack.contains(normalizedQuery);
  }
}
