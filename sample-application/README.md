# CampusFlow sample application

CampusFlow is a local React and Node.js application used by NextTest demonstration suites. It includes student, course, teacher, subject, fee, and study-note workflows with a JSON-backed API. It is intended for local learning and automation; it is not a production service.

## Requirements and startup

Use Node.js 18 or newer. From this directory:

```sh
npm install
npm start
```

The `start` script builds the React client, creates the initial fixture files if they are missing, and starts the app at <http://127.0.0.1:3100/>. Keep this terminal open while running tests. Stop the server with `Ctrl+C`.

For UI development with Vite hot reload, run `npm run dev`; this is separate from the built-client `npm start` workflow.

## Demo accounts

The local sample accounts share the demo password `CampusDemo!26`:

| Role | Username |
|---|---|
| Administrator | `admin@campus.test` |
| Teacher | `teacher@campus.test` |
| Student | `student1@campus.test` |

Student accounts `student1@campus.test` through `student30@campus.test` are seeded. These credentials are public test data; never reuse them for a real account.

## Data persistence and reset

- Runtime data is stored in `data/db.json` and persists across restarts.
- `data/initial-data.json` contains the seed fixture.
- Restore the original data from this directory with:

  ```sh
  npm run reset-data
  ```

Some test scenarios create, edit, or delete records. Reset the data before replaying scenarios that expect the original state. Do not run destructive scenarios against data you need to keep.

## Running NextTest scenarios

Open a suite from `scenarios/` in NextTest, verify the target URL and selected engine, then run it. JSON and Excel files are available for many scenarios; check the directory for the specific format you need. File names indicate the scenario focus, but not all files target the same platform or prerequisites.

Examples:

| Scenario | What it exercises |
|---|---|
| `01-admin-student-crud.json` | Admin UI workflow for creating, updating, validating, and deleting a student. Modifies the fixture database. |
| `02-fee-grid-search.json` | Search and filtering in the fee ledger. |
| `04-jwt-api-and-protected-data.json` | REST login and authenticated API requests. |
| `05-data-driven-campus-tables.json` | Data-driven UI checks across sample tables. |
| `10-database-validation-suite.json` | Database validation example; requires a configured database connection. |
| `09-mobile-android-calculator.json` | Android automation example; requires a configured Appium/device environment. |
| `13-desktop-notepad-calc-workflow.json` | Windows desktop workflow; requires supported local Windows automation tooling. |

The scenario folder contains additional examples. Inspect each suite's `platform`, `engine`, URLs, data files, and external dependencies before running it. A scenario file existing in the repository does not mean its target driver or service is installed on your machine.

## API and security

The sample API is served by the local app at port `3100`. Use the endpoints and payloads in the shipped scenarios or inspect the server implementation; do not infer API behavior from a scenario title alone.

This development app uses public demo credentials and a development JWT secret. It has JSON-file persistence and is not designed for concurrent production use. Do not expose it to the public internet. Change the secrets and replace the data store before adapting it for any real deployment.
