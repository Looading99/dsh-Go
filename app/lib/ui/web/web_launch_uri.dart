/// `http://127.0.0.1:3080/?token=…` — the official DSH Web UI's launch URL.
Uri dshWebUri(String baseUrl, String token) =>
    Uri.parse(baseUrl).replace(path: '/', queryParameters: {'token': token});
