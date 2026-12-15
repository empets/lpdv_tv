const _externalPlatformHosts = [
  'youtube.com',
  'youtu.be',
  'facebook.com',
  'fb.watch',
];

/// `true` si [url] pointe vers YouTube ou Facebook : le direct s'ouvre alors
/// dans la plateforme externe, pas dans le lecteur HLS.
bool isExternalLiveStreamUrl(String url) {
  final host = Uri.tryParse(url)?.host.toLowerCase() ?? '';
  return _externalPlatformHosts.any(
    (platformHost) => host == platformHost || host.endsWith('.$platformHost'),
  );
}
