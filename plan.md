---
name: Flutter Hallelujah
overview: Architecture and implementation guide for a separate Flutter repo that connects to the Hallelujah FastAPI backend (`/api/v1`), using Dio, Cubit, Hive, SharedPreferences, and Flutter Secure Storage with Clean Architecture + DDD across all three roles (learner, teacher, admin).
todos:
  - id: scaffold-repo
    content: Create separate Flutter repo with folder structure, pubspec deps, get_it DI, and environment config
    status: pending
  - id: core-network
    content: Implement Dio client, auth/refresh/error interceptors, and ApiResponseParser for both envelope shapes
    status: pending
  - id: core-storage
    content: Implement SecureTokenStorage, HiveCache (boxes + adapters), and PrefsStorage with clear ownership rules
    status: pending
  - id: core-errors
    content: Implement AppException/Failure hierarchies, ExceptionMapper, and repository _guard helper
    status: pending
  - id: auth-feature
    content: Build Auth bounded context (entities, repo, use cases, LoginCubit/SignupCubit) as reference implementation
    status: pending
  - id: learner-features
    content: "Implement learner modules: profile, church, lessons, points, quizzes, events with Hive cache-first reads"
    status: pending
  - id: teacher-features
    content: "Implement teacher modules: lesson/event/quiz management, attendance sync, learner lists, multipart uploads"
    status: pending
  - id: admin-features
    content: "Implement admin modules: church CRUD, role changes, ban management"
    status: pending
  - id: routing-guards
    content: Set up go_router with SessionCubit, role-based shells, and route guards
    status: pending
  - id: write-md
    content: Write FLUTTER_APP_ARCHITECTURE.md with full guide and starter code snippets
    status: pending
  - id: tests
    content: Add bloc_test for auth cubits and unit tests for exception mapping and refresh interceptor
    status: pending
  - id: memory-isolates
    content: Implement isolate_parser helper, stream-based file I/O, Cubit CancelToken lifecycle, SessionCleanup on logout, and image cache caps
    status: pending
isProject: false
---

# Flutter App — Clean Architecture + DDD Guide

This document defines the full architecture for a **separate Flutter repository** connecting to the existing [Hallelujah API](d:\pythonProjects\backend) at `http://127.0.0.1:8000/api/v1` (configurable per environment).

---

## 1. Bounded Contexts (DDD)

Split the app into feature modules aligned with backend domains and RBAC:

```mermaid
flowchart TB
    subgraph core [Core]
        Network[Dio + Interceptors]
        Storage[SecureStorage + Hive + Prefs]
        Errors[Failure / Exception mapping]
    end

    subgraph auth [Auth Context]
        Signup[Signup]
        Login[Login]
        Refresh[Token Refresh]
        Logout[Logout]
    end

    subgraph learner [Learner Context]
        Profile[Profile]
        Church[Church Join]
        Lessons[Lessons + Assets]
        Points[Points Claim]
        Quizzes[Quiz List + Submit]
        Events[Events List]
    end

    subgraph teacher [Teacher Context]
        LessonMgmt[Lesson CRUD + Assets]
        EventMgmt[Events + Attendance]
        LearnerMgmt[Award Points + Lists]
        QuizMgmt[Quiz CRUD + Responses]
    end

    subgraph admin [Admin Context]
        ChurchAdmin[Church Management]
        UserAdmin[User Role + Ban]
        Bans[Banned Users]
    end

    core --> auth
    core --> learner
    core --> teacher
    core --> admin
```

| Bounded Context | Backend Prefix | Min Role |
|---|---|---|
| Auth | `/auth/*` | Public |
| Learner | `/profile`, `/church`, `/lessons`, `/points`, `/quizzes`, `/events` (GET) | learner+ |
| Teacher | `/lessons` (write), `/events` (write), `/learners`, `/attendance` | teacher+ |
| Admin | `/admin/*` | admin |

---

## 2. Layered Architecture (per feature)

Each feature follows **Clean Architecture** with four layers:

```
lib/
├── main.dart
├── app/
│   ├── app.dart                    # MaterialApp, theme, localization
│   ├── di/injection.dart           # get_it service locator
│   └── router/app_router.dart      # go_router + role guards
├── core/
│   ├── constants/api_constants.dart
│   ├── network/
│   │   ├── dio_client.dart
│   │   ├── auth_interceptor.dart
│   │   ├── refresh_interceptor.dart
│   │   └── error_interceptor.dart
│   ├── storage/
│   │   ├── secure_token_storage.dart   # flutter_secure_storage
│   │   ├── hive_cache.dart             # hive boxes
│   │   └── prefs_storage.dart          # shared_preferences
│   ├── error/
│   │   ├── failures.dart               # domain Failures (Equatable)
│   │   ├── exceptions.dart             # data-layer Exceptions
│   │   └── exception_mapper.dart       # Exception → Failure
│   └── utils/either.dart                 # typedef Result<T> = Either<Failure, T>
└── features/
    └── <feature>/
        ├── domain/
        │   ├── entities/           # pure Dart, no JSON
        │   ├── repositories/       # abstract contracts
        │   └── usecases/           # single-responsibility commands/queries
        ├── data/
        │   ├── models/             # freezed + json_serializable DTOs
        │   ├── datasources/
        │   │   ├── remote/         # Dio API calls
        │   │   └── local/          # Hive / Prefs cache
        │   └── repositories/       # implements domain repo
        └── presentation/
            ├── cubit/              # Cubit + sealed states
            ├── pages/
            └── widgets/
```

**Dependency rule:** `presentation → domain ← data`. Domain knows nothing about Dio, Hive, or Flutter.

---

## 3. Dependencies (`pubspec.yaml`)

```yaml
dependencies:
  flutter:
    sdk: flutter
  dio: ^5.7.0
  flutter_bloc: ^8.1.6
  equatable: ^2.0.7
  dartz: ^0.10.1                    # Either<Failure, T>
  get_it: ^8.0.2
  injectable: ^2.5.0                # optional codegen for DI
  go_router: ^14.6.2
  flutter_secure_storage: ^9.2.2
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  shared_preferences: ^2.3.3
  freezed_annotation: ^2.4.4
  json_annotation: ^4.9.0
  connectivity_plus: ^6.1.0         # offline detection
  cached_network_image: ^3.4.1      # disk + memory-capped image cache

dev_dependencies:
  build_runner: ^2.4.13
  freezed: ^2.5.7
  json_serializable: ^6.8.0
  bloc_test: ^9.1.7
  mocktail: ^1.0.4
```

---

## 4. Storage Strategy

| Data | Storage | Why |
|---|---|---|
| `access_token`, `refresh_token` | **Flutter Secure Storage** | Sensitive credentials |
| User session snapshot (`user_id`, `role`) | **SharedPreferences** | Fast boot-time role routing |
| Lessons, events, quizzes, profile | **Hive** | Offline cache + fast reads |
| Theme, onboarding flags, last-sync timestamps | **SharedPreferences** | Non-sensitive prefs |

### Hive boxes

| Box | TypeAdapter | TTL / invalidation |
|---|---|---|
| `profile_box` | `ProfileEntity` | Invalidate on profile PATCH |
| `lessons_box` | `LessonEntity` | Refresh on pull-to-refresh |
| `events_box` | `EventEntity` | Refresh on pull-to-refresh |
| `quizzes_box` | `QuizEntity` | Refresh on pull-to-refresh |

Use **cache-first** reads: return Hive data immediately, then refresh from API in background.

---

## 5. Network Layer (Dio)

### Base configuration

```dart
// core/constants/api_constants.dart
abstract class ApiConstants {
  static const baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8000/api/v1', // Android emulator → localhost
  );
  static const connectTimeout = Duration(seconds: 15);
  static const receiveTimeout = Duration(seconds: 30);
}
```

> Use `10.0.2.2` for Android emulator, `127.0.0.1` for iOS simulator, real device IP for physical devices.

### Interceptor chain (order matters)

```mermaid
sequenceDiagram
    participant App
    participant AuthInterceptor
    participant RefreshInterceptor
    participant Dio
    participant API

    App->>AuthInterceptor: request
    AuthInterceptor->>AuthInterceptor: attach Bearer token
    AuthInterceptor->>Dio: forward
    Dio->>API: HTTP call
    API-->>Dio: 401
    Dio-->>RefreshInterceptor: error
    RefreshInterceptor->>API: POST /auth/refresh
    API-->>RefreshInterceptor: new access_token
    RefreshInterceptor->>SecureStorage: save token
    RefreshInterceptor->>Dio: retry original request
```

1. **AuthInterceptor** — reads access token from Secure Storage, sets `Authorization: Bearer <token>`.
2. **RefreshInterceptor** — on `401`, calls `POST /auth/refresh` with refresh token; retries once; on failure clears session and emits `SessionExpired`.
3. **ErrorInterceptor** — maps Dio `DioException` + backend body to typed `AppException`.

### API response envelope

Backend returns two shapes. Handle both in `ApiResponseParser`:

```json
// Standard (most endpoints)
{ "status": "success", "data": { ... } }
{ "status": "error", "detail": "message" }

// Login only — flat OAuth2 body (no envelope)
{ "access_token": "...", "refresh_token": "...", "user_id": 1, "role": "learner", "token_type": "bearer" }
```

---

## 6. Exception & Failure Handling

### Data layer — `AppException` hierarchy

```dart
sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;
}

class NetworkException extends AppException { ... }       // timeout, no connection
class ServerException extends AppException { ... }        // 500
class UnauthorizedException extends AppException { ... }  // 401
class ForbiddenException extends AppException { ... }     // 403
class NotFoundException extends AppException { ... }    // 404
class ConflictException extends AppException { ... }    // 409
class ValidationException extends AppException { ... }  // 422, carries field errors
class CacheException extends AppException { ... }       // Hive read/write fail
class UnknownException extends AppException { ... }
```

### Domain layer — `Failure` hierarchy (what Cubits consume)

```dart
sealed class Failure extends Equatable {
  const Failure(this.message);
  final String message;
}
// Mirror exceptions: NetworkFailure, ServerFailure, AuthFailure, etc.
```

### Mapping in repositories

```dart
Future<Either<Failure, T>> _guard<T>(Future<T> Function() call) async {
  try {
    return Right(await call());
  } on AppException catch (e) {
    return Left(ExceptionMapper.toFailure(e));
  } catch (_) {
    return const Left(UnknownFailure('Unexpected error'));
  }
}
```

### Cubit state pattern (sealed classes via freezed)

```dart
@freezed
sealed class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;
  const factory LoginState.loading() = _Loading;
  const factory LoginState.success(UserSession session) = _Success;
  const factory LoginState.failure(Failure failure) = _Failure;
}
```

Presentation maps `Failure` → user-facing snackbar/dialog text. Never expose raw exception strings from Dio.

---

## 7. Auth Feature (foundation)

### Domain entities

- `UserSession` — `userId`, `role` (`UserRole` enum: learner | teacher | admin), `accessToken`, `refreshToken`
- `UserRole` extension — `isTeacher`, `isAdmin`, `canAccess(RouteGuard guard)`

### Use cases

| UseCase | Endpoint | Notes |
|---|---|---|
| `SignupUseCase` | `POST /auth/signup` | JSON body |
| `LoginUseCase` | `POST /auth/login` | **Form-urlencoded** (`username`=email, `password`) |
| `RefreshTokenUseCase` | `POST /auth/refresh` | Called by interceptor |
| `LogoutUseCase` | `POST /auth/logout` | Clears secure storage + Hive |
| `GetSessionUseCase` | local | Reads stored session for splash routing |

### Login data source detail

```dart
// data/datasources/remote/auth_remote_datasource.dart
await _dio.post(
  '/auth/login',
  data: {'username': email, 'password': password},
  options: Options(contentType: Headers.formUrlEncodedContentType),
);
```

---

## 8. Feature Modules & Endpoints

### Learner (`features/learner/`)

| Cubit | Use Cases | Endpoints |
|---|---|---|
| `ProfileCubit` | GetProfile, UpdateProfile, DeleteProfile | `GET/PATCH/DELETE /profile`, `/my_profile` |
| `ChurchCubit` | JoinChurch, GetMyChurch | `POST /church/join`, `GET /my-church` |
| `LessonsCubit` | GetLessons, GetLessonAssets, GetAssetUrl | `GET /lessons`, `/lessons/{id}/assets`, `/assets/{id}/url` |
| `PointsCubit` | ClaimPoints | `POST /points/claim` |
| `QuizzesCubit` | GetQuizzes, SubmitQuizResponse | `GET /quizzes`, `POST /quizzes/{id}/responses` |
| `EventsCubit` | GetEvents | `GET /events` |

### Teacher (`features/teacher/`)

| Cubit | Use Cases | Endpoints |
|---|---|---|
| `LessonManagementCubit` | CRUD lesson, upload/delete assets & cover | `POST/PATCH/DELETE /lessons/*` |
| `EventManagementCubit` | CRUD events, covers, repeated events, attendance sync | `/events/*`, `/repeated-events/*`, `/attendance/sync` |
| `LearnerManagementCubit` | List learners/teachers, award points, watchers | `/learners`, `/teachers`, `/learners/{id}/points`, `/lessons/{id}/watchers` |
| `QuizManagementCubit` | Create/update/delete quiz, view responses | `POST/PATCH/DELETE /quizzes/*`, `GET /quizzes/{id}/responses` |

### Admin (`features/admin/`)

| Cubit | Use Cases | Endpoints |
|---|---|---|
| `ChurchAdminCubit` | Create church, upload/delete image, rotate code | `/admin/churches/*` |
| `UserAdminCubit` | Change role, soft-delete user, list admins | `/admin/users/*`, `/admin/admins` |
| `BanManagementCubit` | Ban/unban, list banned | `/admin/churches/{id}/ban/*`, `/admin/banned-users` |

---

## 9. Navigation & Role Guards

Use **go_router** with a top-level `AuthCubit` / `SessionCubit`:

```mermaid
flowchart TD
    Splash[Splash] --> CheckSession{Has valid session?}
    CheckSession -->|No| AuthStack[Login / Signup]
    CheckSession -->|Yes| RoleRouter{Role?}
    RoleRouter -->|learner| LearnerShell[Learner Bottom Nav]
    RoleRouter -->|teacher| TeacherShell[Teacher Bottom Nav]
    RoleRouter -->|admin| AdminShell[Admin Bottom Nav]
```

- **Learner shell:** Home (lessons), Events, Quizzes, Profile
- **Teacher shell:** Lessons (manage), Events (manage), Learners, Quizzes (manage)
- **Admin shell:** Churches, Users, Bans, Profile

`redirect` in go_router checks `SessionCubit.state` and blocks teacher/admin routes for learners (client-side guard; server still enforces 403).

---

## 10. Multipart Uploads

Profile image, lesson cover, event cover, church image, and asset uploads use `FormData`:

```dart
final formData = FormData.fromMap({
  'file': await MultipartFile.fromFile(path, filename: basename(path)),
  if (username != null) 'username': username,
});
await _dio.patch('/profile', data: formData);
```

Wrap in `UploadFileUseCase` with progress callback for UI.

---

## 11. Offline & Connectivity

- `connectivity_plus` listener in a `ConnectivityCubit` at app root.
- On offline: show banner; serve Hive cache; queue non-idempotent writes only if you add a sync queue later (v1: block with `NetworkFailure`).
- On reconnect: trigger background refresh of active screen's Cubit.

---

## 12. Performance, Isolates & Memory Safety

Keep the UI isolate (main thread) free of CPU-heavy work and prevent retained references that cause memory leaks.

### 12.1 Heavy work → background isolate

Use Flutter `compute()` (or `Isolate.run` on Dart 3+) for anything that can block the UI frame (>16 ms). In this app, offload:

| Task | Where | Isolate strategy |
|---|---|---|
| Parse large API JSON lists (lessons, events, quizzes) | `*_remote_datasource.dart` | `compute(_parseList, rawJson)` before mapping to DTOs |
| Deserialize `quiz_json` with many questions | `quiz_dto.dart` / datasource | `compute(_parseQuizJson, rawMap)` |
| Hive write of large cached lists | `hive_cache.dart` | `compute(_encodeList, entities)` then write bytes |
| Image resize/compress before upload | `upload_file_usecase.dart` | `compute(_compressImage, filePath)` |
| SHA/checksum or large file read prep | multipart upload datasource | `Isolate.run` for reads > 1 MB |

**Rules:**
- Top-level or static functions only inside `compute` / `Isolate.run` (no closures over instance state).
- Pass plain data in/out (`String`, `List<Map>`, `Uint8List`) — never pass `BuildContext`, Cubits, or Dio instances.
- Create a shared helper in `core/utils/isolate_parser.dart`:

```dart
// core/utils/isolate_parser.dart
Future<List<T>> parseListInIsolate<T>(
  String rawJson,
  T Function(Map<String, dynamic>) fromJson,
) async {
  return compute(_parseList<T>, _ParseArgs(rawJson, fromJson));
}
```

- Do **not** spawn isolates for small payloads (< 50 KB JSON) — isolate startup overhead outweighs benefit.

### 12.2 Streaming instead of buffering (large files)

For lesson assets, event covers, and profile images:

- **Download:** use `dio.download()` with `CancelToken` — stream to temp file, never `response.data` as bytes in memory.
- **Upload:** use `MultipartFile.fromFile` (streams from disk) — never `readAsBytes()` on large files.
- **Playback:** hand the temp-file path to `video_player` / `just_audio`; do not load entire media into RAM.

### 12.3 Memory leak prevention checklist

| Resource | Rule |
|---|---|
| **Cubits** | Provided via `BlocProvider` at route scope; `close()` is automatic. Never store Cubits in singletons. |
| **StreamSubscriptions** | Store in Cubit field; `await _subscription?.cancel()` in `close()`. |
| **Dio `CancelToken`** | One per in-flight request in Cubit; call `cancel()` in `close()` and on widget dispose. |
| **TextEditingController / FocusNode** | `dispose()` in `StatefulWidget.dispose()`. |
| **ScrollController / PageController / TabController** | `dispose()` in widget `dispose()`. |
| **Timer / debounce** | Cancel in Cubit `close()` or widget `dispose()`. |
| **Connectivity listener** | Single app-level `ConnectivityCubit`; cancel subscription on app dispose only. |
| **go_router refresh listenable** | Use `GoRouterRefreshStream(sessionCubit.stream)` — disposes with router. |
| **Image cache** | Set `PaintingBinding.instance.imageCache.maximumSizeBytes = 50 << 20` (50 MB cap). Use `CachedNetworkImage` with `memCacheWidth` / `memCacheHeight` for thumbnails. |
| **Hive boxes** | Open once at startup via `HiveCache.init()`. On logout: `box.clear()` (do not `Hive.close()` globally — reopen cost). |
| **Secure storage** | Delete keys on logout; no in-memory token cache beyond interceptor read-through. |
| **Async gaps** | After `await`, check `isClosed` (Cubit) or `mounted` (widget) before `emit` / `setState`. |
| **GlobalKeys** | Avoid storing in Cubits; scope to widget tree only. |
| **Dio interceptors** | Register once on singleton Dio; do not create new Dio per screen. |

### 12.4 Cubit lifecycle pattern (reference)

```dart
class LessonsCubit extends Cubit<LessonsState> {
  LessonsCubit(this._getLessons) : super(const LessonsState.initial());

  final GetLessonsUseCase _getLessons;
  CancelToken? _cancelToken;

  Future<void> load() async {
    _cancelToken?.cancel();
    _cancelToken = CancelToken();
    emit(const LessonsState.loading());
    final result = await _getLessons(cancelToken: _cancelToken);
    if (isClosed) return;
    result.fold(
      (f) => emit(LessonsState.failure(f)),
      (lessons) => emit(LessonsState.success(lessons)),
    );
  }

  @override
  Future<void> close() {
    _cancelToken?.cancel();
    return super.close();
  }
}
```

### 12.5 Logout memory purge

On `LogoutUseCase` success, run a single `SessionCleanup` service:

1. Cancel all in-flight Dio requests (`dio.close(force: true)` then re-register singleton — or cancel per-token).
2. `secureStorage.deleteAll()`
3. `prefs.clear()` (or remove session keys only)
4. `hiveCache.clearAllBoxes()` — lessons, events, quizzes, profile
5. `PaintingBinding.instance.imageCache.clear()`
6. `PaintingBinding.instance.imageCache.clearLiveImages()`

### 12.6 Dev-time leak detection

- Run profile builds with **DevTools Memory** tab during: login → load lessons → logout → confirm heap drops.
- Enable `flutter run --profile` and navigate 10× through lesson list; heap should plateau, not stair-step.
- Add `LeakTracking` in debug only (optional `leak_tracker` dev dependency) for integration tests.
- In `debugPrint` builds, log Cubit `close()` calls to verify disposal on pop.

### 12.7 What stays on the main isolate

Light work only: UI build, navigation, simple state mapping, snackbar display, form validation, single-object JSON (< few KB).

---

## 13. Dependency Injection (`get_it`)

Register in `app/di/injection.dart`:

```dart
// Order: storage → dio → datasources → repositories → usecases → cubits
sl.registerLazySingleton<SecureTokenStorage>(() => SecureTokenStorageImpl());
sl.registerLazySingleton<Dio>(() => createDio(sl()));
sl.registerFactory(() => LoginCubit(loginUseCase: sl()));
```

Use `registerFactory` for Cubits (new instance per screen), `registerLazySingleton` for repos and Dio.

---

## 14. Testing Strategy

| Layer | Tool | What to test |
|---|---|---|
| Use cases | `mocktail` | Business rules, repo delegation |
| Repositories | `mocktail` + fake datasources | Exception → Failure mapping |
| Cubits | `bloc_test` | State transitions on success/failure |
| Dio | `mockito`/`mocktail` + `http_mock_adapter` | Interceptor refresh flow, envelope parsing |

Example: `LoginCubit` emits `[loading, failure(AuthFailure)]` when API returns 401 `"Invalid credentials"`.

---

## 15. Implementation Phases

### Phase 1 — Scaffold (week 1)
- Create repo, folder structure, DI, Dio + interceptors, storage wrappers
- Auth feature end-to-end (login, signup, logout, splash routing)
- Global error handling + `Failure` → UI snackbar

### Phase 2 — Learner (week 2)
- Profile, church join, lessons list + asset URL, events, quizzes list + submit
- Hive caching for lessons/events/quizzes

### Phase 3 — Teacher (week 3)
- Lesson CRUD + file uploads
- Event CRUD + repeated events + attendance sync
- Quiz management + response viewer
- Learner/teacher lists + award points

### Phase 4 — Admin (week 4)
- Church CRUD, role changes, ban management
- Admin-only navigation shell

### Phase 5 — Polish
- Pull-to-refresh, empty states, loading skeletons
- Integration tests against running backend
- Environment flavors (dev/staging/prod `API_BASE_URL`)
- DevTools memory profiling: login → browse → logout heap check; verify no Cubit/subscription leaks

---

## 16. Environment Configuration

```bash
# Run with custom API URL
flutter run --dart-define=API_BASE_URL=http://192.168.1.10:8000/api/v1
```

Create `launch.json` / CI matrix entries for dev, staging, and production base URLs.

---

## 17. Backend API Schemas (extracted — self-contained reference)

All schemas below are extracted from the Hallelujah FastAPI backend. Use them directly when writing Flutter DTOs (`freezed` + `json_serializable`). Map each to `features/<context>/data/models/`.

### 17.1 Response Envelope

**Success (most endpoints):**
```json
{ "status": "success", "data": <T> }
```

**Error (all error handlers):**
```json
{ "status": "error", "detail": "<string>" }
```

| Handler | HTTP Status | `detail` format |
|---|---|---|
| HTTP exceptions | matches exception | plain string (e.g. `"Invalid credentials"`) |
| Validation (422) | 422 | `"field -> subfield: message; field2: message2"` |
| Unhandled (500) | 500 | `"Internal server error"` |

**Login exception — flat OAuth2 body (no envelope):**
```json
{
  "access_token": "string",
  "token_type": "bearer",
  "refresh_token": "string",
  "user_id": 1,
  "role": "learner"
}
```

> Login request uses `application/x-www-form-urlencoded` with field `username` (value = email) and `password`, not JSON.

---

### 17.2 Auth Schemas

#### SignupRequest (POST `/auth/signup` — JSON body)
| Field | Type | Validation |
|---|---|---|
| `username` | `string` | required, 3–100 chars, `[a-zA-Z0-9_]+` only |
| `email` | `string` | required, valid email, max 255 |
| `phone_number` | `string?` | optional, max 20 |
| `password` | `string` | required, min 8 |

#### LoginRequest (internal — sent as form `username` + `password`)
| Field | Type | Validation |
|---|---|---|
| `email` | `string` | required, valid email |
| `password` | `string` | required |

#### RefreshRequest / LogoutRequest (JSON body)
| Field | Type |
|---|---|
| `refresh_token` | `string` |

#### SignupResponseData (wrapped in `{ status, data }`)
| Field | Type | Default |
|---|---|---|
| `user_id` | `int` | |
| `username` | `string` | |
| `email` | `string` | |
| `role` | `string` | `"learner"` |
| `access_token` | `string` | |
| `refresh_token` | `string` | |
| `token_type` | `string` | `"bearer"` |

#### LoginResponseData (flat top-level on `/auth/login`; also inside signup `data`)
| Field | Type | Default |
|---|---|---|
| `access_token` | `string` | |
| `refresh_token` | `string` | |
| `user_id` | `int` | |
| `role` | `string` | |
| `token_type` | `string` | `"bearer"` |

#### RefreshResponseData (wrapped in `{ status, data }`)
| Field | Type | Default |
|---|---|---|
| `access_token` | `string` | |
| `token_type` | `string` | `"bearer"` |

---

### 17.3 User / Profile Schemas

#### ProfileResponseData
| Field | Type | Default |
|---|---|---|
| `id` | `int` | |
| `username` | `string` | |
| `role` | `string` | `"learner"` \| `"teacher"` \| `"admin"` |
| `points` | `int` | |
| `church_id` | `int?` | |
| `image_url` | `string?` | `null` |

#### JoinChurchRequest (POST `/church/join`)
| Field | Type | Validation |
|---|---|---|
| `access_code` | `string` | required, min 1 |

#### JoinChurchResponseData
| Field | Type |
|---|---|
| `message` | `string` |
| `church_id` | `int` |
| `church_name` | `string` |

#### MyChurchResponseData (GET `/my-church`)
| Field | Type | Default |
|---|---|---|
| `name` | `string` | |
| `image_url` | `string?` | `null` |

#### UpdateProfileRequest (PATCH `/profile` — multipart form fields)
| Field | Type | Validation |
|---|---|---|
| `username` | `string?` | 1–100 |
| `phone_number` | `string?` | max 20 |
| `new_password` | `string?` | 8–128; requires `current_password` |
| `current_password` | `string?` | required when `new_password` set |
| `profile_image` | `file?` | multipart file |

#### DeleteProfileResponseData (DELETE `/my_profile`)
| Field | Type |
|---|---|
| `message` | `string` |

---

### 17.4 Lesson Schemas

#### LessonResponseData (GET `/lessons`)
| Field | Type | Default |
|---|---|---|
| `id` | `int` | |
| `title` | `string` | |
| `description` | `string?` | |
| `image_url` | `string?` | `null` |
| `created_by` | `int` | |
| `created_at` | `datetime` (ISO 8601) | |

#### CreateLessonRequest (POST `/lessons`)
| Field | Type | Validation |
|---|---|---|
| `title` | `string` | required, 1–300 |
| `description` | `string?` | optional |

#### UpdateLessonRequest (PATCH `/lessons/{id}`)
| Field | Type | Validation |
|---|---|---|
| `title` | `string?` | 1–300 |
| `description` | `string?` | |

#### CreateLessonResponseData (create/update/cover responses)
| Field | Type | Default |
|---|---|---|
| `id` | `int` | |
| `title` | `string` | |
| `description` | `string?` | |
| `image_url` | `string?` | `null` |
| `church_id` | `int` | |
| `created_by` | `int` | |
| `created_at` | `datetime` | |

#### ClaimPointsRequest (POST `/points/claim`)
| Field | Type |
|---|---|
| `lesson_id` | `int` |

#### ClaimPointsResponseData
| Field | Type |
|---|---|
| `points_awarded` | `int` |
| `total_points` | `int` |

#### DeleteLessonResponseData
| Field | Type |
|---|---|
| `message` | `string` |

---

### 17.5 Asset Schemas

#### AssetResponseData (GET `/lessons/{id}/assets`)
| Field | Type |
|---|---|
| `id` | `int` |
| `asset_type` | `string` |
| `original_filename` | `string` |
| `duration` | `float?` |
| `file_size` | `int` |

#### UploadAssetResponseData (POST `/lessons/{id}/assets`)
| Field | Type |
|---|---|
| `id` | `int` |
| `asset_type` | `string` |
| `original_filename` | `string` |
| `file_size` | `int` |
| `duration` | `float?` |
| `mime_type` | `string` |

#### AssetUrlResponseData (GET `/assets/{id}/url`)
| Field | Type |
|---|---|
| `url` | `string` |
| `mime_type` | `string` |
| `file_size` | `int` |

#### DeleteAssetResponseData
| Field | Type |
|---|---|
| `message` | `string` |

---

### 17.6 Event Schemas

#### CreateEventRequest (POST `/events`)
| Field | Type | Default | Validation |
|---|---|---|---|
| `title` | `string` | | 1–300 |
| `date_time` | `datetime` | | ISO 8601 |
| `has_points` | `bool` | `false` | |
| `points` | `int` | `0` | `>= 0`; if `has_points` then `> 0` |

#### UpdateEventRequest (PATCH `/events/{id}`)
| Field | Type | Validation |
|---|---|---|
| `title` | `string?` | 1–300 |
| `date_time` | `datetime?` | |
| `has_points` | `bool?` | |
| `points` | `int?` | same rules as create |

#### EventResponseData
| Field | Type | Default |
|---|---|---|
| `id` | `int` | |
| `title` | `string` | |
| `date_time` | `datetime` | |
| `church_id` | `int` | |
| `created_by` | `int` | |
| `has_points` | `bool` | |
| `points` | `int` | |
| `image_url` | `string?` | `null` |
| `created_at` | `datetime` | |
| `repeated_event_id` | `int?` | `null` |

#### DeleteEventResponseData
| Field | Type |
|---|---|
| `message` | `string` |

---

### 17.7 Repeated Event Schemas

#### CreateRepeatedEventRequest (POST `/repeated-events`)
| Field | Type | Default | Validation |
|---|---|---|---|
| `title` | `string` | | 1–300 |
| `start_date` | `datetime` | | must be future |
| `end_date` | `datetime` | | after `start_date`, within 1 year |
| `recurrence_type` | `"weekly"` \| `"monthly"` | | |
| `has_points` | `bool` | `false` | |
| `points` | `int` | `0` | same rules as events |

#### DeleteRepeatedEventRequest (DELETE `/repeated-events/{id}`)
| Field | Type | Values |
|---|---|---|
| `scope` | `string` | `"all"` \| `"future_only"` \| `"past_only"` |

#### RepeatedEventResponseData
| Field | Type |
|---|---|
| `id` | `int` |
| `title` | `string` |
| `church_id` | `int` |
| `start_date` | `datetime` |
| `end_date` | `datetime` |
| `created_by` | `int` |
| `created_at` | `datetime` |
| `recurrence_type` | `string` |
| `has_points` | `bool` |
| `points` | `int` |

#### CreateRepeatedEventResponseData
| Field | Type |
|---|---|
| `repeated_event` | `RepeatedEventResponseData` |
| `events_count` | `int` |

#### DeleteRepeatedEventResponseData
| Field | Type |
|---|---|
| `message` | `string` |
| `deleted_events_count` | `int` |

---

### 17.8 Attendance Schemas

#### SyncAttendanceRequest (POST `/attendance/sync`)
| Field | Type | Validation |
|---|---|---|
| `event_id` | `int` | required |
| `attended_learner_ids` | `int[]` | required, min 1 item |

#### SyncAttendanceResponseData
| Field | Type |
|---|---|
| `event_id` | `int` |
| `synced_count` | `int` |
| `skipped_count` | `int` |
| `skipped_ids` | `int[]` |
| `points_awarded_count` | `int` |

---

### 17.9 Points Schemas (Teacher)

#### AwardPointsRequest (POST `/learners/{user_id}/points`)
| Field | Type | Validation |
|---|---|---|
| `points` | `int` | required |
| `reason` | `string?` | max 500 |

#### AwardPointsResponseData
| Field | Type |
|---|---|
| `points_awarded` | `int` |
| `total_points` | `int` |
| `user_id` | `int` |
| `log_id` | `int` |

---

### 17.10 Quiz Schemas

#### QuizQuestionSchema (inside `quiz_json`)
| Field | Type | Validation |
|---|---|---|
| `id` | `string` | required |
| `type` | `"multiple_choice"` \| `"true_false"` | required |
| `text` | `string` | required |
| `options` | `string[]?` | required non-empty for `multiple_choice` |
| `correct_answer` | `string` | for `true_false`: `"true"` or `"false"`; for `multiple_choice`: must be in `options` |

#### QuizJsonSchema
| Field | Type |
|---|---|
| `questions` | `QuizQuestionSchema[]` |

#### QuizCreateRequest (POST `/quizzes/`)
| Field | Type | Default | Validation |
|---|---|---|---|
| `title` | `string` | | required |
| `quiz_json` | `QuizJsonSchema` | | required |
| `total_score` | `int` | | required |
| `has_points` | `bool` | | required |
| `points` | `int` | | required |
| `open_at` | `datetime` | | future date |
| `close_at` | `datetime` | | future, after `open_at` |
| `duration` | `float` | `0.0` | minutes |

#### UpdateQuizRequest (PATCH `/quizzes/{id}`)
| Field | Type |
|---|---|
| `title` | `string?` |
| `quiz_json` | `QuizJsonSchema?` |
| `total_score` | `int?` |
| `has_points` | `bool?` |
| `points` | `int?` |
| `open_at` | `datetime?` |
| `close_at` | `datetime?` |
| `duration` | `float?` |

#### QuizResponse (GET `/quizzes`, create/update responses)
| Field | Type |
|---|---|
| `id` | `int` |
| `church_id` | `int` |
| `title` | `string` |
| `quiz_url` | `string` |
| `total_score` | `int` |
| `has_points` | `bool` |
| `points` | `int` |
| `open_at` | `datetime` |
| `close_at` | `datetime` |
| `duration` | `float` |
| `created_by` | `int` |
| `created_at` | `datetime` |

#### QuizSubmitRequest (POST `/quizzes/{id}/responses`)
| Field | Type |
|---|---|
| `responses` | `Map<string, string>` — keys = question `id`, values = answer |

#### QuizLogResponse (submit + teacher response views)
| Field | Type |
|---|---|
| `id` | `int` |
| `quiz_id` | `int` |
| `user_id` | `int` |
| `respond_url` | `string` |
| `responded_at` | `datetime` |
| `score` | `int` |

#### DeleteQuizResponseData
| Field | Type |
|---|---|
| `message` | `string` |

---

### 17.11 Church / Admin Schemas

#### CreateChurchRequest (POST `/admin/churches`)
| Field | Type | Validation |
|---|---|---|
| `name` | `string` | 1–200 |

#### ChurchResponseData
| Field | Type | Default |
|---|---|---|
| `id` | `int` | |
| `name` | `string` | |
| `access_code` | `string` | |
| `is_active` | `bool` | |
| `image_url` | `string?` | `null` |

#### RotateCodeResponseData (PATCH `/admin/churches/{id}/rotate-code`)
| Field | Type |
|---|---|
| `church_id` | `int` |
| `new_access_code` | `string` |

#### UpdateRoleRequest (PATCH `/admin/users/{id}/role`)
| Field | Type | Values |
|---|---|---|
| `new_role` | `string` | `"learner"` \| `"teacher"` \| `"admin"` |

#### UpdateRoleResponseData
| Field | Type |
|---|---|
| `user_id` | `int` |
| `username` | `string` |
| `previous_role` | `string` |
| `new_role` | `string` |

#### BanUserResponseData (DELETE `/admin/users/{id}`)
| Field | Type |
|---|---|
| `user_id` | `int` |
| `username` | `string` |
| `is_active` | `bool` |

#### ChurchBanRequest (POST `/admin/churches/{id}/ban/{user_id}`)
| Field | Type | Validation |
|---|---|---|
| `reason` | `string?` | max 500 |

#### ChurchBanResponseData
| Field | Type |
|---|---|
| `church_id` | `int` |
| `user_id` | `int` |
| `username` | `string` |
| `reason` | `string?` |
| `banned_at` | `datetime` |

#### UnbanResponseData (DELETE ban)
| Field | Type |
|---|---|
| `message` | `string` |
| `church_id` | `int` |
| `user_id` | `int` |

#### LogoutResponseData
| Field | Type |
|---|---|
| `message` | `string` |

---

### 17.12 Flutter DTO Mapping Notes

- All `datetime` fields → `DateTime` in Dart; parse with `DateTime.parse()` (backend sends ISO 8601).
- Nullable fields → `String?`, `int?`, etc. in freezed models.
- Wrap parse logic: if response has `{ status, data }`, deserialize `data` only; for `/auth/login`, deserialize the flat body.
- Enum candidates for code generation: `UserRole`, `QuizQuestionType`, `RecurrenceType`, `DeleteRepeatedEventScope`.
- Suggested file layout:
  - `features/auth/data/models/auth_dto.dart`
  - `features/profile/data/models/profile_dto.dart`
  - `features/lessons/data/models/lesson_dto.dart`
  - `features/events/data/models/event_dto.dart`
  - `features/quizzes/data/models/quiz_dto.dart`
  - `features/admin/data/models/church_dto.dart`

---

### 17.13 HTTP Status → Failure Mapping

| Status | Failure | User message |
|---|---|---|
| 401 | `AuthFailure` | "Session expired. Please log in again." |
| 403 | `ForbiddenFailure` | "You don't have permission." |
| 404 | `NotFoundFailure` | "Resource not found." |
| 409 | `ConflictFailure` | Server `detail` (e.g. "Email already registered") |
| 422 | `ValidationFailure` | Parsed field errors |
| 500 | `ServerFailure` | "Something went wrong. Try again." |
| timeout / no network | `NetworkFailure` | "Check your internet connection." |

---

## Deliverable

On approval, create **`FLUTTER_APP_ARCHITECTURE.md`** at the repo root (or in a `docs/` folder of the new Flutter repo) containing this full guide, plus copy-paste-ready starter code snippets for:

- `dio_client.dart` + interceptors
- `failures.dart` + `exception_mapper.dart`
- `SecureTokenStorage` interface + impl
- `isolate_parser.dart` + `SessionCleanup` service
- `AuthRepository` + `LoginCubit` as the reference feature implementation

All other features follow the same pattern established by Auth.
