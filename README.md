# Tutoriais Impressão 3D BR — Grátis

Tutoriais gratuitos de impressão 3D, feitos para quem está começando e para quem
já imprime e quer dominar as configurações. Texto-fonte em Markdown, PDF gerado
automaticamente em cada atualização.

[![Licença: CC BY-NC-SA 4.0](https://img.shields.io/badge/Licen%C3%A7a-CC%20BY--NC--SA%204.0-lightgrey.svg)](LICENSE)

## Tutoriais

Cada tutorial traz telas do fatiador, exemplos de uso e passo a passo. Ordem de
produção: Bambu Studio, OrcaSlicer, Anycubic Next Slicer, PrusaSlicer, Cura,
Lychee Slicer, CHITUBOX, Anycubic Photon Workshop (os três últimos são de resina).

| Tutorial | Nível | Status |
|---|---|---|
| [Bambu Studio — Guia Completo](tutoriais/bambu-studio-guia-completo/) | Iniciante ao avançado | Em produção — 215 páginas, 42 imagens |
| [OrcaSlicer — Guia Completo](tutoriais/orca-slicer/) | Iniciante ao avançado | Em produção — 201 páginas, 40 imagens |
| [Anycubic Next Slicer — Guia Completo](tutoriais/anycubic-next-slicer/) | Iniciante ao avançado | Em produção — 198 páginas, 36 imagens |
| [PrusaSlicer — Guia Completo](tutoriais/prusa-slicer/) | Iniciante ao avançado | Planejado — depois do Anycubic Next Slicer |
| [Cura — Guia Completo](tutoriais/cura/) | Iniciante ao avançado | Planejado — depois do PrusaSlicer |
| [Lychee Slicer — Guia Completo](tutoriais/lychee-slicer/) | Iniciante ao avançado | Planejado — depois do Cura (resina) |
| [CHITUBOX — Guia Completo](tutoriais/chitubox/) | Iniciante ao avançado | Planejado — depois do Lychee Slicer (resina) |
| [Anycubic Photon Workshop — Guia Completo](tutoriais/photon-workshop/) | Iniciante ao avançado | Planejado — depois do CHITUBOX (resina) |

## Identidade visual — a mesma em todos os tutoriais

Regra permanente (Igor, 28/12/2026): todos os tutoriais usam SEMPRE a mesma
identidade visual do Impressão 3D Brasil — a do guia do Bambu Studio. Nunca
inventar outra identidade nem variar por guia.

- Paleta (tokens oficiais): navy `#101D40`, vermelho `#DC2626`, verde dica
  `#087A2B`, âmbar atenção `#92400E`, azul exemplo `#1D4ED8`.
- Ícones Font Awesome 5; caixas Dica/Atenção/Exemplo; fichas como cartões;
  fonte Inter (+ JetBrains Mono para código).
- Logotipo oficial (canônico, Igor 28/12 ~10:51, FINAL): `logo-3d-br.png` —
  marca da impressora (quadro com faixa inferior) com pílula azul e "BR" em
  branco no canto superior direito DENTRO do quadro, SEM etiqueta de cupom e
  SEM balão de conversa. Arquivo em `~/workspace/tutoriais/identidade/logo-3d-br.png`
  (PNG de verdade, 1024x1024). Histórico (não usar): `logo-3d-ofertas.png`
  (etiqueta de %, descartada e removida do repo), `logo-3d.png` (sem BR,
  intermediário), a versão com "BR" abaixo da marca (descartada 28/12 ~10:50),
  a variante do balão com BR (só referência) e `logo-3d-ofertas-br.png`
  (cupom + BR, só referência). `logo-3d-tag.png` e `logo-3d-chat.png` seguem
  guardadas. Nunca inventar logo. A capa de cada guia usa `logo-3d-br.png`
  copiado para `imagens/` do tutorial.
- ATENÇÃO (build): o pandoc só reescreve os caminhos das imagens do
  markdown; imagens no `header.tex` NÃO são reescritas — o caminho do logo
  na capa tem que ser relativo à RAIZ do repo (ex.:
  `tutoriais/bambu-studio-guia-completo/imagens/logo-3d-br.png`) e com `\par`
  depois do `\includegraphics`, senão o título fica na mesma linha do logo.
  Um caminho `imagens/...` no header quebra o build ("Unable to load
  picture").
- Referência: `tutoriais/bambu-studio-guia-completo/header.tex` e
  `tutoriais/bambu-studio-guia-completo/guia-filtro.lua` — copie esses arquivos
  para o novo tutorial e adapte só o nome do fatiador. Não mude cores, ícones
  nem o formato das caixas.

## Como baixar

- **PDF:** na página de [Releases](../../releases/latest) (baixe sempre a versão
  mais recente) ou na seção Tutoriais do site
  [impressao3dbr.com.br/tutoriais](https://impressao3dbr.com.br/tutoriais).
- **Texto-fonte:** neste repo, em `tutoriais/<nome-do-tutorial>/`.

Sem cadastro, sem pagamento.

## Licença — CC BY-NC-SA 4.0

Todo o conteúdo (texto, imagens e PDFs) é licenciado em
**Creative Commons Atribuição-NãoComercial-CompartilhaIgual 4.0 Internacional
(CC BY-NC-SA 4.0)**. Texto integral em [LICENSE](LICENSE).

- Pode baixar, ler, imprimir e compartilhar **de graça**.
- Pode adaptar, desde que dê os créditos e compartilhe pela mesma licença.
- **NÃO pode usar para fins comerciais:** proibido vender o PDF, os capítulos
  ou usar o conteúdo em curso ou material pago.

Aviso em cada PDF: "Grátis — CC BY-NC-SA 4.0 — proibido o uso comercial".

## Ajude a divulgar

O material é grátis, e a contrapartida é a divulgação. Compartilhe o link oficial
(para todo mundo baixar sempre a versão mais nova). Texto pronto para copiar e
colar no Telegram e no Facebook — o arquivo está em
[`divulgacao/texto-divulgacao.md`](divulgacao/texto-divulgacao.md), com a
imagem em [`divulgacao/divulgacao-apostilas.png`](divulgacao/divulgacao-apostilas.png):

![Apostilas gratuitas — Bambu Studio, OrcaSlicer e Anycubic Next Slicer](divulgacao/divulgacao-apostilas.png)

> Olá, gente! Disponibilizamos algumas apostilas dos fatiadores para vocês.
> São guias completos: Bambu Studio (186 páginas), OrcaSlicer (201 páginas) e
> Anycubic Next Slicer (198 páginas). O conteúdo é 100% gratuito, para uso não
> comercial — e em caso de uso, os devidos créditos devem ser dados
> (CC BY-NC-SA 4.0). Baixe grátis em
> https://github.com/ils15/tutoriais-impressao-3d

- Site de ofertas: https://ofertachina.com.br
- Impressão 3D: https://impressao3dbr.com.br
- Telegram: https://t.me/OfertasChina20 · https://t.me/OfertasBrasil20 ·
  https://t.me/ImpressaoBROfertas
- Instagram: https://www.instagram.com/ofertaschina20

## Contribuir

Encontrou um erro ou quer sugerir um tutorial? Abra uma issue neste repo.
Conteúdo novo e correções são bem-vindos — todo o conteúdo segue a mesma
licença CC BY-NC-SA 4.0.
