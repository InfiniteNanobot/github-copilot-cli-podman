ARG DENO_VERSION=2.7.7
ARG BIN_IMAGE=denoland/deno:bin-${DENO_VERSION}

FROM ${BIN_IMAGE} AS bin

FROM buildpack-deps:22.04-curl AS tini

ARG TINI_VERSION=0.19.0
ARG TARGETARCH

RUN curl -fsSL https://github.com/krallin/tini/releases/download/v${TINI_VERSION}/tini-${TARGETARCH} \
    --output /tini \
  && chmod +x /tini

FROM almalinux:9.4

RUN useradd --uid 1993 --user-group deno \
  && mkdir /deno-dir/ \
  && chown deno:deno /deno-dir/

ENV DENO_USE_CGROUPS=1
ENV DENO_DIR /deno-dir/
ENV DENO_INSTALL_ROOT /usr/local

ARG DENO_VERSION
ENV DENO_VERSION=${DENO_VERSION}
ENV LANG C.UTF-8
COPY --from=bin /deno /usr/bin/deno

COPY --from=tini /tini /tini

COPY ./_entry.sh /usr/local/bin/entrypoint.sh
RUN chmod 755 /usr/local/bin/entrypoint.sh

ARG COPILOT_CLI_VERSION=1.0.44
RUN dnf install -y git 'dnf-command(config-manager)' poppler-utils \
  && dnf config-manager --add-repo https://cli.github.com/packages/rpm/gh-cli.repo \
  && dnf install -y gh \
    && dnf groupinstall -y "Development Tools" \
    && curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

ENV PATH="/root/.cargo/bin:${PATH}"

RUN cargo install --locked --bin jj jj-cli \
    && deno install --global --allow-all npm:@github/copilot@${COPILOT_CLI_VERSION} \
    && dnf clean all

ENTRYPOINT ["/tini", "--", "entrypoint.sh"]
CMD ["bash"]

