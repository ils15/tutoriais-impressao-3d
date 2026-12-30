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
(atualizados em 2026-12-30):

| Guia | Páginas | SHA256 |
|------|---------|--------|
| `bambu-studio-guia-completo.pdf` | 215 | `d4e54688bba09fbd52e93d7520eb7e5072f8166f03ba9fcd2d45590e9313a1bb` |
| `orca-slicer.pdf` | 201 | `cc017108bff5853b2600af748903ead6dbc8f66261cdb0e9e6993cbf1bda41bd` |
| `anycubic-next-slicer.pdf` | 198 | `73695603c32b5609067281cf79affbc34912e8710bd121357de1d91c0d3601e4` |
| `prusa-slicer.pdf` | 185 | `707b904edd43cde389840ea31e3780ca21b1a24400c44a791d29d7f783e7700d` |
| `cura.pdf` | 163 | `93f991d93879e4d54872eb73b4029c526973d7cc5487489f7cdddce9513a7c2d` |
| `lychee-slicer.pdf` | 153 | `9dd7a068dac9f095142b682f995475effe65c40d0723d69d8083a3d149980afb` |
| `chitubox.pdf` | 119 | `1b39c7bf9edc1de584b2cd9b12761481df01bc21b37387b4abf1c9eca62eaaba` |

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
