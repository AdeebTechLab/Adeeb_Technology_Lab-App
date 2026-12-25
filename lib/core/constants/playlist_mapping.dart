/// YouTube Playlist Mapping
/// Maps category names to their YouTube playlist IDs
abstract final class PlaylistMapping {
  static const String channelId = 'UC4ZzGawteNMGFWN1rLDWzBQ';

  static const Map<String, String> playlists = {
    'CorelDraw': 'PLOkWSy5Ba4pXea1K_5lQMADrjiOA-s9iD',
    'Phone Tricks': 'PLOkWSy5Ba4pWnwn0hSRLrBB6arZiMrdpK',
    'Internet Tips & Tricks': 'PLOkWSy5Ba4pU9XHMLe8UIUYIE82IXt6Hz',
    'WhatsApp Tips & Tricks': 'PLOkWSy5Ba4pVeruihPqreaCywHvfkNTaQ',
    'Adobe Photoshop CC': 'PLOkWSy5Ba4pVDUlBhnVwaZNKvoMTOE0tS',
    'AutoCAD Course': 'PLOkWSy5Ba4pVPM2RxXZZt_i56_jMU2Bze',
    'Facebook Tips & Tricks': 'PLOkWSy5Ba4pXiXkq959ql0ObiBdCUIDcI',
    'Computer Tips & Tricks': 'PLOkWSy5Ba4pUx-0I_xU66wpE_7SqWygc3',
    'SIM Card Tricks & Tips': 'PLOkWSy5Ba4pXKxiVZTv91OlN81gyBpgZQ',
    'Gaming Tips & Tricks': 'PLOkWSy5Ba4pUmbtCBwA_CA8aX-0-M1THG',
    'Online Earning Tips': 'PLOkWSy5Ba4pXQn3UbzmIImEQSnKkMfEI-',
    'Make Gadgets at Home': 'PLOkWSy5Ba4pWoEJbho8mCQJjQo0RJKaP0',
    'YouTube Course': 'PLOkWSy5Ba4pULOQRYV7WHYVFXrfkW-0RX',
    'Gmail Tips & Tricks': 'PLOkWSy5Ba4pUCMAWV03IfhbOlctwXqqNy',
    'Unboxing & Reviews': 'PLOkWSy5Ba4pUSTlL0A2_XpTPuClCYNArB',
    'Kali Linux Course': 'PLOkWSy5Ba4pVqWFOfHxwD98XLnW-o6XxS',
    'InPage Course': 'PLOkWSy5Ba4pVDTQDuZHaTqp-UAaYQv7n8',
    'Adeeb Tech Lab Intro': 'PLOkWSy5Ba4pW7wpZz5VcM2vvVaEKZdDax',
    'Arduino Uno Course': 'PLOkWSy5Ba4pVZmOZlFBi6q8SRzMknZFt0',
    'Website Development': 'PLOkWSy5Ba4pUIyChwAkqdJdj_bEKKqG6B',
    'Adobe Premiere Pro CC': 'PLOkWSy5Ba4pW5V-yDyC5cy803bttuStuy',
    'Adobe After Effects': 'PLOkWSy5Ba4pUpnW7jyQpINQgqq1HtOqt8',
    'App Development': 'PLOkWSy5Ba4pWHgzKNvbkIfsq1T2O0OijV',
    'MS Excel Course': 'PLOkWSy5Ba4pXjtq64Bu4Qa_g0V9K3LJBl',
    'MS Publisher Course': 'PLOkWSy5Ba4pXK2ULiKOTyxn1EsDmWbe7X',
    'Adobe Illustrator CC': 'PLOkWSy5Ba4pXXB0vHxSC0aVlCIBN5pTDI',
    'MS Word Course': 'PLOkWSy5Ba4pXv7LN0YdG-xCBP54eoedUn',
    'MS PowerPoint Course': 'PLOkWSy5Ba4pUpnW7jyQpINQgqq1HtOqt8',
    'AI Software Development': 'PLOkWSy5Ba4pXatG7-4Vg-af3-n_0URVE9',
    'Android Studio': 'PLOkWSy5Ba4pXTAO520xk0uM8dag-VQlAy',
    'Online Banking': 'PLOkWSy5Ba4pUylMD303qF_CFQ9dNY1lpX',
    'Extension Development': 'PLOkWSy5Ba4pUQqR5Xde1Dk__Xd1VFgZI7',
    'ChromeOS': 'PLOkWSy5Ba4pUHyFObh_2tjtfLFdePbdO3',
    'Project': 'PLOkWSy5Ba4pXRG4Jff1sPfqH5dl0WTaL3',
    'Security': 'PLOkWSy5Ba4pXatG7-4Vg-af3-n_0URVE9',
    'Canva': 'PLOkWSy5Ba4pVDUlBhnVwaZNKvoMTOE0tS',
    'Islamia University Bahawalpur': 'PLOkWSy5Ba4pW7wpZz5VcM2vvVaEKZdDax',
  };

  /// Get playlist ID for a category
  static String? getPlaylistId(String category) {
    return playlists[category];
  }

  /// Get all playlist IDs
  static List<String> getAllPlaylistIds() {
    return playlists.values.toList();
  }

  /// Get all category names
  static List<String> getAllCategories() {
    return playlists.keys.toList();
  }
}
