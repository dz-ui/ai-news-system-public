# Frontend Donor Analysis: dispatcher_web

Donor project inspected:

- `C:\dev\dispatcher_web`

## Reuse As-Is or Near As-Is

- app bootstrap pattern
- `flutter_riverpod`
- `GoRouter`
- `ApiClient`
- `Hive` cache bootstrap
- `render-build.sh`
- web shell files

## Reuse As Patterns, Not As Domain Code

- controller and repository layering
- debounced search or filtering
- responsive text scaling
- environment-driven API base URL

## Do Not Carry Over

- ticket domain models and board UI
- dispatcher-specific repositories
- Firebase and web-push setup for the first MVP
- old palette and visual language
- public client API-key assumption

## Initial Migration Decision

New frontend lives inside this repo in:

- `apps/web`

Current implementation already follows the donor's useful patterns:

- `app/providers.dart`
- `app/router.dart`
- `core/config/app_config.dart`
- `core/http/api_client.dart`
- `core/cache/cache_store.dart`
- `core/utils/debouncer.dart`

## Current Scope

The first shipped scaffold is intentionally small:

- feed page
- article detail page
- grounded ask panel
- local feedback draft UI

That is enough to validate:

- backend contract direction
- Flutter web integration
- future shared style for web/mobile
