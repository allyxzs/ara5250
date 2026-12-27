# ☀️ ARA 5250 · Planejador · Energia Solar Doméstica

[![CI](https://github.com/allyxzs/ara5250/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5250/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5250/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5250/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5250/)

## Sobre
Agent local-first e trilíngue para **Energia Solar Doméstica** no papel de **Planejador**. Planeje tarefas, prazos, orçamento e contagem regressiva.

- ☀️ Metas de energia solar doméstica
- ☀️ Kit de energia solar doméstica
- ☀️ Calendário de energia solar doméstica
- ☀️ Favoritos de energia solar doméstica

## Print
![ARA 5250 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5250 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir normas e serviços oficiais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5250.cr` with specs in `spec/ara5250_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
