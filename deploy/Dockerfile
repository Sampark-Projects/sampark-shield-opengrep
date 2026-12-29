# Sampark Shield. Run from the root of the repository, on Linux:
#   docker build -f deploy/Dockerfile -t sampark-shield:2.2.0 .
# The first build takes a long time. It needs github.com, gitlab.com, opam.ocaml.org and the Alpine package servers.
FROM alpine:3.22 AS build
RUN apk add --no-cache git bash
RUN git config --global --add safe.directory '*'
WORKDIR /workspace/shield
COPY . .
ARG RUN_TESTS=no
RUN if [ "$RUN_TESTS" = yes ]; then sh deploy/prepare-source.sh --with-tests; else sh deploy/prepare-source.sh; fi
# The normal build script of the repository. Its test step runs only with RUN_TESTS=yes.
RUN if [ "$RUN_TESTS" != yes ]; then sed -i '/make core-test$/d' scripts/workflow-build-inside-alpine-container.sh; fi \
 && sh scripts/workflow-build-inside-alpine-container.sh \
 && ./artifacts/sampark-shield --version

FROM scratch AS binary
COPY --from=build /workspace/shield/artifacts/sampark-shield /

FROM alpine:3.22
RUN apk add --no-cache git ca-certificates \
 && git config --system --add safe.directory '*' \
 && adduser -D -u 10001 shield
COPY --from=build /workspace/shield/artifacts/sampark-shield /usr/local/bin/sampark-shield
COPY LICENSE COPYRIGHT THIRD_PARTY_NOTICES.md /usr/share/doc/sampark-shield/
COPY deploy/rules /rules
USER shield
WORKDIR /src
ENTRYPOINT ["sampark-shield"]
CMD ["--help"]
