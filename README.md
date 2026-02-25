# Zavi Store

Daraz-style product listing app using [FakeStore API](https://fakestoreapi.com/).

## How to run

This project uses [FVM](https://fvm.app/) (Flutter Version Management) with Flutter **3.38.5**.

```bash
fvm install 3.38.5
fvm use 3.38.5
fvm flutter pub get
fvm flutter run
```

Or without FVM:

```bash
flutter pub get
flutter run
```

Login: username `mor_2314`, password `83r5^_` (already filled in)

## Architecture notes

**1. Horizontal swipe** — `TabBarView` handles tab switching. Flutter's gesture
arena figures out if the drag is horizontal (switch tab) or vertical (scroll).
No custom gesture code needed.

**2. Vertical scroll owner** — `NestedScrollView` coordinates everything.
Outer scroll collapses the header, inner scroll moves through the product list.
Feels like one scroll to the user.

**3. Limitations** — You have to scroll all the way to the top before
pull-to-refresh kicks in (same behavior as Daraz and YouTube).
NestedScrollView internally uses multiple Scrollables, but they're coordinated
as one — this is Flutter's recommended pattern for sticky-tab layouts.
