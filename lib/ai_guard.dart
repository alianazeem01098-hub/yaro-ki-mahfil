class AIGuard {
  // Gandi wali list - isme aur word jod sakte ho
  static List<String> badWords = [
    "chutiya",
    "madarchod",
    "bhenchod",
    "bakwas",
    "gandu",
    "harami",
    "kutta",
    "bitch",
    "fuck",
    "shit",
  ];

  // Check karega - gandi baat hai ya nahi
  static bool isBad(String msg) {
    String m = msg.toLowerCase();
    for (var w in badWords) {
      if (m.contains(w)) return true;
    }
    return false;
  }

  // Gandi baat ko *** bana dega
  static String clean(String msg) {
    String out = msg;
    for (var w in badWords) {
      if (out.toLowerCase().contains(w)) {
        out = out.replaceAll(RegExp(w, caseSensitive: false), "***");
      }
    }
    return out;
  }

  // Guard ka jawab
  static String warning() {
    return "Yaro, yahan sab apne hai — pyaar se baat karo ❤️ Gandi baat yahan allowed nahi hai.";
  }
}