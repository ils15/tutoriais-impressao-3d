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
(atualizados em 2027-01-01):

| Guia | Páginas | SHA256 |
|------|---------|--------|
| `bambu-studio-guia-completo.pdf` | 215 | `0da8aaedb1de60b12048bffb502017517128b6d6c205999f2ed8e613633d4285` |
| `orca-slicer.pdf` | 201 | `2d22a9212fcadaf6bed02b05fb7739cea3a3d00ca5cb5ac717b50e6d5239dbd1` |
| `anycubic-next-slicer.pdf` | 198 | `f2c8876d4921c383d8c9914ef0e4ecba52313497f99ed1b9a485b2a2441564d4` |
| `prusa-slicer.pdf` | 185 | `83bd461d793bca92cd40040c7fc184f9f04ff19c8eb0593c8a857413cd8daa25` |
| `cura.pdf` | 163 | `4b1a914042587eacc6d884aaf4f7136fd7e5a4a933e44334f69eac707384b5de` |
| `lychee-slicer.pdf` | 153 | `812796591f2b9e00cc82c54573faac6bf6494c93b03061277b56ef1f77fcc189` |
| `chitubox.pdf` | 119 | `dbe25a7c2d79e73f8a8ee3a1005682ecce235d5f5821c13b7963d161e4fcb593` |
| `creality-print.pdf` | 163 | `9f48f8268b4abed0f78ec01f4ea05003903fc10cd02bcdf26ae5c6b37eae8b1a` |
| `freecad.pdf` | 101 | `98e638c045b0bfd4f886473da829b011e4206beff0785a0ea86fe3d9c85867ca` |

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
