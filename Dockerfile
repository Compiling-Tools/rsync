# Build and test the static rsync for the current (or given) platform and
# write the contents of out/ to ./out on the host:
#   docker buildx build --output out .
#   docker buildx build --platform linux/arm64 --output out .
FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS build
ARG SOURCE_DATE_EPOCH
WORKDIR /src
COPY . .
RUN ./recipe.sh
RUN ./test.sh out/rsync

FROM scratch
COPY --from=build /src/out/ /
