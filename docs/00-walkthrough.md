# 0. Walkthrough: your first project

This is the original hands-on walkthrough. It builds a small Hello World project from nothing and
adds a workflow that builds it on Windows and Ubuntu. Everything is done in the browser.

Afterwards, continue with the [GitHub feature tour](index.md).

## Create the repo (Plan)
1. Give it a name
2. Check the **Add a README file**
3. Click **Create repository**

## Create the first source file (Code)
1. Add file -> +Create new file -> src/hello.cpp

   ```cpp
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
           os: [windows, ubuntu]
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
             g++ ${{ matrix.flags }} src/hello.cpp -o hello${{ matrix.ext }}
         - uses: actions/upload-artifact@v4
           with:
             name: ${{ matrix.os }}-executable
             path: hello${{ matrix.ext }}
             retention-days: 1
     test:
       strategy:
         matrix:
           os: [windows, ubuntu]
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
