# Contributing

Thanks for helping to improve this tutorial. It is also a safe place to practise your first pull request.

## Workflow

1. Search for an existing [issue](../../issues/new/choose) or open one describing the change. Use a
   [Discussion](../../discussions) for a question or open-ended idea.
2. Fork the repository, or create a branch if you have write access: `git switch -c 12-short-description`.
3. Make your change and test it:
   ```bash
   g++ src/hello.cpp -o hello
   bash tests/test.sh ./hello
   ```
4. Commit with a short imperative message, for example `Add chapter on releases`.
5. Push and open a pull request using the template. Replace `Closes #<issue-number>` with the issue number
   to close that issue when the pull request is merged into the default branch.

## Review

- All checks must pass.
- [CODEOWNERS](.github/CODEOWNERS) requests reviewers for matching paths. The checked-in ruleset example
  ([`.github/rulesets/main.json`](.github/rulesets/main.json)) does not require an approval or a code-owner
  review. See the [contributor and maintainer guide](docs/14-contribute-maintain.md) for the distinction.
- Pull requests are squash-merged.

By participating you agree to the [Code of Conduct](CODE_OF_CONDUCT.md).
