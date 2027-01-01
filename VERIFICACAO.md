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
| `bambu-studio-guia-completo.pdf` | 215 | `68ad23711ca75f5ba96fe9b3e6f98ff997142e3258a0e395468838514b07bd56` |
| `orca-slicer.pdf` | 201 | `2a0662c965e36fe8bea2ebd1b4bbe63079337b3fed3f99e23b82d6680f8876cd` |
| `anycubic-next-slicer.pdf` | 198 | `5cbe166aecd52e350e8c57b8913fc8c38ed8c44c5c7a3298bbbbb76bd1f3eedd` |
| `prusa-slicer.pdf` | 185 | `8ea781a237312cfa75ae73c260670011a68fb90c23aeb9b32f42911d9b7d4223` |
| `cura.pdf` | 163 | `fb8dffc11b57589e8bfd3d4ed92c2cc0bb60847e1ade3295c6ec6bf486c230e2` |
| `lychee-slicer.pdf` | 153 | `909c55989e97f6d2ff8b52b788494bf3fefd76c78ca5e3f70b296b69c0e1b3a1` |
| `chitubox.pdf` | 119 | `909f614887b521fba83e2120705b629af211eb9da8b906c6dbeb6b1ae2db6450` |
| `creality-print.pdf` | 163 | `2403b22fb842b063eb3b9d1a29685e12a7a6e5bbc783641d48a2303fadd8c230` |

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
