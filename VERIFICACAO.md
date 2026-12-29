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
(atualizados em 2026-12-29):

| Guia | Páginas | SHA256 |
|------|---------|--------|
| `bambu-studio-guia-completo.pdf` | 215 | `e81f9f9d925c6059c78210abcbe1ff8c733f0f214df909b1e0fb89488411b319` |
| `orca-slicer.pdf` | 201 | `017f54efb2f3aae7137ddc7a5b1967215f0d951c1c5070d079ba9c92c0a42281` |
| `anycubic-next-slicer.pdf` | 198 | `16085a0b0230d9083790f94ce1287931b40686d1ab93344fb8594f2bdbbb844d` |
| `prusa-slicer.pdf` | 185 | `b0698b828784632f67bea38c32a1f479558e25b923085ab415e489791b2e624b` |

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
