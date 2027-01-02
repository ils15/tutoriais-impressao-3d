# Verificação — as apostilas são gratuitas?

Sim. Os guias de fatiadores e de modelagem do Impressão 3D Brasil são **gratuitos**, sob a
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
(atualizados em 2027-01-02):

| Guia | Páginas | SHA256 |
|------|---------|--------|
| `bambu-studio-guia-completo.pdf` | 215 | `70d2a4f260dff204b96fee75cfd959468388bd65da497776e9643f6c62b653ff` |
| `orca-slicer.pdf` | 199 | `7d47418515ab65b32601e20c6325e6344e814605ab4d467e7f51af4d42182c1c` |
| `anycubic-next-slicer.pdf` | 198 | `28cefe85254cdfafb4b72a444f4564f0f9ac6c9d798e44c98db26da8a73dcf2f` |
| `prusa-slicer.pdf` | 182 | `e572fd7fb622cf0db305c21927332e49ed83539a65dec754fcc4848628f4b080` |
| `cura.pdf` | 163 | `7917d2db5e005994fe1de0d0d1dcf71dc02a0c7213ffb4caa3df0961c36f2662` |
| `lychee-slicer.pdf` | 152 | `ceb43a673b3fd9c2741965fc8996728449abd174ed4effc0edc6ccb7fbe256bf` |
| `chitubox.pdf` | 119 | `3fd3d03879993fe570fb7b255a82c83e463f672c92f076069733b340fa09b46c` |
| `openscad.pdf` | 117 | `2066f41c4455470cb9bd84f6017a98e8029a80ddb83e5a9d3ba55f89184ee81a` |
| `creality-print.pdf` | 163 | `e09435e3f301243b1f71401d3de61b298b8887391767b63649cd69818ef5e718` |
| `freecad.pdf` | 100 | `df387143c841c438be8179df21a6ef3d9ee3173f7ccc46b13222295deb7a314c` |
| `blender.pdf` | 100 | `caf17f694245d99761c783a211acdfd039d8ca97fd8501354b3ef90e67d4684c` |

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
