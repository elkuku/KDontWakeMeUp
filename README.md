# KDontWakeMeUp

A small Android app that answers one question: can I call now, or is it the
middle of the night over there? On the phone it is called **Llámame**.

## What it shows

One 24-hour analog dial, with 24 at the top and 12 at the bottom. The blue part is
night (20:00 to 8:00), the yellow part is day. There are no minute or second hands,
only one hour hand for each of two time zones, told apart by the face at its end:

| Face | Time zone | Summer time |
|---|---|---|
| `assets/faces/gmt_plus_1.png` | GMT+1 | Yes, by the European rules |
| `assets/faces/gmt_minus_5.png` | GMT-5 | No |

The message follows GMT-5 time:

| Time at GMT-5 | Message |
|---|---|
| 20:00 to 8:00 | 😴 🛌 Estoy durmiendo |
| 8:01 to 19:59 | 😀 📞 Llámame! |

Both times are calculated from UTC, so the phone's own time zone doesn't matter.
The app asks for no permissions and works offline.

## Build and install

You need [Flutter](https://docs.flutter.dev/get-started/install) and an Android
phone with USB debugging turned on.

```bash
flutter devices          # shows the id of your phone
./build.sh <device-id>   # builds the release APK and installs it
```

Without an id, `build.sh` installs on the author's phone.

Release builds are signed with the key described in `android/key.properties`, which is
not in the repository. Without that file they are signed with your debug key, which is
fine for your own phone. To use your own key, create the file with these entries:

```properties
storeFile=/path/to/your-key.jks
storePassword=...
keyAlias=...
keyPassword=...
```

Run the checks with:

```bash
flutter analyze
flutter test
```

## Make it yours

- **Faces:** replace the two files in `assets/faces/` with square pictures. They are
  cropped to a circle.
- **Night hours and time zones:** `lib/zone_time.dart`
- **Message:** `lib/call_message.dart`
- **App name:** `android:label` in `android/app/src/main/AndroidManifest.xml`
- **App icon:** the `ic_launcher` files in `android/app/src/main/res/mipmap-*`

## License

[WTFPL](LICENSE)
