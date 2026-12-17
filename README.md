# KDontWakeMeUp

Shown on the phone as "Llámame".

A 24-hour analog clock with two hour hands, showing whether it is day or night
(20:00 to 8:00) in two time zones:

| Face | Time zone |
|---|---|
| `assets/faces/gmt_plus_1.png` | GMT+1, with European summer time |
| `assets/faces/gmt_minus_5.png` | GMT-5, without summer time |

Below the clock, a message follows GMT-5 time: "Estoy durmiendo" from 20:00 to 8:00,
"Llámame!" from 8:01 to 19:59.

To change a face, replace its file with a square picture. It is cropped to a circle.

`./build.sh` builds the app and installs it on the phone.
