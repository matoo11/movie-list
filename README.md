# Movie List

A Flutter app that shows movies from a JSON file.
The home page shows the movies from the highest to the lowest rating, you can search them by name, and tap one to see more about it.

## How to run

You need [Flutter](https://docs.flutter.dev/get-started/install) installed (made with Flutter 3.47).
Check it works with:

```
flutter doctor
```

Then clone the repo and get the packages:

```
git clone https://learn.reboot01.com/git/alimahdi/movie-list.git
cd movie-list
flutter pub get
```

You need internet when running the app, because the posters are loaded from the links in `movies.json`.

### Windows

The `windows` folder is already in the repo, so just run:

```
flutter run -d windows
```

### Other devices (Android, iOS, web, macOS, Linux)

Only the Windows folder is in the repo to keep it small.
To add the folder for your device, run this once inside the project:

```
flutter create --platforms=android,ios,web,macos,linux .
```

Don't forget the `.` at the end. It only adds the missing folders, it does not change the code in `lib`.

Then run it on the device you want:

| Device | Command |
|--------|---------|
| Android emulator or phone | open the emulator or plug in the phone, then `flutter run` |
| iPhone or iOS simulator (Mac only) | open the simulator or plug in the phone, then `flutter run` |
| Chrome | `flutter run -d chrome` |
| macOS (Mac only) | `flutter run -d macos` |
| Linux | `flutter run -d linux` |

To see all the devices you have, run `flutter devices`, then use the id with `flutter run -d <id>`.
If more than one device is open, `flutter run` will ask you to pick one.

While the app is running, press `r` in the terminal for hot reload and `q` to quit.

## Project files

```
lib/
  main.dart          starts the app
  home_page.dart     movies grid, search bar, loads the JSON with FutureBuilder
  movie_page.dart    the page with the movie details
  poster.dart        shows the poster from the internet
  models/
    movie.dart       Movie class with fromJson
assets/
  movies.json        the movies data
```

## Audit

### Functional

- **Does the app run without crashing?**
  Run it with the commands above.

- **Does the app home page contains movie icons?**
  Yes, every movie is a card with its poster.

- **Does every movie icon contain `name`, `image`, `genre`?**
  Yes, each card shows the poster, the name and the genre (and the rating).
  Some poster links in `movies.json` are broken (Vikings, Gotham, Narcos), so those cards show a movie icon instead.

- **Can you confirm that the app is displaying the top-rated movies with descending rating on the home page?**
  Yes, the movies are sorted from the highest rating to the lowest. You can see the rating with the star on each card.
  Movies with rating `N/A` in the JSON are at the end.

- **Can you confirm that by tapping on a movie, a new route with more detailed information regarding the tapped movie is displayed?**
  Yes, tapping a card opens the movie page.

- **Does the `movie page` display at least 5 parameters regarding the tapped movie?**
  Yes, it shows rating, year, released, runtime, genre, director, actors, language, country, awards and plot.

- **Does the `appbar` have the name of the movie and a back button?**
  Yes.

- **Is there a search-bar?**
  Yes, at the top of the home page.

- **Does the search bar only look for movies, by `movie name`, just like SQL's _ilike_ comparison?**
  Yes, it checks if the movie name contains the text and ignores upper and lower case.
  For example `vatar` or `VATAR` finds `Avatar`.

- **Widgets should not be overflowed. Is it the case in both routes?**
  Long names and genres are cut with `...` on the cards, and the movie page scrolls with a scroll bar.

### Bonus

The bonus features are not done in this version.

- Database instead of a JSON file: no
- Navigation transitions: no
- Back navigation: no
- Animated overscroll: no
