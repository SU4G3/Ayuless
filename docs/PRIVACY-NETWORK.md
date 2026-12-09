# Network and activity audit — Telegram 13.4.6

Audited upstream commit: `4a0740dc2a41e53bbb563eee9dafdcf3999bb8d7`.
These changes are for the development branch, not the published 1.0.0 APK.

## Activity visible to other users

Ayuless filters read acknowledgements, typing and story-view requests in
`GhostInterceptor` before Java requests are serialized. User exceptions and
explicit “Mark as read” actions intentionally allow acknowledgements. Online
status requests are rewritten to offline when hidden online is enabled. The
receipt hint queries `messages.getPeerDialogs`; it does not mark a message read.
Server-side effects of sending a message, reacting, joining a call and other
intentional interactions cannot be hidden by an offline status flag. Another
logged-in device can also send receipts or change the account's status.

## Data visible to Telegram

Signing in necessarily reveals the account and connection to Telegram. MTProto
handshakes, authorization, encrypted transport acknowledgements, pings and API
requests are required for the client to work. A ghost setting does not conceal
those from the service. `initConnection` carries the API ID, app/API version,
device and OS information, language and additional parameters; native
`ConnectionsManager::createInitParams` includes registration token/status,
certificate data, installer, package ID, time-zone offset and performance class.
Both native transport implementations use these parameters. Existing login
compatibility behavior is retained; it is not an anonymity guarantee.

The new upstream SIM diagnostics can report login/logout, foreground/resume and
background events, connection type, timing, carrier/subscription snapshots and
cached SIM state. In Ayuless this telemetry is disabled regardless of remote
configuration, login does not collect a diagnostic snapshot, and
`account.reportSimBindDiagnostics` is blocked before serialization even with
ghost mode disabled. Authentication and explicit account actions remain available.

This is a source audit, not a packet capture or a proof that Telegram cannot
identify a modified client. Phone tests and traffic capture are still required.

## Automatic Google requests removed

- Host resolution uses Android's resolver (`InetAddress.getAllByName`), respecting
  the device's Private DNS/VPN DNS instead of Google DNS-over-HTTPS.
- Datacenter discovery uses the existing Mozilla/Cloudflare TXT bootstrap
  directly, bypassing the former Google bootstrap and retry chain.
- HTTP static-map previews use the existing Yandex static-map implementation;
  ordinary map previews can still use Telegram's own map web files. Displaying
  an HTTP static map sends its coordinates to Yandex. Interactive maps continue
  to use MapLibre and their configured tile sources.

Links opened explicitly by the user, website/WebView content and the OS's own
network checks are outside these automatic client endpoints. Open-source Guava,
ZXing and BoringSSL code is not a Google-services network integration.
