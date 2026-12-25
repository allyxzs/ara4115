# 🦜 ARA 4115 · Planificador · Aves de compañía

[![CI](https://github.com/allyxzs/ara4115/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4115/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4115/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4115/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4115/)

## Acerca de
Agente de cuidado de mascotas local-first y trilingüe para **Aves de compañía** en el rol de **Planificador**. Planifica tareas, plazos, presupuesto y cuenta regresiva.

- 🦜 Limpieza de la jaula
- 🦜 Tiempo de vuelo
- 🦜 Verduras frescas
- 🦜 Momento de canto

## Captura
![ARA 4115 screenshot](docs/screenshot.png)

## Demostración
![ARA 4115 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos de la mascota y del tutor quedan en tu navegador (localStorage), sin cuentas y sin rastreo. El contenido de salud es educativo y no reemplaza al veterinario.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4115.cr` with specs in `spec/ara4115_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
