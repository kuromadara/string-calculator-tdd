class StringCalculator {
  static int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    String delimiter = ',';
    String numbersPart = numbers;

    if (numbers.startsWith("//")) {
      delimiter = numbers[2];
      numbersPart = numbers.substring(4);
    }

    numbersPart = numbersPart.replaceAll('\n', delimiter);

    List<int> values = numbersPart
        .split(delimiter)
        .map((e) => int.parse(e))
        .toList();

    List<int> negatives = values.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("Negatives not allowed: $negatives");
    }

    return values.reduce((a, b) => a + b);
  }
}
