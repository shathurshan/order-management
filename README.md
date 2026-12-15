# Order Management

A cross-platform Flutter application for managing and reviewing orders. The app provides login authentication, an order dashboard, order status filtering, order details, and order history/remarks dialogs.

## Features

- Email and password login
- Remember-me checkbox
- Dashboard with order and financial summary cards
- Order categories for:
  - All orders
  - Pending orders
  - Cancelled orders
  - Processing orders
  - Shipped orders
  - Completed/confirmed orders
- Order lists filtered by status
- Order detail, history, and remarks dialogs
- REST API integration with Dio
- GetX state management and navigation
- Android, iOS, web, Windows, macOS, and Linux project targets

## Tech Stack

- Flutter and Dart
- GetX
- Dio and HTTP
- Hive / Hive Flutter
- Logger
- Flutter SVG
- `flutter_html`
- `url_launcher`
- `internet_connection_checker_plus`

## Prerequisites

Install the following tools:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) compatible with Dart `^3.6.0`
- Dart, included with Flutter
- Platform tools for the device or desktop target you want to run

Check your setup:

```bash
flutter doctor
flutter --version
```

## Getting Started

From the project root:

```bash
flutter pub get
flutter run
```

To run on a specific device:

```bash
flutter devices
flutter run -d <device-id>
```

For a web build:

```bash
flutter run -d chrome
```

## API Configuration

The app uses a Postman Mock Server. The base URL and endpoint paths are defined in [lib/core/network/endpoints.dart](lib/core/network/endpoints.dart):

| Purpose | Method | Endpoint |
| --- | --- | --- |
| Login | `POST` | `/api/auth/login` |
| Dashboard | `GET` | `/api/dashboard` |
| Orders | `GET` | `/api/orders` |

The application sends the login request as JSON:

```json
{
  "email": "admin@example.com",
  "password": "123456"
}
```

The order API response is expected to contain `success`, `message`, and `data` fields. Each order in `data` may include customer details, status, amount, date, address, coordinates, remarks, history, invoice history, merchant information, and warehouse information.

### Configuring the Postman Mock Server

1. Download the exported Postman collection JSON shared as an attachment in the project email.
2. In Postman, select **Import** and import the downloaded JSON file. The collection contains the API requests and their saved mock examples.
3. To test requests directly in Postman, open the imported collection, select a request, and send it. The expected endpoints are `POST /api/auth/login`, `GET /api/dashboard`, and `GET /api/orders`.
4. To create your own mock server, create one from the imported collection and use its saved examples as responses. Make the mock server accessible to this app (for example, enable public access if no API key is configured).
5. Copy the generated mock server URL. It should look like `https://<mock-id>.mock.pstmn.io`.
6. Set `ApiConstants.baseUrl` in [lib/core/network/endpoints.dart](lib/core/network/endpoints.dart) to that URL. Keep the endpoint paths unchanged unless you also update the corresponding constants.
7. Run the app and check the API client logs for the full request URL and response. If Postman returns a 404, confirm the request method, path, and saved example match.

The app currently sends a login body containing `email` and `password`, but does not enable Postman's request-body matching header. If your collection has multiple login examples that should return different responses based on credentials, enable body matching in Postman and configure the corresponding header in [lib/core/network/api_client.dart](lib/core/network/api_client.dart).

To use another backend, update `ApiConstants.baseUrl` and the endpoint constants, then ensure its response structure matches the models under [lib/data/model](lib/data/model).

## Important Mock Server Limitations

The application uses a Postman Mock Server to simulate backend responses.

- API responses are predefined using Postman examples.
- Login authentication is simulated and does not validate users against a real database.
- Adding remarks does not permanently store new data.
- Updating order statuses does not persist changes to a backend database.
- Dashboard statistics are based on the configured mock response.
- Shipment and rider information is illustrative mock data, not live tracking information.

These limitations are expected because the application uses a mock backend instead of a production backend service.

## Project Structure

```text
lib/
|-- core/
|   |-- network/       # Dio client and API endpoints
|   |-- routes/        # GetX routes and route names
|   `-- utils/         # Enums, extensions, and dialogs
|-- data/
|   |-- model/         # Authentication and order data models
|   |-- repositories/  # Repository abstractions
|   `-- service/       # REST API service implementations
|-- features/
|   |-- dashboard/     # Dashboard UI and controller
|   |-- login/         # Login UI and controller
|   `-- orders/        # Order categories, lists, and controller
|-- widgets/           # Shared widgets and navigation drawer
`-- main.dart          # Application entry point
```

## Navigation

The app starts on `/login` and opens the dashboard after a successful login.

| Route | Screen |
| --- | --- |
| `/login` | Login |
| `/dashbord` | Dashboard |
| `/orders` | Order category view |
| `/allOrders` | Filtered order list |

Navigation and bindings are configured with GetX in [lib/core/routes/routes.dart](lib/core/routes/routes.dart).

## Available Commands

```bash
# Get dependencies
flutter pub get

# Run static analysis
flutter analyze

# Run tests
flutter test

# Format source files
dart format lib test

# Build Android APK
flutter build apk

# Build web assets
flutter build web
```

## Testing

Tests are located in [test/widget_test.dart](test/widget_test.dart). Before relying on the test suite, update the generated counter smoke test so it verifies the login or initial application behavior.

## Development Notes

- API logging and request/response details are enabled through the Dio client.
- Network failures and authentication errors are shown through GetX snackbars.
- Order status filtering is handled locally after the order list is fetched.
- Some dashboard values and order menu totals are currently presentation placeholders.
- The app currently uses a remote mock API and does not persist login state or order data in Hive.

## Assets

The app includes a logo asset at [lib/core/assets/logo.gif](lib/core/assets/logo.gif). Assets are declared in [pubspec.yaml](pubspec.yaml).
