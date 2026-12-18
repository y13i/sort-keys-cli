FROM node:26.15.1-slim@sha256:733cc443cf6497f7bbaa3e522c0367f36a806b53713eae68cbc28bfbc5e8849b

ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"

# renovate: datasource=npm depName=corepack
ARG COREPACK_VERSION=0.37.0
RUN npm install --global corepack@${COREPACK_VERSION} && corepack enable

COPY package.json pnpm-lock.yaml ./
RUN --mount=type=cache,id=pnpm,target=/pnpm/store pnpm install --prod --frozen-lockfile
COPY bin/index.js ./

ENTRYPOINT ["node", "index.js"]
