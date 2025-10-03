# TheLibraryInfo

##

![](iconTheLibrary.png)

> Status of the app
> The app it still under development and many features are still incomplete

### Origin of the idea
The idea of this apps originate from the problem that Kitsu stopped updating its app and the website no longer allowed me to sign-in with the account method I used, which led to the complete loss of access to my library. 

The app it is being desined so that it connects to Shikimori GraphQL (Shiki API) to fetch and update anime data, and saves this information to the local storage (JSON) to ensure access and reliability even if an external service fails.


### Technologies
- Platform: iOS
- Language and UI: Swift, SwiftUI
- Integrations: Shikimori GraphQL (Shiki API)
- Persistence: Local JSON
- Architecture: MVVM 

### Purpose
The Library helps you track the anime you follow, see which episodes have aired and you haven’t watched yet, and discover new anime by genre—keeping your information organized and accessible.

### App Structure

#### Home
A top carousel shows the aired episodes from the anime you follow that you haven’t watched yet. Below it, genre sections let you explore new titles. Actions: mark episode as watched, open anime details, browse by genre.

![](inicio.png)

#### Calendar
The middle tab shows, by date, which anime or episodes air each day. It lets you filter by follow status and navigate across weeks/months. Actions: view upcoming releases, set local reminders, open episode details.

![](calendar.png)

#### Library (Profile)
A list of the animes you have marked organized by status: following, to watch, favorites, all, etc. The actions you can do are change an anime’s status, sort/filter, search your library, view basic progress metrics.

|![](favorites.png)|![](allAnimes.png)|![](finished.png)|
|:-:|:-:|:-:|

### User info, metrics, and maintenance
Profile with basic metrics (anime followed, episodes watched/pending). Local JSON storage with maintenance options: export/import, and clear local data if you need to reset the library.

### App status 

> App Status
> - Migration in progress from an API REST to Shikimori GraphQL.

