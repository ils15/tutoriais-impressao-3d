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
| `bambu-studio-guia-completo.pdf` | 215 | `02054804f95cbe8c0b1e72c868a3627a0e674feb8cff5811fd82559b0bb792b8` |
| `orca-slicer.pdf` | 201 | `36a77c66f285bbe0db73ece7d96d445ecb8700a666e4ff36099dc0f5539cbb84` |
| `anycubic-next-slicer.pdf` | 198 | `ca3f7ff53fb009bc0e6c6ec0789df7b2ff8af8d86bb6e7377273e53e1db7e9b4` |
| `prusa-slicer.pdf` | 185 | `555646382287d541055a75059305fee87e41f186e0da505509354d0dacf629a4` |
| `cura.pdf` | 163 | `81cbf4119bd88cd037d1bae2afd3fd394c07b7e1e9747cf6378f7163f3008997` |
| `lychee-slicer.pdf` | 153 | `e568c99c21970b60d488b4a5b3b20fb30f3961a0e4c8ea0f97745d6bc599e9a7` |
| `chitubox.pdf` | 119 | `9ddf0688e848e778a06831d0c7ef7d9e43a983e91155890316a685ada0b386bb` |
| `openscad.pdf` | 116 | `c1e39bff021a24568a664b86a59a524d4a44765c0d9470a3ce37deed4eb85c04` |
| `creality-print.pdf` | 163 | `d8280beb1734fcadcc80a62db39c58b3e0d5c3466c02b9dd270ae731699b81e4` |
| `freecad.pdf` | 101 | `3d845ebc433777d426f59af57c8e049aac8e9b6586d8ed7160768edf802da663` |
| `blender.pdf` | 100 | `14475d213ce2c5922c7974b9e1d2e30a8cd0679ff6d0e2794358cced83366bfa` |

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
