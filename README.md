# github DevOps Tutorial
[![Build](https://github.com/aviborg/github_tutorial/actions/workflows/build.yaml/badge.svg)](https://github.com/aviborg/github_tutorial/actions/workflows/build.yaml)

A repo to explore the features of github, start by visiting [https://aviborg.github.io/github_tutorial/](https://aviborg.github.io/github_tutorial/)
To take part, see [CONTRIBUTING.md](https://github.com/aviborg/github_tutorial?tab=contributing-ov-file).

![devops-loop](https://github.com/user-attachments/assets/a1ab7fdc-2dc6-4b83-ab5f-7d0520d5a630)

## Create the repo (Plan)
1. Give it a name
2. Check the **Add a README file**
3. Click **Create repository**

## Create the first source file (Code)
1. Add file -> +Create new file -> hello.cpp
```C++
#include <iostream>

int main() {
    std::cout << "Hello World!";
    return 0;
}
```
2. Commit changes...

## Create workflow to build the file (Build)
1. Add file -> +Create new file -> .github/workflows/build.yaml
```yaml
name: Build
on: [push]
jobs:
  build:
    strategy:
      matrix:
        os: [windows, ubuntu, macos]
        include:
          - os: windows
            ext: .exe
            flags: -static
    runs-on: ${{ matrix.os }}-latest
    steps:
      - name: Check out repository code
        uses: actions/checkout@v4
      - name: Build the files
        run: |
          g++ ${{ matrix.flags }} hello.cpp -o hello${{ matrix.ext }}
      - uses: actions/upload-artifact@v4
        with:
          name: ${{ matrix.os }}-executable
          path: hello${{ matrix.ext }}
          retention-days: 1
  test:
    strategy:
      matrix:
        os: [windows, ubuntu, macos]
        include:
          - os: windows
            ext: .exe
    runs-on: ${{ matrix.os }}-latest
    needs: build
    steps:
      - name: Download artifact
        uses: actions/download-artifact@v4
        with:
          name: ${{ matrix.os }}-executable
      - name: Test
        shell: bash
        run: |
          chmod 755 ./hello${{ matrix.ext }}
          ./hello${{ matrix.ext }}
```



