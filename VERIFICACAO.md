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
| `bambu-studio-guia-completo.pdf` | 215 | `ad308129963b70782f163364d781639701836ec6bc2eebfffe6e889511abe007` |
| `orca-slicer.pdf` | 201 | `e9ec52c9578e154c4cd514cd7bede71835eba5ebead431060f9dced068e96435` |
| `anycubic-next-slicer.pdf` | 198 | `b552fe3634021a2630f51491ddbe26f9452026ba7991194d8491f4b080ca96c1` |
| `prusa-slicer.pdf` | 185 | `94831f7ec33c6427b66aae03dc4c7e149702023f559e9a3c047af6196546eee3` |
| `cura.pdf` | 163 | `f2fcac8e041db10ab3d7d5ea0b5792a1f07f3b58a3c533ae6a3f7f8bb89ad773` |
| `lychee-slicer.pdf` | 153 | `043a59ce52d1b2c33e55d9953be4a698ff7a3dd580a7bef371c7efc1ca8954db` |
| `chitubox.pdf` | 119 | `f67d065cc507ef82c3d11269af5740b991bad05700985b746f691c3a0975061a` |
| `creality-print.pdf` | 163 | `357f595a62af68ef64df4c39541260fed41e6603b8639769f184a5ee456471cb` |
| `freecad.pdf` | 101 | `7c256d1cf9264590bb0030172c7d65800e391c1224e5d45d4c765d5df8d4ba47` |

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
