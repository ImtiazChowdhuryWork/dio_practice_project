# Dio Practice Project

This is my learning project. I am a student, and my goal is to **understand** how a real Flutter app is built, not just to make it run.

Tools used in this app: **Flutter**, **GetX**, **Dio**, **GetIt**, **GetStorage**, and **Clean Architecture**. You do not need to know these words yet. The classes below explain each one.

**How to use this file**

- [Learning Course](#learning-course): the list of all classes, in order
- [Hands-on Build](#hands-on-build-practice-task-manager-card-3): **where I am now**, building the practice Task Manager step by step
- [Class Notes](#class-notes): the lesson notes, added after each class
- [Reference Guide](#reference-guide): a quick look-up section for later

---

## Learning Course

**The rules of this course**

1. One class at a time. We only move on when the class makes sense.
2. Every class uses real files from this project.
3. For every new thing we ask four questions: **What is it? How does it work? Why does it work? Why was it done this way?**
4. Asking the same question again is fine. Going slow is the plan.

**Progress:** Classes 1 and 2 of 26 are done. Class 3 was started, then paused: I switched to the [Hands-on Build](#hands-on-build-practice-task-manager-card-3), which is where I continue. Status key: `Now` = current class, `Done` = finished, `-` = not started.

### Part 1: Getting the map

| # | Class name | Goal: after this class you can... | Files we use | Status |
|---|---|---|---|---|
| 1 | The Big Picture | Say what the app does and find the right folder | The `lib/` folder | Done |
| 2 | Dart Words You Will Keep Seeing | Read `class`, constructor, `final`, `Map`, factory, and `abstract` without fear | `practice_card_entity.dart`, `api_response.dart`, `sign_up_remote_datasource.dart` | Done |
| 3 | The Map: Layers and How Files Connect | See how every Sign Up file fits together, and who talks to whom | `lib/features/sign_up/` (deleted 2026-12-27; restore from git if needed) | Paused (see Hands-on Build) |
| 4 | Waiting in Code | Explain `Future`, `async`, and `await` | `lib/main.dart`, `lib/loading_screen.dart` | - |
| 5 | The Shopping List | Say what each package is for | `pubspec.yaml` | - |

### Part 2: How the app starts

| # | Class name | Goal: after this class you can... | Files we use | Status |
|---|---|---|---|---|
| 6 | The First Four Lines | Explain what happens before the first screen appears | `lib/main.dart` (`main()`) | - |
| 7 | What Is a Widget? | Read the widget tree in `main.dart` | `lib/main.dart` (`MyApp`, `GetMaterialApp`) | - |
| 8 | The Loading Screen | Follow how the app decides what to show first | `lib/loading_screen.dart` | - |
| 9 | Moving Between Screens | Explain how a screen name becomes a screen | `lib/routes/routes.dart`, `lib/shared/constants/app_list.dart` | - |

### Part 3: GetX, using the simplest feature

| # | Class name | Goal: after this class you can... | Files we use | Status |
|---|---|---|---|---|
| 10 | How the Screen Updates | Explain `.obs` and `Obx` | `lib/features/counter/` | - |
| 11 | How a Page Finds Its Controller | Explain `Binding` and `GetView` | `counter_binding.dart`, `counter_page.dart` | - |

### Part 4: Saving data and sharing objects

| # | Class name | Goal: after this class you can... | Files we use | Status |
|---|---|---|---|---|
| 12 | Saving Data on the Phone | Explain why GetStorage survives an app restart | `lib/core/constants/app_constants.dart`, `helper_methods.dart` | - |
| 13 | Dependency Injection, the Idea | Explain the problem DI solves, with no tools at all | Plain examples | - |
| 14 | The DI Setup, Line by Line | Read `diSetup()` and say why the order matters | `lib/core/di/injection_container.dart` | - |

### Part 5: Talking to a server

| # | Class name | Goal: after this class you can... | Files we use | Status |
|---|---|---|---|---|
| 15 | What Is an API? | Explain URL, request, response, JSON, and status code | `lib/core/constants/api_constants.dart` | - |
| 16 | The Dio File | Explain every line of the Dio setup | `lib/core/network/dio_client.dart` | - |
| 17 | The Interceptor and the Token | Explain how the token is added to every request | `lib/core/network/api_interceptor.dart` | - |

### Part 6: Clean Architecture, using Sign Up

| # | Class name | Goal: after this class you can... | Files we use | Status |
|---|---|---|---|---|
| 18 | Why Three Layers? | Name the layers and say why they exist | `lib/features/sign_up/` | - |
| 19 | The Domain Layer | Explain entity, repository contract, and use case | `sign_up/domain/` | - |
| 20 | The Data Layer | Explain model, `fromJson`, data source, and repository impl | `sign_up/data/`, `lib/core/network/api_response.dart` | - |
| 21 | The Presentation Layer | Explain how the page and controller work together | `sign_up/presentation/` | - |
| 22 | The Full Trip | Follow one tap from the button to the server and back | All Sign Up files | - |
| 23 | When Things Go Wrong | Explain how an error travels up to the snackbar | `lib/core/errors/`, Sign Up data source and controller | - |

### Part 7: Your turn

| # | Class name | Goal: after this class you can... | Files we use | Status |
|---|---|---|---|---|
| 24 | Spot the Difference | Compare Sign In with Sign Up and find what is missing | `lib/features/sign_in/` | - |
| 25 | Finish Sign In Yourself | Fix Sign In with your own hands | `lib/features/sign_in/` | - |
| 26 | Build Your Own Feature | Build a small new feature from an empty folder | A new folder in `lib/features/` | - |

## Hands-on Build: Practice Task Manager (card 3)

After Class 2, learning the layers from theory felt like too much. So we switched to **building** a sign-up feature myself, one small step at a time. A new idea is only added when my code actually needs it.

- **My code:** the `lib/practice/` folder was **deleted on 2026-12-27** for a fresh start (it was never in git, so it cannot be restored). The steps below are the history of what was built there.
- **The approach I chose:** *messy first, then clean.* First everything goes in the controller, so it works and I can see it. Then I move pieces into `data/` and `domain/` one at a time, and see **why** each folder exists.
- **The rule:** learn just enough of a tool at the moment the code needs it. Never two new things at once.

### Fresh start (2026-12-27)

The practice app was cleared so we can build again from zero, one step at a time.

- **Deleted:** `lib/practice/` (all practice pages and features), and the main project's `lib/features/counter/`, `lib/features/sign_in/`, and `lib/features/sign_up/` (these are in git, so `git restore` brings them back).
- **Kept:** `lib/core/` (Dio client, error classes, storage setup), `lib/features/home/`, `lib/features/welcome/`, `main.dart`, and `lib/routes/routes.dart` (now only Welcome `/` and Home `/home`).
- **Home** has an empty card list now (`AppList.learningList = []`).
- **Welcome** is registered as `/` but never opened. The app starts on `Loading`, which goes to Home. Open question: should Welcome be the first screen for logged-out users?
- The phone app was reinstalled, so its saved storage is empty.

### The project: a Team Task Manager (decided 2026-11-18)

Card 3 grows into one big app, like a small Trello, built with clean architecture. Each level adds one kind of difficulty:

1. Login (done) + a NavBar with 4 tabs (Dashboard, Projects, My Tasks, Profile) + list my tasks
2. Create / edit / delete tasks (POST, PATCH, DELETE)
3. Pagination + search + filters
4. Projects and members, roles
5. File attachments with upload progress
6. Offline cache, instant updates, automatic token refresh

### Folder structure (the same for EVERY feature)

```
lib/practice/<feature>/
├── data/                    ← talks to the OUTSIDE world (server, storage)
│   ├── model/               ← classes that read JSON: fromJson / toJson
│   ├── datasource/          ← the code that actually calls Dio / GetStorage
│   └── repository/          ← keeps the domain's promise; turns models into entities
├── domain/                  ← the app's pure rules: no Dio, no Flutter, no JSON
│   ├── entity/              ← clean business objects (Task, User)
│   ├── repository/          ← the "promise": an abstract class saying WHAT can be done
│   └── usecase/             ← one action each: SignIn, GetMyTasks, DeleteTask
└── presentation/            ← what the user SEES and TOUCHES
    ├── binding/             ← tells GetX which controller to create for a page
    ├── controller/          ← state (.obs) + logic for one page
    ├── page/                ← a full screen with its own route
    ├── widget/              ← smaller UI pieces used by pages (a task card, a tab)
    └── model/               ← UI-only helper classes (e.g. PracticeNavTab: title + icon + screen)
```

- A **data model** (in `data/model/`) knows the server's JSON. A **UI model** (in `presentation/model/`) only helps the screen. Same word, different jobs.
- A folder is created when its first file arrives, but this map never changes.
- **Naming:** the file name is the class name in snake_case (`PracticeSignUpController` → `practice_sign_up_controller.dart`). Classes keep the `Practice` prefix so they never clash with the main project's classes. Pages end in `Page` / `_page.dart`.
- **JSON model names:** `Practice` + `<Feature>` + `<what the object holds>` + `Model`. The whole reply is always `...ResponseModel`. Examples: `PracticeAuthResponseModel`, `PracticeAuthTokenModel`, `PracticeAuthUserModel`, `PracticeProfileResponseModel`, `PracticeProfileUserModel`.
- **A feature is a business area, not a screen.** Sign in, sign up, forgot password and logout are pages of ONE feature: `auth/`. Others: `splash/`, `bottom_nav_bar/`, `task/`, `project/`, `profile/`.
- **When a folder grows (e.g. `model/`):** files shared by several flows stay at the top; files used by only ONE flow go in a subfolder named after that flow (`model/forgot_password/...`). Name files with the flow as a prefix (`forgot_password_request_model.dart`). Find any file with **Ctrl+P**.
- How a request flows: `page → controller → usecase → repository (domain promise) → repository (data) → datasource → Dio → server`, then `model → entity` on the way back.

### Checklist: starting a practice session

| # | What | Command or action |
|---|---|---|
| 1 | **Start the API server** (keep this terminal open) | `cd "I:\Flutter Projects\Practice Project For Santo\API"` then `go run main.go` |
| 2 | **Connect the phone to the server through the USB cable** (repeat after unplugging) | `adb reverse tcp:8081 tcp:8081` |
| 3 | **Run the app on the phone** | `flutter run -d 2b3097b6` (in the terminal: `r` = hot reload, `R` = restart, `q` = quit) |
| 4 | **Test the API by hand** (optional) | Postman → collection "Practice API" (`postman_collection.json` in the API folder) |

Test accounts (password for all: `secret123`): `rahim.practice1@mail.com`, `santo@example.com`.

### Progress (history: this code was deleted on 2026-12-27)

| Step | What I built | New thing I learned | Status |
|---|---|---|---|
| 1 | The screen: 3 boxes, eye button, Sign Up button | Widgets, `GetView`, `.obs` + `Obx` | Done |
| 2 | Open it from Home | Binding, route, card in `AppList` | Done |
| 4a | The button reads the boxes | `controller.text`, `signUp` vs `signUp()` | Done |
| 4b | Send the boxes to the server | **Dio**, `async` / `await` | Done |
| 4c | Show the server's error message | `try` / `catch`, `?.` | Done |
| 4d | Spinner, and block double taps | `isLoading.obs`, `finally` | Done |
| 4e | Turn the reply into objects: 3 models (user, auth data, response) | Models with `fromJson`, one calling another | Done |
| 4f | Save the token on the phone | GetStorage (init, write, read, remove), `onInit()`, `Checkbox`, test cases | Done |
| 5a | Practice **Sign In** page (my own idea): screen, binding, route, links between the two pages | Route names start with `/`, `Get.offNamed` | Done |
| 5b | Sign In talks to `POST /api/login` and saves the tokens + email (I wrote it myself) | Same pattern as sign-up, own 3 models | Done |
| 5c-1 | "Remember Me" checkbox that ticks and unticks | `Obx` + `value: controller.rememberMe.value` | Done |
| 5d | **Splash (gate) page**: card 3 → token saved? → NavBar, otherwise → Sign In | `onReady()`, `Get.put` vs `Get.lazyPut`, controllers are disposed with their route | Done |
| 5e | **Tidy-up**: `auth/` feature (sign in + sign up together), 6 duplicate models merged into 3, every file named after its class | A feature = a business area; folder and naming rules | Done |
| 6 | **NavBar** with 4 tabs (Dashboard, Projects, My Tasks, Profile), each tab its own feature | `BottomNavigationBar`, `RxInt`, `.map(...).toList()`, `type: fixed`, tab controllers registered in the NavBar binding | Done |
| 7a | **Profile page design** (header, stats card, menu sections) | `Stack` + `Positioned`, widgets with parameters, private `_` widgets | Done |
| 7b | Profile shows the real user from `GET /api/profile` | **`Authorization: Bearer <token>` header**; public vs protected endpoints | Done |
| 7c | **Log out** (`POST /api/logout`, then remove keys, then Sign In) | `finally` for clean-up, clean up **before** navigating, `await` only Futures | Done |
| 5c-2 | Sign In opens with the email filled in when "Remember Me" was ticked | `onInit()` + `box.read<bool>` + `emailController.text` | Done |
| **7d** | **Profile call in Clean Architecture**: entity ✅ → repository (promise) ✅ → datasource ✅ → repository impl ✅ → usecase → controller + binding | `abstract class`, `implements`, model vs entity, `throw ServerException` | **In progress (4 of 6)** |
| Later | Tasks API (Level 1: list my tasks), shared Dio + interceptor, GetIt, automatic token refresh | One piece at a time | - |

### The practice API (my own server)

A small Go server with an SQLite database, at `I:\Flutter Projects\Practice Project For Santo\API` (its README has every reply). Every reply has the same outer shape:

```
SUCCESS                          FAILURE
{                                {
  "success": true,                 "success": false,
  "message": "...",                "message": "...",
  "data": { ... }                  "errors": { "field": "problem" }
}                                }
```

| Method | Address | Send | Success |
|---|---|---|---|
| POST | `/api/signup` | `name`, `email`, `password` | 201: tokens + user |
| POST | `/api/login` | `email`, `password` | 200: tokens + user |
| GET | `/api/profile` | header `Authorization: Bearer <access_token>` | 200: user |
| POST | `/api/refresh` | `refresh_token` | 200: a new pair of tokens |
| POST | `/api/logout` | `refresh_token` | 200 |

- **Access token:** lasts 15 minutes, and is sent with every protected request.
- **Refresh token:** lasts 7 days. It is used only to get a new access token (each one works once), and logout cancels it.

### Step notes (history: this code was deleted on 2026-12-27)

#### Steps 1 and 2: the screen, and opening it

Each piece is one link in a chain. If one link points to the wrong place, the chain breaks, and Dart does **not** show a red underline:

```
card 3 (AppList) ──route name──► GetPage (routes.dart) ──binding──► PracticeSignUpBinding
   ──Get.lazyPut──► PracticeSignUpController ◄── found by GetView in PracticeSignUpPage
```

- `Get.lazyPut(() => PracticeSignUpController())` saves the **instructions**. The controller is made the first time the page asks for it.
- A binding only imports what its controller needs. Mine needs nothing, so there is no `locator` and no use case (yet).
- Adding an `AppBar` gives the back arrow for free.

#### Step 4a: the button reads the boxes

```dart
final String name = nameController.text.trim();   // what the user typed, without extra spaces
```

**The `()` rule** (I made this mistake twice):

| Written | Meaning |
|---|---|
| `signUp` or `trim` | The function itself, like a doorbell nobody pressed |
| `signUp()` or `trim()` | Run it now and get the result, like pressing the doorbell |

`onTap: controller.signUp` (no brackets) hands the function over, to run later on tap. Inside `{ }`, write `controller.signUp();`.

#### Step 4b: Dio

- **Request** = address + method (`POST`) + body (a Map). **Response** = status code + body.
- Dio needs **no setup in `main.dart`**: only `dio: ^5.9.2` in `pubspec.yaml` and `import 'package:dio/dio.dart';`. (GetStorage does need setup, because it must open a file first.)
- `await` = "wait here for the answer". A function that uses `await` is marked `async` and returns a `Future`.
- `response.data` is Dio's name for the **whole reply body**. The server's own `"data"` key is inside it: `response.data['data']['user']['name']`. It is the same word chosen by two different people.
- `'${response.statusCode}'` needs `{ }` because of the dot. `'$name'` does not.

#### Step 4c: errors

- For a status of 400 or more, Dio **throws an exception**. The function stops, and the lines after the `await` never run.
- `try { } on DioException catch (e) { }` catches it.
- `e.response?.data['message']` is the server's message. `?.` = "only continue if it is not null".
- `e.response == null` means there was **no reply at all** (the server is off, or the cable is unplugged).

#### Step 4d: loading

- `final isLoading = false.obs;` **`final` locks WHICH box. `.value` changes what is INSIDE the box.** `Obx` keeps watching the same box, so it must never be replaced.
- `finally { isLoading.value = false; }` always runs, after success **or** an error.
- `isLoading` shows the animation, and `isDisabled` blocks a second tap.

#### Step 4e: models (boxes inside boxes)

The reply is 3 Maps, one inside another, so there are 3 model classes in `lib/practice/sign_up/data/`:

```
PracticeSignUpResponseModel   { success, message, data }        practice_sign_up_response_model.dart
  └─ data: PracticeSignUpAuthDataModel { accessToken, refresToken, tokenType, expiresIn, user }
       └─ user: PracticeSignupUserModel { id, userName, email }  practice_signup_user_model.dart
```

- A field's type can be **my own class** (`final PracticeSignupUserModel user;`). That is how a box holds a box.
- One `fromJson` hands the inner Map to the next one: `PracticeSignupUserModel.fromJson(json['user'] as Map<String, dynamic>? ?? {})`. **One call at the top builds all three.**
- **The field name is my choice. The JSON key must match the server exactly.** (I wrote `json['userName']`, but the server key is `name`, so the name came out empty, with no error. The test with real server data caught it.)
- In the controller: `final result = PracticeSignUpResponseModel.fromJson(response.data as Map<String, dynamic>);` then `result.data.user.userName`. Now VS Code checks every name.
- These models are for **success** replies. Errors still go to `catch`.
- To rename a field everywhere at once: click it, press **F2**, type the new name.

#### Step 4f: GetStorage, the phone's notebook

- A normal variable is gone when the function ends or the app closes. **GetStorage** saves to a file on the phone (`GetStorage.gs`), which survives a restart.
- Setup: `await GetStorage.init();` in `main.dart` opens the file first. Then `final box = GetStorage();`.
- `box.write(label, value)` · `box.read<String>(label) ?? ''` · `box.remove(label)`. Keep the labels in variables, so there are no typos.
- `onInit()` runs automatically when the controller is created. `@override` + `super.onInit()` come first.
- **Never save the password**: the file is plain and readable (it was read over USB in seconds). Apps keep **tokens**, not passwords.
- The checkbox detour: "Keep me signed in" / "Remember me" belongs on the **Login** page, not Sign Up. Sign-up always saves the tokens, like the main project does.
- **Test cases** (9 cases: ticked, unticked, restart, error) caught a real bug: the screen and the phone disagreed (the name was shown although nothing was saved).

#### Step 5: the practice Sign In page

- Files: `lib/practice/sign_in/` with `presentation/{page, controller, binding}` and `data/` (3 models: response → auth data → user).
- Mistakes I made and fixed: the binding lazyPut'ed the binding itself instead of the controller; the folder typo `presentaiton`; a route that didn't exist (build error "Member not found"); a route name without the leading `/` (red screen at app start); swapped button/link labels. Rule: **the button says what this page does, the link says where it goes.**
- `signIn()` bugs found in review: the URL was copied as `/api/signup` (the server replied "Name is required"), and there was no `finally`, so the button would spin forever. A top-level `user` field in the response model was removed: in the real reply the user is **inside** `data`.
- Tested on the phone: wrong password → "Invalid email or password" and nothing saved; correct password → "Data Saved Successfully" and storage holds the new tokens, `Santo` and the email.
- Remember Me checkbox: with `value: false` it never ticked (the controller changed, the screen didn't). Fix: `Obx(() => Checkbox(value: controller.rememberMe.value, ...))`. **`.obs` announces a change, `Obx` listens and redraws: you need both.**

#### Step 5d: the splash (gate) page

- `lib/practice/splash/`: the controller's `onReady()` reads `practice_access_token` as a `String?`: `if (token != null && token.isNotEmpty)` → `Get.offNamed(NavBar)`, otherwise → `Get.offNamed(Sign In)`. `offNamed` removes the splash page, so Back goes to Home.
- **`onInit()`** = the controller was just made (prepare data). **`onReady()`** = the page is on screen (navigate, snackbars).
- Bugs I fixed: I used the main project's `Loading()` widget (it navigates to Home by itself) → `CircularProgressIndicator()`. `'practiceAccessToken'` **in quotes** is just text, not my variable → the real key is `'practice_access_token'`. `!` crashes on `null` → check `!= null`.
- **`Get.lazyPut(() => X())` = a recipe** (built when someone asks). **`Get.put(X())` = the finished cake** (built now). `Get.put(() => X())` stores the recipe itself, so no controller is ever made. A splash page uses `Get.put`, because nobody "asks" for its controller.
- **Disposal:** a controller made by a route's binding is deleted when that route leaves the stack (GetX "SmartManagement"). Another `lazyPut` of the same class while one exists is ignored, so both places share **one** controller.

#### Step 5e: tidy-up (folders and names)

- Sign in + sign up became **one feature**, `auth/`. The 6 models were really 3 (the server sends the same reply for login and signup): `PracticeAuthResponseModel`, `PracticeAuthTokenModel`, `PracticeAuthUserModel`, all with safe values (`as String? ?? ''`).
- After renaming files, VS Code updates the imports a few seconds later. Rename **inside VS Code** and click **Yes**.

#### Step 6: the NavBar

- Tapping a tab does **not** navigate: one page, one route, the body changes (like a TV changing channel). `final RxInt selectedTabIndex = 0.obs;` + `Obx` around the body and the bar.
- `PracticeNavTab { title, icon, page }` (a UI model in `presentation/model/`) keeps each tab's 3 things together. `tabsList.map((tab) => BottomNavigationBarItem(...)).toList()` builds the bar from the same list.
- With 4+ items Flutter uses the "shifting" style: white on white, the bar looked empty. Fix: `type: BottomNavigationBarType.fixed`. Colours: `selectedItemColor`, `unselectedItemColor`, `backgroundColor`.
- Tab pages are not routes, so their own bindings never run → their controllers are registered in the **NavBar** binding.

#### Step 7: the Profile tab and Log out

- **Public vs protected endpoints:** signup/login (and refresh/logout, which send the refresh token in the body) are public. Anything about **"me"** needs `options: Options(headers: {'Authorization': 'Bearer $token'})`. The server's `AuthMiddleware` guards those routes; without a valid token → 401.
- Profile bugs I fixed: `getProfileDataApi()` was never called (no `onInit`); the key `'access_token'` belongs to the main project; the model skipped the `data → user` level, so the name was silently `''`.
- The access token lasts **15 minutes**. After that Profile shows "?" and the 401 message. For now: Log out → Sign In. Automatic refresh is Level 6.
- Log out (`PracticeSignOutController` in `auth/`, registered in the NavBar binding, found with `Get.find`): read the refresh token → `POST /api/logout` → in **`finally`**: remove the access token, refresh token and name (the email only when Remember Me is not `true`), `isLoading = false`, and **last** `Get.offNamed(Sign In)`. Navigating earlier would dispose the controller mid-way.
- Bugs I fixed: the URL was `/api/login` again; an email (text) was used as `true/false`; the Remember Me check was backwards (a confusing name, `shouldEmailRemove`, hid it).
- **`await` only things that return a `Future`.** `box.write`/`box.remove` save a file (Future). `box.read` reads memory (no Future). Hover over a method to check.
- Remember Me: `onInit()` in the sign-in controller reads `practice_remember_me`; if `true` it sets `emailController.text` and ticks the box. Tested: ticked → log out → email filled in; unticked → empty.

#### Step 7d: Clean Architecture (the profile call)

**The 3 groups, in my own words:**
- **Presentation** shows things (the page, the controller, `.obs`, `isLoading`, snackbars).
- **Domain** says **what** the app needs ("a profile with a name and an email"). It knows nobody: no Dio, no JSON, no GetStorage.
- **Data** goes to the server, gets the data, and hands it over **in the shape the Domain asked for**.
- **The controller only talks to the Domain.** It never calls Data or Dio.
- The **request** goes down (screen → controller → domain → data → server). The **answer** comes back up (JSON → model → entity → `.obs` → screen).
- Phone-charging picture: the phone (presentation) plugs into the **socket** (domain promise). Behind the wall the power can come from the grid, the IPS or solar (data). Changing the power source never changes the phone.

**The files (in `lib/practice/profile/`):**

| # | File | Group | Job | Status |
|---|---|---|---|---|
| 1 | `domain/entity/practice_profile_entity.dart` | Domain | the shape the app needs: `userName`, `userEmail` (no `fromJson`, no imports) | Done |
| 2 | `domain/repository/practice_profile_repository.dart` | Domain | the **promise**: `abstract class` with `Future<PracticeProfileEntity> getProfile();` (no body) | Done |
| 3 | `data/datasource/practice_profile_remote_datasource.dart` | Data | token + Dio GET + JSON → **model**; turns `DioException` into `ServerException` (`throw`) | Done |
| 4 | `data/repository/practice_profile_repository_impl.dart` | Data | **keeps the promise** (`implements`): asks the datasource, turns the **model into the entity** | Done |
| 5 | `domain/usecase/practice_get_profile_usecase.dart` | Domain | the one action the controller calls: "get my profile" | **Next** |
| 6 | controller + binding | Presentation | controller calls the usecase (keeps `isLoading`, `try/catch ServerException/finally`); the binding builds the chain | - |

**What I learned along the way:**
- **Entity ≠ API response.** The entity holds what the app **needs**. I left `id` out because nothing uses it yet (one line to add later). Entity field names are my choice; only the model must match the JSON keys.
- **`abstract class`** = a list of *what*, with no *how* (`;` instead of `{ }`). It can't be created directly.
- **`implements`** = "I keep every promise of that abstract class". A typo (`getProfle`) gave two messages: *"Missing concrete implementation of getProfile"* and *"doesn't override an inherited method"*. Dart checks the promise for me.
- The repository impl is **handed** its datasource in the constructor (it doesn't create it). The binding will do that.
- **`return`** hands back an answer; **`throw`** raises an error that travels up until someone `catch`es it. Every path of a function that promises a value must end in `return` or `throw` (otherwise: *"The body might complete normally, causing 'null' to be returned"*).
- `isLoading` and `finally` stay in the **controller**: they are about the screen.
- While the pieces are being built, the controller is an empty shell, so **Profile shows "?" until step 6 is done**. That is expected.

### Bug fixed along the way: the blank Home cards

The Home cards showed no text. `14.sp` = 14 × (screen width ÷ 440). The app drew Home before it knew the screen size (0), so the size was 0. `static final` text styles keep their **first** value forever. The fix, in `main.dart`, is `ensureScreenSize: true` ("wait for the real screen size before drawing").

### To do first next time (updated 2026-12-27: fresh start)

1. Start the app on the phone (`flutter run -d 2b3097b6`). It shows Home with no cards. Start the API only when a step needs it (`go run main.go` in the API folder, then `adb reverse tcp:8081 tcp:8081`).
2. Decide with the user what to build first. Each step: the user writes the code, we check it, then we test on the phone.
3. Open question: should the Welcome page be the first screen for logged-out users?

**Old list (before the fresh start, no longer valid):**

1. Start the API in my own terminal (`go run main.go` in the API folder), connect the phone, `adb reverse tcp:8081 tcp:8081`. The phone is **logged out**: sign in as `santo@example.com` / `secret123` (the email is already filled in).
2. **Warm-up (2026-12-05 plan):** walk through what the current get-profile setup does, file by file (page → controller → repository promise → repository impl → datasource → `ServerException`), and the folder structure of `lib/practice/profile/`. (Dart basics were reviewed again on 2026-12-05; the Flutter UI review comes later.)
3. **Step 7d, file 5: the usecase** `profile/domain/usecase/practice_get_profile_usecase.dart`. It holds the **promise** (`PracticeProfileRepository`, handed in through the constructor) and has one method that asks it for the profile.
4. **File 6:** the controller gets the usecase, calls it in `getProfileDataApi()` (keep `isLoading`, catch `ServerException`, `finally`), and the binding builds the chain: datasource → repository impl → usecase → controller. Then test on the phone: Profile shows Santo again.
5. (Small leftovers) unused imports in the profile controller (`dio`, the response model, `get_storage`); one relative import in the repository impl; `practice_profile_user.dart` → `practice_profile_user_model.dart`; `PracticeProfileAuthDataModel` → `PracticeProfileDataModel`; unused `text_styles.dart` import in the NavBar page; rename `my_tasks/` → `task/` and `projects/` → `project/` and delete their empty `data/`/`domain/` folders.
6. Later: the sign-in and sign-up controllers still repeat the storage labels and `saveUserData` (a lesson in moving shared code into one place).

---

## Class Notes

### Class 1: The Big Picture

**Goal:** Say what this app does, and know which folder to open.

#### What does the app do today?

1. You open the app, and it shows a **Home** screen with two cards.
2. Card 1 opens a **Counter**: tap the + button and the number goes up.
3. Card 2 opens **Sign Up**: you type your name, email, and password.
4. The app sends those details to a **server**.
5. The server sends back a **token**, which is like a pass that proves who you are.
6. The app saves the token on the phone and goes back to Home.

Each card is one thing being practised. That is why the app is so small. The goal of this project is to learn, not to sell an app.

#### Two separate programs

```
   YOUR APP                         THE SERVER
   (this project)                   (NOT in this project)

   Shows screens      -- request -->    Checks the data
   Collects input                       Saves the account
   Saves the token    <-- response --   Sends back a token
```

The server is a different program. The Counter works without it. Sign Up needs it to be running.

#### The outside of the project

| Name | What it is | Will you edit it? |
|---|---|---|
| `lib/` | All of your Dart code | Yes, almost all of your work is here |
| `pubspec.yaml` | The list of packages the app uses | Sometimes |
| `assets/` | Images, icons, fonts | Sometimes |
| `test/` | Automatic tests | Later |
| `android/`, `ios/`, `windows/`, `macos/`, `linux/`, `web/` | Helper code so the app can run on each platform | Almost never |

Remember your CMake problem? CMake belongs to the `windows/` folder. It was never about your Dart code.

#### The inside of `lib/`: think of a shopping mall

| Folder | In the mall | What it really holds |
|---|---|---|
| `main.dart` | The front door | The place where the app starts |
| `loading_screen.dart` | The reception desk | The first check when the app opens |
| `routes/` | The mall map | The list of all screens and their names |
| `features/` | The shops | One folder for each part of the app |
| `core/` | Electricity and water | Tools everything needs, like Dio |
| `shared/` | Benches used by everyone | Buttons and lists used by many screens |
| `localization/` | Signs in two languages | English and Korean text |
| `gen/` | Printed by a machine | Made automatically, so **never edit by hand** |
| `bindings/` | A spare room | App-wide setup, empty for now |

The shops inside `features/` are `counter`, `home`, `sign_in`, `sign_up`, and `welcome`.

#### Why was it done this way?

If everything about Sign Up is in one folder, you always know where to look. If something breaks in Sign Up, you open `features/sign_up/`. You do not search the whole project.

Things that **many** shops need live outside the shops, in `core/` and `shared/`. This way we write them once, not five times.

**The one sentence to remember:** a part of the app goes in `features/`, and a tool shared by many parts goes in `core/` or `shared/`.

#### Check yourself

1. You want to change the words "Create Account" on the Sign Up screen. Which folder do you open?
2. You want to change the server address. Is that in `features/` or `core/`?
3. Why should you never edit a file in `gen/` by hand?

<details>
<summary>Show answers</summary>

1. `lib/features/sign_up/`. The file is `presentation/pages/sign_up_page.dart`.
2. `core/`, because every feature uses the same server. The file is `core/constants/api_constants.dart`.
3. A machine makes those files, so it can overwrite your change the next time it runs.

</details>

### Class 2: Dart Words You Will Keep Seeing

**Goal:** Read `class`, object, `final`, constructor, `Map`, factory, and `abstract` without fear.

This class had three parts. It took longer than planned because of good questions, and those questions are written into these notes.

#### Part 1: class, object, `final`, constructor

File: `lib/features/home/domain/entities/practice_card_entity.dart`

```dart
class PracticeCardEntity {
  final int serialNumber;
  final String title;
  final String routingConstant;

  const PracticeCardEntity({
    required this.serialNumber,
    required this.title,
    required this.routingConstant,
  });
}
```

| Word | Simple meaning |
|---|---|
| `class` | A **blank form**: it says which boxes exist, but holds no data |
| object | One **filled-in copy** of the form. One class can make many objects |
| `final` | Written in **pen**: the box is filled once and never changes |
| constructor | The way to **fill in the form** and make an object |
| `required` | You **must** give this value. If you forget it, you get a red error before the app runs |
| `this.title` | "Put the value I was given into my `title` box" |

In the app, `PracticeCardEntity` is one class, and there are two objects: the Counter card and the Sign Up card (see `lib/shared/constants/app_list.dart`).

**Why `required`?** A mistake is easier to fix when it shows up right away as a red underline, while you write the code. Otherwise a user might find it later as a blank card.

#### Part 2: `Map`

A `Map` stores **key and value** pairs, like a cabinet with a label on each drawer.

```dart
final user = {'name': 'John', 'role': 'customer'};
user['role']   // 'customer'
user['age']    // null: no drawer with that label, and NO error
```

- `Map<String, dynamic>` means the keys are text, and the values can be any type.
- A **missing key gives `null`, not an error**. A typo like `json['emial']` fails silently.
- Keys are exact: `'data'`, `'Data'`, and `'datta'` are three different keys.

| | Class | Map |
|---|---|---|
| Boxes | Fixed, decided in advance | Any label can appear |
| A typo | Red error straight away | Silent `null` |
| Best for | Data inside the app | Data travelling to and from a server |

**Why the app uses both:** data from the server arrives as a Map, and the app turns it into an object quickly, so the rest of the code gets the safety of a class.

#### `fromJson` and the factory constructor

File: `lib/core/network/api_response.dart`

```dart
factory ApiResponse.fromJson(Map<String, dynamic> json) {
  return ApiResponse(
    success: json['success'] as bool? ?? false,
    data: json['data'],
    error: json['error'] as String?,
  );
}
```

**The whole trip, in my own words:** the server's reply gives a Map. The data source passes that Map to `ApiResponse.fromJson()`. The Map goes to the factory in `api_response.dart`, where the conversion happens at `return`. An object comes back, and `apiResponse` holds it.

```
Server sends TEXT
   │  conversion 1: Dio (a package)
   ▼
MAP in response.data
   │  conversion 2: fromJson (code WE wrote)
   ▼
OBJECT in apiResponse
```

The most important facts:

1. **`fromJson` is not built into Dart, and it does not come from Dio.** It is written by hand inside each class that needs it. This project has 4 of them: `ApiResponse`, `AuthResponseModel`, `SignedUpUserModel`, and `UserModel`.
2. **There is no "main" `fromJson`.** Each one is complete on its own, and reads its own class's boxes. `fromJson` is just the name most developers agree to use.
3. **It converts once.** The calling line sends the Map, the factory turns it into an object, and the object comes back on the same line.
4. **A factory constructor is like a function inside a class** that always returns an object of its class.
5. **The word `factory` allows `return`.** Delete it and Dart says *"Constructors can't return values."*
6. **Both kinds of constructor give back an object.** A normal one needs separate values. A factory can take something else, like a Map, and do work first.
7. **Why not give the Map to the normal constructor?** It can't look inside a Map. Someone must take each value out of its drawer, and the factory does that once, in one place.

**Benefits of the factory:** write the reading rules once, fix them once, keep safety rules like `?? false` in one place, and let each class read its own boxes.

Useful words:
- **Defining** = writing the code (has a `{ }` body). **Calling** = running it with real values.
- **`import`** connects files. **Calling a name** runs the code. `Ctrl` + click on a name jumps to where it is defined.
- **IN** = what you give a function, inside the `( )`. **OUT** = what it gives back, on the left of `=`.
- **`as`** does not convert anything. It only tells Dart "trust me, this is that type".
- **`?? value`** means "if it is `null`, use this value instead".

#### Practice: the `Product` class

My own class (it was in `lib/practice/product.dart`, deleted on 2026-11-18 because the real models in `lib/practice/auth/data/model/` now use the same ideas), for this reply:

```json
{ "id": 7, "title": "Wireless Mouse", "price": 19.99, "in_stock": true }
```

- The server key `in_stock` goes into the Dart box `inStock`.
- Without `as Type? ?? value`, a missing key crashed the app: *type 'Null' is not a subtype of type 'String'*.
- With safe values (`0`, `''`, `false`), missing keys no longer crash it.
- Still to learn: a price sent as `20` (an `int`) crashes a `double` box.

#### Part 3: `abstract`

File: `lib/features/sign_up/data/datasources/sign_up_remote_datasource.dart`

```dart
abstract class SignUpRemoteDataSource {      // the CONTRACT
  Future<AuthResponseModel> signUp({...});   // ends with ;  and has no { } body
}

class SignUpRemoteDataSourceImpl implements SignUpRemoteDataSource {   // the WORKER
  @override
  Future<AuthResponseModel> signUp({...}) async { ... real work ... }
}
```

| Word | Simple meaning |
|---|---|
| `abstract class` | A **contract**: it lists what must exist, but has no work inside |
| `Impl` | Short for **implementation**: the real working version |
| `implements` | "I keep this contract". If a function is missing, you get a red error |
| `@override` | "This is the real code for a function the contract listed" |

You cannot make an object from an abstract class: *"Abstract classes can't be instantiated."*

**Word rule for this course:** a **contract** is an abstract class. A **model** is a class with `fromJson`, like `AuthResponseModel`.

**My experiment:** I removed `<AuthResponseModel>` from the contract. The `Impl` class showed no error, but `sign_up_repository_impl.dart` did. The reason is that the repository stores `final SignUpRemoteDataSource _remoteDataSource`, which is the **contract** type. It only knows the contract, never the worker. When the contract only promised "anything", Dart could not guarantee the repository's promise of an `AuthResponseEntity`.

```
SignUpRepositoryImpl ──knows only──► SignUpRemoteDataSource (contract)
                                            ▲
                                            │ implements
                                     SignUpRemoteDataSourceImpl (worker)
```

**Why abstract classes exist:** other code depends on the contract, not the worker. You can change or swap the worker (for example, a fake one for testing), and nobody notices, as long as it keeps the contract. That is also why a contract must be exact.

**The one sentence to remember:** a model turns a Map into an object with `fromJson`, and a contract lists what must exist, while the `Impl` class does the real work.

---

## Reference Guide

These are older notes that cover the whole app quickly. They go fast, so it is fine if they do not make sense yet. Use them to look things up after the matching class.

## Table of Contents

1. [What is this app?](#1-what-is-this-app)
2. [How does a Flutter app even work?](#2-how-does-a-flutter-app-even-work)
3. [What is Clean Architecture and WHY does it exist?](#3-what-is-clean-architecture-and-why-does-it-exist)
4. [The three layers explained simply](#4-the-three-layers-explained-simply)
5. [Sign Up flow — step by step](#5-sign-up-flow--step-by-step)
6. [What is Dio?](#6-what-is-dio)
7. [What is GetX?](#7-what-is-getx)
8. [What is GetIt (Dependency Injection)?](#8-what-is-getit-dependency-injection)
9. [What is GetStorage?](#9-what-is-getstorage)
10. [The complete picture](#10-the-complete-picture)
11. [Project folder structure](#11-project-folder-structure)
12. [API Reference](#12-api-reference)
13. [Quick concept summary](#13-quick-concept-summary)

---

## 1. What is this app?

Think of this app like a **shop assistant app** for an online store. Right now it can:

- Show you a home screen with a list of practice features
- Let you tap **"Sign Up"** to create an account
- Send your name, email, and password to a **server** running on your own computer
- Get back a "key" (called a **token**) that proves you're logged in

That's it for now. But the *way* it's built is what matters — it follows a pattern called **Clean Architecture**.

---

## 2. How does a Flutter app even work?

Imagine your phone screen is a **whiteboard**. Flutter is the person who draws on it.

Every screen you see is made of **widgets**. A widget is just a fancy word for *"a piece of the screen."*

- A button → widget
- A text field → widget
- The whole screen → widget
- Even empty space → widget

They are like **LEGO blocks** — you stack them together to build the UI.

```
Screen
└── Column
    ├── Text("Create Account")
    ├── TextField (email)
    ├── TextField (password)
    └── Button("Sign Up")
```

When something changes (like you type your name), Flutter **erases and redraws** only the part that changed. That's how it stays fast.

---

## 3. What is Clean Architecture and WHY does it exist?

Imagine you're building a house. You could dump all your furniture, pipes, wires, and walls in one pile — it would *technically* work, but fixing anything would be a nightmare.

**Clean architecture is like having separate rooms for separate things.**

```
┌─────────────────────────────────────────┐
│           PRESENTATION LAYER            │  ← What the user sees & touches
│     (Pages, Controllers, Widgets)       │
├─────────────────────────────────────────┤
│             DOMAIN LAYER                │  ← The business rules (the "brain")
│      (Entities, UseCases, Repos)        │
├─────────────────────────────────────────┤
│              DATA LAYER                 │  ← Where data actually comes from
│    (Models, DataSources, RepoImpls)     │
└─────────────────────────────────────────┘
         requests travel down
         results travel back up
```

**The golden rule:** A request goes down one layer at a time, and the result comes back up the same way. The UI never touches the internet directly. Ever.

One detail we cover properly in Class 19: the Domain layer does not know the Data layer exists. The Data layer follows the contract that Domain wrote.

**Why does this matter?**

If tomorrow you swap your server for a different one, you only change the **data layer** — the UI and business logic don't even know something changed. Each layer has exactly one job, and nothing else.

---

## 4. The three layers explained simply

### Layer 1 — Presentation (the "face")

This is everything the user sees and interacts with.

| File | Role |
|---|---|
| `sign_up_page.dart` | The actual screen with text fields and a button |
| `sign_up_controller.dart` | The brain behind the page — holds state, reacts to taps |
| `sign_up_binding.dart` | The factory that creates the controller when the screen opens |

> **Analogy:** Think of a restaurant.
> - The **page** is the table where you sit
> - The **controller** is the waiter who takes your order and brings your food
> - The waiter never cooks — they just relay orders to the kitchen

---

### Layer 2 — Domain (the "brain")

This layer has **no idea** whether data comes from the internet, a database, or thin air. It only knows *what* it needs, not *how* to get it.

| File | Role |
|---|---|
| `auth_response_entity.dart` | A pure Dart object. Describes what a "successful signup" looks like |
| `sign_up_repository.dart` | A **contract** (abstract class). Says: *"whoever implements me must provide a `signUp()` function"* |
| `sign_up_usecase.dart` | One specific action the app can perform: `execute(name, email, password)` |

> **Analogy:**
> - The **entity** is the dish description ("Pasta: has noodles, sauce, cheese")
> - The **repository contract** is the menu that promises "we will deliver pasta"
> - The **use case** is the order slip the waiter hands to the kitchen

---

### Layer 3 — Data (the "hands")

This layer does the actual work — making HTTP calls, parsing JSON, talking to databases.

| File | Role |
|---|---|
| `auth_response_model.dart` | Like an entity, but knows how to read JSON from the server |
| `sign_up_remote_datasource.dart` | The code that fires the actual HTTP request using Dio |
| `sign_up_repository_impl.dart` | Fulfills the contract from the domain layer |

> **Analogy:**
> - The **datasource** is the chef who gets raw ingredients (HTTP response)
> - The **model** is the recipe that turns raw ingredients into a dish
> - The **repository impl** is the final plate handed back to the waiter

---

## 5. Sign Up flow — step by step

Let's trace exactly what happens when you tap the **"Sign Up"** button:

```
USER TAPS BUTTON
      │
      ▼
[sign_up_page.dart]
  Calls: controller.signUp()
      │
      ▼
[sign_up_controller.dart]
  1. Reads text from all 4 fields (name, email, password, confirm password)
  2. Validates:
       - Are all fields filled?
       - Do both passwords match?
       - Is password at least 6 characters?
  3. Sets isLoading = true  →  button shows a spinner
  4. Calls: _signUpUseCase.execute(name, email, password)
      │
      ▼
[sign_up_usecase.dart]
  Just calls: _repository.signUp(name, email, password)
      │
      ▼
[sign_up_repository_impl.dart]
  Just calls: _remoteDataSource.signUp(name, email, password)
      │
      ▼
[sign_up_remote_datasource.dart]  ← THE INTERNET HAPPENS HERE
  1. Uses Dio to fire an HTTP POST request to:
       http://localhost:8080/api/v1/auth/register
  2. Sends this JSON in the request body:
       {
         "name": "John",
         "email": "john@example.com",
         "password": "secret123"
       }
      │
      │  (server receives it, hashes the password, saves to database)
      │
      ▼  server sends back:
       {
         "success": true,
         "data": {
           "access_token": "eyJhbGci...",
           "refresh_token": "eyJhbGci...",
           "user": {
             "id": "some-uuid",
             "email": "john@example.com",
             "name": "John",
             "role": "customer"
           }
         }
       }
  3. Parses with ApiResponse.fromJson() — checks "success": true
  4. Parses "data" with AuthResponseModel.fromJson()
  5. Returns an AuthResponseModel (which IS an AuthResponseEntity)
      │
      ▼  bubbles back up: datasource → repositoryImpl → usecase → controller
      │
[sign_up_controller.dart] receives AuthResponseEntity
  1. Saves access_token  to phone storage
  2. Saves refresh_token to phone storage
  3. Saves user name, email, id to phone storage
  4. Navigates to the Home screen
  5. Sets isLoading = false (in the `finally` block, which always runs)
```

### What if something goes wrong?

**Email already taken:**
```json
{ "success": false, "error": "email already registered" }
```
The datasource throws a `ServerException("email already registered")`.
The controller catches it and shows a red snackbar at the bottom.

**No internet / server is off:**
Dio throws a `DioException`.
The datasource catches it, throws a `ServerException("Sign up failed")`.
The controller shows a snackbar.

**Passwords don't match:**
The controller catches this *before* even calling Dio.
Shows a snackbar: *"Passwords do not match"*.

---

## 6. What is Dio?

Dio is a **Dart package** that handles talking to the internet. Think of it as a **courier service** for your app.

You give Dio:
- The **address** (URL): `http://localhost:8080/api/v1/auth/register`
- The **method**: `POST` — means "I'm sending data, please process it"
- The **package** (body): `{ name, email, password }`

Dio delivers it and brings back whatever the server says.

### HTTP methods — what do they mean?

| Method | Meaning | Real-world analogy |
|---|---|---|
| `GET` | Fetch data, don't change anything | Reading a menu |
| `POST` | Send new data to create something | Placing an order |
| `PUT` | Replace existing data completely | Returning a dish and ordering a new one |
| `PATCH` | Update part of existing data | Asking to add extra sauce |
| `DELETE` | Remove something | Cancelling your order |

### What is the `ApiInterceptor`?

An interceptor is like a **customs officer** that checks every package going out and coming in.

```
Your App
    │
    ▼
ApiInterceptor (checks outgoing)
    │  - If you have a saved token, adds:
    │    Authorization: Bearer eyJhbGci...
    │  - Logs: "REQUEST[POST] => /auth/register"
    ▼
           INTERNET
    ▼
ApiInterceptor (checks incoming)
    │  - Logs: "RESPONSE[201] => /auth/register"
    │  - On error: logs the error details
    ▼
Your App gets the response
```

You write the token-adding logic **once** — every Dio request automatically gets it.

### What is a token?

When you log in or sign up, the server gives you a special string called a **JWT token** (it looks like `eyJhbGci...`). It's like a **wristband at a concert** — you show it to prove you already paid to get in.

You send this token with every future request. The server checks it and knows who you are without you having to log in again every time.

---

## 7. What is GetX?

GetX is a package that handles three things in this app:

### (a) State Management — making the UI react to changes

```dart
final isLoading = false.obs;   // .obs means "watch this value"
```

`.obs` wraps the value in a special box. When you change it:

```dart
isLoading.value = true;
```

...every `Obx(() => ...)` widget that reads `isLoading.value` **automatically redraws itself**. You don't manually tell the UI to update — it just reacts.

```dart
// In sign_up_page.dart
Obx(
  () => CustomElevatedButton(
    buttonColor: Colors.teal,
    isLoading: controller.isLoading.value,   // shows the loading animation
    isDisabled: controller.isLoading.value,  // stops a second tap
    buttonTitle: 'Sign Up',
    onTap: controller.signUp,
  ),
),
```

### (b) Navigation — moving between screens

```dart
Get.toNamed(Routes.signUp);       // Go to sign up page
Get.back();                       // Go back to previous screen
Get.offAllNamed(Routes.home);     // Go to home and clear all history
```

### (c) GetView — automatic controller wiring

```dart
class SignUpPage extends GetView<SignUpController> {
```

By extending `GetView<SignUpController>`, the page automatically gets a `controller` property. You never manually find or create the controller — GetX does it for you.

---

## 8. What is GetIt (Dependency Injection)?

GetIt is like a **big storage cupboard** for objects that need to be shared across the app.

**The problem it solves:**

`SignUpController` needs a `SignUpUseCase`.
`SignUpUseCase` needs a `SignUpRepository`.
`SignUpRepository` needs a `SignUpRemoteDataSource`.
`SignUpRemoteDataSource` needs a `Dio` instance.

Without GetIt, you'd have to manually create and pass all of these everywhere. That gets messy fast.

**With GetIt:**

When the app starts, `diSetup()` fills the cupboard:

```dart
locator.registerSingleton<Dio>(DioClient.instance);

locator.registerSingleton<SignUpRemoteDataSource>(
  SignUpRemoteDataSourceImpl(locator<Dio>()),   // gets Dio from the cupboard
);

locator.registerSingleton<SignUpRepository>(
  SignUpRepositoryImpl(locator<SignUpRemoteDataSource>()),
);

locator.registerSingleton<SignUpUseCase>(
  SignUpUseCase(locator<SignUpRepository>()),
);
```

Later, `SignUpBinding` fetches from the cupboard to create the controller:

```dart
Get.lazyPut(() => SignUpController(locator<SignUpUseCase>()));
```

The controller just says: *"give me a SignUpUseCase"* — it doesn't know or care how it was made.

### registerSingleton vs lazyPut

| Method | When it's created | How many instances |
|---|---|---|
| `registerSingleton` | At app startup | Only one, forever |
| `lazyPut` | First time it's needed | One per screen lifecycle |

---

## 9. What is GetStorage?

GetStorage is **permanent memory** on the phone. Normal Dart variables disappear when the app closes. GetStorage saves things to a file so they survive app restarts.

```dart
// Saving (after successful signup)
await appData.write('access_token', result.accessToken);
await appData.write('name',         result.user.name);

// Reading (when app starts in loading_screen.dart)
final isLoggedIn = appData.read('access_token') != null;

// Checking (before writing a default value)
appData.writeIfNull('first', true);   // only writes if key doesn't exist yet
```

**Why is this important?**

When you open the app again tomorrow, `loading_screen.dart` checks whether there is a saved `access_token`.

Right now both answers lead to the Home screen, so the check does not change what you see yet. It only runs `performPostLoginActions()` when a token exists, and that function is still empty.

---

## 10. The complete picture

```
┌───────────────────────────────────────────────────────────────────┐
│                            PHONE                                  │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │                    FLUTTER UI (GetX)                       │   │
│  │                                                            │   │
│  │   SignUpPage ◄──Obx──► SignUpController                    │   │
│  │   (widgets)            (state + logic)                     │   │
│  └──────────────────────────┬─────────────────────────────────┘   │
│                             │ calls execute()                     │
│  ┌──────────────────────────▼─────────────────────────────────┐   │
│  │                    DOMAIN LAYER                             │   │
│  │                                                            │   │
│  │   SignUpUseCase ──► SignUpRepository (abstract contract)   │   │
│  └──────────────────────────┬─────────────────────────────────┘   │
│                             │ implemented by                      │
│  ┌──────────────────────────▼─────────────────────────────────┐   │
│  │                     DATA LAYER                              │   │
│  │                                                            │   │
│  │   SignUpRepositoryImpl ──► SignUpRemoteDataSource          │   │
│  │                                    │                       │   │
│  │                                   Dio + ApiInterceptor     │   │
│  └────────────────────────────────────┼────────────────────────┘   │
│                                       │                           │
│   ┌───────────────────────────┐       │ HTTP POST                 │
│   │  GetStorage (phone disk)  │       │                           │
│   │  access_token: "eyJ..."   │       │                           │
│   │  name: "John"             │       │                           │
│   └───────────────────────────┘       │                           │
└───────────────────────────────────────┼───────────────────────────┘
                                        │
                           ─────────────▼──────────────
                           POST /api/v1/auth/register
                           body: { name, email, password }
                           ─────────────────────────────
                                        │
                                        ▼
                          ┌─────────────────────────┐
                          │   Go Server (port 8080)  │
                          │                         │
                          │  1. Validate input       │
                          │  2. Hash password        │
                          │  3. Save to PostgreSQL   │
                          │  4. Generate JWT tokens  │
                          │  5. Return tokens + user │
                          └─────────────────────────┘
```

---

## 11. Project folder structure

```
lib/
├── core/                          # Shared infrastructure (used by all features)
│   ├── constants/
│   │   ├── api_constants.dart     # Base URL and endpoint paths
│   │   └── app_constants.dart     # Storage key strings
│   ├── di/
│   │   └── injection_container.dart  # GetIt setup — the "cupboard"
│   ├── errors/
│   │   ├── exceptions.dart        # ServerException, NetworkException, etc.
│   │   └── failures.dart          # Failure classes (for future use)
│   ├── network/
│   │   ├── api_interceptor.dart   # Adds auth token, logs requests
│   │   ├── api_response.dart      # Generic { success, data, error } wrapper
│   │   └── dio_client.dart        # Creates the Dio instance with config
│   ├── styles/
│   │   └── text_styles.dart       # All app text styles in one place
│   └── utils/
│       ├── helper_methods.dart    # Device ID, system UI, exit dialog
│       ├── logger_util.dart       # Pretty console logging
│       ├── post_login.dart        # Actions to run after login (future)
│       └── ui_helpers.dart        # Spacing widgets and padding constants
│
├── features/                      # One folder per feature
│   │
│   ├── counter/                   # Practice: counter with GetX
│   │   ├── domain/entities/counter_entity.dart
│   │   └── presentation/
│   │       ├── bindings/counter_binding.dart
│   │       ├── controllers/counter_controller.dart
│   │       └── pages/counter_page.dart
│   │
│   ├── home/                      # The main menu screen
│   │   ├── domain/entities/practice_card_entity.dart
│   │   └── presentation/
│   │       ├── bindings/home_binding.dart
│   │       ├── controllers/home_controller.dart
│   │       ├── pages/home_page.dart
│   │       └── widgets/practice_card_widget.dart
│   │
│   ├── sign_in/                   # Sign in (API call written, but no screen opens this page yet)
│   │   ├── data/
│   │   │   ├── datasources/auth_remote_datasource.dart
│   │   │   ├── models/user_model.dart
│   │   │   └── repositories/auth_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/user_entity.dart
│   │   │   ├── repositories/auth_repository.dart
│   │   │   └── usecases/sign_in_usecase.dart
│   │   └── presentation/
│   │       ├── bindings/sign_in_binding.dart
│   │       ├── controllers/sign_in_controller.dart
│   │       └── pages/sign_in_page.dart
│   │
│   ├── sign_up/                   # Sign up — FULLY IMPLEMENTED with real API
│   │   ├── data/
│   │   │   ├── datasources/sign_up_remote_datasource.dart  ← Dio lives here
│   │   │   ├── models/auth_response_model.dart             ← parses JSON
│   │   │   └── repositories/sign_up_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/auth_response_entity.dart
│   │   │   ├── repositories/sign_up_repository.dart        ← abstract contract
│   │   │   └── usecases/sign_up_usecase.dart
│   │   └── presentation/
│   │       ├── bindings/sign_up_binding.dart
│   │       ├── controllers/sign_up_controller.dart         ← validates + saves tokens
│   │       └── pages/sign_up_page.dart
│   │
│   └── welcome/                   # Static welcome screen
│       └── presentation/pages/welcome_page.dart
│
├── gen/                           # Auto-generated (don't edit manually)
│   ├── assets.gen.dart            # Type-safe asset paths
│   ├── colors.gen.dart            # Type-safe color constants
│   └── fonts.gen.dart             # Font family constants
│
├── localization/                  # English + Korean translations
│   ├── language_files/
│   └── presentation/
│
├── routes/
│   └── routes.dart                # All screen routes + transitions
│
├── shared/                        # Reusable across features
│   ├── constants/app_list.dart    # The list of items shown on the home screen
│   └── widgets/
│       ├── custom_button.dart
│       └── custom_elevated_button.dart
│
├── bindings/
│   └── controllers_binding.dart   # Initial app-level binding
├── loading_screen.dart            # Checks login state at startup
└── main.dart                      # App entry point
```

---

## 12. API Reference

The backend is a **Go server** running locally on port `8080`.

### Base URL

```
http://localhost:8080/api/v1
```

> **Android emulator users:** replace `localhost` with `10.0.2.2`

### Sign Up

```
POST /auth/register
```

**Request body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "secret123"
}
```

**Success response (201):**
```json
{
  "success": true,
  "data": {
    "access_token": "eyJhbGciOiJIUzI1NiIs...",
    "refresh_token": "eyJhbGciOiJIUzI1NiIs...",
    "user": {
      "id": "550e8400-e29b-41d4-a716-446655440000",
      "email": "john@example.com",
      "name": "John Doe",
      "role": "customer",
      "created_at": "2026-05-12T10:00:00Z",
      "updated_at": "2026-05-12T10:00:00Z"
    }
  }
}
```

**Error response:**
```json
{
  "success": false,
  "error": "email already registered"
}
```

| Status | Meaning |
|---|---|
| `201` | Account created successfully |
| `400` | Missing fields or password too short |
| `409` | Email already registered |
| `500` | Server error |

### Validation rules (enforced client-side too)

- All fields (name, email, password) are required
- Passwords must match
- Password must be at least 6 characters

---

## 13. Quick concept summary

| Concept | What it is in plain English |
|---|---|
| **Widget** | A piece of the screen (button, text, image, empty space) |
| **Clean Architecture** | Separating code into layers so each part has exactly one job |
| **Entity** | A pure Dart object describing a concept — no JSON, no HTTP |
| **UseCase** | One action the app can do (sign up, sign in, fetch products) |
| **Repository (abstract)** | A contract/promise: "I will provide this function" |
| **Repository (impl)** | The code that actually fulfills that promise |
| **DataSource** | Code that talks to the internet or local database |
| **Model** | An entity that can also read/write JSON |
| **Dio** | The library that makes HTTP requests (like a courier service) |
| **ApiInterceptor** | A guard that checks every request/response (adds token, logs) |
| **JWT Token** | A string the server gives you to prove who you are |
| **GetX** | Handles reactive state, navigation, and controller wiring |
| **Obx** | A widget that auto-redraws when an `.obs` value changes |
| **GetView** | A base class that auto-provides your controller |
| **Binding** | A factory that creates a controller when a screen opens |
| **GetIt** | A cupboard that stores and provides shared objects |
| **Singleton** | One instance created once and reused forever |
| **GetStorage** | Permanent memory on the phone (survives app restarts) |
| **`POST`** | HTTP method meaning "create something new" |
| **`GET`** | HTTP method meaning "fetch something, change nothing" |
