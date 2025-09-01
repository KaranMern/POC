## Test Report – POC

### Overview
- Automated tests have been added for core logic and UI snapshots.
- This report summarizes what is covered and where to find the golden images.

### Scope Covered
- Unit: `ItemsCubit` (list loading, add, update, delete)
- Unit: `ThemeCubit` (toggle)
- Model: `ItemModel` (fromMap, toMap)
- Golden: `ItemsDashboardScreen` (Light/Dark themes)

### Commands
- Install deps: `flutter pub get`
- Run unit/model tests only: `flutter test -x golden -r expanded`
- Run all tests and generate goldens: `flutter test --update-goldens -r expanded`
- Optional coverage: `flutter test --coverage`

### Golden Images
If you ran with `--update-goldens`, images are generated here:
- `test/goldens/items_dashboard_light.png`
- `test/goldens/items_dashboard_dark.png`

Preview (will render after goldens are generated):

![Items Dashboard – Light](test/goldens/items_dashboard_light.png)

![Items Dashboard – Dark](test/goldens/items_dashboard_dark.png)

### Notes
- Network images are mocked in golden tests to ensure deterministic renders.
- `widget_test.dart` was minimized to avoid Firebase initialization in tests.

### File Map
- Tests: `test/items_cubit_test.dart`, `test/theme_cubit_test.dart`, `test/item_model_test.dart`, `test/items_dashboard_golden_test.dart`
- Code touched: `lib/Cubit/ItemsCubit/items_cubit.dart` (fixed state updates)

