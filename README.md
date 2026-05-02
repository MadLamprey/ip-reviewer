# iP Reviewer

A GitHub Action for the CS2103T iP that runs three reviewers on a student's
fork.

## Modes

- **Adversarial Tester** runs automatically on every increment tag push
  (`Level-*`, `A-*`, `B-*`). It reads the diff since the previous tag, asks
  the LLM to invent CLI inputs that probe the new parser/handler logic,
  builds the student's jar, runs each input through stdin, and posts the
  results as a GitHub issue. Each failure is framed as a Socratic question.

- **Rubric Mapper** runs when a student comments `/rubric` on a review issue.
  It walks the repo's Java sources, embeds the iP rubric, and posts a
  per-criterion mapping of evidence and gaps.

- **Code Quality** runs on `/quality`. Same shape as Rubric, but grounded in
  the CS2103T coding standard, with `file:line` citations.

## Install

Clone this repo, then run the install script against an iP fork:

```bash
git clone https://github.com/<you>/ip-reviewer.git
./ip-reviewer/install.sh /path/to/your-ip-repo
```

The script copies the workflow YAML and the package into
`<target>/.github/`. Commit and push that, then add an LLM API key as a
repository secret on GitHub.

## Configuration

| Env var | Default | Purpose |
|---|---|---|
| `IP_REVIEWER_PROVIDER` | `groq` | `groq` or `openai`. |
| `IP_REVIEWER_MODEL` | provider default | Override the model. |
| `GROQ_API_KEY` | required for `groq` | Groq API key. |
| `OPENAI_API_KEY` | required for `openai` | OpenAI API key. |
| `IP_REVIEWER_REQUIREMENTS` | auto-detected | Path to a custom requirements file. |

Provider defaults: Groq → `llama-3.1-8b-instant`. OpenAI → `gpt-4o-mini`.

To swap providers in a deployed iP repo, set `IP_REVIEWER_PROVIDER` and
`IP_REVIEWER_MODEL` as repository **variables** on GitHub
(Settings → Secrets and variables → Actions → Variables) and add the
matching API key as a secret. The workflow already wires both keys through;
only the one matching the selected provider needs a value.
