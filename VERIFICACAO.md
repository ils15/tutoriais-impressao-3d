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
| `bambu-studio-guia-completo.pdf` | 215 | `572c54e9fafb841c0f3fec90ba401a0a54dc9386f30ba950efd859c9837887b9` |
| `orca-slicer.pdf` | 199 | `08bea0d5aba24a98e06e19c36ada67986e85862751d139337cf6a1f3c3fa0e09` |
| `anycubic-next-slicer.pdf` | 198 | `e2750df63f49e226bf351219114c90b539f23d01cfcb6643fec9010f861880fa` |
| `prusa-slicer.pdf` | 182 | `e8ac74336d59ec64a9e5a48f080744f90f31fe537c6371f4a5e16dba06fca2c7` |
| `cura.pdf` | 163 | `6959d6c9586539cccb28f48e2d0fa5d89c432948e365f4992c5123417bb8a6a5` |
| `lychee-slicer.pdf` | 152 | `d00d81bfdac0dda38c50a0efce522a98b9a4ca8d98f7517dff5bc133ef065f4e` |
| `chitubox.pdf` | 119 | `d180591ae987edb88f73120e0e76107bcdae8d67334af48ca17b035127ee42a6` |
| `openscad.pdf` | 117 | `9c8de9fb1b6432bfa09a17a2caff705a6cce71dbe1a5fe27d83411b60f4c15d0` |
| `creality-print.pdf` | 163 | `8ffef4df3cb138eb9e3257d434dc93f905a29a2a23bf6d6aded2e037d3b8559c` |
| `freecad.pdf` | 100 | `6c1bbc1db01e4f726f7cfac514a191b6306b7fb83a159eae33702ee5a8bc33c4` |
| `blender.pdf` | 100 | `6ea7c9629bf5394106cbcc79f26e47edc2c5ffe1c0fb6feefddac59fe04c7112` |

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
