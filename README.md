# StarWare — Independent Software Workshop Portfolio

Portfolio and open-source software monograph for StarWare (@starware / Nossy Drelich), presenting offline-first, zero-telemetry systems software, desktop shells, mobile launchers, and specialized utilities. This repository contains the React/TypeScript portfolio site.

## Features

- Project catalogue driven by `src/data/starwareData.ts` (e.g. StarDesktop / ModernShell, OrbitLauncher, ClearWater, StarExplorer)
- Project detail lightbox modal
- Stated principles in the data file: pragmatic utility first, offline-first and local sovereignty, zero telemetry, lightweight and high-performance
- Resilient image component for project artwork

## Run

```sh
npm install
npm run dev   # Vite, port 3000
```

## Build

```sh
npm run build
npm run preview
npm run lint  # tsc --noEmit
```
