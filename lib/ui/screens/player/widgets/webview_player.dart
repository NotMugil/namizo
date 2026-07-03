// Dart SDK
import 'dart:convert';

// Flutter
import 'package:flutter/material.dart';

// Third-party packages
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

// Project packages
import 'package:namizo/theme/theme.dart';

/// WebView-based player for embedding streams and direct HLS/MP4 sources.
class WebViewPlayer extends StatefulWidget {
  final String streamUrl;
  final String title;
  final Map<String, String>? headers;
  final bool isM3U8;
  final bool isDirect;
  final Function(String event, double currentTime, double duration)?
  onPlayerEvent;

  const WebViewPlayer({
    super.key,
    required this.streamUrl,
    required this.title,
    this.headers,
    this.isM3U8 = false,
    this.isDirect = false,
    this.onPlayerEvent,
  });

  @override
  State<WebViewPlayer> createState() => _WebViewPlayerState();
}

class _WebViewPlayerState extends State<WebViewPlayer> {
  bool _isLoading = true;
  double _progress = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InAppWebView(
          initialUrlRequest: widget.isDirect
              ? null
              : URLRequest(
                  url: WebUri(widget.streamUrl),
                  headers: widget.headers,
                ),
          initialSettings: InAppWebViewSettings(
            userAgent: 'Mozilla/5.0 (Linux; Android 13; SM-S901B) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36',
            javaScriptEnabled: true,
            mediaPlaybackRequiresUserGesture: false,
            allowsInlineMediaPlayback: true,
            useOnLoadResource: !widget.isDirect,
            useShouldOverrideUrlLoading: !widget.isDirect,
            useShouldInterceptRequest: !widget.isDirect,
            transparentBackground: true,
            blockNetworkImage: false,
            blockNetworkLoads: false,
            cacheEnabled: false,
            clearCache: true,
            disableContextMenu: true,
            supportZoom: false,
            javaScriptCanOpenWindowsAutomatically: true,
            hardwareAcceleration: true,
            useWideViewPort: true,
            loadWithOverviewMode: true,
            layoutAlgorithm: LayoutAlgorithm.NORMAL,
          ),
          onWebViewCreated: (controller) {
            print('🌐 WebView created (direct: ${widget.isDirect}) for: ${widget.streamUrl}');

            // Add JavaScript handler to receive player events
            controller.addJavaScriptHandler(
              handlerName: 'playerEvent',
              callback: (args) {
                if (args.isNotEmpty) {
                  final data = args[0] as Map<String, dynamic>;
                  final event = data['event'] as String?;
                  final currentTime =
                      (data['currentTime'] as num?)?.toDouble() ?? 0.0;
                  final duration =
                      (data['duration'] as num?)?.toDouble() ?? 0.0;

                  if (event != null && widget.onPlayerEvent != null) {
                    widget.onPlayerEvent!(event, currentTime, duration);
                  }
                }
              },
            );

            // Load custom HTML player for direct streams
            if (widget.isDirect) {
              final html = _buildDirectPlayerHtml(
                widget.streamUrl,
                widget.headers,
                widget.isM3U8,
              );
              controller.loadData(
                data: html,
                mimeType: 'text/html',
                encoding: 'utf8',
              );
            }
          },
          onLoadStart: (controller, url) {
            setState(() {
              _isLoading = true;
            });
          },
          onLoadStop: (controller, url) async {
            setState(() {
              _isLoading = false;
            });

            if (widget.isDirect) return;

            // Inject ultra-aggressive ad-blocking for external iframe embeds
            await controller.evaluateJavascript(
              source: '''
              (function() {
                console.log('🛡️ Ultra ad-blocking activated');
                
                window.open = function() { console.log('🚫 Blocked popup'); return null; };
                window.alert = function() { return true; };
                window.confirm = function() { return true; };
                window.prompt = function() { return null; };
                
                try {
                  const blockedNavPatterns = [
                    'doubleclick', 'googlesyndication', 'googleadservices',
                    'adservice', 'adserver', 'adnxs', 'taboola', 'outbrain',
                    'revcontent', 'mgid', 'exoclick', 'propellerads',
                    'popcash', 'popads', 'clickadu', 'adsterra',
                    'facebook.com/tr'
                  ];
                  const isBlockedNav = (url) => {
                    const normalized = String(url || '').toLowerCase();
                    return blockedNavPatterns.some((p) => normalized.includes(p));
                  };

                  let currentHref = window.location.href;
                  let descriptor = Object.getOwnPropertyDescriptor(window.location, 'href');
                  if (descriptor && descriptor.configurable) {
                    Object.defineProperty(window.location, 'href', {
                      set: function(val) {
                        if (val !== currentHref && isBlockedNav(val)) {
                          console.log('🚫 Blocked redirect to:', val);
                          return;
                        }
                        currentHref = val;
                      },
                      get: function() { return currentHref; }
                    });
                  }
                } catch(e) {
                  Object.defineProperty(window.location, 'assign', {
                    value: function(url) {
                      if (isBlockedNav(url)) {
                        console.log('🚫 Blocked location.assign:', url);
                        return;
                      }
                    }
                  });
                  Object.defineProperty(window.location, 'replace', {
                    value: function(url) {
                      if (isBlockedNav(url)) {
                        console.log('🚫 Blocked location.replace:', url);
                        return;
                      }
                    }
                  });
                }
                
                function removeAds() {
                  try {
                    const selectors = [
                      '[class*="ad-"]', '[class*="ads-"]', '[class*="advert"]', '[class*="banner"]',
                      '[id*="ad-"]', '[id*="ads-"]', '[id*="advert"]', '[id*="banner"]',
                      '[class*="popup"]', '[id*="popup"]', '[class*="modal"]:not([class*="player"])',
                      '[class*="overlay"]:not([class*="player"])', '[id*="overlay"]:not([class*="player"])',
                      'ins.adsbygoogle', '.advertisement', '.ad-container', '.ad-wrapper',
                      '[data-ad-slot]', '[data-ad-client]', '[data-ad-unit]',
                      'iframe[src*="doubleclick"]', 'iframe[src*="googlesyndication"]',
                      'iframe[src*="adservice"]', 'div[style*="z-index: 2147483647"]',
                      'div[style*="position: fixed"][style*="top: 0"]'
                    ];
                    
                    selectors.forEach(sel => {
                      document.querySelectorAll(sel).forEach(el => {
                        const isPlayer = el.closest('[class*="player"]') || 
                                        el.closest('[class*="video"]') ||
                                        el.closest('[class*="episode"]') ||
                                        el.closest('[id*="player"]') ||
                                        el.id === 'vidsrc-player';
                        if (!isPlayer) {
                          el.remove();
                          console.log('🗑️ Removed ad element:', sel);
                        }
                      });
                    });
                    
                    document.querySelectorAll('div, section').forEach(el => {
                      const style = window.getComputedStyle(el);
                      const zIndex = parseInt(style.zIndex) || 0;
                      const position = style.position;
                      
                      if ((position === 'fixed' || position === 'absolute') && zIndex > 999999) {
                        const isPlayer = el.closest('[class*="player"]') || 
                                        el.closest('[id*="player"]') ||
                                        el.querySelector('video') ||
                                        el.querySelector('[class*="episode"]');
                        if (!isPlayer && el.offsetHeight > 100 && el.offsetWidth > 100) {
                          el.remove();
                          console.log('🗑️ Removed suspicious overlay');
                        }
                      }
                    });
                    
                    document.body.style.overflow = 'auto !important';
                    document.body.style.pointerEvents = 'auto !important';
                    document.documentElement.style.overflow = 'auto !important';
                  } catch(e) {
                    console.error('Error removing ads:', e);
                  }
                }
                
                removeAds();
                setInterval(removeAds, 500);
                
                const observer = new MutationObserver(removeAds);
                observer.observe(document.body, { childList: true, subtree: true });
                
                const originalFetch = window.fetch;
                window.fetch = function() {
                  const url = String(arguments[0]);
                  const blockPatterns = ['doubleclick', 'googlesyndication', 'google-analytics', 
                                        'googletagmanager', 'adservice', 'adsystem', 'facebook.com/tr'];
                  if (blockPatterns.some(p => url.toLowerCase().includes(p))) {
                    console.log('🚫 Blocked fetch:', url);
                    return Promise.reject(new Error('Blocked'));
                  }
                  return originalFetch.apply(this, arguments);
                };
                
                const originalXHR = XMLHttpRequest.prototype.open;
                XMLHttpRequest.prototype.open = function() {
                  const url = String(arguments[1]);
                  const blockPatterns = ['doubleclick', 'googlesyndication', 'adservice'];
                  if (blockPatterns.some(p => url.toLowerCase().includes(p))) {
                    console.log('🚫 Blocked XHR:', url);
                    throw new Error('Blocked');
                  }
                  return originalXHR.apply(this, arguments);
                };
                
                // Inject custom CSS to make video occupy full viewport
                const style = document.createElement('style');
                style.innerHTML = `
                  html, body {
                    margin: 0 !important;
                    padding: 0 !important;
                    width: 100% !important;
                    height: 100% !important;
                    overflow: hidden !important;
                    background: #000 !important;
                  }
                  .plyr {
                    position: fixed !important;
                    top: 0 !important;
                    left: 0 !important;
                    width: 100% !important;
                    height: 100% !important;
                    z-index: 2147483640 !important;
                  }
                `;
                document.head.appendChild(style);
                
                // Listen to HTML5 video events and forward to Flutter
                function setupVideoListeners() {
                  const video = document.querySelector('video');
                  if (!video) {
                    setTimeout(setupVideoListeners, 500);
                    return;
                  }
                  
                  console.log('🛡️ Video element found, attaching progress/event listeners');
                  
                  const sendEvent = (event) => {
                    if (window.flutter_inappwebview) {
                      window.flutter_inappwebview.callHandler('playerEvent', {
                        event: event,
                        currentTime: video.currentTime || 0,
                        duration: video.duration || 0
                      });
                    }
                  };
                  
                  video.addEventListener('play', () => sendEvent('play'));
                  video.addEventListener('playing', () => sendEvent('playing'));
                  video.addEventListener('pause', () => sendEvent('pause'));
                  video.addEventListener('ended', () => sendEvent('ended'));
                  
                  let lastTime = 0;
                  video.addEventListener('timeupdate', () => {
                    const now = video.currentTime;
                    if (Math.abs(now - lastTime) >= 1.0) {
                      sendEvent('timeupdate');
                      lastTime = now;
                    }
                  });
                }
                setupVideoListeners();
                
                window.addEventListener('message', function(event) {
                  if (event.origin !== 'https://vidsrc.cc') return;
                  
                  if (event.data && event.data.type === 'PLAYER_EVENT') {
                    const eventData = event.data.data;
                    if (window.flutter_inappwebview) {
                      window.flutter_inappwebview.callHandler('playerEvent', {
                        event: eventData.event,
                        currentTime: eventData.currentTime || 0,
                        duration: eventData.duration || 0,
                        tmdbId: eventData.tmdbId,
                        mediaType: eventData.mediaType,
                        season: eventData.season,
                        episode: eventData.episode
                      });
                    }
                  }
                });
              })();
              ''',
            );
          },
          onProgressChanged: (controller, progress) {
            setState(() {
              _progress = progress / 100;
            });
          },
          onReceivedError: (controller, request, error) {
            print('❌ WebView error: ${error.description}');
          },
          shouldInterceptRequest: (controller, request) async {
            if (widget.isDirect) return null;

            final url = request.url.toString().toLowerCase();
            final adPatterns = [
              'doubleclick',
              'googlesyndication',
              'googleadservices',
              'google-analytics',
              'googletagmanager',
              'googletagservices',
              'pagead',
              'facebook.com/tr',
              'facebook.net',
              'connect.facebook',
              'ad.',
              'ads.',
              'advert',
              'advertising',
              'advertisement',
              '/ad/',
              '/ads/',
              'adserver',
              'adservice',
              'adsystem',
              'adtech',
              'analytics',
              'tracking',
              'tracker',
              'track.',
              'telemetry',
              'taboola',
              'outbrain',
              'revcontent',
              'mgid',
              'criteo',
              'pubmatic',
              'openx',
              'rubiconproject',
              'smartadserver',
              'appnexus',
              'adnxs',
              'moatads',
              'adsafeprotecated',
              'exoclick',
              'propellerads',
              'popcash',
              'popads',
              'pop-ad',
              'clickadu',
              'hilltopads',
              'adsterra',
              'popunder',
              'banner',
              'sponsor',
              'promo.',
              'imasdk',
              'doubleclick.net/instream',
              'adform',
              'advertising.com',
              'adnxs.com',
              'adsrvr.org',
            ];

            for (final pattern in adPatterns) {
              if (url.contains(pattern)) {
                return WebResourceResponse();
              }
            }

            return null;
          },
          shouldOverrideUrlLoading: (controller, navigationAction) async {
            if (widget.isDirect) return NavigationActionPolicy.ALLOW;

            final url = navigationAction.request.url;
            if (url != null) {
              final urlString = url.toString();
              final urlStringLower = urlString.toLowerCase();
              final scheme = url.scheme.toLowerCase();
              final host = url.host.toLowerCase();

              if (scheme != 'http' && scheme != 'https') {
                return NavigationActionPolicy.CANCEL;
              }

              final blockedDomains = [
                'zrlqm.com',
                'enalibaba.com',
                'taobao.com',
                'alibaba.com',
                'doubleclick.net',
                'googlesyndication.com',
                'googleadservices.com',
                'exoclick.com',
                'propellerads.com',
                'popcash.net',
                'popads.net',
                'clickadu.com',
                'adsterra.com',
                'hilltopads.net',
                'adcash.com',
                'facebook.com',
                'facebook.net',
                'fbcdn.net',
                'outbrain.com',
                'taboola.com',
                'revcontent.com',
                'mgid.com',
              ];

              for (final domain in blockedDomains) {
                if (host.contains(domain)) {
                  return NavigationActionPolicy.CANCEL;
                }
              }

              final blockedPatterns = [
                '/ad/',
                '/ads/',
                '/advert',
                '/banner',
                '/popup',
                '/track/',
                '/tracker',
                '/analytics',
                '/telemetry',
                'click.',
                'clk.',
                'redirect',
                'redir',
              ];

              for (final pattern in blockedPatterns) {
                if (urlStringLower.contains(pattern) &&
                    !host.contains('vidsrc')) {
                  return NavigationActionPolicy.CANCEL;
                }
              }
            }

            return NavigationActionPolicy.ALLOW;
          },
        ),
        if (_isLoading)
          Container(
            color: Colors.black,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(color: NamizoTheme.primary),
                  const SizedBox(height: 16),
                  const Text(
                    'Loading player...',
                    style: TextStyle(color: Colors.white70),
                  ),
                  if (_progress > 0 && _progress < 1)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        '${(_progress * 100).toInt()}%',
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  String _buildDirectPlayerHtml(
    String url,
    Map<String, String>? headers,
    bool isM3U8,
  ) {
    final headersJson = headers != null ? jsonEncode(headers) : 'null';
    return '''
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <title>Namizo Direct Player</title>
  <script src="https://cdn.jsdelivr.net/npm/hls.js@latest"></script>
  <style>
    body, html {
      margin: 0;
      padding: 0;
      width: 100%;
      height: 100%;
      background-color: #000;
      overflow: hidden;
    }
    #video {
      width: 100%;
      height: 100%;
      object-fit: contain;
    }
  </style>
</head>
<body>
  <video id="video" controls autoplay playsinline></video>
  <script>
    (function() {
      var video = document.getElementById('video');
      var videoUrl = '$url';
      var headers = $headersJson;

      function sendEvent(event, currentTime, duration) {
        if (window.flutter_inappwebview) {
          window.flutter_inappwebview.callHandler('playerEvent', {
            event: event,
            currentTime: currentTime || 0,
            duration: duration || 0
          });
        }
      }

      video.addEventListener('timeupdate', function() {
        sendEvent('time', video.currentTime, video.duration);
      });

      video.addEventListener('ended', function() {
        sendEvent('complete', video.currentTime, video.duration);
      });

      video.addEventListener('playing', function() {
        sendEvent('playing', video.currentTime, video.duration);
      });

      video.addEventListener('pause', function() {
        sendEvent('pause', video.currentTime, video.duration);
      });

      if ($isM3U8 && Hls.isSupported()) {
        var hls = new Hls({
          xhrSetup: function(xhr, url) {
            if (headers) {
              for (var key in headers) {
                if (headers.hasOwnProperty(key)) {
                  try {
                    xhr.setRequestHeader(key, headers[key]);
                  } catch(e) {
                    console.error('Error setting header:', key, e);
                  }
                }
              }
            }
          }
        });
        hls.loadSource(videoUrl);
        hls.attachMedia(video);
        hls.on(Hls.Events.MANIFEST_PARSED, function() {
          video.play().catch(function(e) {
            console.log('Play interrupted/blocked:', e);
          });
        });
      } else {
        video.src = videoUrl;
        video.play().catch(function(e) {
          console.log('Play interrupted/blocked:', e);
        });
      }
    })();
  </script>
</body>
</html>
    ''';
  }
}
