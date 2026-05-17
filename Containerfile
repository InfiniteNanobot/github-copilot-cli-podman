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

ARG COPILOT_CLI_VERSION=1.0.48
ARG RUBY_VERSION=4.0.3
ARG RUBY_DOWNLOAD_SHA256=77964acc370d5c8375b9502e5ba6c13c03ef91ab9eb9f521c84fb42b9c9a6b0f
RUN dnf install -y 'dnf-command(config-manager)' \
  && dnf config-manager --set-enabled crb \
  && dnf config-manager --add-repo https://cli.github.com/packages/rpm/gh-cli.repo \
  && dnf groupinstall -y "Development Tools" \
  && dnf install -y git poppler-utils gh curl tar gzip \
    openssl-devel readline-devel zlib-devel libyaml-devel libffi-devel \
    gdbm-devel ncurses-devel \
  && curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

ENV PATH="/root/.cargo/bin:${PATH}"

RUN curl -fsSL "https://cache.ruby-lang.org/pub/ruby/4.0/ruby-${RUBY_VERSION}.tar.gz" \
      --output /tmp/ruby.tar.gz \
  && echo "${RUBY_DOWNLOAD_SHA256}  /tmp/ruby.tar.gz" | sha256sum -c - \
  && mkdir -p /tmp/ruby-src \
  && tar -xzf /tmp/ruby.tar.gz -C /tmp/ruby-src --strip-components=1 \
  && cd /tmp/ruby-src \
  && ./configure --prefix=/usr/local --disable-install-doc \
  && make -j"$(nproc)" \
  && make install \
  && rm -rf /tmp/ruby-src /tmp/ruby.tar.gz

RUN cargo install --locked --bin jj jj-cli \
  && deno install --global --allow-all npm:@github/copilot@${COPILOT_CLI_VERSION} \
  && dnf clean all

ENTRYPOINT ["/tini", "--", "entrypoint.sh"]
CMD ["bash"]
