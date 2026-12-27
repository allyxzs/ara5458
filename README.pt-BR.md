# 🦋 ARA 5458 · Guia · Natureza para Crianças

[![CI](https://github.com/allyxzs/ara5458/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5458/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5458/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5458/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5458/)

## Sobre
Agent local-first e trilíngue para **Natureza para Crianças** no papel de **Guia**. Registre momentos e monte a retrospectiva.

- 🦋 Mapa de natureza para crianças
- 🦋 Diário de natureza para crianças
- 🦋 Perguntas sobre natureza para crianças
- 🦋 Próximos passos em natureza para crianças

## Print
![ARA 5458 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5458 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5458.cr` with specs in `spec/ara5458_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
