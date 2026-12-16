# Build the tutorial's small C++ program in the target platform environment.
# Buildx/QEMU can build both linux/amd64 and linux/arm64 from this Dockerfile.
FROM ubuntu:24.04 AS build
RUN apt-get update \
    && apt-get install -y --no-install-recommends g++ \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY src/hello.cpp .
RUN g++ -O2 -o /hello hello.cpp

FROM ubuntu:24.04
LABEL org.opencontainers.image.source="https://github.com/aviborg/github-tutorial" \
      org.opencontainers.image.description="A small C++ example used by the GitHub DevOps tutorial" \
      org.opencontainers.image.licenses="MIT"
COPY --from=build /hello /usr/local/bin/hello
USER 65532:65532
ENTRYPOINT ["/usr/local/bin/hello"]
