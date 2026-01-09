class AppAssets {
  AppAssets._();

  static const String _cardsPath = 'assets/cards';

  static const List<String> _suits = ['club', 'diam', 'heart', 'spad'];
  static const List<String> _ranks = ['2', '3', '4', '5', '6', '7', '8', '9', '10', 'j', 'q', 'k', 'a'];

  static List<String> get clubs => _generateSuit('club');
  static List<String> get diamonds => _generateSuit('diam');
  static List<String> get hearts => _generateSuit('heart');
  static List<String> get spades => _generateSuit('spad');

  static List<String> get allDeck => [
    ...clubs,
    ...diamonds,
    ...hearts,
    ...spades,
  ];

  static List<String> _generateSuit(String suitName) {
    return _ranks.map((rank) => '$_cardsPath/${suitName}_$rank.png').toList();
  }

  static List<String> get shuffledDeck => List<String>.from(allDeck)..shuffle();
}