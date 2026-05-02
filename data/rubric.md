# CS2103T iP Assessment Criteria

## 1. Functional correctness

The chatbot implements the increments through the level the student claims
to have reached. Evidence:

- Each command works on the documented golden-path input.
- Errors do not crash the program (Level-5 onwards).
- Persistence works across runs (Level-7 onwards).
- Dates are stored and rendered as proper date types (Level-8 onwards).

## 2. Code quality

The codebase follows the CS2103T coding standard. Evidence:

- Naming, brace style, line length, imports comply.
- Methods stay around 30 lines or under.
- No `printStackTrace()` left in main flow.
- Custom exceptions are used for expected failure modes.

## 3. Object-oriented design

After `A-MoreOOP`, the codebase is decomposed into classes with single,
named responsibilities. Evidence:

- A `Ui` class owns input/output.
- A `Parser` class owns string-to-command translation.
- A `TaskList` class owns the collection of tasks.
- A `Storage` class owns file I/O.
- The orchestrator class is small and delegates.

Responsibility leaks (file I/O in the main class, parsing inside `Ui`, etc.)
are gaps under this criterion.

## 4. Testing

Evidence:

- At least two JUnit test classes under `src/test/`.
- Tests target non-trivial logic (parsing, list operations).
- `./gradlew test` passes.
- Optionally: text-UI tests exist (`A-TextUiTesting`).

## 5. Documentation

Evidence:

- Public classes and public methods have JavaDoc.
- JavaDoc describes intent and behaviour, not the implementation.
- A README at the project root explains how to run.

## 6. Process and project hygiene

Evidence:

- Tags are pushed for each completed increment.
- Commits are reasonably sized and have informative messages.
- No build artifacts (`.jar`, `.class`, `build/`) committed.
- The Gradle wrapper is present and the project builds.

## 7. AI-Assisted Development reflection

If `A-AiAssisted` has been tagged, evidence includes:

- A reflection paragraph in README, a markdown file, or a commit message.
- Clear marking of which parts were AI-assisted.

## Output format

For each criterion above, list:

- **Evidence:** files/methods that demonstrate the criterion.
- **Gaps:** what's missing, framed as a concrete next action. "None
  observed" is a valid value.
