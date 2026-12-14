# Run tests with NextTest

This guide covers the common desktop and command-line workflows. Start with the [root README](README.md) for requirements and build instructions. Use the [suite authoring guide](src/main/resources/com/nexttest/desktop/service/COMMANDS.md) for JSON fields and action examples.

## Before you run

1. Confirm the suite path and target application URL.
2. Check that the selected browser or platform driver is installed and available.
3. Use a demo or test environment. A suite may create, update, or delete application data.
4. Supply credentials securely. Do not commit live secrets in suite files.
5. Confirm the selected engine supports the actions used by the suite. A Selenium action is not automatically available in Playwright, mobile, or native desktop runs.

## Desktop app

Build and launch from the repository root:

```powershell
.\mvnw.cmd -DskipTests package
java -jar .\target\nexttest-desktop.jar
```

1. Choose **Open suite** and select a JSON, Excel, or supported Cucumber feature file.
2. Review the test cases and steps. Disable any case or step that should not run.
3. Check the browser, engine, and environment shown in the app.
4. Select **Run tests** (or press `F5`).
5. Review the **Live Evidence** results and inspect failed steps before changing the suite.

During an active run, use **Pause**, **Resume**, or **Stop** in the toolbar. Stop requests take effect after the current browser action finishes.

## Run from the CLI

Build first, then run a suite headlessly:

```powershell
java -jar .\target\nexttest-desktop.jar `
  --run .\demo\student-registration\scenarios\01-admin-student-crud.json `
  --headless `
  --output-dir .\target\nexttest-reports
```

Common variations:

```powershell
# Select a browser and execution engine
java -jar .\target\nexttest-desktop.jar --run .\path\to\suite.json --browser Edge --engine selenium --headless

# Run one case by its displayed name or 1-based index
java -jar .\target\nexttest-desktop.jar --run .\path\to\suite.xlsx --case "Admin Login" --headless

# Run cases matching a tag and choose the report directory
java -jar .\target\nexttest-desktop.jar --run .\path\to\suite.json --tags smoke --headless --output-dir .\target\smoke-reports

# Convert a suite between supported formats
java -jar .\target\nexttest-desktop.jar --convert .\path\to\suite.json .\target\suite.xlsx
```

For all options supported by the built version:

```powershell
java -jar .\target\nexttest-desktop.jar --help
```

### CLI exit codes

| Code | Meaning |
|---:|---|
| `0` | Run completed successfully. |
| `1` | One or more tests failed. |
| `2` | Configuration or execution error. |

Check the generated report and console output as well as the exit code. Report formats and default locations can vary by CLI options and version; use `--help` for the current build.

## Parallel runs

Parallel runs use a JSON configuration with a thread count and suite paths. Start from the shipped example at [`demo/student-registration/scenarios/parallel-config.json`](demo/student-registration/scenarios/parallel-config.json), update its paths, then run:

```powershell
java -jar .\target\nexttest-desktop.jar --parallel .\demo\student-registration\scenarios\parallel-config.json
```

Do not run suites in parallel if they modify the same records, accounts, files, or shared environment. Check that the configured report path is writable.

## Run the CampusFlow sample

In a second terminal, start the local sample from its directory:

```powershell
cd .\demo\student-registration
npm install
npm start
```

Wait for the server to report that it is listening at `http://127.0.0.1:3100`. The `start` script builds the client and ensures fixture data exists. Load a matching scenario from `scenarios/` in NextTest. The sample persists changes in `data/db.json`; restore the original fixture with:

```powershell
npm run reset-data
```

See [demo/student-registration/README.md](demo/student-registration/README.md) for sample logins, scenario notes, and data reset behavior.

## Troubleshooting

| Symptom | Check |
|---|---|
| Suite or referenced file cannot be found | Resolve external data and locator file paths relative to the suite file; confirm the working directory for CLI paths. |
| Browser does not start | Confirm the browser is installed and compatible. The first Selenium Manager driver resolution may require network access. |
| App URL cannot be reached | Start the target server and confirm the suite `baseUrl` and port. |
| Action is unsupported | Confirm the action spelling, selected engine, and target platform. Find a working example in the shipped scenarios and the [command catalog](src/main/resources/com/nexttest/desktop/service/nexttest-commands-help.md). |
| Run fails after changing sample records | Reset CampusFlow with `npm run reset-data`, then run the scenario again. |
| Native desktop or mobile test cannot connect | Check the required local driver, device/emulator, permissions, and platform configuration. An app menu entry alone does not verify that these prerequisites are ready. |

## Related references

- [JSON suite schema and AI authoring rules](src/main/resources/com/nexttest/desktop/service/COMMANDS.md)
- [Grouped command guides and scenarios (all 221 actions)](../docs/commands/README.md)
- [Action and syntax catalog](src/main/resources/com/nexttest/desktop/service/nexttest-commands-help.md)
- [Demo application index](demo/README.md)
- [Root README](README.md)
