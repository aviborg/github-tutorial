# Contributing

Thanks for helping to improve this tutorial. It is also a safe place to practise your first pull request.

## Workflow

1. Open an [issue](../../issues/new/choose) describing the change.
2. Fork the repository, or create a branch if you have write access: `git switch -c 12-short-description`.
3. Make your change and test it:
   ```bash
   g++ src/hello.cpp -o hello
   bash tests/test.sh ./hello
   ```
4. Commit with a short imperative message, for example `Add chapter on releases`.
5. Push and open a pull request. Write `Closes #12` in the description to close the issue on merge.

## Review

- All checks must pass.
- A [code owner](.github/CODEOWNERS) reviews the change.
- Pull requests are squash-merged.

By participating you agree to the [Code of Conduct](CODE_OF_CONDUCT.md).
