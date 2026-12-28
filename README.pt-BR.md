# 🗺️ ARA 5546 · Organizador · Bacias Hidrográficas

[![CI](https://github.com/allyxzs/ara5546/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5546/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5546/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5546/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5546/)

## Sobre
Agent local-first e trilíngue para **Bacias Hidrográficas** no papel de **Organizador**. Organize convidados, confirmações, mesas e responsabilidades.

- 🗺️ Primeiros passos em bacias hidrográficas
- 🗺️ Rotina de bacias hidrográficas
- 🗺️ Erros comuns em bacias hidrográficas
- 🗺️ Revisão de bacias hidrográficas

## Print
![ARA 5546 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5546 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir órgãos oficiais e profissionais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5546.cr` with specs in `spec/ara5546_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
