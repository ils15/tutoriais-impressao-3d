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
(atualizados em 2027-01-02):

| Guia | Páginas | SHA256 |
|------|---------|--------|
| `bambu-studio-guia-completo.pdf` | 215 | `8a2b8f9c4d21ce268bd35c33462d77785d1152021fdd74edb286010afc085b6a` |
| `orca-slicer.pdf` | 201 | `41ca405ad268e46f4e91014928a2711d8f75c56ad1cfa2cb5df0f544c76ab1e1` |
| `anycubic-next-slicer.pdf` | 198 | `66e6a24351c729a611aeff8e84c4e7e1f4dd375e0e7c1542df5024604fd358e8` |
| `prusa-slicer.pdf` | 185 | `1d78199ca5a61cc196e8c7461cf233dedf2e0f012718729aebecab15a247ecd4` |
| `cura.pdf` | 163 | `ef3a1bebd36062680fa2bcd8c49c3b76e0044d954fad109160a25cc58e9f5954` |
| `lychee-slicer.pdf` | 153 | `c6d66799e60c0fe4f9f95c25fb98d7e680fe50947a779b4e99a97a65f1ba74d0` |
| `chitubox.pdf` | 119 | `78f89e07d560f31b498149bd36fd2b529706cae3dcbfa67e59758bcee72c24d7` |
| `openscad.pdf` | 116 | `dce74716574269897c1e43efbf1725a76d1eaa0ea456a12b9f31eedddd85461c` |
| `creality-print.pdf` | 163 | `dd53e6ee2c5d59696d3144f98c7817d336a724c41e99ab51b2c33c15c9ab7c24` |
| `freecad.pdf` | 101 | `408f0dfd7c04c4b692c74fb986a96b2a27ec66b231894cb889661a37efb66547` |
| `blender.pdf` | 100 | `1c8b5935d5fc764a62c18ebeed743358165dc54d5a2b7f2dbc33288b09b516c8` |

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
