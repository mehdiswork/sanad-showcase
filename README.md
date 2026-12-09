# Sanad Showcase

Sanad is a home-services marketplace with separate workflows for customers, service providers, and administrators. This portfolio edition uses selected Flutter components and Node.js business logic from the project in a standalone demonstration with sample data.

## What to try

1. **Customer** — Choose a service and confirm a sample booking. The order badge shows that the request is waiting for a provider.
2. **Provider** — Open the request and accept the booking.
3. **Admin** — View the booking count, complete the booking, and check that the Customer tab reflects the new status.

The demo keeps booking state in memory. The folders `lib/customer`, `lib/provider`, and `lib/admin` contain the corresponding UI components. `backend-example` contains provider ranking by service area, rating, and workload, plus a customer-facing provider projection. The ranking function takes a list of already eligible providers. These examples use synthetic data and run locally without network integrations.

The original system uses a Node.js API, MongoDB, and Firebase notifications. The showcase covers the booking workflow and selected UI and backend examples. Authentication, persistent storage, and push delivery are outside the scope of the demo.

## Run locally

Use Flutter 3.38 or later with Dart 3.10.3 or later, and Chrome for the web demo.

```sh
flutter pub get
flutter run -d chrome
```

To run the booking widget test and the dependency-free backend tests, use Node.js 20 or later.

```sh
flutter test
node --test backend-example/sanad.test.cjs
```
