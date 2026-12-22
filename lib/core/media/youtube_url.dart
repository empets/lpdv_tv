/// Détection et extraction d'identifiants pour les URLs YouTube.
const Set<String> _youtubeHosts = {
  'youtube.com',
  'www.youtube.com',
  'm.youtube.com',
  'music.youtube.com',
  'youtube-nocookie.com',
  'www.youtube-nocookie.com',
  'youtu.be',
  'www.youtu.be',
};

bool isYouTubeUrl(String? rawUrl) {
  final value = rawUrl?.trim() ?? '';
  if (value.isEmpty) return false;
  final uri = Uri.tryParse(value);
  if (uri == null) return false;
  final host = uri.host.toLowerCase();
  return _youtubeHosts.contains(host) ||
      host.endsWith('.youtube.com') ||
      host.endsWith('.youtube-nocookie.com');
}

String? extractYouTubeId(String? rawUrl) {
  final value = rawUrl?.trim() ?? '';
  if (value.isEmpty) return null;
  var candidate = value;
  if (!candidate.contains('://')) {
    candidate = 'https://$candidate';
  }
  final uri = Uri.tryParse(candidate);
  if (uri == null) return null;
  final host = uri.host.toLowerCase();
  if (host == 'youtu.be' || host == 'www.youtu.be') {
    final id = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
    return _validId(id);
  }
  final isYouTubeHost =
      _youtubeHosts.contains(host) ||
      host.endsWith('.youtube.com') ||
      host.endsWith('.youtube-nocookie.com');
  if (!isYouTubeHost) return null;

  final queryId = uri.queryParameters['v'];
  if (queryId != null) return _validId(queryId);

  if (uri.pathSegments.length >= 2) {
    final first = uri.pathSegments.first.toLowerCase();
    if (first == 'embed' ||
        first == 'shorts' ||
        first == 'live' ||
        first == 'v') {
      return _validId(uri.pathSegments[1]);
    }
  }
  return null;
}

String? _validId(String? id) {
  if (id == null) return null;
  final clean = id.split('&').first.split('?').first.trim();
  if (!RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(clean)) return null;
  return clean;
}
