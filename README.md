<p align="center">
  <img src="branding/ayuless-icon-rounded-256.png" width="112" alt="Ayuless">
</p>

<h1 align="center">Ayuless</h1>
<p align="center">An unofficial Telegram client for Android. Ghost mode, message history and more control over your chats.<br>Неофициальный Telegram-клиент для Android. Режим призрака, история сообщений и больше контроля над чатами.</p>

<p align="center">
  <a href="https://github.com/SU4G3/Ayuless/releases/latest"><img src="https://img.shields.io/github/v/release/SU4G3/Ayuless?label=release" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/Android-6.0%2B-3DDC84" alt="Android 6.0+">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-blue" alt="GPL-3.0-or-later"></a>
  <a href="https://github.com/SU4G3/Ayuless/actions/workflows/ci.yml"><img src="https://github.com/SU4G3/Ayuless/actions/workflows/ci.yml/badge.svg" alt="Repository checks"></a>
</p>

<p align="center"><a href="https://github.com/SU4G3/Ayuless/releases/latest"><b>Download APK / Скачать APK</b></a> · <a href="https://apps.obtainium.imranr.dev/redirect?r=obtainium%3A%2F%2Fapp%2F%257B%2522id%2522%253A%2522org.ayuless.messenger%2522%252C%2522url%2522%253A%2522https%253A%252F%252Fgithub.com%252FSU4G3%252FAyuless%2522%252C%2522author%2522%253A%2522SU4G3%2522%252C%2522name%2522%253A%2522Ayuless%2522%252C%2522additionalSettings%2522%253A%2522%257B%255C%2522apkFilterRegEx%255C%2522%253A%255C%2522%255EAyuless-v%255B0-9%255D%252B%255C%255C%255C%255C.%255B0-9%255D%252B%255C%255C%255C%255C.%255B0-9%255D%252B%255C%255C%255C%255C.apk%2524%255C%2522%252C%255C%2522includePrereleases%255C%2522%253Afalse%252C%255C%2522noVersionDetection%255C%2522%253Atrue%257D%2522%257D">Obtainium</a> · <a href="https://t.me/ayulessapp">Telegram</a> · <a href="docs/CHANGELOG.md">Changelog</a></p>

[Русский](#русский) · [English](#english) · [FAQ](docs/FAQ.md) · [Roadmap](docs/ROADMAP.md)

## Screenshots / Скриншоты

<p align="center">
  <img src="docs/images/settings.jpg" width="180" alt="Ayuless settings">
  <img src="docs/images/ghost.jpg" width="180" alt="Ghost mode settings">
  <img src="docs/images/retention.jpg" width="180" alt="Message retention settings">
</p>

## Русский

**Ayuless 1.1.0** · Telegram **13.4.6** · Android **6.0+**

Бесплатный клиент на основе официальных исходников Telegram. Работает без Google Play Services и Firebase. Настройки возможностей: **Настройки → Ayuless**.

### Возможности

| Раздел | Что умеет |
| --- | --- |
| Режим призрака | Скрытие прочтений, набора текста, статуса «онлайн» и просмотров историй. Исключения для пользователей, общие и отдельные профили аккаунтов. |
| Статус прочтения | По желанию показывает в меню входящего личного сообщения, отправлена ли собеседнику твоя отметка прочтения. Есть явное действие «Прочитать». |
| Сохранение сообщений | Анти-удаление, история правок и локальное сохранение полученных вложений. Экспорт и импорт локальной базы. |
| Фильтры и отправка | Фильтры по словам и регулярным выражениям, скрытие заблокированных пользователей, тихая и отложенная отправка. |
| Инструменты чата | Просмотр сохранённых сообщений и экспорт переписки в HTML/JSON. |
| Уведомления | UnifiedPush через ntfy и другие совместимые дистрибьюторы; без дистрибьютора — фоновое соединение. |
| Оформление | Эмодзи Noto, метки удаления Solar, альтернативные иконки без Premium, включая «Пиксель». Карты MapLibre. |

### Установка и обновления

- **[Скачать Ayuless 1.1.0](https://github.com/SU4G3/Ayuless/releases/download/v1.1.0/Ayuless-v1.1.0.apk)** — один APK для arm64-v8a, armeabi-v7a, x86 и x86_64.
- **[Добавить в Obtainium](https://apps.obtainium.imranr.dev/redirect?r=obtainium%3A%2F%2Fapp%2F%257B%2522id%2522%253A%2522org.ayuless.messenger%2522%252C%2522url%2522%253A%2522https%253A%252F%252Fgithub.com%252FSU4G3%252FAyuless%2522%252C%2522author%2522%253A%2522SU4G3%2522%252C%2522name%2522%253A%2522Ayuless%2522%252C%2522additionalSettings%2522%253A%2522%257B%255C%2522apkFilterRegEx%255C%2522%253A%255C%2522%255EAyuless-v%255B0-9%255D%252B%255C%255C%255C%255C.%255B0-9%255D%252B%255C%255C%255C%255C.%255B0-9%255D%252B%255C%255C%255C%255C.apk%2524%255C%2522%252C%255C%2522includePrereleases%255C%2522%253Afalse%252C%255C%2522noVersionDetection%255C%2522%253Atrue%257D%2522%257D)** — обновления из стабильных GitHub Releases. [Конфигурация импорта](distribution/obtainium.json).
- Обновление поверх GitHub-версии 1.0.0 сохраняет данные: личный ключ подписи прежний. ID приложения — `org.ayuless.messenger`; устанавливается рядом с официальным Telegram.
- APK из Actions и старые alpha/test-сборки имеют другую подпись. Перед их удалением экспортируйте локальную базу и вложения. При удалении приложения секретные чаты потеряются. [Подробнее о подписи](docs/RELEASE-SIGNING.md).

В Android версия отображается как **13.4.6 (74219)** — это версия базы Telegram, а не номер релиза Ayuless. Obtainium настроен учитывать это различие. Если текущий релиз уже установлен вручную, откройте Ayuless в Obtainium и нажмите галочку **«Отметить обновлённым»**. Это привяжет установленную сборку к номеру релиза без переустановки. Надпись «Используется псевдоверсия» нормальна. В дальнейшем устанавливайте обновления через Obtainium; они отслеживаются по тегам Ayuless. [Подробнее](docs/FAQ.md#obtainium).

### Приватность и ограничения

Режим призрака управляет тем, что видно другим пользователям. Он не скрывает от серверов Telegram подключение и авторизацию. SIM-диагностика активности отключена; автоматические обращения к Google DNS и Google Maps убраны. Веб-страницы и используемые картографические провайдеры могут обращаться к своим серверам. [Аудит сетевых запросов](docs/PRIVACY-NETWORK.md).

Анти-удаление сохраняет полученное содержимое: сообщения и файлы, которые клиент не успел получить, восстановить нельзя. Клиент использует аккаунт и серверы Telegram; Ayuless не связан с Telegram, AyuGram или Radolyn Labs.

Официального релиза в каталоге F-Droid пока нет. Актуальные APK публикуются здесь, в GitHub Releases. [FAQ и статус каталогов](docs/FAQ.md#f-droid).

## English

**Ayuless 1.1.0** · Telegram **13.4.6** · Android **6.0+**

A free client based on the official Telegram sources. Works without Google Play Services or Firebase. Find its features under **Settings → Ayuless**.

### Features

| Area | What it offers |
| --- | --- |
| Ghost mode | Hide read receipts, typing, online status and story views. User exceptions, shared profiles and separate account profiles. |
| Receipt status | Optional incoming private-message menu hint showing whether your read receipt was sent. An explicit “Mark as read” action is also available. |
| Message retention | Anti-delete, edit history and local storage of received attachments. Export and import the local database. |
| Filters and sending | Keyword and regular-expression filters, hiding blocked users, silent and delayed sending. |
| Chat tools | Browse retained messages and export chats to HTML/JSON. |
| Notifications | UnifiedPush through ntfy and compatible distributors; a background connection is used without a distributor. |
| Customization | Noto emoji, Solar deletion markers and alternative launcher icons without Premium, including Pixel. MapLibre maps. |

### Install and update

- **[Download Ayuless 1.1.0](https://github.com/SU4G3/Ayuless/releases/download/v1.1.0/Ayuless-v1.1.0.apk)** — one APK for arm64-v8a, armeabi-v7a, x86 and x86_64.
- **[Add to Obtainium](https://apps.obtainium.imranr.dev/redirect?r=obtainium%3A%2F%2Fapp%2F%257B%2522id%2522%253A%2522org.ayuless.messenger%2522%252C%2522url%2522%253A%2522https%253A%252F%252Fgithub.com%252FSU4G3%252FAyuless%2522%252C%2522author%2522%253A%2522SU4G3%2522%252C%2522name%2522%253A%2522Ayuless%2522%252C%2522additionalSettings%2522%253A%2522%257B%255C%2522apkFilterRegEx%255C%2522%253A%255C%2522%255EAyuless-v%255B0-9%255D%252B%255C%255C%255C%255C.%255B0-9%255D%252B%255C%255C%255C%255C.%255B0-9%255D%252B%255C%255C%255C%255C.apk%2524%255C%2522%252C%255C%2522includePrereleases%255C%2522%253Afalse%252C%255C%2522noVersionDetection%255C%2522%253Atrue%257D%2522%257D)** — updates from stable GitHub Releases. [Import configuration](distribution/obtainium.json).
- Updates over GitHub version 1.0.0 preserve data: the personal signing key is unchanged. Package ID: `org.ayuless.messenger`; it can coexist with official Telegram.
- Actions artifacts and older alpha/test builds use a different key. Export your local database and attachments before uninstalling them. Uninstalling removes secret chats. [Signing details](docs/RELEASE-SIGNING.md).

Android displays **13.4.6 (74219)**, the Telegram base version rather than the Ayuless release number. The Obtainium configuration accounts for this difference. If the current release is already installed manually, open Ayuless in Obtainium and tap the checkmark **“Mark as updated”**. This associates the installed build with its release number without reinstalling. The “Pseudo-version in use” label is expected. Install future updates through Obtainium; they follow Ayuless release tags. [Details](docs/FAQ.md#obtainium).

### Privacy and limits

Ghost mode controls information visible to other users. It does not hide your connection or authorization from Telegram's servers. SIM activity diagnostics are disabled; automatic Google DNS and Google Maps requests are removed. Web pages and map providers can contact their own servers. [Network audit](docs/PRIVACY-NETWORK.md).

Anti-delete retains content the client has received: messages and files never received cannot be recovered. The client relies on a Telegram account and Telegram's servers. Ayuless is not affiliated with Telegram, AyuGram or Radolyn Labs.

There is no official F-Droid catalog release yet. Current APKs are published in GitHub Releases. [FAQ and catalog status](docs/FAQ.md#f-droid).

## Verify / Проверка

Download `SHA256SUMS.txt` beside the APK and run / Скачайте `SHA256SUMS.txt` рядом с APK и выполните:

```sh
sha256sum -c SHA256SUMS.txt
```

Release certificate SHA-256 / SHA-256 сертификата:

```text
16be2baa6910eac6c4b75aa6a2c2a29b38c1f82204e2ce7d8e55ba00971a628c
```

Each release includes `UPSTREAM.md` with the exact Telegram base commit. [Public certificate and signing guide](docs/RELEASE-SIGNING.md).

## Build / Сборка

```sh
git clone --branch v1.1.0 --depth 1 --recursive --shallow-submodules https://github.com/SU4G3/Ayuless.git
cd Ayuless
# Prepare API_KEYS, SDK/NDK, native sources and toolchains as described below.
Tools/native/build-prebuilts.sh
./gradlew :TMessagesProj_App:assembleAfatRelease
```

JDK 21, Android SDK 36, NDK 27.2.12479018. [Native build guide](docs/NATIVE.md) · [Development and CI](docs/DEVELOPMENT.md) · [Exact upstream base](distribution/telegram-upstream.json).

Output: `TMessagesProj_App/build/outputs/apk/afat/release/app.apk`. Local/CI test signing differs from the private release key. Native libraries and WidgetJS are built from pinned sources; clean-build reproducibility has not been independently established.

## Contribute / Участие

[Contribution guide](CONTRIBUTING.md) · [Crowdin translations](https://crowdin.com/project/ayuless) · [Translation guide](docs/TRANSLATING.md) · [Bug reports](https://github.com/SU4G3/Ayuless/issues/new?template=bug_report.yml) · [Private security reports](SECURITY.md) · [README and release format](docs/RELEASE-FORMAT.md)

## Credits and license / Благодарности и лицензия

Thanks to [Telegram](https://github.com/TelegramMessenger/Telegram-Android) for the upstream client, [AyuGram / Radolyn Labs](https://github.com/AyuGram) for feature inspiration, and [exteraless](https://github.com/exteraless) for the name idea. AyuGram-derived implementation code was removed and independently reimplemented from a written specification; historical Git commits still contain the former port. [Clean-room notes](docs/CLEANROOM-REMOVED.md).

Ayuless: [GPL-3.0-or-later](LICENSE). Telegram upstream: [GPL-2.0-or-later](LICENSE.GPL-2.0). Solar icons by 480 Design and R4IN80W: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). [Full credits](docs/CREDITS.md) · [Resource audit](docs/LICENSE-AUDIT.md).
