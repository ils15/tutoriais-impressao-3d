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
| `bambu-studio-guia-completo.pdf` | 215 | `63ed8ce4836ba76a436359136273d1d69acb683a936a664311c0fc00948c4bc2` |
| `orca-slicer.pdf` | 201 | `14b1f7cc15825d45f598be4c3b2584b489be4159afadb1f1029e86cde65cfcdb` |
| `anycubic-next-slicer.pdf` | 198 | `83d778796b16750b5488bfe1029ff73adc659ca695f201b44302c889d7f8b89f` |
| `prusa-slicer.pdf` | 185 | `58226cb207b0c814bbc43889e2bee5e3396100632a88288b7d2e4f356ec3db2a` |
| `cura.pdf` | 163 | `091b5c207a4ab33c2deab648865b0b0fa94d8e4f0c2423f06907fedadd4f842c` |
| `lychee-slicer.pdf` | 153 | `7f3d4c0c2ab31b67728233b9be407cbef456f9d044d55d5619473452a71823c4` |
| `chitubox.pdf` | 119 | `b95a6782e7d077b404c8ba9f979828d6e3883897070edab6c2fa11f944122afa` |
| `creality-print.pdf` | 163 | `778efa364a4154aa1a5901873af838ec302194de477c8bbf2e1145d16202031a` |
| `freecad.pdf` | 101 | `9c4ce00c781bb3281a3109731840129c605552e36c80b467a501e8311b80380e` |
| `blender.pdf` | 100 | `8ab94177ea09755ebac7acdad1c14822a310a7ed3dd402c8cb2ad731f9e8dbed` |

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
