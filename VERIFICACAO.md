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
| `bambu-studio-guia-completo.pdf` | 215 | `820783a429f6c02ac7085e9e2b982059e3b66d555580d56038826685961e9f60` |
| `orca-slicer.pdf` | 201 | `37ab83ac55a0fbd69e464a26eb5e651ff94a8f911088177b2569c15ec64343a5` |
| `anycubic-next-slicer.pdf` | 198 | `f4d64c66e7ad5b096fdb36470a5afc647b3280d8083a8a6e526e2f2c83fef5bc` |
| `prusa-slicer.pdf` | 185 | `0a18c8daae9e6062262d5f6f0876c9cdcabbffe468bfcb68098d538544dfe2ae` |
| `cura.pdf` | 163 | `ce13ce4ee1f698302b11287980418f91215277160076517b89413c9f07f956ce` |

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
