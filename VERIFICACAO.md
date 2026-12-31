# Verificação — as apostilas são gratuitas?

Sim. Os guias de fatiadores do Impressão 3D Brasil são **gratuitos**, sob a
licença **CC BY-NC-SA 4.0**: você pode baixar, ler, imprimir e compartilhar
de graça — desde que dê os créditos e não use o material para fins comerciais.

## Baixe sempre do link oficial

- Repositório: https://github.com/ils15/tutoriais-impressao-3d
- PDFs (versão mais recente): https://github.com/ils15/tutoriais-impressao-3d/releases/latest
- Site: https://impressao3dbr.com.br/tutoriais

Só o link oficial garante que você está baixando a versão atualizada. Cópias
repassadas por aí podem estar desatualizadas ou alteradas.

## Como conferir se o seu PDF é o oficial

Compare o SHA256 do arquivo que você baixou com os valores abaixo
(atualizados em 2026-12-31):

| Guia | Páginas | SHA256 |
|------|---------|--------|
| `bambu-studio-guia-completo.pdf` | 215 | `07a10e761ae3b30cd86d04ccfaa5b6ce21f2e55fff955c98d1b76974a83bea81` |
| `orca-slicer.pdf` | 201 | `4659ef0d87c2b99ddf1598c1918d33081ed45f093015c1792bb34e0a399bfffd` |
| `anycubic-next-slicer.pdf` | 198 | `8f0dc53b09dfbc28ca3ec6192b241e670f02a9b317ed099df6dcf0205a4ff292` |
| `prusa-slicer.pdf` | 185 | `6394034f171564d982dea3288173244e5b3f00b4e46a899c2ea1d8bf8275b29f` |
| `cura.pdf` | 163 | `ff12d1ca752d2cf1106e11ae0629c252f0f672e7fc3686013a04daed21044f68` |
| `lychee-slicer.pdf` | 153 | `04bf3933032ff9ce5f7bcd1d4b13561a2cbea0008a44af1fed7a4a58f42f9879` |
| `chitubox.pdf` | 119 | `391fc627ce6aea0a69421847c2ed9a8b5ce9f335b0f8bb83f3df008b044c6214` |
| `creality-print.pdf` | 163 | `b4bc8e06daced386687f29995e7c6d05359bb0b3bbafa9684db780bc01603650` |

No Linux ou macOS, rode no terminal, na pasta do arquivo:

```sh
sha256sum bambu-studio-guia-completo.pdf
```

No Windows (PowerShell):

```powershell
Get-FileHash bambu-studio-guia-completo.pdf -Algorithm SHA256
```

Se o valor for igual ao da tabela, o PDF é o oficial. Se for diferente,
baixe de novo do link oficial.

## Encontrou alguém vendendo as apostilas?

A licença proíbe o uso comercial: ninguém pode vender os PDFs nem usá-los
em curso ou material pago. Se você encontrar uma cópia sendo vendida,
denuncie abrindo uma issue neste repositório:
https://github.com/ils15/tutoriais-impressao-3d/issues
