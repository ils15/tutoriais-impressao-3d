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
| `bambu-studio-guia-completo.pdf` | 215 | `5b7827d709ba4d12c68d34d4d46eb74389a3583c40cef7e2e413167c8d41a965` |
| `orca-slicer.pdf` | 201 | `cd71dac5c53501fbc924859340ba4959b1b332289bb61a32c3722cd1e9469cbb` |
| `anycubic-next-slicer.pdf` | 198 | `8ec6ab792ffa370f5124d7e07a45332600c159ab0410b04a4600e7bd34877870` |
| `prusa-slicer.pdf` | 185 | `5f205fadf4b96735309d765545875183155dcbe87d7eb9abba144afc9c2b0f03` |
| `cura.pdf` | 163 | `68302d6670efd221128b50955634c0ddbf719bacc437dbc53063ba9fc79516f1` |
| `lychee-slicer.pdf` | 153 | `e7dc0a722194f9ba3fe821dd601df7c876064de28083371e683fcaddbe6cfcee` |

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
