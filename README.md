# API Testing Framework for Sparta Global Academy API

## What is this API?

The Sparta Global Academy API allows the user to sign in and authenticate, get current information on courses and Spartans, create new Spartans in JSON format, update existing Spartan information and delete Spartans from the API.

It uses 3 endpoints: Authorisation, Courses, and Spartans. The user must sign in using the username `sparta` and the password `global`. Copy and paste the bearer token into the authorisation tab as so:

```
Bearer <space> <paste token>
```

## API Framework Diagram

The diagram shows, in a simple and easy-to-understand way, the connection between tests, feature files and the test runners executing the corresponding files.

![img.png](img.png)

## How to run the tests

1. Navigate to `src/test/java/com/sparta/runner`
2. Click any test runner to execute the tests corresponding to that endpoint

## Endpoints

### Authentication

- **URL:** `/Auth/login`
- **Requests available:** `POST`
  

**Available tests:**

| Request | Description |
|---------|-------------|
| POST | Username `sparta` and password `global` |

### Courses

- **URL:** `/api/Courses`
- **Requests available:** `GET`

**Available tests:**

| Request | Description |
|---------|-------------|
| GET | Get all courses |
| GET | Get courses by ID |

### Spartans

- **URLs:** `/api/Spartans`, `/api/Spartans/{id}`
- **Prerequisites:** Authorisation required
- **Requests available:** `GET`, `POST`, `DELETE`, `PUT`

**Available tests:**

| Request | Description |
|---------|-------------|
| GET | Get all Spartans |
| GET | Get a Spartan by their ID |
| POST | Create a Spartan |
| PUT | Update a Spartan |
| DELETE | Delete a Spartan by their assigned ID |

## Viewing test results

Test results are available as an HTML report.

1. Navigate to `/target/cucumber-reports/report.html`
2. Open it with your preferred browser

## Known defects

When submitting a `POST` request with a valid JSON body, the API returns a `500` error. See the Issues tab for a more detailed ticket on the defect.

## Guidelines for future testers

1. To contribute to this project, clone the repository onto your local machine or pull the project using git commands.
2. When making changes, do so on a separate branch to avoid errors in the original code.
3. When all new tests are passing, conduct regression and confirmation tests to ensure the (un)changed code is free of errors.
4. Merge your branch into `main` when your contributions are complete.