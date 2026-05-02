# CS2103T Coding Standard

## Naming

- Classes and interfaces: UpperCamelCase. e.g. `TaskList`, `Storage`.
- Methods, fields, parameters, local variables: lowerCamelCase. e.g.
  `markAsDone`, `taskCount`.
- Constants (`static final`): UPPER_SNAKE_CASE. e.g. `MAX_TASKS`.
- Enum members: UPPER_SNAKE_CASE.
- Type parameters: a single uppercase letter (`T`, `K`, `V`).
- Names should be descriptive. Avoid `temp`, `data`, `obj`, `foo` for things
  that survive past the line they were declared on.
- Boolean methods/fields read as predicates: `isDone`, `hasNext`, `canParse`.

## File and class layout

- One top-level class per file. The file name matches the class name.
- File length under ~700 lines.
- Class member order: constants, fields, constructors, public methods,
  private/helper methods, nested types.
- One blank line between methods. No blank line at the start or end of a
  method body.

## Methods

- Method length under ~30 lines.
- A method does one thing at one level of abstraction.
- Prefer early returns over deep nesting where it reads more clearly.
- No output parameters. Prefer pure helpers.

## Indentation and braces

- Indent with 4 spaces, not tabs.
- Java brace style: opening brace on the same line as the declaration;
  closing brace on its own line.
- Always use braces for `if`, `else`, `for`, `while`, even for single-line
  bodies.

## Line length

- Limit lines to about 120 characters.

## Imports

- No wildcard imports.
- Each import on its own line.
- No unused imports.

## Comments and JavaDoc

- Public classes and public methods get a JavaDoc comment.
- JavaDoc describes intent and behaviour, not the implementation.
- Use `@param` and `@return` tags where applicable.
- Inline comments explain WHY something is unusual, not WHAT is happening.

## Whitespace

- One space around binary operators: `a + b`, not `a+b`.
- No space between a method name and its opening paren: `foo()`, not `foo ()`.
- One space after keywords: `if (x)`, not `if(x)`.
- Trailing newline at the end of every file.

## Magic numbers and strings

- Repeated literal numbers or strings (other than `0`, `1`, `-1`, `""`)
  should be extracted as named constants.
- Command keywords like `"todo"` or `"deadline"` are good candidates for
  constants or, after `A-Enums`, enum members.

## Exceptions

- Catch the most specific exception type the situation warrants.
  `catch (Exception e)` as the only handler is a smell.
- Do not silently swallow exceptions.
- Custom exceptions for expected failure modes (e.g. `DukeException`) are
  preferred over reusing runtime exceptions.

## OOP and design

- Single Responsibility: a class has one reason to change. After
  `A-MoreOOP`, the iP expects roughly: `Ui` (I/O), `Parser` (string ->
  command), `TaskList` (collection logic), `Storage` (file I/O), and a thin
  orchestrator.
- Information lives where it is used. If a `Parser` needs the data file
  path, that knowledge belongs in `Storage`.
- Prefer instance methods over static methods for core logic. Static is for
  pure utility functions.
- Avoid primitive obsession. Lift meaningful primitives into a small type.

## Common iP-specific smells

- Hardcoded absolute paths (e.g. `/Users/...`).
- File I/O in the main class instead of `Storage`.
- Command parsing branching on raw strings deep inside `Duke.run()` after
  `A-MoreOOP` has been tagged.
- `printStackTrace()` left in production code paths.
- Public fields without getters.
- Catching `Exception` to silence a specific bug rather than diagnosing it.
