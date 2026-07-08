/// Formatos de conteúdo suportados pelo roteirista IA.
enum ContentFormat { reels, story, youtube, institutional }

extension ContentFormatLabel on ContentFormat {
  String get label => switch (this) {
        ContentFormat.reels => 'Reels/TikTok',
        ContentFormat.story => 'Stories',
        ContentFormat.youtube => 'YouTube',
        ContentFormat.institutional => 'Vídeo institucional',
      };

  int get defaultDurationSeconds => switch (this) {
        ContentFormat.reels => 30,
        ContentFormat.story => 15,
        ContentFormat.youtube => 180,
        ContentFormat.institutional => 90,
      };
}
