# Build and test the static rsync for the current (or given) platform and
# write the contents of out/ to ./out on the host:
#   docker buildx build --output out .
#   docker buildx build --platform linux/arm64 --output out .
FROM alpine:3.25.0@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc AS build
ARG SOURCE_DATE_EPOCH
WORKDIR /src
COPY . .
RUN ./recipe.sh
RUN ./test.sh out/rsync

FROM scratch
COPY --from=build /src/out/ /
