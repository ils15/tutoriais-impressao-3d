---
title: "UltiMaker Cura — Guia Completo"
subtitle: "Do primeiro fatiamento ao domínio das configurações"
lang: pt-BR
date: 2026-12-29
---

---

# Sobre este guia

Este guia é gratuito, sob a licença CC BY-NC-SA 4.0.

Você pode baixar, ler, imprimir e compartilhar de graça, desde que dê os créditos e não use para fins comerciais.

Não pode vender este guia, nem incluí-lo em curso, apostila ou material pago, nem remover os créditos e a licença. Pode adaptar, desde que mantenha a mesma licença.

Baixe sempre a versão atualizada no link oficial: github.com/ils15/tutoriais-impressao-3d

Encontrou alguém vendendo? Denuncie abrindo uma issue no repositório: github.com/ils15/tutoriais-impressao-3d/issues

## Versão coberta e impressora de referência

**Versão coberta: UltiMaker Cura 5.14.1** (estável, lançada em 8 de dezembro de 2026). É um patch de segurança sobre a 5.14.0: corrige uma vulnerabilidade ao abrir arquivos `.3mf` de fonte não confiável. A 5.14.0 saiu em 5 de novembro de 2026 e trouxe as novidades que este guia cobre em detalhe: **paint-on supports** (pintar regiões de suporte direto no modelo), o **painel de configurações com abas**, a seleção de superfície, o pacote nativo para Windows ARM e um processamento de G-code revisado. Se a sua versão for outra, quase tudo aqui continua valendo, mas os nomes de menu e os valores padrão podem diferir em detalhes.

O UltiMaker Cura é um fatiador gratuito e de código aberto (licença LGPL-3.0; o motor de fatiamento, o CuraEngine, é AGPL-3.0), mantido pela UltiMaker. Ele transforma um modelo 3D (`.stl`, `.3mf`, `.obj` e outros) em G-code — as instruções que a impressora executa: caminho do bico, filamento, velocidade, temperaturas e suportes. Ele é o fatiador original do ecossistema Ultimaker e a base de onde nasceram muitos outros fatiadores: quem aprende o Cura entende a lógica de todos os outros — os nomes mudam, os conceitos são os mesmos.

Você não precisa ter impressora nenhuma para acompanhar este guia: o Cura é gratuito e pode ser instalado em qualquer computador para estudar, fatiar e estimar tempo e custo. A impressora de referência usada em todo o guia é a **Ultimaker S5, bico 0,4 mm**, com filamento **Generic PLA** e o perfil de impressão **Normal (0,15 mm)** — a combinação que o próprio assistente inicial sugere para começar. A S5 é uma impressora de dupla extrusão, com mesa de 330 × 240 × 300 mm, mesa aquecida e volume de impressão aquecido. Todos os valores padrão citados foram lidos na tela do programa e nos arquivos de perfil da versão 5.14.1: se você repetir os passos com a mesma impressora, vai ver os mesmos números. Quando um valor não pôde ser confirmado nos arquivos, o guia diz isso claramente — nunca invente um número na sua tela, e nunca confie num número inventado aqui.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi pensada para quem está começando. Se você já imprime há um tempo, pule direto para o capítulo do assunto que precisa. O Apêndice A explica os parâmetros do programa um a um, para consulta rápida.

**A ficha de consulta:** ao longo do guia, cada ajuste importante aparece no mesmo formato — *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. A ideia é que você consiga responder, em segundos, "mexo nisso ou deixo quieto?".

---

# Capítulo 1 — Começando

## 1.1 O que é o UltiMaker Cura

O UltiMaker Cura é o fatiador da UltiMaker, a fabricante holandesa das impressoras Ultimaker — as máquinas que ajudaram a popularizar a impressão 3D profissional e doméstica. Ele é gratuito, de código aberto (o código está no GitHub, em github.com/Ultimaker/Cura) e roda em Windows, macOS e Linux. Na prática, ele faz o mesmo trabalho de qualquer fatiador: pega um modelo 3D, corta em camadas, decide por onde o bico passa, quanto filamento sai em cada ponto, a que temperatura e a que velocidade — e grava tudo em G-code.

O que o Cura tem de diferente:

- **É o original.** Muitos fatiadores populares nasceram dele ou copiaram sua lógica de perfis. Quem aprende o Cura entende a lógica de todos os outros — os nomes mudam, os conceitos são os mesmos.
- **Perfis de centenas de impressoras.** Na primeira execução ele oferece impressoras Ultimaker e de dezenas de outros fabricantes — Creality, Anycubic, Elegoo, Prusa, Voron e muitas outras — cada uma com bico, mesa e limites próprios. Você não precisa montar um perfil do zero para a sua impressora.
- **Três elementos separados.** Impressora, material e perfil de impressão são três escolhas independentes. Trocar o filamento não apaga seus ajustes de qualidade; trocar o bico não apaga o material. Essa separação é a ideia central do Cura e aparece em todo o guia.
- **Dois modos de configuração.** O modo Recommended (Recomendado) resolve 90% dos casos com quatro controles; o modo Custom (Personalizado) abre mais de 400 parâmetros, organizados em categorias e com busca. Você começa no simples e só abre o avançado quando precisa.
- **Impressão em rede sem complicação.** Com o UltiMaker Connect (na impressora) ou o Digital Factory, você envia o G-code pela rede e acompanha a impressão — sem depender de cartão SD ou pen drive.
- **Suportes em árvore e relâmpago.** Além do suporte normal, o Cura oferece suportes em árvore (Tree) e relâmpago (Lightning), que gastam menos material e saem mais fácil — e, desde a 5.14, dá para pintar onde o suporte vai e onde ele não vai.

> **Dica:** se você já usa outro fatiador, vai reconhecer quase tudo: a mesa (aqui chamada de Build Plate), a pré-visualização camada por camada e os perfis de impressão, material e impressora são praticamente os mesmos. A diferença aparece nos detalhes — e é neles que este guia se concentra.

## 1.2 Baixar e instalar

O Cura é gratuito. A página oficial é ultimaker.com/software/ultimaker-cura; as versões são publicadas no GitHub, em github.com/Ultimaker/Cura/releases. A versão coberta por este guia é a **5.14.1**, lançada em 8 de dezembro de 2026. Baixe sempre do site oficial ou do GitHub oficial — nunca de sites de download de terceiros, que podem empacotar o instalador com programas indesejados.

**Windows.** Baixe o instalador `.exe` da versão 5.14.1 (cerca de 300 MB) e execute. Na primeira execução o Windows pode mostrar o aviso de aplicativo desconhecido — clique em "Mais informações" e depois em "Executar assim mesmo". Desde a 5.14.0 existe também um pacote nativo para Windows ARM (processadores Snapdragon), que é o que você deve baixar se o seu computador usa ARM. A instalação é padrão: avançar, aceitar a licença LGPL-3.0, escolher a pasta, concluir. O Cura não precisa de conta nem de login para funcionar.

**macOS.** Baixe o `.dmg` (cerca de 300 MB), abra e arraste o UltiMaker Cura para a pasta Aplicativos. Na primeira abertura, o macOS pode bloquear o aplicativo: vá em Ajustes do Sistema → Privacidade e Segurança e clique em "Abrir assim mesmo". O Cura roda em Macs Intel e Apple Silicon.

**Linux.** Baixe o **AppImage** (`UltiMaker-Cura-5.14.1-linux-X64.AppImage`, cerca de 400 MB). O AppImage não precisa instalar nada: dê permissão de execução ao arquivo (botão direito → Propriedades → Permissões → "Permitir executar como programa", ou no terminal `chmod +x UltiMaker-Cura-5.14.1-linux-X64.AppImage`) e execute com duplo clique ou `./UltiMaker-Cura-5.14.1-linux-X64.AppImage`. Ele carrega todas as dependências dentro do próprio arquivo. Se preferir, o Cura também está disponível em outras formas de distribuição mantidas pela comunidade (Flatpak e pacotes de distribuição), mas o AppImage é o formato oficial.

![A primeira execução do Cura 5.14.1: o acordo de usuário que aparece antes do assistente inicial](imagens/cap-01-01.png)

> **Atenção:** o Cura 5.14.1 é um patch de segurança. Se você ainda usa a 5.14.0, atualize: a vulnerabilidade corrigida está na abertura de arquivos `.3mf` de fonte não confiável — e arquivo `.3mf` baixado da internet é exatamente fonte não confiável. A atualização é gratuita e mantém seus perfis e impressoras.

## 1.3 O assistente inicial
![O assistente inicial: escolha da impressora, com a Ultimaker S5 selecionada](imagens/cap-01-02.png)


Na primeira execução, o Cura abre o **assistente de configuração** (o "primeiro uso"). Ele faz três perguntas, nesta ordem:

1. **Idioma e privacidade.** Escolha o idioma (português brasileiro está disponível) e decida se quer enviar dados anônimos de uso para a UltiMaker. Enviar ou não enviar não muda nada no funcionamento — é só telemetria anônima para melhorar o programa.
2. **Impressora.** O assistente mostra a lista de impressoras. Escolha **Ultimaker S5** (em "Ultimaker", no topo da lista) para acompanhar este guia — ou a sua impressora, se já tiver uma. Se a sua impressora não estiver na lista, escolha "Custom" e configure mesa, bico e limites à mão (Capítulo 3.7).
3. **Material e bico.** O assistente sugere o bico AA 0,4 mm e o material Generic PLA. Aceite. O perfil de impressão sugerido é o **Normal (0,15 mm)**.

Depois do assistente, o Cura abre a tela principal com a mesa vazia, o painel de configurações à direita e a barra de estágios no topo: **Prepare**, **Preview** e **Monitor**. Pronto: você já pode fatiar.

> **Na prática:** se você pulou o assistente sem querer ou escolheu a impressora errada, não precisa reinstalar. Vá em Settings → Printer → Add Printer (ou clique no nome da impressora no topo do painel) e refaça a escolha. O assistente pode ser reaberto a qualquer momento em Help → Show First Run Wizard — o atalho está no Apêndice C.

## 1.4 O primeiro fatiamento em 5 minutos

Você vai fatiar um cubo de calibração de 20 mm — o modelo mais impresso do mundo — sem tocar em nenhum parâmetro avançado. O objetivo é ver o ciclo completo: abrir o modelo, fatiar, olhar o tempo e salvar o G-code.

1. **Baixe o modelo.** O cubo de 20 mm (conhecido como "cubo de calibração") está em qualquer repositório de modelos 3D — busque por "20mm calibration cube" no Printables, no Thingiverse ou no Thangs. Salve o arquivo `.stl` numa pasta que você lembre. O guia usa os modelos de demonstração que acompanham este capítulo: `cubo-20mm.stl`, `cilindro-30mm.stl` e `vaso.stl`.
2. **Abra no Cura.** Arraste o arquivo para dentro da janela do Cura, ou use File → Open File(s). O cubo aparece no centro da mesa, em azul.
3. **Confira os três elementos.** No topo do painel direito, confirme: impressora **Ultimaker S5**, material **Generic PLA**, perfil **Normal 0,15 mm**. Se algum estiver diferente, clique e escolha.
4. **Clique em Slice.** O botão azul no canto inferior direito diz "Slice" (Fatiar). Clique. Em poucos segundos ele muda para "Save to File" e mostra o tempo estimado, a quantidade de filamento e o custo.
5. **Olhe a pré-visualização.** Clique no estágio **Preview** no topo. Arraste o controle de camadas e veja o cubo sendo construído camada por camada. É aqui que você confere se está tudo certo antes de imprimir.
6. **Salve.** Clique em "Save to File" e escolha onde guardar o arquivo `.gcode`. É esse arquivo que vai para a impressora — por pen drive, cartão SD ou rede.

![O cubo de calibração de 20 mm na mesa do Cura, com o botão Slice no canto inferior direito](imagens/cap-01-04.png)

> **Dica:** o botão Slice só aparece quando há um modelo na mesa. Se ele estiver cinza, confira se o modelo carregou — às vezes o arquivo abre fora da mesa ou minúsculo, e o Cura centraliza com o atalho `Ctrl + Shift + A` (Arrange All Models). Veja o Capítulo 2.7.

**O que você acabou de fazer.** O Cura cortou o cubo em 133 camadas de 0,15 mm (20 mm ÷ 0,15 mm), decidiu o caminho do bico em cada camada, calculou a quantidade de filamento e escreveu as instruções em G-code. Tudo isso com três cliques e nenhum parâmetro ajustado. O resto deste guia é aprender a intervir nesse processo — quando vale a pena e quando é melhor deixar quieto.

## 1.5 O projeto de demonstração

Este guia usa três modelos de demonstração ao longo dos capítulos. Eles são pequenos, imprimem rápido e mostram coisas diferentes:

| Modelo | Arquivo | O que ele ensina | Tempo aproximado (Normal 0,15 mm) |
|---|---|---|---|
| Cubo 20 mm | `cubo-20mm.stl` | Primeira camada, paredes, topo sólido, medição de precisão | ~25 minutos |
| Cilindro 30 mm | `cilindro-30mm.stl` | Curvas, costura (Z Seam), retração em curvas | ~35 minutos |
| Vaso | `vaso.stl` | Modo espiral (Spiralize), paredes finas, resfriamento | ~40 minutos |

Imprima os três, nesta ordem, antes de avançar para o Capítulo 4. O cubo valida a calibração básica; o cilindro mostra como o Cura trata curvas e costura; o vaso é o primeiro contato com um modo especial. Se algum deles sair errado, o Capítulo 11 tem a ficha do problema — e quase sempre a causa está na primeira camada ou na temperatura, não no fatiador.

> **Na prática:** guarde os três G-codes gerados com os nomes `cubo-20mm.gcode`, `cilindro-30mm.gcode` e `vaso.gcode` numa pasta chamada `primeiras-impressoes`. Daqui a um mês, quando você já estiver ajustando parâmetros, imprima o cubo de novo com os mesmos ajustes e compare: é a forma mais honesta de saber se você melhorou ou piorou alguma coisa.

## 1.6 Os modos Recommended e Custom

O painel de configurações do Cura tem dois modos, e entender a diferença entre eles economiza horas de confusão:

- **Recommended (Recomendado).** Mostra poucos controles: altura de camada (através do perfil), preenchimento (Infill Density), suportes (Generate Support), adesão à mesa (Build Plate Adhesion) e pouco mais. É o modo padrão e resolve a imensa maioria das impressões. Se você está começando, fique aqui por semanas.
- **Custom (Personalizado).** Mostra todas as categorias — Quality, Shell, Infill, Material, Speed, Travel, Cooling, Support, Build Plate Adhesion, Mesh Fixes, Special Modes e Experimental — com centenas de parâmetros, campo de busca e, desde a 5.14, **abas** que organizam as categorias. É aqui que vivem os ajustes deste guia.

Os dois modos fatiam com os mesmos valores: o Recommended é só uma janela menor sobre os mesmos parâmetros. Mudar o preenchimento para 20% no Recommended é exatamente o mesmo que mudar o Infill Density para 20% no Custom. Nada se perde ao trocar de modo — e nada do que você ajustou no Custom some quando volta para o Recommended; os controles simplesmente ficam escondidos.

> **Dica:** o botão de troca fica no topo do painel de configurações. Se um tutorial da internet disser "vá em Custom", é só clicar ali. E se o painel parecer vazio demais, confira se você não está no modo Recommended sem perceber — é a causa mais comum de "não acho esse parâmetro".

## 1.7 Os três elementos: impressora, material e perfil

Tudo no Cura gira em torno de três escolhas independentes, que ficam no topo do painel direito:

1. **Impressora.** Define o tamanho da mesa, o diâmetro do bico, o número de extrusores, a velocidade máxima e o G-code de início e fim. A S5 tem mesa de 330 × 240 × 300 mm e dois extrusores. Trocar de impressora troca os limites físicos — um modelo que cabe na S5 pode não caber numa impressora menor.
2. **Material.** Define temperatura do bico e da mesa, retração, ventilação e fluxo. O Generic PLA imprime a 200 °C no bico e 60 °C na mesa, com retração de 6,5 mm (valores lidos no arquivo do material na 5.14.1). Trocar para PETG muda temperaturas, retração e ventilação de uma vez.
3. **Perfil de impressão.** Define qualidade e comportamento: altura de camada, velocidade, paredes, preenchimento, suportes. O perfil Normal (0,15 mm) é o equilíbrio entre qualidade e tempo. O perfil é sempre relativo a uma impressora e a um material — o Normal da S5 com PLA não é o mesmo Normal da S5 com ABS.

A ordem importa: primeiro a impressora, depois o material, depois o perfil. Quando você muda a impressora, o Cura recarrega material e perfil compatíveis; quando muda o material, o perfil se ajusta às temperaturas dele. Se um parâmetro parecer "travado" ou com valor estranho, quase sempre é porque um dos três elementos mudou por baixo.

> **Atenção:** o perfil de impressão não é o mesmo que o perfil da impressora. "Perfil de impressão" (Print Profile) é o conjunto de ajustes de fatiamento — altura de camada, velocidade, suportes. "Perfil da impressora" é a definição da máquina — mesa, bico, G-code. Este guia usa "perfil" sozinho para o perfil de impressão, e diz "impressora" ou "definição da impressora" para a máquina.

## 1.8 Salvar o projeto .3mf

O arquivo `.gcode` serve para imprimir, mas não guarda o seu trabalho: ele não lembra qual modelo, qual perfil e quais ajustes você usou. Para isso existe o **projeto `.3mf`**: File → Save Project (ou `Ctrl + S`). O `.3mf` guarda os modelos, suas posições na mesa, a impressora, o material, o perfil e todos os ajustes — inclusive os ajustes por modelo do Capítulo 2.8. Quando você reabre o projeto, está exatamente onde parou.

Regra prática: **G-code é para a impressora; `.3mf` é para você.** Salve o projeto sempre que uma impressão der certo e você quiser repeti-la, ou sempre que passar mais de dez minutos ajustando parâmetros. O `.3mf` também é o formato para compartilhar um trabalho com outra pessoa — ela abre e vê os mesmos modelos, na mesma posição, com os mesmos ajustes.

> **Atenção:** desde a 5.14.1, tenha cuidado com arquivos `.3mf` de fonte desconhecida: a atualização corrige justamente uma vulnerabilidade na abertura desses arquivos. Baixou um `.3mf` da internet? Abra com o Cura atualizado — e, se o programa avisar qualquer coisa estranha, não insista.

## 1.9 Checklist da primeira impressão

Antes de mandar o primeiro G-code para a impressora, passe por esta lista. Ela parece óbvia — e é exatamente por isso que todo mundo pula um item e perde uma impressão:

- [ ] O modelo está na mesa virtual, dentro dos limites, e não está flutuando (a base encosta na mesa — veja o Capítulo 8.2).
- [ ] A impressora escolhida é a certa (S5) e o bico é o 0,4 mm.
- [ ] O material escolhido é o mesmo que está carregado na impressora (Generic PLA).
- [ ] O perfil é o Normal (0,15 mm) — nada de perfil de outro material.
- [ ] A pré-visualização (Preview) mostra a primeira camada completa, sem falhas.
- [ ] O tempo estimado e a quantidade de filamento fazem sentido para o tamanho da peça.
- [ ] Há filamento suficiente no rolo (o Preview mostra o consumo em gramas e metros).
- [ ] A mesa da impressora está limpa e o filamento está carregado.

Se algum item falhar, volte ao capítulo correspondente antes de imprimir. Uma impressão falhada custa filamento e horas; cinco minutos de checklist custam cinco minutos.

## 1.10 Erros comuns de quem está começando

- **Imprimir o `.stl` em vez do `.gcode`.** A impressora não lê `.stl`. O que vai para a impressora é sempre o `.gcode` gerado pelo botão Slice. Se a impressora "não reconhece o arquivo", confira a extensão.
- **Trocar o filamento sem trocar o material no Cura.** Colocou PETG na impressora mas o Cura continua em Generic PLA? Vai imprimir a 200 °C, frio demais para PETG, e a peça vai descolar ou entupir. Material no Cura e material na impressora precisam ser o mesmo — sempre.
- **Mexer em dez parâmetros de uma vez.** Mudou altura de camada, velocidade, temperatura e retração ao mesmo tempo e a peça piorou? Você não sabe qual mudança causou o quê. Regra de ouro: **um parâmetro por vez**, uma impressão de teste por mudança.
- **Ignorar a pré-visualização.** O Preview mostra a peça camada por camada antes de gastar um grama de filamento. Cinco minutos olhando o Preview economizam horas de impressão falhada.
- **Achar que o Cura conserta modelo ruim.** Modelo com parede de 0,1 mm, sem base, com partes flutuando no ar — o fatiador até tenta, mas o resultado vai ser ruim. O Cura fatia o modelo que você dá; consertar o modelo é trabalho de outro programa (Capítulo 1.11).

![A janela principal do Cura 5.14.1 com a mesa vazia da Ultimaker S5 e os três seletores no topo: impressora, material e perfil](imagens/cap-01-03.png)

## 1.11 O que o Cura não faz

- **Não modela.** O Cura não cria nem edita modelos 3D. Para modelar, use um programa de CAD (Fusion 360, FreeCAD, OpenSCAD) ou baixe modelos prontos. O que o Cura faz com o modelo é só posicionar, girar, escalar e espelhar.
- **Não conserta modelos quebrados.** Ele tem correções de malha (Mesh Fixes, Apêndice A.11) que tapam buracos pequenos, mas um modelo com geometria fundamentalmente errada precisa ser reparado num programa próprio.
- **Não controla a impressora em tempo real.** O Cura envia o trabalho e acompanha pelo Monitor, mas não é um servidor de impressão como o OctoPrint. Ele não reinicia uma impressão falhada do meio, nem edita o G-code durante a impressão.
- **Não escolhe o material por você.** Ele sugere temperaturas para o material escolhido, mas não sabe o que está carregado na impressora. Essa conferência é sua.

## 1.12 A primeira semana com o Cura

Um roteiro para os primeiros sete dias, sem pressa:

- **Dia 1:** instale, faça o assistente inicial, fatie e imprima o cubo de 20 mm.
- **Dia 2:** imprima o cilindro de 30 mm. Compare o tempo e o acabamento com o cubo.
- **Dia 3:** leia o Capítulo 2 (interface) com o programa aberto, clicando em cada painel citado.
- **Dia 4:** imprima o vaso em modo espiral (Capítulo 13.3) — é o primeiro modo especial.
- **Dia 5:** escolha um objeto útil pequeno do Capítulo 13 (um gancho, um porta-copos) e imprima com o perfil Normal.
- **Dia 6:** leia o Capítulo 4 (qualidade) e refaça o cubo com altura de camada 0,12 mm. Compare com o primeiro cubo.
- **Dia 7:** salve seus primeiros projetos `.3mf`, faça backup dos perfis (Capítulo 12.5) e escolha o próximo projeto do Capítulo 13.

> **Na prática:** não tente ler o guia inteiro antes de imprimir. O Cura se aprende imprimindo — o guia está aqui para consultar quando alguma coisa sair do esperado, não para ser decorado.

## 1.13 O fluxo de trabalho completo

Depois da primeira semana, o seu fluxo vai ser sempre este — do modelo à peça pronta:

1. **Modelo:** baixe ou modele o arquivo `.stl` ou `.3mf`.
2. **Abrir:** arraste para o Cura; confira posição, tamanho e orientação (Capítulo 8).
3. **Três elementos:** impressora, material, perfil (Capítulo 3).
4. **Ajustes:** só o que o modelo pede — suportes, adesão, preenchimento (Capítulos 4 a 7).
5. **Fatiar:** clique em Slice e leia tempo, filamento e custo.
6. **Conferir:** olhe o Preview camada por camada, principalmente a primeira camada e os suportes (Capítulo 9).
7. **Salvar:** grave o `.gcode` e o projeto `.3mf`.
8. **Imprimir:** envie por rede ou leve o arquivo na mídia removível (Capítulo 12).
9. **Avaliar:** compare a peça com o Preview. Se algo saiu errado, a ficha está no Capítulo 11.

## 1.14 Quando o programa não abre

- **Windows:** o Cura trava na tela de abertura? Apague a pasta de configuração (`C:\Users\<seu usuário>\AppData\Roaming\cura\5.14`) e abra de novo — o programa recria tudo com os padrões. Você perde impressoras e perfis personalizados, por isso o backup do Capítulo 12.5 existe.
- **macOS:** mesma ideia, na pasta `~/Library/Application Support/cura/5.14`.
- **Linux (AppImage):** confira a permissão de execução (`chmod +x`) e rode pelo terminal para ver a mensagem de erro: `./UltiMaker-Cura-5.14.1-linux-X64.AppImage`. Falta de biblioteca costuma aparecer como erro de `libGL` ou de `libxcb` — instale o pacote correspondente da sua distribuição. A pasta de configuração fica em `~/.local/share/cura/5.14`.
- **Em qualquer sistema:** se o Cura abre mas a janela fica em branco, atualize o driver de vídeo. O Cura usa aceleração de hardware para desenhar a mesa, e driver antigo é a causa mais comum de tela preta.

[ILUSTRAÇÃO: A tela do Monitor, com a impressora conectada e o progresso da impressão]

## 1.15 Linux, Windows e Mac: o que muda

Quase nada no uso diário. Os menus, os painéis e os valores padrão são os mesmos nos três sistemas — o Cura é o mesmo programa. O que muda:

- **Atalhos:** no Mac, use `Cmd` no lugar de `Ctrl` (o Apêndice C lista os dois).
- **Instalação:** Windows usa instalador, Mac usa `.dmg`, Linux usa AppImage.
- **Pastas de configuração:** cada sistema guarda perfis e impressoras num lugar diferente (veja a seção 1.14).
- **Impressão em rede:** funciona igual nos três, desde que o computador e a impressora estejam na mesma rede.

Se um passo deste guia mencionar um menu, ele está no mesmo lugar nos três sistemas. Quando houver diferença real, o guia avisa.

## 1.16 O ecossistema UltiMaker: o que vem com o Cura

O Cura não vive sozinho — ele faz parte de um ecossistema da UltiMaker, e conhecer as peças ajuda a entender onde o Cura começa e termina:

- **UltiMaker Cura:** o fatiador — este guia.
- **CuraEngine:** o motor de fatiamento, de código aberto. Outros programas usam o CuraEngine por baixo — é por isso que a lógica de perfis do Cura aparece em tantos lugares.
- **UltiMaker Connect:** o sistema da impressora que recebe trabalhos pela rede (Capítulo 12.2). A S5 tem o Connect embutido.
- **UltiMaker Digital Factory:** a plataforma em nuvem para gerenciar várias impressoras — filas, usuários, monitoramento. É para quem tem um parque de impressoras, não para uma máquina só.
- **Marketplace:** a loja de plugins do Cura (Capítulo 12.4).
- **Material Alliance:** o programa de parceria com fabricantes de filamento — os materiais de marca que aparecem no Cura com perfis prontos vêm daqui.

Você não precisa de nada disso para imprimir bem. O Cura sozinho, com a impressora ligada por USB, cartão ou rede local, já faz o trabalho completo. O resto é escala — e escala é um problema bom de ter, quando chegar.

## 1.17 Atualizando o Cura

O Cura lança versões novas várias vezes por ano — correções de segurança, materiais novos, recursos novos. A atualização é gratuita e mantém os seus perfis, materiais e impressoras. O procedimento:

1. **Faça backup da configuração** (Capítulo 12.5) antes de atualizar — sempre. Atualização raramente perde dados, mas "raramente" não é "nunca".
2. **Baixe a versão nova** no site oficial ou no GitHub e instale por cima da antiga (Windows e Mac) ou baixe o AppImage novo (Linux).
3. **Abra a versão nova** e confira se as suas impressoras, materiais e perfis estão lá. Se algum perfil sumiu, restaure do backup.
4. **Leia as notas da versão** (o "What's new" que aparece na primeira abertura) — recursos novos mudam o fluxo de trabalho, e as notas dizem o quê.

**Quando atualizar:** sempre que sair um patch de segurança (como a 5.14.1) — sem pensar duas vezes. Para versões com recursos novos (como a 5.14.0), atualize quando tiver uma hora livre para explorar — não no meio de um projeto com prazo. E nunca atualize na véspera de uma impressão importante: versão nova é novidade, e novidade pede teste antes de compromisso.

> **Dica:** guarde o instalador da versão anterior por uma semana depois de atualizar. Se a versão nova tiver um problema com o seu fluxo de trabalho, você volta para a anterior em minutos — sem baixar nada de novo.

## 1.18 Como o Cura calcula os valores: as fórmulas dos perfis

Muitos valores do Cura não são números fixos — são fórmulas que dependem de outros valores. Entender as fórmulas explica por que mudar um parâmetro muda vários outros. As principais, lidas nos arquivos de perfil da 5.14.1:

- **Temperatura de impressão:** no perfil Normal, é a temperatura do material: 200 °C para o Generic PLA. (O acréscimo de 5 °C — `default_material_print_temperature + 5` — só existe no perfil Fast.) Se você mudar a temperatura do material, a temperatura de impressão acompanha.
- **Velocidade da parede:** `ceil(speed_print × 45 / 70)`. Com Print Speed de 70 mm/s, a parede sai a 45 mm/s. Subir a velocidade de impressão sobe a parede junto, na mesma proporção.
- **Velocidade da parede externa:** `ceil(speed_wall × 35 / 70)`. A parede externa sai a 23 mm/s com os padrões — metade da velocidade da parede.
- **Velocidade do topo e da base:** `ceil(speed_print × 35 / 70)` — 35 mm/s no perfil Normal. Cada intenção tem a sua proporção — por isso trocar de perfil muda as velocidades relativas, não só a altura de camada.
- **Distância Z do suporte:** `ceil(0,3 / layer_height) × layer_height`. Com camada de 0,15 mm, dá 0,3 mm; com camada de 0,1 mm, dá 0,3 mm; com camada de 0,2 mm, dá 0,4 mm. A distância é sempre um múltiplo da altura de camada — por isso ela muda sozinha quando você muda a camada.
- **Padrão de preenchimento:** `'zigzag' if infill_sparse_density > 80 else 'triangles'`. Acima de 80% de preenchimento, o Cura troca o padrão sozinho — é por isso que o padrão "muda" quando você sobe a densidade sem tocar no padrão.

**Por que isso importa:** quando você muda a velocidade de impressão de 70 para 90 mm/s, não muda só a velocidade — muda a parede, a parede externa e o topo, todos juntos. E quando você muda a altura de camada, muda a distância do suporte. Os parâmetros são uma rede, não uma lista — e as fórmulas são os fios da rede. Se um valor parecer "errado" depois de uma mudança, procure a fórmula: provavelmente ele mudou junto, de propósito.

## 1.19 O Cura e a comunidade: onde pedir ajuda

Você não está sozinho com o Cura — há uma comunidade enorme de usuários, e saber onde perguntar economiza horas:

- **Documentação oficial:** support.makerbot.com (a central de ajuda da UltiMaker, que mantém o Cura) — guias de configuração, solução de problemas e notas de versão.
- **GitHub do Cura:** github.com/Ultimaker/Cura — o código-fonte, a lista de problemas conhecidos e o lugar para reportar bugs. Se o Cura trava sempre no mesmo lugar, procure o problema lá antes de reinstalar — provavelmente já foi reportado, com solução.
- **Fóruns e grupos de impressão 3D:** comunidades de usuários de Ultimaker e de impressão 3D em geral, em português e em inglês. Quando perguntar, inclua sempre: versão do Cura, impressora, material, perfil e uma foto da peça com o defeito — sem essas informações, ninguém consegue ajudar.
- **Repositórios de modelos:** Printables, Thingiverse e Thangs — para baixar modelos e ver como outros imprimiram a mesma peça (muitos publicam os ajustes que usaram).

**Como fazer uma boa pergunta:** "Minha peça sai com fios" não ajuda ninguém. "Cura 5.14.1, S5, Generic PLA, perfil Normal 0,15 mm, temperatura 200 °C, retração 6,5 mm — a peça sai com fios entre as torres, como na foto" ajuda todo mundo — e a resposta vem em minutos, não em dias.

---

# Capítulo 2 — Interface: estágios, mesa, painéis e atalhos

## 2.1 Os três estágios: Prepare, Preview e Monitor

No topo da janela do Cura ficam três botões — **Prepare**, **Preview** e **Monitor** — e eles dividem o trabalho em três momentos. Você vai passar 90% do tempo no Prepare; o Preview é a conferência; o Monitor é o acompanhamento.

- **Prepare (Preparar).** É a tela de trabalho: a mesa com os modelos, o painel de configurações à direita, o botão Slice embaixo. Aqui você posiciona modelos, escolhe impressora, material e perfil, e ajusta parâmetros. Tudo o que este guia ensina sobre configuração acontece no Prepare.
- **Preview (Pré-visualizar).** Depois de fatiar, mostra a peça camada por camada, com o caminho do bico, os tipos de linha coloridos e as estimativas de tempo, filamento e custo. É a sua última chance de pegar um erro antes de gastar filamento. O Capítulo 9 inteiro é sobre o Preview.
- **Monitor.** Mostra as impressoras conectadas em rede, o progresso da impressão em andamento, temperaturas do bico e da mesa, e permite pausar ou cancelar. Sem impressora em rede, o Monitor fica vazio — e está tudo bem, o Cura funciona perfeitamente sem ele.

Os três estágios não são janelas separadas: são três vistas da mesma mesa. O modelo que você posicionou no Prepare é o mesmo que aparece no Preview; o trabalho que você enviou pelo Monitor é o mesmo que fatiou no Prepare. Trocar de estágio nunca perde nada.

> **Dica:** o atalho para trocar de estágio é `Ctrl + 1` (Prepare), `Ctrl + 2` (Preview) e `Ctrl + 3` (Monitor). Depois de fatiar, o Cura muda sozinho para o Preview — é o programa dizendo "olha aqui antes de imprimir".

## 2.2 A mesa e os controles de vista

A mesa — o retângulo com a grade — representa a mesa real da impressora, em escala. A S5 tem 330 × 240 mm de mesa, e é isso que você vê: um retângulo de 330 por 240 mm. O modelo azul no centro é o seu arquivo, na posição e no tamanho reais. Se o modelo parecer grande demais para a mesa, ele provavelmente é: o Cura mostra o modelo fora da mesa em cinza, e o botão Slice avisa que não cabe.

**Controles de vista** (o cubo de navegação no canto superior direito da mesa e o mouse):

- **Girar a vista:** clique com o botão direito e arraste. A mesa gira em 3D e você vê o modelo de qualquer ângulo.
- **Mover a vista:** clique com o botão do meio (a rodinha) e arraste, ou segure `Shift` com o botão direito. A mesa desliza sem girar.
- **Zoom:** gire a rodinha do mouse. `Ctrl + 0` volta a vista inicial.
- **Vistas prontas:** os botões no canto superior direito da mesa (ou o menu View) colocam a câmera em cima, na frente, à esquerda ou em perspectiva isométrica. A vista de cima é a melhor para conferir se os modelos cabem na mesa; a vista isométrica é a melhor para entender a forma do modelo.

![A mesa da Ultimaker S5 com a grade e os controles de vista no canto superior direito](imagens/cap-02-01.png)

**A régua e a grade.** A grade da mesa tem linhas a cada 10 mm — dá para estimar o tamanho de um modelo a olho. Se você precisa de medida exata, selecione o modelo: as dimensões aparecem no painel de Scale (Escala) à esquerda, com décimos de milímetro.

> **Atenção:** a mesa virtual é uma representação fiel da mesa real, incluindo a área que o bico não alcança por causa da segunda extrusora. Se o modelo encostar na borda cinza da mesa, ele pode estar numa região que a impressora não imprime. Centralize com o botão "Center" da ferramenta Move (Capítulo 8.2).

## 2.3 O painel de configurações
![O painel de configurações no modo Recommended, com os ajustes essenciais](imagens/cap-02-02.png)


O painel direito é onde mora o fatiamento. Ele tem, de cima para baixo:

1. **Impressora, material e perfil.** Os três elementos do Capítulo 1.7, cada um com um menu suspenso. Clique para trocar.
2. **A troca Recommended / Custom.** Dois botões lado a lado. Recommended mostra poucos controles; Custom mostra tudo, com abas desde a 5.14.
3. **A lista de parâmetros.** No Recommended: altura de camada (via perfil), Infill Density, Generate Support, Build Plate Adhesion e mais alguns. No Custom: todas as categorias, cada uma expansível, com o campo de busca no topo.
4. **O botão Slice.** No canto inferior direito, grande e azul. Depois de fatiar, vira "Save to File" (ou "Save to Removable Drive", ou "Print via Network", conforme o destino).

**O campo de busca.** No modo Custom, o campo de busca no topo do painel é o caminho mais rápido para qualquer parâmetro: digite "retraction" e aparecem todos os ajustes de retração; digite "support" e aparecem os de suporte. Você não precisa decorar em qual categoria mora cada parâmetro — o Apêndice A existe para isso, mas a busca resolve no dia a dia.

**O ícone de engrenagem.** Ao lado de cada categoria no modo Custom há uma engrenagem que abre a janela "Setting Visibility" (Visibilidade de configurações). Ali você escolhe quais parâmetros aparecem no painel — os mais usados ficam visíveis, os raros ficam escondidos, mas continuam existindo e continuam com seus valores. É assim que se monta um painel sob medida: mostre só o que você usa.

> **Na prática:** na primeira semana, deixe a visibilidade no padrão. Quando você perceber que procura sempre os mesmos cinco parâmetros, abra a engrenagem e marque-os como visíveis. Um painel com 30 parâmetros que você usa vale mais que um painel com 400 que você nunca abre.

## 2.4 As abas do painel (novidade da 5.14)

Desde a 5.14.0, o painel de configurações do modo Custom é organizado em **abas**. Em vez de uma lista longa com todas as categorias empilhadas, as categorias ficam agrupadas em abas no topo do painel — por exemplo, uma aba para qualidade e paredes, outra para material e velocidade, outra para suportes e adesão. Você clica na aba e vê só as categorias dela.

Na prática, muda pouco para quem já usava o Cura: os parâmetros são os mesmos, as categorias são as mesmas, só a navegação ficou mais curta. Para quem está começando, muda muito: o painel deixa de ser uma parede de texto e vira um conjunto de grupos pequenos, cada um com um tema claro. Se você abrir o Cura 5.14 e estranhar o painel "diferente" de um tutorial antigo, são as abas — o conteúdo está todo lá.

> **Dica:** as abas não têm atalho de teclado próprio — você clica nelas. Se preferir a lista única antiga, não há uma opção para voltar: a 5.14 adotou as abas como padrão. Use a busca quando quiser ir direto a um parâmetro sem lembrar em qual aba ele mora.

![O painel de configurações no modo Custom, com as abas da versão 5.14 no topo](imagens/cap-02-03.png)

## 2.5 Preferências: o que configurar uma vez
![A janela de Preferências do Cura](imagens/cap-12-02.png)


O menu **Preferences** (em Windows e Linux, em Settings → Preferences; no Mac, em UltiMaker Cura → Preferences) guarda os ajustes do programa — não do fatiamento. Os que valem a pena configurar na primeira semana:

- **Language (Idioma).** Português brasileiro está disponível. Trocar o idioma reinicia o programa.
- **Theme (Tema).** Claro ou escuro. O tema escuro cansa menos a vista em sessões longas de fatiamento.
- **Default save location.** Onde o Cura sugere salvar os G-codes. Aponte para a sua pasta de impressões.
- **Show "What's new" on startup.** Desmarque depois da primeira leitura — a janela para de aparecer a cada abertura.
- **Configure Cura.** A lista de impressoras, materiais e perfis — o mesmo que o menu do Capítulo 3.
- **Plugins.** O gerenciador de plugins do Marketplace (Capítulo 12.4).
- **General → Slice automatically.** Se marcado, o Cura refatia sozinho a cada mudança de parâmetro. Deixe desmarcado no começo: fatiar manualmente (botão Slice) evita esperar o programa recalcular a cada clique enquanto você explora.

> **Atenção:** as Preferências guardam ajustes do programa; os ajustes de fatiamento vivem nos perfis. Se você formatou o computador e reinstalou o Cura, as Preferências voltam ao padrão — mas os perfis voltam se você fez o backup do Capítulo 12.5. São dois backups diferentes.

## 2.6 Atalhos que valem ouro

Você não precisa decorar todos — decore estes dez e o resto vem com o uso. A lista completa está no Apêndice C.

| Atalho | O que faz | Quando usar |
|---|---|---|
| `Ctrl + S` | Salvar projeto `.3mf` | Sempre que ajustar algo importante |
| `Ctrl + O` | Abrir arquivo | Carregar um modelo novo |
| `Ctrl + Z` / `Ctrl + Y` | Desfazer / refazer | Errou um ajuste ou um movimento |
| `Ctrl + A` | Selecionar todos os modelos | Organizar a mesa inteira |
| `Ctrl + Shift + A` | Organizar todos na mesa | Modelos espalhados ou sobrepostos |
| `Ctrl + 1 / 2 / 3` | Prepare / Preview / Monitor | Trocar de estágio sem o mouse |
| `M` / `R` / `S` / `T` | Move / Rotate / Scale / Mirror | Ferramentas de objeto (seção 2.7) |
| `Delete` | Apagar o modelo selecionado | Limpar a mesa |
| `Ctrl + D` | Duplicar o modelo | Várias cópias da mesma peça |
| `F` | Centralizar a vista no modelo | Perdeu o modelo na tela |

No Mac, troque `Ctrl` por `Cmd` em todos os atalhos acima. As letras (`M`, `R`, `S`, `T`) são iguais nos três sistemas.

> **Dica:** o atalho mais subestimado é o `Ctrl + Shift + A` (Arrange All Models). Importou vários modelos e eles caíram um em cima do outro no centro da mesa? Um toque e o Cura espalha todos sem sobreposição, respeitando a distância mínima entre peças.

## 2.7 A lista de objetos e o botão direito

À esquerda da mesa fica a **lista de objetos** (Object List): cada modelo carregado aparece como um item, com nome, tamanho e um olho para mostrar ou esconder. Clique num item para selecionar o modelo correspondente na mesa. Com vários modelos, a lista é a forma mais rápida de selecionar exatamente o que você quer — clicar na mesa pode selecionar o modelo errado quando há sobreposição.

O **botão direito** sobre um modelo abre o menu de contexto, com os comandos mais usados:

- **Center Selected Model** — centraliza o modelo na mesa.
- **Arrange All Models** — organiza todos os modelos sem sobreposição.
- **Multiply Selected Model** — cria cópias do modelo (escolha a quantidade).
- **Delete Selected Model** — apaga o modelo.
- **Set Per-Model Settings** — abre as configurações por modelo (seção 2.8).
- **Group/Ungroup Models** — agrupa modelos para mover juntos.

> **Na prática:** o menu de contexto muda conforme o que está selecionado. Com um modelo selecionado, aparecem as ferramentas dele; com a mesa vazia, aparecem os comandos de arquivo. Se uma opção que você procura não aparece, confira a seleção — provavelmente você clicou no lugar errado.

[ILUSTRAÇÃO: A lista de objetos à esquerda da mesa, com dois modelos carregados]

## 2.8 Ferramentas de objeto: Move, Rotate, Scale e Mirror
![As ferramentas de objeto na lateral esquerda: Mover, Girar, Escalar e Espelhar](imagens/cap-02-05.png)


Com um modelo selecionado, quatro ferramentas aparecem no canto inferior esquerdo da mesa (ou pelos atalhos `M`, `R`, `S`, `T`). Cada uma mostra alças coloridas sobre o modelo e um painel com valores numéricos — os detalhes de cada uma estão no Capítulo 8, mas o resumo é:

- **Move (Mover, `M`).** Arrasta o modelo pela mesa. As setas vermelha (X), verde (Y) e azul (Z) movem num eixo só. O painel permite digitar a posição exata em milímetros.
- **Rotate (Girar, `R`).** Gira o modelo nos três eixos. Os anéis coloridos giram livremente; o painel permite digitar o ângulo exato. Girar a peça para a melhor orientação é uma das decisões mais importantes do fatiamento (Capítulo 5.4).
- **Scale (Escalar, `S`).** Aumenta ou diminui o modelo, em porcentagem ou em milímetros. Dá para escalar só num eixo — útil para corrigir uma peça que saiu com a medida errada numa direção.
- **Mirror (Espelhar, `T`).** Espelha o modelo num eixo — vira a peça "ao contrário". Essencial para pares simétricos (pé esquerdo e direito, por exemplo).

As quatro ferramentas compartilham uma regra: **o que você vê na mesa é o que vai ser impresso**. Se o modelo está girado na tela, sai girado na impressora; se está com 150% de escala, sai 50% maior. Não há "posição de impressão" separada da "posição na tela" — é a mesma coisa.

## 2.9 Configurações por modelo
![O painel de configurações por modelo, com uma exceção aplicada ao modelo selecionado](imagens/cap-08-04.png)


Nem todo ajuste precisa valer para a mesa inteira. O Cura permite aplicar configurações **só a um modelo** — por exemplo, imprimir o cubo com 20% de preenchimento e o cilindro com 100%, na mesma mesa, no mesmo G-code. O caminho: selecione o modelo, clique com o botão direito → Set Per-Model Settings, escolha a categoria e o parâmetro, e ajuste o valor. O parâmetro aparece marcado com um ícone diferente na lista, indicando que é uma exceção daquele modelo.

O recurso mais poderoso aqui é o **Support Blocker** (Bloqueador de suporte): um volume que você coloca sobre o modelo para dizer "aqui não vai suporte". Combine com o paint-on supports da 5.14 (Capítulo 6.5) e você controla suporte por região, não só por modelo inteiro.

> **Atenção:** configurações por modelo valem só para o projeto `.3mf` atual. Se você abrir outro projeto, elas não vão junto. E se você mudar o perfil de impressão depois, as exceções por modelo continuam valendo por cima do perfil — o que pode confundir na hora de diagnosticar um problema. Quando uma peça sai diferente do esperado e você não sabe por quê, confira as configurações por modelo antes de culpar o perfil.

## 2.10 A barra de status

Na parte inferior da janela, a barra de status mostra três informações que valem ouro no dia a dia:

- **O modelo selecionado:** nome, dimensões e posição. Se nada estiver selecionado, mostra o total de modelos na mesa.
- **Estimativas após fatiar:** tempo, peso de filamento e custo (quando o preço do material está configurado).
- **Mensagens do programa:** avisos de modelo fora da mesa, de parâmetro inválido ou de fatiamento concluído aparecem aqui — e somem rápido, então leia quando aparecerem.

> **Dica:** o custo estimado só aparece se você cadastrar o preço do rolo no material (Capítulo 3.6). Sem preço cadastrado, o Cura mostra tempo e peso, mas não custo. Cadastre o preço do seu PLA — é o número que transforma "gasto de filamento" em "gasto de dinheiro".


## 2.11 O que cada parte da tela faz — resumo

| Parte da tela | O que faz | Capítulo |
|---|---|---|
| Estágios (Prepare/Preview/Monitor) | Alternam entre preparar, conferir e acompanhar | 2.1, 9, 12 |
| Mesa (Build Plate) | Mostra os modelos em escala real | 2.2, 8 |
| Lista de objetos | Seleciona, esconde e organiza modelos | 2.7 |
| Ferramentas de objeto | Move, gira, escala e espelha | 2.8, 8 |
| Painel de configurações | Impressora, material, perfil e parâmetros | 2.3, 2.4, 3–7, 10 |
| Botão Slice | Fatia e salva o G-code | 1.4, 9 |
| Barra de status | Estimativas e mensagens | 2.10 |
| Preferências | Ajustes do programa | 2.5 |


Se você chegou até aqui com o programa aberto, já conhece a interface inteira. Os próximos capítulos entram em cada ajuste — mas a tela é esta, e não muda.

## 2.12 Montando o seu painel sob medida

O painel padrão do modo Custom mostra os parâmetros mais usados — mas "mais usados" é uma média de todos os usuários, não de você. A janela **Setting Visibility** (a engrenagem ao lado de cada categoria) deixa você montar o seu próprio painel, e vale a pena gastar dez minutos nisso na segunda semana.

**O método:** durante uma semana, anote cada parâmetro que você procurar. No fim da semana, abra a visibilidade e marque como visíveis todos os que você procurou — e desmarque os que você nunca abriu. O resultado é um painel que cabe na tela sem rolagem e que tem tudo o que você usa.

**Três níveis de visibilidade.** O Cura organiza os parâmetros em três níveis: Basic (básico), Advanced (avançado) e Expert (especialista). O nível Basic mostra os controles do dia a dia; o Advanced mostra os ajustes de quem já imprime há meses; o Expert mostra tudo, incluindo os parâmetros que quase ninguém mexe. Comece no Basic, suba para Advanced quando sentir falta de algum controle, e só vá para Expert quando souber o nome do parâmetro que procura.

**Perfis de visibilidade.** A visibilidade é guardada por perfil — não confunda com o perfil de impressão. Você pode ter uma visibilidade "dia a dia" (só o básico) e outra "calibração" (tudo visível). Trocar de visibilidade não muda nenhum valor de fatiamento — só o que aparece na tela.

> **Dica:** se você escondeu um parâmetro e depois precisa dele, não precisa reabrir a visibilidade: o campo de busca do painel encontra parâmetros escondidos também. Digite o nome, e o Cura mostra o parâmetro mesmo que ele não esteja visível — e oferece para torná-lo visível.

## 2.13 A busca de parâmetros: o atalho universal
![A busca de configurações: digite o nome do ajuste e o Cura mostra onde ele está](imagens/cap-02-04.png)


O campo de busca no topo do painel Custom é a ferramenta mais subestimada do Cura. Ele busca pelo nome do parâmetro em inglês e em português (conforme o idioma da interface), pela descrição e pela categoria. Exemplos que resolvem na hora:

- Digite "retração" e aparecem distância, velocidade, viagem mínima, combing e Z Hop — todos os ajustes de retração, sem você lembrar em qual categoria cada um mora.
- Digite "suporte" e aparecem estrutura, ângulo, densidade, interface e distâncias — tudo que o Capítulo 6 explica, numa lista só.
- Digite "velocidade" e aparecem todas as velocidades — de impressão, de parede, de preenchimento, de viagem.
- Digite "temperatura" e aparecem bico, mesa, primeira camada e espera.

**Busca em inglês.** Os nomes internos dos parâmetros são em inglês (Layer Height, Infill Density, Support Overhang Angle), e a busca aceita os dois idiomas. Se a busca em português não achar, tente o termo em inglês — principalmente para parâmetros que você viu num tutorial em inglês. O Apêndice A lista cada parâmetro com o nome em inglês e a tradução, justamente para a busca funcionar nos dois sentidos.

> **Na prática:** quando um tutorial disser "mude o Retraction Minimum Travel para 2 mm", não procure o parâmetro navegando pelas categorias — digite "retraction minimum" na busca e clique. Cinco segundos, sem erro.

## 2.14 A interface em outro idioma

O Cura está traduzido para dezenas de idiomas, incluindo português brasileiro. A tradução cobre menus, painéis e descrições dos parâmetros — mas os nomes internos dos parâmetros, os termos dos arquivos de perfil e a maior parte dos tutoriais da internet estão em inglês. Por isso este guia traz os dois nomes sempre que apresenta um parâmetro: o nome em português como aparece na sua tela, e o nome em inglês como aparece nos arquivos e nos tutoriais.

Se você preferir a interface em inglês (para acompanhar tutoriais sem traduzir mentalmente), troque em Preferences → Language → English e reinicie. Não há certo ou errado — há o idioma em que você trabalha mais rápido. O que não muda é o arquivo de perfil: os valores são os mesmos em qualquer idioma.

## 2.15 Personalizando a mesa: cores e grade

A aparência da mesa pode ser ajustada nas Preferências — e não é só estética: uma mesa bem configurada ajuda a enxergar o modelo.

- **Tema claro ou escuro.** O tema escuro cansa menos a vista em sessões longas e faz o modelo azul se destacar mais; o tema claro é melhor em ambientes muito iluminados.
- **Cor do modelo.** O modelo aparece em azul por padrão; o modelo selecionado fica em azul mais claro, e os modelos fora da mesa ficam em cinza. Não há como mudar a cor do modelo — é o padrão do programa.
- **Grade da mesa.** A grade tem linhas a cada 10 mm. Não há ajuste de espaçamento — mas a régua visual é suficiente para estimar tamanhos a olho (Capítulo 8.8).
- **Mostrar ou esconder a mesa.** Em modelos muito grandes, a mesa pode atrapalhar a vista — o menu View permite esconder a grade temporariamente.

> **Dica:** se você trabalha com dois monitores, coloque o Cura no monitor maior e deixe o outro para o navegador com o modelo de referência ou a documentação. Fatiar com o modelo original visível ao lado evita erros de orientação — você compara a peça na tela do Cura com a peça no site de onde baixou e confere se está na mesma posição.

## 2.16 O botão Slice e seus estados

O botão no canto inferior direito muda conforme o estado do trabalho — e cada estado diz uma coisa:

| Estado do botão | O que significa | O que fazer |
|---|---|---|
| **Slice** (azul) | Há um modelo na mesa, pronto para fatiar | Clique para fatiar |
| **Slice** (cinza) | Não há modelo na mesa, ou o modelo está fora da mesa | Carregue um modelo ou centralize-o |
| **Slicing...** (animado) | O Cura está fatiando | Espere — não clique em nada |
| **Save to File** | Fatiamento concluído, pronto para salvar | Clique e escolha onde salvar o G-code |
| **Save to Removable Drive** | Há uma mídia removível conectada | Clique para salvar direto no cartão ou pen drive |
| **Print via Network** | Há uma impressora em rede disponível | Clique para enviar direto |
| **Slice** com aviso | Há um problema (modelo fora da mesa, parâmetro inválido) | Leia a mensagem na barra de status e corrija |

**O fatiamento automático.** Se a opção "Slice automatically" estiver ligada nas Preferências, o Cura refatia sozinho a cada mudança de parâmetro — o botão nem aparece, porque o fatiamento acontece em segundo plano. É conveniente, mas lento enquanto você explora: cada clique num parâmetro dispara um fatiamento. Deixe desligado no começo e fatie manualmente, quando estiver pronto.

> **Atenção:** o botão Slice cinza com um modelo visível na mesa quase sempre significa que o modelo está fora dos limites — total ou parcialmente. Arraste-o para o centro ou use "Center Selected Model" e o botão volta a ficar azul.

## 2.17 O Cura em telas pequenas

O Cura foi desenhado para telas grandes — e numa tela pequena (notebook de 13 polegadas, por exemplo), o painel de configurações pode parecer apertado. Alguns ajustes ajudam:

- **Esconda a lista de objetos** quando não precisar dela — a mesa ganha espaço.
- **Use o modo Recommended** para os ajustes do dia a dia — o painel fica curto e cabe na tela.
- **Feche as categorias do modo Custom** que não está usando — cada categoria fechada é uma rolagem a menos.
- **Aumente a resolução da tela** se o sistema permitir — o Cura aproveita cada pixel.
- **Use a busca** em vez de rolar o painel — digitar o nome do parâmetro é mais rápido que rolar três telas de categorias.

> **Dica:** se o painel de configurações não couber na altura da tela, arraste a borda da janela do Cura para cima — a janela pode ser maior que a tela em alguns sistemas, e a rolagem interna do painel resolve o resto. O importante é que o botão Slice esteja sempre visível — se ele sumir para baixo da tela, você fatia sem ver o resultado.

## 2.18 O que fazer quando o Cura trava durante o fatiamento

O fatiamento trava ou demora muito quando o modelo é muito detalhado ou os ajustes são extremos. As causas, em ordem de probabilidade:

- **Modelo com detalhe excessivo.** Um modelo com milhões de triângulos (de um escaneamento 3D, por exemplo) demora minutos para fatiar. Reduza a malha no programa de origem ou suba a resolução máxima (Apêndice A.11) para o fatiador simplificar as curvas.
- **Suporte em árvore num modelo grande.** A árvore é o suporte mais lento para fatiar — num modelo grande, pode levar minutos. Se o fatiamento travar com árvore, teste o suporte normal para comparar o tempo.
- **Camadas adaptativas com variação grande.** A variação de altura em cada camada custa cálculo. Desça a variação para 0,05 mm se o fatiamento demorar demais.
- **Computador sem memória.** O Cura precisa de RAM para fatiar modelos grandes — feche outros programas antes de fatiar um modelo pesado.

> **Na prática:** se o fatiamento passar de 5 minutos num modelo comum, cancele e simplifique — modelo, suporte ou camadas adaptativas. Fatiamento longo é sintoma de ajuste pesado demais, não de computador lento.

---

# Capítulo 3 — Impressora, perfis e material

## 3.1 Gerenciar impressoras

O Cura guarda cada impressora como um item próprio: nome, definição (o modelo), bico instalado e materiais associados. Para ver a lista, clique no nome da impressora no topo do painel direito, ou vá em Settings → Printer → Manage Printers. A janela mostra todas as impressoras cadastradas, qual é a ativa (com um marcador) e botões para adicionar, renomear, duplicar e remover.

**Adicionar uma impressora.** Settings → Printer → Add Printer abre o mesmo assistente da primeira execução (Capítulo 1.3): escolha o fabricante, o modelo, o bico e o material inicial. Você pode cadastrar quantas impressoras quiser — o Cura não limita. Quem tem duas impressoras (uma Ultimaker e uma Creality, por exemplo) troca entre elas pelo menu do topo do painel, e o Cura recarrega material e perfil compatíveis com a impressora escolhida.

**Renomear.** Se você tem duas impressoras iguais, renomeie para distinguir: "S5 — escritório" e "S5 — bancada", por exemplo. O nome é só um rótulo — não muda nenhum parâmetro.

**Duplicar.** Duplicar uma impressora cria uma cópia com os mesmos ajustes, útil quando você instala um bico diferente numa segunda máquina igual: duplique, renomeie e troque só o bico na cópia.

> **Dica:** a impressora ativa é a que aparece no topo do painel. Antes de fatiar, confira sempre — fatiar para a impressora errada gera um G-code com mesa, temperaturas e limites errados, e a impressão falha do começo ao fim.

## 3.2 A S5 de referência

A impressora de referência deste guia é a **Ultimaker S5**, com o bico **AA 0,4 mm** e o material **Generic PLA**. Estes são os dados da definição da impressora na versão 5.14.1 (arquivo `ultimaker_s5.def.json`):

| Característica | Valor |
|---|---|
| Área de impressão | 330 × 240 × 300 mm |
| Número de extrusores | 2 |
| Bico de referência | AA 0,4 mm |
| Mesa aquecida | Sim |
| Volume de impressão aquecido | Sim |
| Sabor de G-code (G-code flavor) | Griffin |
| Velocidade máxima X / Y | 300 mm/s |
| Velocidade máxima Z | 40 mm/s |

**Dupla extrusão.** A S5 tem dois bicos (extrusores), o que permite imprimir com dois materiais na mesma peça: por exemplo, PLA no bico 1 e PVA (material de suporte solúvel em água) no bico 2. O segundo bico também serve para duas cores. Os capítulos 6.8 e 12.6 tratam disso. Se você usa só um material, o segundo extrusor fica parado — e está tudo bem.

**O bico AA.** A UltiMaker vende bicos com letras: AA (uso geral), BB (suporte solúvel PVA/BVOH) e CC (materiais com fibra de carbono, com bico endurecido). O AA 0,4 mm é o bico padrão, de latão, para PLA, PETG, ABS e os materiais comuns. Os tamanhos disponíveis são 0,25 mm, 0,4 mm, 0,6 mm e 0,8 mm — quanto maior o bico, mais rápido e menos detalhado.

![A janela de gerenciamento de impressoras, com a Ultimaker S5 ativa](imagens/cap-03-01.png)

## 3.3 Outras impressoras: centenas de perfis, sem Bambu nem MK4S

O Cura traz definições de centenas de impressoras de dezenas de fabricantes: Creality (Ender-3, CR-10, K1), Anycubic (Kobra, Mega), Elegoo (Neptune), Prusa (MK3, MINI), Voron, Artillery, Flashforge e muitas outras. A lista completa está no assistente de adição de impressora, organizada por fabricante. Para a maioria das impressoras populares, basta escolher o modelo: mesa, bico, limites e G-code de início e fim já vêm prontos.

Duas ausências chamam a atenção — e são deliberadas:

- **Não há perfil nativo da Bambu Lab.** As impressoras Bambu usam o Bambu Studio, fatiador próprio da fabricante. Dá para cadastrar uma Bambu como impressora personalizada no Cura, mas sem perfil oficial e sem os recursos próprios dela (como a calibração automática de fluxo).
- **Não há perfil nativo da Prusa MK4S.** A Prusa mantém o PrusaSlicer, e o Cura não inclui a geração mais recente das Prusas. Há perfis de Prusa MK3 e MINI, mas a MK4S não está na lista oficial.

Isso não é um defeito — é uma questão de ecossistema. Cada fabricante mantém o fatiador das suas máquinas atuais, e o Cura mantém os perfis das máquinas que a comunidade e os parceiros contribuíram. Se a sua impressora está na lista, use o perfil oficial; se não está, o Capítulo 3.7 ensina a criar um perfil personalizado.

> **Na prática:** o perfil da impressora é um ponto de partida, não uma verdade absoluta. Se a sua Ender-3 tem uma mesa de vidro e um bico diferente do padrão, ajuste a definição depois de importar — o perfil oficial descreve a máquina de fábrica, não a sua máquina modificada.

## 3.4 Perfis de impressão (intenções)

O perfil de impressão é o conjunto de ajustes de fatiamento. Para a S5 com PLA e bico 0,4 mm, o Cura 5.14.1 traz cinco intenções, uma para cada altura de camada:

| Perfil | Altura de camada | Uso típico |
|---|---|---|
| Extra Fine | 0,06 mm | Miniaturas, peças com detalhe extremo |
| Fine | 0,10 mm | Peças de apresentação, superfícies lisas |
| Normal | 0,15 mm | Uso geral com bom acabamento |
| Fast | 0,20 mm | Uso geral rápido |
| Extra Fast | 0,30 mm | Rascunhos, peças grandes e simples |

Os nomes e as alturas vêm dos arquivos de perfil da 5.14.1 (os arquivos globais de qualidade definem a altura de cada intenção). O perfil de referência deste guia é o **Normal, com 0,15 mm** — a combinação de qualidade e tempo que o assistente sugere para começar. Na prática, o perfil que o Cura mostra como "Normal (0,15 mm)" é o equilíbrio que você vai usar na maioria das impressões.

**O que muda entre os perfis.** Não é só a altura de camada: cada intenção ajusta também velocidades e, em alguns casos, o preenchimento. O perfil Normal (0,15 mm) imprime a 70 mm/s. O preenchimento padrão do perfil Normal é **20%** (padrão Triangles). A temperatura do bico no perfil Normal é a do material: 200 °C para o Generic PLA. (O acréscimo de 5 °C só existe no perfil Fast.)

> **Dica:** não confunda "perfil" com "qualidade" no sentido vago. No Cura, o perfil é um arquivo com centenas de valores. Quando você muda um parâmetro qualquer no painel, o nome do perfil ganha um asterisco ou a marca "Custom" — o programa avisando que você saiu do perfil original. Isso é normal e esperado: perfil é ponto de partida, não prisão.

## 3.5 Criar o seu próprio perfil

Quando você ajusta parâmetros e gosta do resultado, salve como perfil próprio — senão, na próxima vez que trocar de perfil, perde tudo.

1. Ajuste os parâmetros no modo Custom até a impressão sair como você quer.
2. No menu do perfil (ao lado do nome do perfil, no topo do painel), clique em **Create profile from current settings** (ou no ícone de perfil com o sinal de mais).
3. Dê um nome descritivo: "PLA — peças funcionais 0,2 mm", "PLA — vasos modo espiral", "PETG — resistente". Nome bom diz material, uso e altura de camada.
4. O perfil aparece na lista, associado à impressora e ao material atuais.

**Regras de nomeação que funcionam:** comece com o material, depois o uso, depois a altura de camada. "PLA funcional 0,2", "PETG forte 0,2", "TPU flexível 0,15". Daqui a seis meses, quando você tiver dez perfis, vai agradecer a si mesmo.

**Atualizar um perfil próprio.** Ajustou mais alguma coisa e quer guardar? No menu do perfil, escolha **Update profile with current settings**. O Cura sobrescreve o perfil com os valores atuais. Perfis de fábrica (os que vêm com o programa) não podem ser sobrescritos — o Cura sempre cria uma cópia com o seu nome.

> **Atenção:** o perfil guarda os parâmetros de fatiamento, mas não guarda a impressora nem o material. Um perfil criado para a S5 com PLA não aparece quando você troca para PETG ou para outra impressora — ele fica guardado, associado à combinação original. É por isso que o nome deve incluir o material.

![O menu de perfis de impressão, com a opção de criar um perfil a partir dos ajustes atuais](imagens/cap-03-02.png)

## 3.6 Guia de materiais
![A lista de materiais, com o Generic PLA selecionado](imagens/cap-03-03.png)


O material define temperaturas, retração, ventilação e fluxo. O Cura traz dezenas de materiais genéricos e de marca. Os valores abaixo são os do material **Generic PLA** na 5.14.1 (arquivo `generic_pla.xml.fdm_material`) e os valores típicos dos demais materiais genéricos — confira sempre na sua tela, porque cada marca ajusta os seus.

| Material | Bico | Mesa | Ventilação | Retração (S5) | Para que serve |
|---|---|---|---|---|---|
| PLA | 200 °C | 60 °C | 100% | 6,5 mm | Uso geral, fácil, peças decorativas e protótipos |
| PETG | 230–240 °C | 55–70 °C | 50–100% | 6,5 mm | Peças funcionais, resiste a calor e impacto |
| ABS | 240–250 °C | 80–100 °C | 0–30% | 6,5 mm | Peças mecânicas, resiste a calor; exige ambiente fechado |
| TPU | 220–230 °C | 40–60 °C | 50–100% | 5 mm | Peças flexíveis: capas, juntas, pés |
| Nylon | 250–260 °C | 60–80 °C | 0–50% | 6,5 mm | Peças mecânicas fortes, engrenagens |
| PVA | 190–210 °C | 60 °C | 100% | 6,5 mm | Suporte solúvel em água (segundo bico) |
| CPE | 240–260 °C | 70 °C | 50% | 6,5 mm | Peças químicas e mecânicas, alternativa ao ABS |

**O que significam as colunas:**

- **Bico:** a temperatura de impressão. PLA a 200 °C é o ponto de partida; cada marca de filamento tem a sua faixa escrita no rolo ou na caixa — respeite a faixa do fabricante antes da tabela deste guia.
- **Mesa:** a temperatura da mesa aquecida. PLA gruda bem a 60 °C; ABS precisa de mesa quente e ambiente fechado, senão empena (Capítulo 11.2).
- **Ventilação:** quanto o ventilador de resfriamento trabalha. PLA gosta de vento total (100%); ABS detesta vento (racha as camadas).
- **Retração:** quanto o filamento recua nas viagens, para não vazar pelo bico. Na S5, que tem extrusão Bowden (o motor fica longe do bico, com um tubo entre eles), a retração é longa: 6,5 mm para PLA. Impressoras de extrusão direta usam 0,5–2 mm — não copie valores de retração de outro tipo de impressora.

**Trocar de material no Cura.** Clique no menu de material no topo do painel e escolha. O Cura ajusta temperaturas, retração e ventilação de uma vez — e, se o material precisa de um bico diferente (PVA no BB, fibra de carbono no CC), ele avisa.

> **Na prática:** o primeiro ajuste de qualquer material novo é a **temperatura**. Imprima uma torre de temperatura (um modelo que muda a temperatura a cada altura) e escolha a temperatura em que as camadas grudam bem e a superfície fica lisa. O valor do perfil é um ponto de partida; o valor certo é o do seu rolo, na sua impressora.

## 3.7 Material de outra marca no perfil genérico

Você comprou um PLA de outra marca e não há perfil com o nome dela? Use o **Generic PLA** — é para isso que ele existe. O perfil genérico traz os valores médios do material, e você ajusta dois ou três números para o seu rolo:

1. Escolha **Generic PLA** no menu de material.
2. Ajuste a temperatura do bico para o meio da faixa escrita no rolo (se o rolo diz 190–220 °C, comece em 205 °C).
3. Ajuste a temperatura da mesa para o valor do rolo (geralmente 50–60 °C).
4. Imprima o cubo de 20 mm. Se sair bom, salve um perfil próprio com o nome da marca ("PLA MarcaX 0,2 mm").

Se o fabricante do filamento publica um perfil para o Cura, melhor ainda: importe o arquivo `.xml.fdm_material` (ou o pacote do fabricante) em Settings → Materials → Import. O material aparece na lista com o nome da marca e os valores recomendados por ela.

> **Dica:** anote na caixa do rolo a temperatura que funcionou. Rolo aberto há meses absorve umidade e muda de comportamento — a temperatura que funcionava em janeiro pode não funcionar em julho. Filamento úmido estala e faz bolhas (Capítulo 11.11).

## 3.8 Guardar rolos: preço, cor e quantidade

O Cura permite cadastrar informações do rolo: marca, cor, preço, peso e diâmetro. Para editar, vá em Settings → Materials, selecione o material e edite as propriedades. O que vale a pena preencher:

- **Preço do rolo e peso.** Com esses dois números, o Cura calcula o **custo de cada impressão** e mostra no Preview e na barra de status. É o número que transforma o hobby em conta.
- **Diâmetro do filamento.** O Generic PLA da S5 usa filamento de **2,85 mm** (não 1,75 mm, que é o padrão da maioria das impressoras domésticas). Se você cadastrar um material com diâmetro errado, o fluxo sai errado e a peça sai com sobre ou subextrusão. Confira o diâmetro escrito no rolo: Ultimaker usa 2,85 mm; a maioria das outras marcas usa 1,75 mm.
- **Cor.** A cor não muda o fatiamento, mas ajuda a identificar o rolo e aparece no Preview.

**Guardar o rolo fisicamente.** Filamento aberto absorve umidade do ar. Guarde os rolos em saco fechado com sílica, de preferência numa caixa seca. PLA úmido imprime com bolhas e fios; nylon úmido é praticamente inutilizável. Se o filamento estalar ao imprimir, seque-o antes de culpar o fatiador.

![A janela de gerenciamento de materiais, com o Generic PLA selecionado](imagens/cap-03-04.png)

## 3.9 Importar e exportar perfis

Perfis e materiais são arquivos — e arquivos podem ser copiados, enviados e guardados:

- **Exportar um perfil:** no menu do perfil, escolha **Export**. O Cura salva um arquivo `.curaprofile` com todos os valores. Envie por e-mail, guarde no backup, compartilhe com um amigo que tem a mesma impressora.
- **Importar um perfil:** arraste o arquivo `.curaprofile` para dentro do Cura, ou use o menu do perfil → Import. O perfil aparece na lista, associado à impressora e ao material dele.
- **Exportar um material:** em Settings → Materials, selecione o material e clique em Export. O arquivo é um `.xml.fdm_material`.
- **Exportar tudo:** o backup completo (impressoras, materiais e perfis) é o procedimento do Capítulo 12.5 — faça antes de formatar o computador ou trocar de máquina.

> **Atenção:** um perfil importado de outra pessoa traz os valores dela — inclusive temperaturas e velocidades que podem não servir para a sua máquina. Importe, imprima o cubo de 20 mm e compare com o seu perfil antes de adotar. Perfil bom é perfil testado na sua impressora.

## 3.10 Impressora personalizada (quando a sua não está na lista)

Se a sua impressora não aparece no assistente, cadastre como **Custom** (Personalizada). O Cura pede os dados essenciais:

| Dado | Onde encontrar | Exemplo (impressora genérica) |
|---|---|---|
| Nome | Você escolhe | "Minha impressora" |
| Área de impressão (X, Y, Z) | Manual ou site do fabricante | 220 × 220 × 250 mm |
| Diâmetro do bico | O bico instalado | 0,4 mm |
| Diâmetro do filamento | Escrito no rolo | 1,75 mm |
| Mesa aquecida | Manual | Sim / Não |
| G-code de início e fim | Perfis de impressoras parecidas | Copie de um perfil similar e ajuste |
| Sabor de G-code | O firmware da impressora | Marlin (o mais comum) |

O G-code de início (start G-code) é o trecho que prepara a impressora: aquece bico e mesa, faz a limpeza do bico (purge) e posiciona a cabeça. Copie o de uma impressora parecida e ajuste as temperaturas e as coordenadas. Se o G-code de início estiver errado, a impressão começa errada — bico frio, mesa fria ou purge fora da mesa.

> **Na prática:** antes de criar um perfil do zero, procure se a comunidade já publicou um para a sua impressora — fóruns, GitHub e o próprio Marketplace do Cura têm definições contribuídas. Um perfil pronto da comunidade, revisado por quem já usa a máquina, vale mais que um perfil feito às cegas.

## 3.11 Quando trocar o bico

O bico é um consumível: ele desgasta, entope e, um dia, precisa ser trocado. Os sinais de bico gasto são discretos no começo — a parede externa fica levemente mais grossa, os detalhes perdem definição, a primeira camada fica irregular — e óbvios depois: entupimentos frequentes, subextrusão que não resolve com limpeza, e um furo visivelmente ovalado quando você olha o bico de perto.

**Quanto dura um bico de latão (AA 0,4 mm):** com PLA e PETG, centenas de horas. Com materiais abrasivos (fibra de carbono, fibra de vidro, glow-in-the-dark), dezenas de horas — o material abrasivo come o latão por dentro. Para materiais abrasivos, use o bico CC (endurecido), feito para isso.

**Como trocar na S5:** espere o bico esfriar, desenrosque com a chave apropriada segurando o bloco aquecedor, enrosque o bico novo até encostar e aperte com o bico quente (a 200 °C, com cuidado). Depois de trocar, **atualize o bico no Cura** (Settings → Printer → Manage Printers → selecione a impressora → troque o bico) — o perfil de impressão depende do diâmetro do bico, e o Cura precisa saber qual está instalado.

**Trocar o tamanho do bico.** O bico 0,25 mm é para miniaturas e detalhe extremo (camadas de 0,06 mm); o 0,6 mm é para peças grandes e rápidas (camadas de 0,3–0,4 mm); o 0,8 mm é para rascunhos e peças muito grandes. Cada troca de bico pede um perfil novo — os perfis da S5 existem por tamanho de bico (AA 0.25, AA 0.4, AA 0.8), e o Cura troca o perfil automaticamente quando você troca o bico na impressora.

> **Atenção:** trocar o bico sem trocar no Cura é um erro silencioso e destrutivo: o Cura continua calculando linhas de 0,4 mm para um bico de 0,6 mm (subextrusão) ou de 0,25 mm (sobre-extrusão e entupimento). Sempre que trocar o bico fisicamente, troque também no programa.

## 3.12 Tabela de materiais completa

A tabela da seção 3.6 traz os materiais mais comuns. Esta tabela amplia com os materiais que a S5 suporta e que aparecem nos perfis da 5.14.1 — os valores de temperatura são os típicos de cada material genérico; confira sempre a faixa escrita no rolo, que é a autoridade final.

| Material | Bico | Mesa | Ventilador | Dificuldade | Observações |
|---|---|---|---|---|---|
| PLA | 200 °C | 60 °C | 100% | Fácil | O padrão — comece aqui |
| Tough PLA | 200–210 °C | 60 °C | 100% | Fácil | PLA mais resistente a impacto |
| PETG | 230–240 °C | 55–70 °C | 50–100% | Média | Peças funcionais; gruda na mesa — use cola bastão como desmoldante |
| ABS | 240–250 °C | 80–100 °C | 0–30% | Difícil | Ambiente fechado obrigatório; cheiro forte |
| CPE | 240–260 °C | 70 °C | 50% | Média | Alternativa ao ABS, menos empenamento |
| CPE+ | 250–260 °C | 70 °C | 50% | Média | CPE reforçado |
| Nylon | 250–260 °C | 60–80 °C | 0–50% | Difícil | Absorve umidade — seque antes de usar |
| PC | 260–280 °C | 90–110 °C | 0–30% | Difícil | Muito resistente a calor; exige bico quente |
| PP | 220–240 °C | 60–80 °C | 50% | Difícil | Não gruda em quase nada — nem na mesa |
| TPU | 220–230 °C | 40–60 °C | 50–100% | Média | Flexível; retração curta e lenta |
| PVA | 190–210 °C | 60 °C | 100% | Média | Suporte solúvel; absorve umidade muito rápido |
| BVOH | 200–220 °C | 60 °C | 100% | Média | Suporte solúvel; dissolve mais rápido que o PVA |
| BAM (Breakaway) | 200–230 °C | 60 °C | 100% | Média | Suporte que quebra (não dissolve) |

**Como ler a coluna de dificuldade:** "Fácil" significa que o perfil padrão funciona na primeira tentativa; "Média" significa que você vai ajustar temperatura e retração uma ou duas vezes; "Difícil" significa que o material exige ambiente controlado, secagem e paciência. Não comece por um material difícil — domine o PLA primeiro e suba a escada.

## 3.13 Material de marca vs. genérico

O Cura traz materiais de duas origens: **genéricos** (Generic PLA, Generic PETG) e **de marca** (Ultimaker PLA e outros, via Material Alliance). A diferença está nos valores — e no preço.

**Material genérico:** valores médios do material, que servem para a maioria dos rolos. É o ponto de partida para qualquer marca sem perfil próprio. Você ajusta temperatura e retração para o seu rolo e salva um perfil próprio.

**Material de marca:** valores medidos pelo fabricante para aquele filamento específico — temperatura exata, retração exata, ventilação exata. Se você usa o filamento daquela marca, o perfil de marca é o melhor ponto de partida: ele já vem calibrado.

**Qual usar:** se o fabricante do seu rolo publica um perfil para o Cura, use-o. Se não publica, use o genérico e calibre (torre de temperatura, teste de retração). Nunca use o perfil de uma marca para o filamento de outra — os valores são específicos, e um PLA de marca X a 210 °C pode ser o mesmo PLA de marca Y a 195 °C.

**O preço do perfil de marca:** materiais de marca custam mais que genéricos — e parte do preço é justamente o perfil calibrado e o suporte. Se você imprime muito e quer previsibilidade, o material de marca vale o preço. Se você imprime pouco e gosta de calibrar, o genérico com calibração própria entrega o mesmo resultado por menos.

## 3.14 Guardando filamento: umidade e secagem

Filamento é higroscópico — absorve umidade do ar — e filamento úmido é a causa silenciosa de metade dos defeitos de impressão: bolhas, estalos, stringing pior, camadas fracas, entupimento. A umidade não aparece no Cura e não se resolve com parâmetro nenhum.

**Quanto tempo até um rolo ficar úmido:** depende do material e do ambiente. PLA aberto num lugar úmido começa a dar sinais em 2–4 semanas; nylon e PVA, em 1–2 dias; PETG, em 1–2 meses. Num lugar seco e arejado, os prazos dobram. O sinal é o estalo durante a impressão e as bolhas na superfície (Capítulo 11.16).

**Como guardar:** rolo aberto vai para um saco fechado com sílica (os saquinhos que vêm na caixa do rolo, ou sílica comprada a granel). O ideal é uma caixa seca — uma caixa plástica com tampa, sílica no fundo e os rolos dentro. Rolo fechado na embalagem original a vácuo dura meses sem problema.

**Como secar:** secador de filamento próprio (4–6 horas a 45–50 °C para PLA, 60–65 °C para PETG, 70 °C para nylon) ou forno elétrico com termostato confiável — nunca forno a gás sem controle de temperatura, que pode derreter o rolo. Depois de seco, guarde fechado imediatamente: o rolo seco absorve umidade de novo em horas se ficar aberto.

> **Dica:** anote na caixa do rolo a data em que foi aberto. Um rolo aberto há três meses num lugar úmido não é o mesmo rolo que saiu da embalagem — seque antes de usar, mesmo que ele "pareça" bom. A aparência não diz nada; o estalo durante a impressão diz tudo.

## 3.15 Impressora em rede vs. USB vs. cartão

A S5 pode receber trabalhos de três formas — e cada uma tem o seu lugar:

| Método | Como funciona | Vantagens | Desvantagens |
|---|---|---|---|
| **Rede (UltiMaker Connect)** | O Cura envia o G-code pela rede e acompanha pelo Monitor | Sem mídia física, acompanhamento remoto, fila de trabalhos | Depende da rede local; se a rede cair no meio do envio, o trabalho não chega |
| **Cartão SD / pen drive** | O G-code vai na mídia e a impressora lê dele | O mais confiável — não depende de nada além da impressora | Precisa levar a mídia até a impressora; sem acompanhamento remoto |
| **USB direto** | O computador envia o G-code durante a impressão | Acompanhamento em tempo real no computador | O computador precisa ficar ligado e conectado — se suspender ou travar, a impressão para |

**Qual usar:** cartão ou rede para impressões longas e importantes; USB direto só para testes rápidos, com o computador por perto. A rede é o melhor equilíbrio para o dia a dia — e o cartão é o plano B quando a rede falha.

**A S5 e o formato UFP.** A S5 aceita o formato `.ufp` (UltiMaker Format Package) além do `.gcode` — um pacote que inclui o G-code e os metadados (imagem de pré-visualização, tempo estimado, material). Quando você salva para a S5 pelo Cura, o programa oferece o `.ufp` — aceite: a impressora mostra a imagem da peça na tela, o que ajuda a confirmar que você está imprimindo o arquivo certo.

> **Na prática:** tenha sempre um cartão SD com os G-codes das peças que você mais imprime — cubo de calibração, teste de retração, torre de temperatura. Quando a rede falhar ou o computador estiver ocupado, o cartão resolve em segundos.

[ILUSTRAÇÃO: A janela de adição de impressora personalizada, com os campos de mesa e bico]

---

# Capítulo 4 — Qualidade: altura de camada, paredes, topo e base

## 4.1 Layer Height (altura de camada)
![O ajuste Layer Height no painel Custom, com 0,15 mm no perfil Normal](imagens/cap-04-01.png)


**O que é:** a espessura de cada camada impressa. É o ajuste que mais muda a qualidade visível e o tempo de impressão. **Quando mexer:** quando quiser mais detalhe (desça) ou mais velocidade (suba). **Valor inicial:** 0,15 mm no perfil Normal de referência. **Exemplo concreto:** o cubo de 20 mm tem 133 camadas a 0,15 mm; a 0,1 mm, teria 200 camadas, o dobro do tempo e uma superfície bem mais lisa.

A regra prática é: a altura de camada deve ficar entre 25% e 75% do diâmetro do bico. Para o bico 0,4 mm, isso significa de 0,1 mm a 0,3 mm. Abaixo de 0,1 mm, o bico mal deposita material e a impressão fica lentíssima; acima de 0,3 mm, as camadas mal se grudam e a peça fica frágil.

| Altura de camada | Camadas num cubo de 20 mm | Tempo relativo | Acabamento |
|---|---|---|---|
| 0,06 mm | 333 | ~3× | Quase liso, miniaturas |
| 0,10 mm | 200 | ~2× | Muito bom |
| 0,15 mm | 133 | ~1,4× | Bom |
| 0,20 mm | 100 | 1× (referência) | Padrão, linhas visíveis de perto |
| 0,30 mm | 67 | ~0,7× | Grosso, linhas bem visíveis |
| 0,40 mm | 50 | ~0,5× | Muito grosso, só para rascunhos |

> **Dica:** altura de camada menor não deixa a peça mais forte — deixa mais bonita. A resistência vem das paredes e do preenchimento (Capítulo 5), não da altura de camada. Não desça para 0,06 mm esperando uma peça mais resistente: você só vai esperar o triplo do tempo.

## 4.2 Layer Height 0 (altura da primeira camada)

**O que é:** a espessura da primeira camada, a que gruda na mesa. **Quando mexer:** quando a primeira camada não gruda ou quando a mesa está levemente desnivelada. **Valor inicial:** 0,3 mm na S5 com PLA. **Exemplo concreto:** a primeira camada a 0,3 mm é mais grossa que as demais (0,15 mm) e por isso tolera melhor um pequeno desnível da mesa — o bico deposita mais material e a camada "perdoa" a irregularidade.

Uma primeira camada mais grossa gruda melhor porque há mais material quente em contato com a mesa. Uma primeira camada mais fina (0,15 mm) dá uma base mais lisa e precisa, mas exige mesa muito bem nivelada. Para quem está começando, deixe em 0,3 mm.

> **Atenção:** a primeira camada é a fundação de tudo. Se ela falhar, a impressão inteira falha — não adianta o resto estar perfeito. O Capítulo 11.6 é só sobre primeira camada falhando, e vale a leitura antes da primeira impressão importante.

## 4.3 Line Width (largura da linha)

**O que é:** a largura de cada linha de filamento depositada pelo bico. **Quando mexer:** quase nunca no começo — é um ajuste avançado. **Valor inicial:** 0,4 mm (igual ao diâmetro do bico). **Exemplo concreto:** com linha de 0,4 mm, uma parede de 0,8 mm precisa de 2 linhas; com linha de 0,5 mm, a mesma parede precisa de menos linhas, mas cada linha é mais larga e o detalhe fino piora.

A largura da linha costuma ser igual ao diâmetro do bico, e o Cura ajusta automaticamente as larguras específicas (parede, topo, preenchimento) a partir dela. Aumentar a largura da linha imprime mais rápido (menos linhas para cobrir a mesma área) e deixa a peça mais forte (linhas mais largas grudam mais entre si), mas perde detalhe fino. Diminuir a largura melhora o detalhe, mas exige mais linhas e mais tempo.

## 4.4 Walls: Wall Line Count e Wall Thickness (paredes)
![Os ajustes de paredes: Wall Thickness 0,8 mm e Wall Line Count 2](imagens/cap-04-02.png)


**O que é:** quantas linhas formam a parede da peça. O Cura oferece dois controles para a mesma coisa: **Wall Line Count** (número de linhas) e **Wall Thickness** (espessura total). Eles se relacionam: espessura = número de linhas × largura da linha. **Quando mexer:** quando a peça precisa ser mais forte ou mais leve. **Valor inicial:** 2 linhas (0,8 mm de espessura) na S5 com PLA. **Exemplo concreto:** um gancho que vai segurar peso precisa de 4 paredes (1,6 mm); um vaso decorativo fica bom com 1 parede em modo espiral.

| Paredes | Espessura (linha 0,4 mm) | Uso |
|---|---|---|
| 1 | 0,4 mm | Vasos em modo espiral, peças leves |
| 2 | 0,8 mm | Padrão — decorativas e protótipos |
| 3 | 1,2 mm | Peças que vão ser manuseadas |
| 4 | 1,6 mm | Peças funcionais com esforço |
| 5+ | 2,0 mm ou mais | Peças mecânicas, encaixes |

> **Na prática:** paredes valem mais que preenchimento. Uma peça com 4 paredes e 15% de preenchimento é mais forte que uma peça com 2 paredes e 50% de preenchimento — e gasta menos filamento. Se você só puder mudar uma coisa para deixar uma peça mais forte, mude as paredes (Capítulo 5.2).

[ILUSTRAÇÃO: A pré-visualização mostrando as paredes de uma peça em destaque, com duas linhas visíveis]

## 4.5 Top/Bottom: Top Layers e Bottom Layers (topo e base)
![Os ajustes de topo e base: Top/Bottom Thickness 1,0 mm](imagens/cap-04-03.png)


**O que é:** quantas camadas sólidas fecham o topo e a base da peça. **Quando mexer:** quando o topo mostra o preenchimento por baixo (os famosos "buracos" no topo) ou quando a base precisa ser lixada. **Valor inicial:** 7 camadas no topo (1,0 mm de espessura total) e 7 camadas na base (1,0 mm). **Exemplo concreto:** um porta-copos com o topo furado precisa de mais camadas no topo — suba de 7 para 10 e o problema some; uma peça que vai ser lixada por baixo precisa de base mais grossa.

A espessura do topo e da base é medida em milímetros (Top Thickness e Bottom Thickness), mas o Cura mostra também em número de camadas. A regra é simples: o topo precisa de pelo menos 0,8 mm de material sólido para cobrir o preenchimento sem afundar; a base precisa de pelo menos 0,6 mm. Com preenchimento baixo (10–15%), suba o topo para 1,0–1,2 mm, porque há menos apoio por baixo.

> **Dica:** topo com buracos (Capítulo 11.9) quase nunca é problema de temperatura — é falta de camadas sólidas ou preenchimento baixo demais para sustentar o topo. Antes de mexer na temperatura, suba o número de camadas do topo.

## 4.6 Z Seam (costura)

**O que é:** o ponto onde cada camada começa e termina — a "costura" da peça. Como o bico precisa começar e terminar cada volta em algum lugar, sempre sobra uma marquinha. **Quando mexer:** quando a costura aparece num lugar visível e incomoda. **Valor inicial:** Sharpest Corner (o canto mais afiado) com a posição atrás (Back). **Exemplo concreto:** no cilindro de 30 mm, a costura padrão forma uma linha vertical discreta na parte de trás; mudando para "Random" (aleatório), a linha some e viram pontinhos espalhados pela superfície.

As opções de alinhamento da costura (Z Seam Alignment):

| Opção | O que faz | Quando usar |
|---|---|---|
| Sharpest Corner | Esconde a costura no canto mais afiado | Padrão — peças com cantos |
| Shortest | Escolhe o ponto mais próximo do fim da camada anterior | Peças sem cantos definidos |
| Random | Espalha o início de cada camada aleatoriamente | Cilindros e peças redondas, quando a linha incomoda |
| User Specified | Você escolhe a posição (X, Y) da costura | Quando quer a costura num lugar exato, escondido |

**Z Seam Position** (Back, Front, Left, Right) define para onde a costura vai quando o alinhamento permite. "Back" (atrás) é o padrão sensato: a costura fica no lado que ninguém vê.

> **Na prática:** costura perfeita não existe — existe costura bem escondida. Em peças redondas, o alinhamento aleatório disfarça melhor que qualquer posição fixa. Em peças com cantos, o canto mais afiado engole a costura. Teste os dois no cilindro de demonstração e compare.

## 4.7 Ironing (alisamento)

**O que é:** uma passada extra do bico quente sobre o topo da peça, sem depositar material novo (ou com um fluxo bem pequeno), para alisar a superfície. **Quando mexer:** quando o topo da peça precisa ficar liso — tampas, bases, peças de apresentação. **Valor inicial:** desligado. **Exemplo concreto:** a tampa de uma caixa com ironing ligado fica com o topo liso como se tivesse sido lixado; sem ironing, o topo mostra as linhas de impressão.

O ironing tem dois ajustes principais: **Ironing Flow** (quanto material sai na passada — padrão 10%) e **Ironing Line Spacing** (a distância entre as linhas da passada — padrão 0,1 mm). Fluxo maior alisa mais, mas pode deixar excesso de material nas bordas; espaçamento menor alisa mais, mas demora mais.

> **Atenção:** ironing aumenta o tempo de impressão (o bico passa de novo por todo o topo) e só funciona bem em superfícies planas. Em topo curvo ou inclinado, o efeito é mínimo. Use só quando o topo liso for o objetivo — não ligue por padrão.

## 4.8 A primeira camada, em detalhe

A primeira camada merece uma seção própria porque é onde mais impressões falham. Três ajustes controlam o comportamento dela:

- **Initial Layer Height (0,3 mm):** a espessura, já vista na seção 4.2.
- **Initial Layer Speed (17,25 mm/s):** a velocidade da primeira camada. É cerca de um quarto da velocidade normal (70 mm/s) de propósito: devagar, o filamento tem tempo de grudar na mesa. Se a primeira camada descolar, desça para 20 mm/s antes de mexer em qualquer outra coisa.
- **Initial Layer Flow:** o fluxo da primeira camada. Um pouco acima de 100% (105–110%) ajuda o material a preencher a mesa e grudar — é o famoso "amassar" a primeira camada.

**Como saber se a primeira camada está boa:** as linhas devem estar grudadas umas nas outras, sem falhas entre elas, e a camada deve parecer uma folha única e lisa. Se houver falhas entre as linhas, o bico está longe demais da mesa (ou o fluxo está baixo). Se o material sair "esmagado" e transbordar para os lados, o bico está perto demais (ou o fluxo está alto). A ficha 11.6 detalha o diagnóstico.

[ILUSTRAÇÃO: A primeira camada vista de perto no Preview, com as linhas grudadas umas nas outras]

## 4.9 Adaptive Layers (altura de camada adaptativa)

**O que é:** o Cura varia a altura de camada ao longo da peça — camadas finas nas partes curvas e detalhadas, camadas grossas nas partes retas. **Quando mexer:** em peças que misturam detalhe e volume, quando você quer qualidade sem pagar o tempo total de uma impressão fina. **Valor inicial:** desligado. **Exemplo concreto:** uma miniatura com rosto detalhado e base reta: com camadas adaptativas, o rosto sai com camadas de 0,1 mm e a base com camadas de 0,3 mm — o tempo fica entre o de uma impressão a 0,1 mm e o de uma a 0,3 mm.

Os ajustes são **Adaptive Layer Height Variation** (quanto a altura pode variar — padrão 0,1 mm) e **Adaptive Layer Height Threshold** (a partir de que inclinação a camada afina). O recurso funciona melhor em modelos orgânicos e miniaturas; em peças mecânicas com paredes verticais, o ganho é pequeno.

> **Dica:** camadas adaptativas e modo espiral não combinam — o modo espiral precisa de altura constante. Se você ligar os dois, o Cura desliga um deles. O mesmo vale para ironing em peças com camadas adaptativas: o topo pode ficar irregular.

## 4.10 Pontes e balanços

**Ponte (bridge)** é um trecho de filamento impresso no ar, ligando dois pontos de apoio — como o teto de uma janela ou a parte de cima de um buraco horizontal. **Balanço (overhang)** é uma parte que avança para fora sem apoio por baixo — como o queixo de uma miniatura.

O Cura trata os dois de forma diferente:

- **Pontes:** o Cura detecta a ponte e imprime devagar, com ventilação total, esticando o filamento entre os apoios. O ajuste **Bridge Wall Speed** (padrão 15 mm/s) controla a velocidade da parede da ponte; **Bridge Settings** (desligado por padrão) abre os ajustes finos de ponte — velocidade, fluxo e ventilação só para pontes.
- **Balanços:** até certo ângulo, o filamento se sustenta sozinho; acima dele, precisa de suporte. O ângulo limite é o **Support Overhang Angle** (padrão 45°, Capítulo 6.4). Balanços de até 45° em relação à vertical imprimem sem suporte na S5 com PLA; acima disso, ou vai suporte, ou a peça deforma.

**Como melhorar pontes sem suporte:** ventilação em 100%, velocidade baixa e, se o modelo permitir, gire a peça para que a ponte fique mais curta. Uma ponte de 10 mm imprime bem; uma ponte de 50 mm vai cair no meio, não importa o ajuste.

> **Na prática:** antes de ligar suporte para um balanço, pergunte se dá para girar a peça. Muitas vezes, girar 90° transforma um balanço impossível num balanço de 45° que imprime sozinho — e suporte nenhum é o melhor suporte.

[ILUSTRAÇÃO: Uma ponte impressa no ar entre dois apoios, vista na pré-visualização]

## 4.11 Quando a qualidade não é o problema

Altura de camada baixa não resolve peça torta, filamento úmido ou mesa desnivelada. Se a peça sai com defeito e você já está em 0,1 mm, o problema não é a altura de camada — é outra coisa. A ordem de investigação é: primeira camada, temperatura, retração, velocidade, e só depois altura de camada. O Capítulo 11 segue essa ordem nas fichas.

## 4.12 Ajustando a qualidade para cada tipo de peça

Não existe uma "qualidade ideal" universal — existe a qualidade certa para cada peça. A tabela resume as combinações que funcionam:

| Tipo de peça | Altura de camada | Paredes | Topo | Ironing | Por quê |
|---|---|---|---|---|---|
| Protótipo rápido | 0,3 mm | 2 | 4 camadas | Não | Velocidade acima de tudo |
| Peça decorativa | 0,15 mm | 2 | 7 camadas | Não | Bom acabamento sem exagero |
| Peça de apresentação | 0,1 mm | 3 | 10 camadas | Sim | Superfície lisa é o objetivo |
| Miniatura | 0,06–0,1 mm | 2 | 10 camadas | Não | Detalhe fino pede camada fina |
| Peça funcional | 0,15 mm | 4 | 7 camadas | Não | Resistência vem das paredes |
| Peça mecânica | 0,15 mm | 4–5 | 7 camadas | Não | Precisão + resistência |
| Vaso / luminária | 0,2 mm (espiral) | 1 | 0 | Não | Modo espiral |

**A regra por trás da tabela:** detalhe pede camada fina; resistência pede parede grossa; velocidade pede camada grossa. Você só pode ter dois dos três — escolha conforme a peça. Uma miniatura não precisa ser resistente; uma peça funcional não precisa ser lisa; um protótipo não precisa de nenhum dos dois.

## 4.13 Altura de camada e tempo: a conta

Muita gente subestima o quanto a altura de camada muda o tempo. A conta é simples: o tempo de impressão é aproximadamente proporcional ao número de camadas — e o número de camadas é a altura da peça dividida pela altura de camada. Dobrar a altura de camada (de 0,1 mm para 0,2 mm) corta o tempo quase pela metade; cortar a altura pela metade (de 0,2 mm para 0,1 mm) quase dobra o tempo.

Mas há um detalhe: nem todo o tempo está nas camadas. As viagens, as retrações e os movimentos de início e fim não mudam com a altura de camada — então a economia real é um pouco menor que a conta simples. Na prática, para uma peça típica:

| Mudança | Economia de tempo real |
|---|---|
| 0,1 mm → 0,2 mm | ~40–45% mais rápido |
| 0,2 mm → 0,3 mm | ~25–30% mais rápido |
| 0,15 mm → 0,2 mm | ~20% mais rápido |
| 0,2 mm → 0,15 mm | ~25% mais lento |

**Quando vale a pena descer:** quando a peça vai ser vista de perto, fotografada ou dada de presente. **Quando não vale:** quando a peça vai ficar dentro de uma máquina, atrás de um painel ou no fundo de uma gaveta. Qualidade que ninguém vê é tempo jogado fora.

> **Dica:** antes de imprimir uma peça grande com camada fina, imprima uma versão pequena dela com a mesma camada fina e avalie o acabamento. Se a versão pequena já está boa, a grande também estará — e você não precisa esperar 12 horas para descobrir.

## 4.14 Topo e base: casos especiais

**Topo inclinado.** Um topo que não é plano — uma cúpula, um telhado — não tem "camadas do topo" no sentido plano: cada camada é parcialmente topo e parcialmente parede. O Cura trata as superfícies inclinadas como pele, e o acabamento depende da altura de camada: quanto mais fina, mais lisa a inclinação. Para cúpulas e telhados, desça para 0,12–0,15 mm — a diferença é visível.

**Base com relevo.** Uma base com texto ou relevo embaixo (por exemplo, uma placa com o nome gravado na base) imprime o relevo invertido na primeira camada. A primeira camada grossa (0,3 mm) borra relevos finos — desça a altura da primeira camada para 0,2 mm e a velocidade para 20 mm/s para o relevo sair nítido.

**Peças sem topo (abertas).** Vasos, caixas e recipientes sem tampa têm Top Layers em 0 — a peça fica aberta. Nesse caso, o acabamento da borda superior é o acabamento da parede: uma parede externa lenta (30 mm/s) deixa a borda lisa; uma parede rápida deixa a borda áspera. O ironing não funciona sem topo — a borda é parede, não pele.

**Peças sem base (suspensas).** Peças que começam no ar (com suporte embaixo) têm a base formada sobre o suporte — o acabamento da base é o acabamento da interface do suporte (Capítulo 6.7). Se a base precisa ficar bonita, use interface densa e distância Z pequena; se a base não se vê, use interface leve e distância Z maior para soltar fácil.

## 4.15 Imprimindo peças com texto

Texto em relevo (um nome, uma etiqueta, uma placa) é um dos detalhes mais pedidos — e um dos mais difíceis, porque o texto é pequeno e o bico é grosso.

**As regras do texto impresso:**

- **Altura mínima do relevo:** 0,6 mm (3 camadas de 0,2 mm). Relevo mais baixo que isso some no acabamento.
- **Largura mínima do traço:** 0,8 mm (2 linhas de 0,4 mm). Letras com traço mais fino que isso saem falhadas ou somem.
- **Tamanho mínimo da letra:** cerca de 5 mm de altura para texto legível com bico 0,4 mm. Letras menores que isso viram borrão — use bico 0,25 mm ou aumente o texto.
- **Altura de camada:** 0,12–0,15 mm para texto nítido. Camada grossa (0,3 mm) borra as curvas das letras.
- **Velocidade da parede externa:** 25–30 mm/s. Texto pede calma — o bico precisa desenhar as curvas das letras sem pressa.

**Texto embutido vs. texto em relevo.** Texto em relevo (para fora da peça) sai melhor que texto embutido (para dentro) — o relevo é parede, o embutido é falha na parede, e falhas pequenas são mais difíceis de imprimir que paredes pequenas. Se o modelo tem texto embutido e ele sai borrado, inverta: faça o texto em relevo no programa de modelagem.

**Texto na base.** Texto gravado na base da peça (a face que encosta na mesa) sai espelhado se você não tomar cuidado — a base é vista de baixo. Confira no Preview, com a vista de baixo, se o texto está legível antes de imprimir.

## 4.16 Qualidade em peças grandes vs. pequenas

A mesma altura de camada tem efeitos diferentes conforme o tamanho da peça — e a escolha certa muda com a escala:

**Peças pequenas (menos de 30 mm).** As linhas de camada são proporcionalmente grandes em relação à peça — uma camada de 0,3 mm numa miniatura de 20 mm é 1,5% da altura total, e as linhas ficam evidentes. Peças pequenas pedem camada fina (0,1–0,15 mm) para parecerem lisas. O tempo extra é pequeno, porque a peça é pequena.

**Peças médias (30–150 mm).** O padrão de 0,15 mm é o equilíbrio — as linhas são visíveis de perto, invisíveis de longe. É a faixa em que o perfil Normal brilha.

**Peças grandes (mais de 150 mm).** As linhas de camada somem na escala da peça — uma camada de 0,3 mm numa peça de 200 mm é 0,15% da altura, invisível a olho nu. Peças grandes pedem camada grossa (0,28–0,4 mm) e bico maior (0,6–0,8 mm): o tempo cai pela metade ou mais, e ninguém nota a diferença no acabamento. Imprimir uma peça de 200 mm a 0,1 mm é esperar um dia por um acabamento que ninguém vai ver.

**A regra da escala:** quanto maior a peça, mais grossa pode ser a camada. A qualidade percebida depende do tamanho relativo da camada, não do valor absoluto. Uma camada de 0,3 mm é grossa numa miniatura e fina num vaso de 300 mm.

## 4.17 Ajustes que parecem iguais e não são

O Cura tem pares de parâmetros com nomes parecidos e efeitos diferentes — confundir os dois é um erro clássico:

- **Wall Thickness vs. Wall Line Count.** Espessura total vs. número de linhas. Mudar a espessura muda o número de linhas (e vice-versa) — são dois controles para a mesma coisa. Use o número de linhas: é mais direto.
- **Top Thickness vs. Top Layers.** Espessura total do topo vs. número de camadas do topo. Mesma relação: dois controles, uma coisa só. Use o número de camadas.
- **Layer Height vs. Initial Layer Height.** A altura das camadas normais vs. a altura só da primeira camada. Mudar a primeira não muda as demais — são independentes.
- **Line Width vs. Wall Line Width.** A largura geral das linhas vs. a largura só das paredes. A largura geral é a referência; as larguras específicas (parede, topo, preenchimento) podem ser diferentes dela.
- **Print Speed vs. Travel Speed.** A velocidade com material vs. a velocidade sem material. A de impressão decide a qualidade; a de viagem decide o tempo perdido entre as linhas.
- **Infill Density vs. Infill Pattern.** Quanto material vs. qual desenho. Densidade é quantidade; padrão é geometria. Uma peça com 50% de Lines é mais fraca que uma com 20% de Gyroid — quantidade não é qualidade.
- **Support Density vs. Support Interface Density.** A densidade do suporte vs. a densidade da camada que encosta na peça. O suporte pode ser leve (15%) com interface densa (100%) — é a combinação padrão, e é ela que faz a face suspensa sair boa.

> **Dica:** quando dois parâmetros parecerem a mesma coisa, leia a descrição que o Cura mostra ao passar o mouse sobre o parâmetro — a descrição diz exatamente o que cada um faz. E o Apêndice A explica cada um separadamente, justamente para desfazer essas confusões.

## 4.18 Quando trocar o perfil no meio de um projeto

Você começou um projeto com o perfil Normal e, no meio, percebeu que a peça precisa de mais detalhe — ou de mais velocidade. Trocar o perfil no meio é permitido, mas tem consequências:

**O que a troca preserva:** os modelos, as posições, os ajustes por modelo e o projeto `.3mf`. **O que a troca muda:** todos os parâmetros de fatiamento voltam para os valores do novo perfil — inclusive os ajustes que você fez à mão no perfil anterior.

**A regra:** se você ajustou parâmetros no perfil antigo e quer mantê-los, salve um perfil próprio antes de trocar (Capítulo 3.5). Depois de trocar, reaplique os ajustes no novo perfil — ou, melhor, crie o perfil próprio a partir do novo perfil com os seus ajustes.

**Quando trocar faz sentido:** do Normal para o Fine, quando a peça de apresentação precisa de mais detalhe; do Normal para o Fast, quando o protótipo precisa sair rápido; de um perfil de PLA para um perfil de PETG, quando trocou o material. **Quando não faz sentido:** trocar de perfil para "ver se melhora" sem saber o que está errado — a troca muda dezenas de valores de uma vez, e você não sabe qual deles ajudou ou atrapalhou. Diagnostique primeiro (Capítulo 11.21), troque depois.

> **Na prática:** o perfil é o ponto de partida, não o destino. O fluxo certo é: escolha o perfil mais próximo do que você quer, ajuste os parâmetros que o modelo pede, salve como perfil próprio. Trocar de perfil no meio é recomeçar o ajuste — às vezes necessário, nunca gratuito.

## 4.19 O acabamento final: lixar e pintar

A qualidade da peça não termina na impressora — o pós-processamento é a outra metade do acabamento. O básico:

**Lixar.** Comece com lixa 120–150 para tirar as marcas de suporte e as rebarbas, passe para 220 para uniformizar e termine com 400 para um acabamento liso. Lixe sempre no mesmo sentido, sem pressionar — a lixa tira material, e pressão demais cria sulcos. Para PLA, lixa úmida (com água) dá um acabamento melhor que a seca e não entope a lixa.

**Primer.** Antes de pintar, passe uma camada de primer (fundo preparador) — ele preenche as microfalhas entre as camadas e dá aderência para a tinta. Sem primer, a tinta descasca nas linhas de camada. Duas camadas finas de primer, com lixa 400 entre elas, deixam a superfície pronta para pintar.

**Pintar.** Tinta spray acrílica funciona bem sobre primer. Passe camadas finas, a 20–30 cm de distância, com intervalos de secagem — uma camada grossa escorre e cobre o detalhe. Para peças que vão ser manuseadas, termine com verniz fosco ou brilhante, conforme o efeito desejado.

**O que não lixar.** Não lixe encaixes e roscas — a lixa tira material e a folga muda. Não lixe a primeira camada de uma peça que precisa ficar plana — a lixa cria desnível. E não lixe peças flexíveis (TPU) — o material rasga em vez de lixar.

> **Dica:** o melhor acabamento é o que você não precisa fazer — camada fina, parede externa lenta e ironing no topo fazem mais pelo acabamento que qualquer lixa. Lixar é para corrigir o que o fatiamento não resolveu; se você lixa toda peça, o problema está nos ajustes, não no acabamento.

---

# Capítulo 5 — Resistência: preenchimento, paredes e orientação

## 5.1 Infill Density (densidade de preenchimento)
![Os ajustes de preenchimento: densidade de 20% e padrão Triangles](imagens/cap-05-01.png)


**O que é:** quanto do interior da peça é preenchido com material. 0% é oco; 100% é maciço. **Quando mexer:** quando a peça precisa aguentar esforço ou quando quer economizar filamento. **Valor inicial:** 20% no perfil Normal da S5 com PLA. **Exemplo concreto:** o cubo de 20 mm com 20% de preenchimento pesa poucos gramas e aguenta ser apertado com a mão; com 100%, pesa quase cinco vezes mais e demora quase o dobro — para um cubo de teste, é desperdício.

A densidade de preenchimento é o ajuste mais superestimado da impressão 3D. Acima de 30–40%, o ganho de resistência é pequeno e o custo em tempo e filamento é grande. A tabela mostra o que cada faixa entrega:

| Densidade | Uso | Tempo e material |
|---|---|---|
| 0–5% | Vasos, peças decorativas ocas | Mínimo |
| 10–15% | Protótipos, peças decorativas | Padrão — o equilíbrio |
| 20–30% | Peças de uso diário | Um pouco mais de tempo |
| 40–60% | Peças funcionais com esforço | Bem mais tempo e material |
| 80–100% | Peças mecânicas, encaixes sob carga | Máximo — só quando necessário |

> **Dica:** se a peça precisa ser forte, suba as paredes primeiro (seção 5.2) e só depois o preenchimento. Paredes são a estrutura; preenchimento é o recheio. Uma casca grossa com recheio leve é mais forte que uma casca fina com recheio pesado.

## 5.2 Paredes e cascas: onde mora a resistência

A resistência de uma peça impressa vem, em ordem de importância: **orientação** (seção 5.4), **paredes** e **preenchimento**. As paredes são as linhas que formam a casca externa — e são elas que recebem o esforço primeiro.

**Wall Line Count** (padrão 2, ou 0,8 mm) é o ponto de partida. Para peças funcionais, suba para 3 ou 4. Cada parede extra custa pouco tempo (o bico só faz mais uma volta) e devolve muita resistência. A tabela da seção 4.4 mostra a correspondência entre número de paredes e espessura.

**Top/Bottom Thickness** também é casca: o topo e a base são paredes horizontais. Uma peça com topo fino afunda quando apertada por cima; uma peça com base fina racha quando flexionada por baixo. Os valores padrão (0,8 mm no topo, 0,6 mm na base) servem para peças decorativas; peças funcionais pedem 1,2 mm nos dois.

**A regra dos 3 números:** para uma peça funcional típica em PLA, comece com **4 paredes, 30% de preenchimento e 1,2 mm de topo/base**. Se quebrar, suba as paredes para 5 antes de subir o preenchimento para 50%. Se ainda quebrar, o problema provavelmente é a orientação (seção 5.4) ou o material (PETG ou nylon no lugar do PLA).

## 5.3 Infill Pattern (padrão de preenchimento)

**O que é:** o desenho que o preenchimento faz dentro da peça. **Quando mexer:** quando a peça tem um esforço específico (flexão, compressão, torção) ou quando o tempo de impressão importa. **Valor inicial:** Grid (grade) na S5 com PLA; o perfil usa Zigzag quando a densidade passa de 80% (a linha é uma fórmula no arquivo do perfil: `'zigzag' if infill_sparse_density > 80 else 'triangles'` — na prática, o padrão muda conforme a densidade). **Exemplo concreto:** uma prateleira que vai segurar peso por cima pede Triangles ou Cubic (resistem bem à compressão); uma peça que vai ser dobrada pede Gyroid (distribui o esforço em todas as direções).

| Padrão | Forte em | Fraco em | Velocidade |
|---|---|---|---|
| Grid | Compressão vertical | Cisalhamento | Rápido |
| Lines | Nada em especial | Quase tudo | O mais rápido |
| Triangles | Compressão e rigidez | Flexão | Médio |
| Cubic | Compressão em 3D | — | Médio |
| Gyroid | Tudo, em todas as direções | — | Lento |
| Zigzag | Preenchimento alto | Rigidez | Rápido |
| Concentric | Flexão em peças redondas | Compressão | Médio |
| Cross | Flexibilidade | Rigidez | Médio |

**Gyroid** merece destaque: é um padrão ondulado que resiste igualmente em todas as direções e usa pouco material para a resistência que entrega. É o padrão preferido para peças funcionais que sofrem esforço em direções variadas. O preço é o tempo: o bico faz curvas constantes, e a impressão fica mais lenta.

> **Na prática:** para 90% das peças, Grid ou Triangles a 15–20% resolvem. Troque o padrão só quando souber qual esforço a peça vai sofrer. Padrão de preenchimento é engenharia, não decoração — o desenho não aparece do lado de fora.

## 5.4 Orientação: a decisão mais importante

Peças impressas em 3D são fortes no plano da camada e fracas entre as camadas. Uma peça puxada na direção das camadas (paralela à mesa) aguenta muito; a mesma peça puxada perpendicular às camadas (tentando separar uma camada da outra) quebra fácil. Isso se chama **anisotropia**, e é a característica mecânica mais importante da impressão 3D.

**A regra:** oriente a peça de forma que o esforço principal aconteça **no plano das camadas**, nunca tentando separar as camadas. Exemplos:

- **Um gancho:** imprima deitado, com a curva no plano da mesa — o esforço de puxar acontece ao longo das camadas. Imprima em pé, e o gancho quebra na linha entre duas camadas.
- **Uma haste longa:** imprima deitada. Em pé, ela quebra no meio com um toque.
- **Uma caixa com tampa:** imprima a caixa com a abertura para cima (paredes verticais, fortes) e a tampa separada, deitada.

**Como decidir a orientação:** pergunte "onde essa peça vai quebrar se eu forçar?" e gire a peça para que a linha de quebra imaginária não coincida com uma linha entre camadas. Use a ferramenta Rotate (`R`) e confira no Preview como ficam as camadas em relação ao esforço.

> **Atenção:** orientação também decide onde vai suporte e como fica o acabamento. A face que fica para baixo (encostada na mesa ou no suporte) sempre sai com acabamento pior que a face de cima. Coloque a face mais visível para cima, e a face que ninguém vê para baixo — mesmo que isso custe um pouco de suporte.

[ILUSTRAÇÃO: A mesma peça em duas orientações: em pé, fraca; deitada, forte]

## 5.5 Configurações por objeto: peças diferentes, ajustes diferentes
![Configurações por modelo para isolar um problema: o modelo marcado como suporte, com a geração de suporte forçada](imagens/cap-11-01.png)


Na mesma mesa, você pode imprimir uma peça forte e uma peça leve ao mesmo tempo, usando as **configurações por modelo** do Capítulo 2.9. Selecione o modelo, botão direito → Set Per-Model Settings, e ajuste só para ele: preenchimento, paredes, suportes, até material (na S5, um modelo pode usar o bico 1 e outro o bico 2).

Casos típicos:

- **Um conjunto de peças:** o suporte estrutural com 4 paredes e 40% de preenchimento; a capinha decorativa com 2 paredes e 10%.
- **Uma peça com detalhe fino:** altura de camada menor só nela, sem pagar o tempo fino na mesa inteira.
- **Teste A/B:** o mesmo modelo duas vezes na mesa, um com 20% e outro com 40% de preenchimento — imprima os dois e compare qual aguenta.

> **Dica:** configurações por modelo são a forma mais barata de experimentar. Em vez de imprimir a peça inteira dez vezes com ajustes diferentes, imprima dez cópias pequenas na mesma mesa, cada uma com um ajuste — uma única impressão, dez resultados.

## 5.6 Encaixes e tolerâncias

Peças que encaixam (tampa na caixa, pino no furo, engrenagem no eixo) precisam de **folga** — o famoso "jogo". O bico deposita uma linha de 0,4 mm, e o plástico expande um pouco ao sair quente e contrai ao esfriar. Na prática, um furo desenhado com 10,0 mm sai com cerca de 9,6–9,8 mm; um pino desenhado com 10,0 mm sai com cerca de 10,1–10,2 mm. Se você desenhar os dois com 10,0 mm, não encaixa.

**Folgas de partida para PLA na S5 (bico 0,4 mm):**

| Encaixe | Folga total recomendada | Exemplo |
|---|---|---|
| Encaixe justo (precisa de força) | 0,1–0,15 mm | Pino 10,0 mm em furo 10,15 mm |
| Encaixe deslizante (entra e sai) | 0,2–0,3 mm | Tampa 50,0 mm em caixa 50,25 mm |
| Encaixe folgado (gira livre) | 0,4–0,5 mm | Engrenagem no eixo |
| Peças articuladas impressas juntas | 0,3–0,5 mm | Brinquedo articulado (Capítulo 13.6) |

**Como calibrar a sua folga:** imprima um modelo de teste de tolerância — uma peça com vários pinos e furos de folgas diferentes — e anote qual folga funciona na sua impressora, com o seu filamento. A folga certa varia com o material, a temperatura e o fluxo; o teste vale mais que qualquer tabela.

> **Atenção:** encolhimento (shrinkage) varia por material: o PLA encolhe pouco (o arquivo do material indica 100,2% em X/Y e 100,1% em Z — ou seja, cerca de 0,2% de compensação), o ABS encolhe bem mais. Peças grandes em ABS precisam de compensação no modelo ou saem menores que o desenho. O Cura tem o ajuste de compensação de encolhimento no material — use-o antes de redesenhar a peça.

## 5.7 Peças ocas: quando o vazio é o objetivo

Nem toda peça precisa de interior. **Peças ocas** (0% de preenchimento, sem topo) são úteis para vasos, luminárias e peças que vão receber algo dentro. O modo espiral (Spiralize, Capítulo 13.3) é o caso extremo: uma única parede contínua, sem preenchimento e sem topo, subindo em espiral.

Para uma peça oca comum (não espiral):

- **Infill Density:** 0%.
- **Wall Line Count:** 2 ou 3, para a casca não ficar frágil.
- **Top Layers:** 0 (sem topo — a peça fica aberta).
- **Bottom Layers:** 3 ou mais, para a base fechar bem.

> **Na prática:** uma peça oca com 0% de preenchimento e 3 paredes pesa menos que uma peça com 15% de preenchimento e 2 paredes — e é mais resistente a amassados, porque a casca é mais grossa. Para caixas e recipientes, oco com parede grossa quase sempre ganha.

## 5.8 100% de infill: quando vale a pena (quase nunca)

Preenchimento de 100% parece a escolha óbvia para "a peça mais forte possível" — e quase nunca é. O que 100% entrega de verdade:

- **Resistência à compressão:** sim, a peça fica maciça e aguenta ser apertada.
- **Resistência à flexão e ao impacto:** pouco ganho sobre 60–80% — e às vezes pior, porque a peça maciça não absorve impacto, ela trinca.
- **Tempo e material:** quase o dobro de uma peça a 40%.
- **Defeitos:** peças maciças acumulam calor, empenam mais e mostram mais as marcas de retração.

**Quando usar 100%:** peças pequenas que sofrem compressão pura (um espaçador, um calço, um pino de impacto), ou quando o modelo é tão pequeno que o preenchimento mal existe. Para todo o resto, 40–60% com paredes grossas entrega 90% da resistência com metade do material.

> **Dica:** se você está em 100% de preenchimento e a peça ainda quebra, o problema não é o preenchimento — é a orientação, o material ou o desenho. Volte para a seção 5.4 antes de gastar mais filamento.

## 5.9 Casos reais: três peças, três estratégias

**Uma prateleira para livros.** O esforço é compressão de cima para baixo e flexão no meio do vão. Estratégia: imprima deitada (a flexão acontece no plano das camadas), 4 paredes, preenchimento Triangles a 30% (rígido contra compressão), topo e base com 1,2 mm. O padrão Triangles é a escolha certa porque a prateleira não torce — ela só apoia peso.

**Um suporte de monitor articulado.** O esforço é torção e flexão em várias direções, e a peça tem partes finas que vibram. Estratégia: imprima em pé (a haste vertical trabalha no plano das camadas quando a peça está em pé? Não — repense: a haste em pé tem as camadas horizontais, e a flexão tenta separar as camadas. Imprima a haste deitada e monte depois, ou use Gyroid a 40% e 5 paredes para compensar). O Gyroid distribui o esforço em todas as direções — é o padrão para peças que torcem. Material: PETG, não PLA — o suporte vibra e esquenta com o monitor.

**Uma capinha de celular.** O esforço é impacto (quedas) e flexão ao colocar e tirar. Estratégia: TPU, 3 paredes, preenchimento Gyroid a 20% — o material flexível absorve o impacto e o Gyroid distribui. Altura de camada 0,2 mm, velocidade 30 mm/s (TPU não gosta de pressa). A capinha é o projeto que prova que material e padrão de preenchimento valem mais que densidade: 20% de Gyroid em TPU protege mais que 100% de Grid em PLA.

**A lição dos três casos:** não existe uma receita única de resistência. Existe a pergunta certa — "que esforço esta peça sofre?" — e a resposta certa para cada esforço. Paredes para rigidez, Gyroid para torção, Triangles para compressão, PETG para calor e impacto, TPU para flexibilidade. Decore a pergunta, não a receita.

## 5.10 Peças que vão para fora: sol, água e calor

Uma peça impressa para dentro de casa vive num ambiente controlado. Uma peça para fora — no jardim, no carro, na varanda — enfrenta sol, chuva e calor, e o material decide se ela sobrevive:

| Condição | PLA | PETG | ABS | ASA |
|---|---|---|---|---|
| Sol direto (UV) | Degrada em meses | Resiste bem | Resiste | Resiste muito bem |
| Calor (acima de 50 °C) | Amolece | Aguenta até ~70 °C | Aguenta até ~90 °C | Aguenta até ~90 °C |
| Água e chuva | Absorve pouco | Resiste bem | Resiste | Resiste |
| Impacto | Quebra | Resiste | Resiste | Resiste |

**PLA no sol é peça descartável.** O PLA amolece a 60 °C — a temperatura que um painel de carro atinge no sol, ou que uma peça preta atinge numa varanda. Uma peça de PLA no sol deforma em semanas. Para fora, use PETG no mínimo; para sol forte e calor, ASA é o material certo (é o "ABS para exteriores", com resistência UV).

**Água.** Nenhuma peça impressa em FDM é à prova d'água de verdade — as camadas têm microfalhas por onde a água passa. Para recipientes que precisam segurar água, use paredes grossas (5+) e preenchimento alto, e considere selar a peça com resina ou verniz. Para peças que só pegam chuva, PETG com 4 paredes resolve.

> **Atenção:** nunca imprima peças para contato com alimentos em PLA comum e ache que está tudo bem — o PLA é seguro como material, mas as microfalhas entre as camadas acumulam bactérias e não dá para lavar direito. Para contato com alimentos, o caminho é outro (materiais certificados e pós-processamento adequado), fora do escopo deste guia.

## 5.11 Peças que precisam ser exatas

Algumas peças precisam sair na medida certa — engrenagens, encaixes, peças de reposição, suportes que prendem outra coisa. Para essas peças, a precisão dimensional é o objetivo, e o caminho é:

1. **Calibre o fluxo primeiro.** Imprima um cubo de parede única (uma parede, sem topo, sem preenchimento) e meça a espessura real da parede com paquímetro. Se a parede desenhada com 0,4 mm medir 0,44 mm, o fluxo está alto — desça para 91% (0,4 ÷ 0,44). Se medir 0,36 mm, o fluxo está baixo — suba para 111%. O fluxo certo é o que faz a parede medir o que foi desenhado.
2. **Imprima o cubo de 20 mm e meça as três dimensões.** Se o cubo medir 20,0 mm nas três, a impressora está calibrada. Se medir 19,8 mm em X e 20,0 mm em Y, há algo diferente nos eixos — confira as correias e os passos por milímetro.
3. **Teste a folga com o modelo de tolerância** (Capítulo 5.6) e anote a folga que funciona na sua impressora.
4. **Imprima a peça definitiva com os valores calibrados** — e meça de novo. A primeira peça exata é o resultado da calibração; as seguintes são repetição.

**A precisão que dá para esperar:** com a S5 calibrada, PLA e bico 0,4 mm, a precisão típica é de ±0,1–0,2 mm em peças de até 100 mm. Peças maiores acumulam mais erro — o encolhimento é proporcional ao tamanho. Para precisão melhor que ±0,1 mm, o caminho é o bico 0,25 mm, a camada fina e a calibração cuidadosa — e mesmo assim, a impressão FDM tem limites: se a peça precisa de precisão de décimos de milímetro em todas as dimensões, considere outro processo de fabricação.

## 5.12 Colando peças impressas

Nem toda peça precisa sair inteira da impressora. Dividir um modelo grande em partes e colar depois é uma técnica legítima — e às vezes a única forma de imprimir uma peça maior que a mesa ou sem suporte.

**Colas que funcionam com PLA:**

| Cola | Para que serve | Tempo de cura | Observações |
|---|---|---|---|
| Supercola (cianoacrilato) | Juntas pequenas e precisas | Segundos | A mais usada — cole com as partes bem encaixadas, sem folga |
| Epóxi de dois componentes | Juntas estruturais | Horas | A mais forte — para peças que vão sofrer esforço |
| Cola quente | Juntas temporárias e posicionamento | Segundos | Fraca — só para segurar enquanto outra cola cura |
| Solvente (diclorometano) | Solda química do PLA | Minutos | Funde as superfícies — junta quase tão forte quanto a peça |

**Como preparar a junta:** as superfícies devem estar limpas e planas. Lixe levemente as faces com lixa 220 para a cola aderir melhor. Se a junta é estrutural, desenhe pinos e furos de alinhamento no modelo — a cola sozinha não alinha as partes, e uma junta desalinhada é uma peça torta.

**A junta como parte do desenho.** Quando dividir um modelo, desenhe a divisão num lugar que não sofre esforço — no meio de uma parede grossa, não numa junta fina. E deixe uma folga de 0,1–0,2 mm na divisão para a cola entrar. Uma divisão bem desenhada some depois de colada e lixada; uma divisão mal desenhada é uma linha visível para sempre.

> **Na prática:** colar é uma habilidade como imprimir — pratique numa peça de teste antes de colar a peça definitiva. E lembre-se: uma peça colada nunca é tão forte quanto uma peça inteira. Se a peça vai sofrer esforço na junta, imprima inteira ou reforce a junta com pinos.

## 5.13 Resistência ao longo do tempo: fadiga e fluência

Uma peça pode aguentar o esforço no primeiro dia e falhar depois de um mês — não porque o esforço aumentou, mas porque o material cansou. Dois fenômenos explicam isso:

**Fadiga.** Esforços repetidos — abrir e fechar uma tampa mil vezes, um suporte que vibra com o uso — enfraquecem o material aos poucos. Uma peça de PLA que aguenta 5 kg parada pode quebrar com 2 kg aplicados mil vezes. Para peças com esforço repetido, use PETG ou nylon (que resistem melhor à fadiga) e desenhe a peça sem cantos vivos — cantos concentram o esforço e são onde a trinca começa.

**Fluência (creep).** Sob carga constante, o plástico deforma devagar ao longo do tempo — um gancho com peso pendurado vai curvando milímetro a milímetro, sem quebrar. O PLA tem fluência alta: um gancho de PLA com 1 kg pendurado por um mês fica visivelmente torto. Para cargas constantes, use PETG ou ABS, com paredes grossas — e, se possível, desenhe a peça para que a carga seja de compressão (o material aguenta) em vez de flexão (o material cede).

**A regra prática:** se a peça vai sofrer o mesmo esforço todos os dias por meses, teste com o dobro da carga por uma semana antes de confiar. Se deformar ou trincar no teste, reforce — mais paredes, outro material, outra orientação. Peças impressas envelhecem; o teste acelerado revela o envelhecimento antes do uso real.

[ILUSTRAÇÃO: O interior de uma peça cortada ao meio: paredes grossas e preenchimento leve]

---

# Capítulo 6 — Suportes: normal, árvore, relâmpago e pintura

## 6.1 O que é suporte e quando ele é necessário

Suporte é material impresso só para segurar partes do modelo que ficariam no ar — e depois removido. O filamento derretido não flutua: um balanço acima de certo ângulo, ou uma parte totalmente suspensa, precisa de algo por baixo enquanto imprime.

**A regra de ouro:** o melhor suporte é nenhum suporte. Antes de ligar o suporte, tente:

1. **Girar a peça** (Capítulo 5.4) para que o balanço fique dentro do ângulo imprimível.
2. **Dividir o modelo** em duas partes que imprimem sem suporte e depois colam.
3. **Aceitar o balanço** se ele for curto — balanços de 1–2 mm imprimem no ar sem problema.

Se nada disso resolver, aí sim ligue o suporte. O controle é **Generate Support** (ou **Support Enable** no modo Custom), desligado por padrão na S5 com PLA.

> **Na prática:** suporte custa tempo, filamento e acabamento — a face que encosta no suporte sempre sai mais áspera. Uma peça sem suporte é sempre mais bonita que a mesma peça com suporte. O suporte é uma ferramenta, não um padrão.

## 6.2 Support Structure: Normal
![Os ajustes de suporte Normal no painel Custom](imagens/cap-06-01.png)


**O que é:** o suporte tradicional — colunas e paredes que sobem da mesa (ou da peça) até a parte suspensa, com um padrão de preenchimento próprio. **Quando mexer:** é o padrão para a maioria dos casos, especialmente peças com balanços grandes e planos. **Valor inicial:** Normal (estrutura normal) quando o suporte é ligado. **Exemplo concreto:** o teto de uma janela numa casinha: o suporte normal sobe em colunas até o teto e segura cada centímetro dele.

O suporte normal é previsível e forte: ele segura bem, mas gasta material e gruda mais na peça. É a escolha certa quando a parte suspensa é grande e plana — um teto, uma prateleira, a base de uma ponte. Para partes pequenas e orgânicas, a árvore (seção 6.3) costuma ser melhor.

## 6.3 Support Structure: Tree (árvore)
![Os ajustes do suporte em árvore (Tree)](imagens/cap-06-02.png)


**O que é:** suportes que crescem como galhos de árvore — um tronco grosso na base que se ramifica até tocar a peça em poucos pontos. **Quando mexer:** em peças orgânicas, miniaturas e partes suspensas pequenas, quando o suporte normal marcaria demais a superfície. **Valor inicial:** escolha "Tree" no menu Support Structure. **Exemplo concreto:** o queixo de uma miniatura: a árvore toca o queixo em três pontinhos, que saem com uma lixa leve; o suporte normal cobriria o queixo inteiro com uma grade que marcaria tudo.

Vantagens da árvore: toca a peça em poucos pontos (menos marca), usa menos material e sai mais fácil. Desvantagens: é mais lenta para fatiar, pode falhar em balanços muito grandes e planos (onde o suporte normal é superior) e, em peças altas, o tronco pode balançar. A árvore tem seus próprios ajustes — **Tree Support Branch Angle**, **Branch Diameter** e **Branch Distance** — mas os padrões funcionam para a maioria dos casos.

> **Dica:** árvore é a escolha padrão de quem imprime miniaturas e peças orgânicas. Normal é a escolha padrão de quem imprime peças mecânicas e arquitetônicas. Se você não sabe qual usar, pergunte: "a parte suspensa é grande e plana, ou pequena e redonda?" — plana vai de normal, redonda vai de árvore.

## 6.4 Support Structure: Lightning (relâmpago)

**O que é:** suportes mínimos, em forma de raio — o Cura gera apenas o suficiente para segurar os pontos mais críticos, deixando o resto no ar. **Quando mexer:** quando o suporte é necessário mas você quer gastar o mínimo de material e tempo, e a peça não é estrutural. **Valor inicial:** escolha "Lightning" no menu Support Structure. **Exemplo concreto:** uma peça decorativa com um balanço leve: o relâmpago coloca três ou quatro "raios" sob o balanço e nada mais — a impressão fica minutos mais rápida e o suporte sai com um puxão.

O relâmpago é o suporte mais econômico e o mais fácil de remover — e também o menos confiável. Ele segura o suficiente para a peça não cair, mas não garante acabamento perfeito na face suspensa. Use em peças decorativas e protótipos; não use em peças funcionais onde a face suspensa precisa ficar boa.

| Estrutura | Material gasto | Facilidade de remoção | Acabamento da face | Melhor para |
|---|---|---|---|---|
| Normal | Alto | Média | Regular | Balanços grandes e planos |
| Tree | Médio | Fácil | Bom | Miniaturas, peças orgânicas |
| Lightning | Baixo | Muito fácil | Aceitável | Protótipos, peças decorativas |

[ILUSTRAÇÃO: Os três tipos de suporte no mesmo modelo: normal, árvore e relâmpago]

## 6.5 Paint-on supports (novidade da 5.14)

A novidade mais prática da versão 5.14.0 é o **paint-on supports**: em vez de ligar ou desligar suporte para o modelo inteiro, você **pinta** diretamente no modelo onde o suporte vai e onde ele não vai.

**Como funciona:** com o modelo selecionado, abra a ferramenta de pintura de suporte (no painel de ferramentas de objeto). Escolha o pincel "adicionar suporte" e pinte as regiões que precisam de apoio; escolha o pincel "bloquear suporte" e pinte as regiões onde o suporte não pode encostar — por exemplo, um detalhe fino que o suporte marcaria, ou um furo que o suporte entupiria. O Cura gera suporte só onde você pintou para adicionar, e respeita os bloqueios onde você pintou para bloquear.

**Quando usar:**

- **Detalhes que não podem ser tocados:** pinte bloqueio sobre um relevo fino e deixe o resto com suporte.
- **Furos e encaixes:** pinte bloqueio dentro dos furos — suporte dentro de furo pequeno é quase impossível de remover.
- **Balanços seletivos:** um modelo com três balanços, dos quais só um precisa de suporte de verdade — pinte só nele.

> **Na prática:** o paint-on supports substitui o Support Blocker (o volume que você posicionava sobre o modelo) na maioria dos casos — pintar é mais rápido e mais preciso que posicionar um cubo. O Support Blocker continua existindo para bloqueios grandes e geométricos; a pintura é para o trabalho fino. Os dois podem ser usados juntos.

![A ferramenta de pintura de suportes, com uma região pintada em azul sobre o modelo](imagens/cap-06-03.png)

## 6.6 Support Overhang Angle (ângulo de balanço)

**O que é:** o ângulo a partir do qual o Cura considera que um balanço precisa de suporte. **Quando mexer:** quando o suporte aparece onde não precisa, ou quando um balanço imprime torto sem suporte. **Valor inicial:** 45° na S5 com PLA. **Exemplo concreto:** uma parede inclinada a 40° em relação à vertical imprime sem suporte; uma parede a 60° já precisa — o limite de 45° está entre as duas.

O ângulo é medido em relação à **vertical**: 0° é uma parede vertical (sem balanço), 90° é um teto horizontal (balanço total). Quanto maior o ângulo configurado, menos suporte é gerado — e mais balanços você deixa por conta do filamento. Com PLA bem resfriado, dá para subir para 55° ou 60° sem suporte em muitos casos; com ABS ou PETG, 45° já é otimista.

> **Dica:** o ângulo de balanço é o ajuste que mais economiza suporte. Antes de aceitar um suporte enorme, suba o ângulo para 60° e olhe o Preview: se o balanço problemático sumir do suporte e a peça continuar inteira, você acabou de economizar tempo e filamento.

## 6.7 Densidade, interface e distância do suporte

Três ajustes decidem se o suporte segura bem e se sai fácil — e eles puxam para lados opostos. Segurar bem pede suporte denso e grudado; sair fácil pede suporte leve e afastado. O equilíbrio está no meio:

- **Support Infill Rate (densidade do suporte, padrão 15%):** quanto material há dentro do suporte. 15% segura bem a maioria dos casos; suba para 25–30% se a parte suspensa for pesada ou grande; desça para 10% se o suporte for só um apoio leve.
- **Support Interface (interface do suporte):** uma camada densa entre o suporte e a peça, que dá uma superfície lisa para a peça apoiar. Na S5 com PLA, a interface vem **ligada** por padrão (o perfil define `support_interface_enable = True`) com densidade de 100%. É ela que faz a face suspensa sair aceitável em vez de cheia de marcas da grade do suporte.
- **Support Z Distance (distância vertical):** o espaço entre o topo do suporte e a base da peça. O perfil da S5 calcula automaticamente: `ceil(0,3 / layer_height) × layer_height` — com camada de 0,15 mm, dá 0,3 mm. Distância maior solta o suporte mais fácil, mas a face suspensa fica pior; distância menor melhora a face, mas o suporte gruda.
- **Support X/Y Distance (distância horizontal, padrão 0,7 mm):** o espaço lateral entre o suporte e as paredes da peça. Evita que o suporte grude na lateral.
- **Support Pattern (padrão, padrão Zigzag):** o desenho do suporte. Zigzag é o padrão e sai fácil; Grid segura mais; Lines é o mais econômico.

> **Atenção:** se o suporte não sai nem com alicate, a distância Z está pequena demais ou a interface está densa demais. Se a face suspensa sai toda caída, a distância Z está grande demais ou a densidade está baixa demais. Ajuste um de cada vez, em passos de 0,1 mm na distância Z.

## 6.8 Prime Tower (torre de purga) e dupla extrusão

Na S5, com dois bicos, trocar de material no meio da impressão exige limpar o bico — e é para isso que existe a **Prime Tower** (torre de purga): uma torrezinha impressa ao lado da peça, onde o bico deposita o material velho antes de voltar para a peça. Sem ela, a troca de material deixa um borrão de cor ou de material na peça.

**Quando ligar:** sempre que a impressão usar os dois extrusores — dois materiais (PLA + PVA solúvel) ou duas cores. O controle é **Prime Tower Enable**, desligado por padrão. O tamanho padrão da torre é 20 mm de lado — suficiente para a maioria das trocas.

**O custo:** a torre consome tempo e filamento a cada troca de material. Em peças com muitas trocas (um modelo com dezenas de camadas alternando cores), a torre pode custar mais filamento que a própria peça. É o preço da dupla extrusão — e a razão pela qual imprimir em duas cores só vale a pena quando a cor é o objetivo.

> **Na prática:** a torre de purga é obrigatória com PVA: o PVA que fica no bico durante a impressão do PLA degrada com o calor e entope. A torre garante que o bico esteja limpo e com material fresco a cada troca. Sem torre, não imprima com suporte solúvel.

## 6.9 Suportes em material solúvel

O uso mais nobre da dupla extrusão da S5 é o **suporte solúvel**: imprimir a peça em PLA e os suportes em PVA (ou BVOH), um material que dissolve em água. Depois da impressão, mergulhe a peça em água morna e o suporte some — sem marcas, sem alicate, sem lixa.

**Como configurar:**

1. Carregue PLA no extrusor 1 e PVA no extrusor 2.
2. No Cura, escolha o material do suporte: em Support → Support Extruder, selecione o extrusor 2.
3. Ligue a Prime Tower (seção 6.8) — obrigatória.
4. Imprima. Depois, mergulhe a peça em água morna (40–50 °C) por algumas horas, trocando a água uma ou duas vezes.

**Quando vale a pena:** peças com cavidades internas, encaixes com suporte dentro, miniaturas com detalhes que o suporte normal marcaria. **Quando não vale:** peças simples, onde o suporte normal sai fácil — PVA é caro e lento, e a dissolução leva horas.

> **Atenção:** PVA absorve umidade do ar muito rápido — mais rápido que qualquer outro material. Guarde o rolo de PVA sempre fechado com sílica, e seque antes de usar se ele estiver aberto há mais de um dia. PVA úmido entope o bico e falha no meio da impressão.

## 6.10 Suporte: o checklist antes de ligar

Antes de ligar o suporte, passe por esta lista — na ordem. Cada "sim" economiza suporte:

1. **Dá para girar a peça?** Gire até os balanços ficarem abaixo de 45°. Se sim, não precisa de suporte.
2. **Dá para dividir o modelo?** Duas partes sem suporte, coladas depois, valem mais que uma parte com suporte.
3. **O balanço é curto?** Balanços de 1–2 mm imprimem no ar. Não ligue suporte para eles.
4. **O ângulo está em 45°?** Suba para 50–55° e olhe o Preview — talvez o suporte suma.
5. **Só uma região precisa?** Use paint-on supports só nela, em vez de suporte no modelo inteiro.
6. **O suporte vai marcar uma face importante?** Pinte bloqueio nessa face e deixe o suporte no resto.
7. **É um protótipo?** Use Lightning — rápido e fácil de remover.
8. **É uma miniatura?** Use Tree — poucos pontos de contato, menos marcas.

Se você passou pela lista e ainda precisa de suporte, ligue com confiança: você já eliminou tudo o que dava para eliminar, e o suporte que sobrou é o necessário. Suporte bem justificado é suporte bem usado.

> **Na prática:** anote, para cada peça com suporte, qual foi a decisão (estrutura, ângulo, densidade). Daqui a um mês, quando imprimir uma peça parecida, você não precisa decidir de novo — consulta a anotação e repete o que funcionou.

## 6.11 Removendo o suporte: técnica

Remover suporte é um trabalho manual — e a técnica importa tanto quanto os ajustes. O procedimento:

1. **Deixe a peça esfriar completamente.** Suporte quente é mais flexível e gruda mais; suporte frio quebra limpo. Espere a peça chegar à temperatura ambiente.
2. **Comece pelas bordas.** Puxe o suporte a partir da borda externa, não do meio — a borda solta primeiro e o resto acompanha.
3. **Use alicate de bico fino** para os pontos de contato teimosos. Torça levemente em vez de puxar reto — a torção quebra a interface sem arrancar material da peça.
4. **Lixe os pontos de contato** com lixa fina (220–400) para tirar as marcas. Em PLA, uma lixa úmida dá acabamento melhor que a seca.
5. **Para suporte solúvel (PVA/BVOH):** mergulhe em água morna (40–50 °C), troque a água quando ficar turva, e aguarde — a dissolução leva horas, não minutos. Não force: o suporte que não dissolveu ainda está grudado.

**O que não fazer:** não arranque o suporte com a peça quente (deforma a peça), não use estilete para cortar rente à peça (risca a superfície e corta o dedo), e não lixe com lixa grossa (marca mais do que o suporte marcava).

## 6.12 Suporte e tempo: quanto custa

Suporte não é de graça — e o custo aparece em três lugares: tempo, filamento e acabamento. Para uma peça típica com balanços moderados, o suporte acrescenta:

| Item | Custo típico do suporte |
|---|---|
| Tempo | +20–50% do tempo total |
| Filamento | +10–30% do material total |
| Acabamento | A face suspensa sai áspera e precisa de lixa |
| Risco | Suporte que tomba ou gruda pode estragar a peça |

**Como baratear o suporte sem perder a peça:**

- Suba o ângulo de balanço para 55–60° — menos suporte gerado.
- Use Lightning em protótipos — o suporte mais barato que existe.
- Use Tree em miniaturas — menos material e menos marcas.
- Pinte bloqueio nas faces que não precisam de suporte — suporte só onde precisa.
- Gire a peça — o suporte que não existe é o mais barato de todos.

**A conta do suporte vs. a conta da divisão.** Dividir o modelo em duas partes sem suporte e colar depois custa o tempo de colagem e a resistência da cola — mas economiza todo o tempo e material do suporte. Para peças grandes com balanços grandes, a divisão quase sempre ganha. Para peças pequenas com um balanço só, o suporte ganha.

## 6.13 Suporte em peças com furos e roscas

Furos e roscas são os lugares onde o suporte mais atrapalha — e onde o paint-on supports mais ajuda:

**Furos horizontais.** Um furo horizontal (o eixo paralelo à mesa) tem o teto do furo suspenso — o Cura gera suporte dentro do furo. Suporte dentro de furo pequeno é quase impossível de remover e estraga a rosca ou o encaixe. As soluções, em ordem: pinte bloqueio dentro do furo (paint-on supports) e deixe o teto do furo imprimir no ar — furos de até 5–6 mm de diâmetro imprimem sem suporte, porque o teto é uma ponte curta; imprima o furo na vertical (o eixo perpendicular à mesa) — furos verticais não precisam de suporte; ou imprima o furo maior e use uma broca para acertar depois.

**Roscas impressas.** Roscas impressas em 3D funcionam para roscas grossas (M8 para cima) e falham para roscas finas (M3–M5). A rosca precisa de camada fina (0,1–0,12 mm) e velocidade baixa na parede externa. E nunca deixe suporte dentro de uma rosca — pinte bloqueio na rosca inteira e aceite que o topo da rosca saia um pouco mais áspero.

**Furos para parafusos.** Se o furo é para um parafuso passar, imprima o furo 0,2–0,3 mm maior que o parafuso (a folga do Capítulo 5.6) e sem suporte — um furo vertical não precisa de suporte, e um furo horizontal pequeno imprime como ponte. Se o furo é para uma porca embutida (a porca fica presa dentro da peça), imprima a cavidade sem suporte e coloque a porca com uma pausa no meio da impressão (o script Pause at Height, Capítulo 12.9).

> **Na prática:** a regra dos furos é simples — furo vertical não precisa de suporte; furo horizontal pequeno (até 6 mm) imprime como ponte; furo horizontal grande precisa de suporte ou de uma orientação diferente. Decore esses três casos e você nunca mais vai lutar com suporte dentro de furo.

## 6.14 Quando o suporte é inevitável: peças impossíveis

Algumas peças não têm orientação sem suporte — e está tudo bem. São as peças "impossíveis": esferas ocas, arcos completos, figuras com braços estendidos para todos os lados, peças com cavidades internas fechadas. Para elas, o suporte não é um fracasso — é parte do projeto.

**A estratégia para peças impossíveis:**

1. **Escolha a estrutura certa.** Tree para peças orgânicas (miniaturas, figuras); Normal para peças com superfícies planas suspensas; Lightning se a peça é um protótipo e o acabamento não importa.
2. **Use suporte solúvel se a geometria permitir.** Cavidades internas e encaixes com suporte dentro são os casos em que o PVA paga o preço — o suporte dissolve e a cavidade fica limpa.
3. **Divida quando der.** Uma esfera oca dividida ao meio imprime sem suporte (duas metades, cada uma com a abertura para cima) e cola depois. A divisão é quase sempre melhor que o suporte, quando o modelo permite.
4. **Aceite o acabamento.** A face que encostou no suporte vai precisar de lixa — planeje isso. Se a face é a mais visível da peça, gire a peça para que o suporte fique na face menos visível, mesmo que isso custe mais suporte no total.

**O caso da esfera.** Uma esfera impressa inteira precisa de suporte na metade de baixo — e a metade de baixo sai áspera. A solução clássica é imprimir a esfera em duas metades (cada uma é uma tigela, sem suporte) e colar. O resultado é uma esfera lisa, sem marcas de suporte, com uma linha de cola discreta no equador. É mais trabalho de montagem e menos trabalho de lixamento — e o resultado final é melhor.

> **Dica:** quando um modelo "impossível" aparecer, pergunte primeiro "dá para dividir?" e só depois "qual suporte usar?". A divisão resolve mais casos que qualquer estrutura de suporte — e o suporte é o plano B, não o plano A. Mas quando o suporte é inevitável, use-o sem culpa: ele existe para isso.

[ILUSTRAÇÃO: Uma peça com suporte solúvel em PVA, antes e depois do banho em água]

---

# Capítulo 7 — Adesão à mesa: Skirt, Brim e Raft

## 7.1 O que é adesão à mesa e por que ela decide tudo
![Os ajustes de adesão à mesa: Skirt, Brim e Raft](imagens/cap-07-01.png)


Adesão à mesa é o quanto a primeira camada gruda na mesa. Se a adesão falha, a peça solta no meio da impressão, o bico arrasta o modelo e o trabalho inteiro vira um ninho de filamento. Nenhum outro ajuste compensa uma adesão ruim: temperatura certa, velocidade certa e suporte certo não salvam uma peça que não grudou.

O Cura oferece três estratégias — Skirt, Brim e Raft — controladas pelo parâmetro **Build Plate Adhesion Type**. A padrão na S5 com PLA é **Brim**. Entenda cada uma antes de trocar.

## 7.2 Skirt (saia)

**O que é:** uma ou mais linhas impressas ao redor da peça, sem encostar nela. **Quando mexer:** quando a peça já gruda bem e você só quer preparar o bico. **Valor inicial:** 1 linha, com 3 mm de distância da peça. **Exemplo concreto:** o cubo de 20 mm com skirt: o bico desenha um quadrado ao redor do cubo, purgando o filamento velho e estabilizando o fluxo, e só depois começa a peça.

O skirt não ajuda a peça a grudar — ele ajuda o **bico** a estar pronto. É a escolha para peças com base grande, que já aderem bem sozinhas. Se a sua peça descola com skirt, o problema não é o skirt: é a mesa, a temperatura ou a primeira camada (Capítulo 11.6).

> **Dica:** o skirt é também um teste de nivelamento: se as linhas do skirt saem com espessura irregular (finas num canto, grossas no outro), a mesa está desnivelada. Olhe o skirt antes de olhar a peça.

## 7.3 Brim (aba)

**O que é:** uma aba de material impressa grudada na base da peça, como a aba de um chapéu, aumentando a área de contato com a mesa. **Quando mexer:** é o padrão — use sempre que a peça tiver base pequena ou cantos que levantam. **Valor inicial:** 7,0 mm de largura, sem espaço entre a aba e a peça (brim gap 0). **Exemplo concreto:** uma peça alta e fina, como um suporte de celular em pé: sem brim, a base de 20 × 5 mm não segura e a peça cai; com brim de 7 mm, a base efetiva vira 34 × 19 mm e a peça fica em pé até o fim.

O brim é o melhor custo-benefício da adesão: gasta pouco material, sai fácil depois (é só puxar, como uma folha de papel) e segura muito. Depois de impresso, remova o brim com as mãos ou com um estilete, rente à peça. Se o brim deixar rebarba, um pouco de lixa resolve.

**Quando aumentar o brim:** peças altas, peças com base pequena, ABS e outros materiais que empenam, impressões longas. Suba a largura para 12–15 mm ou o número de linhas para 30. **Quando diminuir:** peças com base grande que já grudam bem — o brim vira só desperdício.

[ILUSTRAÇÃO: Uma peça com brim: a aba de material ao redor da base, aumentando a área de contato]

## 7.4 Raft (jangada)

**O que é:** uma "jangada" de material impressa sob a peça inteira — uma base grossa, com várias camadas, sobre a qual a peça é construída. **Quando mexer:** quando nada mais segura a peça: mesa muito desnivelada, material que empena muito (ABS grande), ou peças com base irregular que não encostam na mesa. **Valor inicial:** o raft usa uma distância de ar (raft airgap) de 0,25 mm no perfil da S5 com PLA e margem de 15 mm ao redor da peça. **Exemplo concreto:** uma peça com a base cheia de relevos, que encosta na mesa só em três pontinhos: o raft cria uma base plana por baixo e a peça imprime sobre ela.

O raft é a solução mais forte e a mais cara: gasta muito material, demora, e a base da peça sai com o acabamento do raft (áspero). Depois da impressão, o raft se separa da peça com um puxão — a distância de ar (airgap) é o que permite separar: 0,25 mm é o suficiente para soltar sem a peça cair durante a impressão.

> **Atenção:** raft não é a primeira opção — é a última. Se você está usando raft em toda impressão, há algo errado na mesa ou no material. Resolva a causa (nivelamento, limpeza, temperatura) e volte para o brim.

## 7.5 Quando usar cada um

| Situação | Use | Por quê |
|---|---|---|
| Peça com base grande, PLA, mesa nivelada | Skirt | Só precisa preparar o bico |
| Peça alta, base pequena, cantos vivos | Brim | Padrão — segura sem custar muito |
| ABS ou material que empena | Brim largo (12–15 mm) | A aba segura os cantos que levantam |
| Base irregular, mesa desnivelada | Raft | Cria uma base plana artificial |
| Peça muito pequena (menos de 10 mm de base) | Brim | Sem brim, a peça solta no primeiro movimento |
| Impressão longa (mais de 8 horas) | Brim | O risco de soltar cresce com o tempo |

## 7.6 Brim no suporte

O brim também pode ser aplicado **só aos suportes**: o parâmetro **Brim on Support** (ou a opção de adesão aplicada ao suporte) coloca uma aba ao redor da base dos suportes, sem colocar brim na peça. É útil quando os suportes são finos e altos — como as árvores do Capítulo 6.3 — e ameaçam tombar no meio da impressão. Um suporte que tomba derruba a parte suspensa junto.

> **Na prática:** se a sua árvore de suporte caiu no meio da impressão, não culpe a árvore — ligue o brim no suporte. E se a peça soltou mas o suporte ficou, o problema é a adesão da peça, não do suporte: aumente o brim da peça.

## 7.7 Mesa limpa, mesa que gruda

Nenhum brim salva uma mesa suja. A adesão começa antes do Cura, na preparação da mesa:

- **Limpe a mesa** com álcool isopropílico antes de cada impressão. Gordura de dedo é o inimigo número um da adesão.
- **Não toque na área de impressão** com os dedos depois de limpa.
- **Cola bastão ou spray de adesão** (para ABS e PETG) é um reforço válido — mas limpe o excesso depois, senão acumula e a mesa fica irregular.
- **Mesa de vidro** (na S5) pode ser lavada com água e detergente neutro quando a sujeira acumula.

## 7.8 Adesão por material

Cada material gruda de um jeito — e a adesão certa muda com o material:

| Material | Adesão recomendada | Temperatura da mesa | Observações |
|---|---|---|---|
| PLA | Brim (padrão) | 60 °C | Gruda bem; brim só para peças altas ou de base pequena |
| PETG | Brim | 55–70 °C | Gruda demais no vidro — passe cola bastão como desmoldante, senão o PETG arranca pedaços do vidro ao soltar |
| ABS | Brim largo (12–15 mm) | 80–100 °C | Empena muito; ambiente fechado obrigatório |
| TPU | Skirt ou brim leve | 40–60 °C | Gruda bem; brim largo é difícil de remover do material flexível |
| Nylon | Brim largo + cola | 60–80 °C | Empena e não gruda fácil — cola bastão ajuda muito |
| PC | Brim largo + cola | 90–110 °C | Como o ABS, mas pior — ambiente fechado e mesa bem quente |
| PVA | Brim | 60 °C | Gruda bem; o problema do PVA é a umidade, não a adesão |

**O caso do PETG no vidro.** PETG gruda tão bem no vidro que, ao esfriar, pode arrancar lascas da mesa de vidro. A solução é contraintuitiva: passe uma camada fina de cola bastão na mesa antes de imprimir PETG. A cola funciona como desmoldante — a peça gruda na cola, não no vidro, e solta sem danificar a mesa. É o único material em que a cola serve para desgrudar, não para grudar.

## 7.9 Quando a peça solta mesmo com brim

Você colocou brim largo, limpou a mesa, subiu a temperatura — e a peça soltou mesmo assim. O problema não é a adesão: é outra coisa se manifestando como adesão.

**As causas que se disfarçam de adesão:**

- **Nivelamento.** Se a mesa está desnivelada, o brim gruda bem num canto e mal no outro — a peça solta no canto onde o bico está longe. O brim não compensa desnível grande. Rode o nivelamento automático da S5 e confira.
- **Mesa empenada.** Mesas de vidro podem empenar com o calor e o tempo. Se o centro da mesa está mais baixo que as bordas (ou o contrário), a primeira camada fica irregular. O sintoma é a peça soltar sempre no mesmo lugar da mesa — troque o lugar da peça na mesa e veja se o problema muda de lugar junto.
- **Filamento úmido.** Filamento úmido faz bolhas na primeira camada — as bolhas estouram e deixam falhas que soltam a peça. Se a primeira camada tem furinhos e estalos, seque o rolo.
- **Corrente de ar.** Uma janela aberta, um ventilador apontado para a impressora ou o ar-condicionado ligado derrubam a temperatura local e encolhem a peça durante a impressão. A S5 tem volume aquecido — feche a porta da impressora e afaste-a de correntes de ar.
- **Mesa gasta.** A superfície da mesa perde aderência com o tempo e com limpezas agressivas. Se a mesa já foi lavada dezenas de vezes e nada gruda mais, é hora de trocar a mesa ou aplicar uma superfície nova.

> **Na prática:** quando a peça solta "sem motivo", mude a peça de lugar na mesa e imprima de novo. Se soltar no mesmo lugar da mesa, o problema é a mesa. Se soltar no mesmo lugar da peça, o problema é a peça (geometria, warping localizado). O teste do lugar separa as duas causas em uma impressão.

## 7.10 Retirando a peça da mesa

A impressão terminou — e agora? A peça grudada na mesa precisa sair sem quebrar e sem danificar a mesa:

1. **Espere a mesa esfriar.** A maioria dos materiais solta sozinha quando a mesa esfria abaixo de 40 °C — o plástico contrai e se desprende. PLA a 60 °C gruda; PLA a 30 °C solta. Espere dez minutos e tente de novo antes de forçar.
2. **Torça levemente, não puxe para cima.** Segure a peça pela base e torça devagar — a torção quebra a adesão sem dobrar a peça. Puxar para cima com força pode quebrar a peça ou arrancar a mesa.
3. **Use uma espátula fina** para peças teimosas: enfie a espátula entre a peça e a mesa, num canto, e levante devagar. Espátula de metal risca a mesa de vidro — use espátula de plástico ou uma lâmina fina com cuidado.
4. **Para PETG no vidro:** se você esqueceu a cola bastão e o PETG grudou no vidro, não force — coloque a mesa no congelador por 15 minutos. O frio contrai o PETG e ele solta. Forçar arranca lascas do vidro.
5. **Limpe a mesa depois de retirar.** Resíduos de material e de cola ficam na mesa e atrapalham a próxima impressão. Limpe com álcool isopropílico antes da próxima.

> **Atenção:** nunca retire a peça com a mesa quente e o bico quente ao lado — o risco de queimadura é real. Espere a impressora esfriar ou use luvas. E nunca use ferramentas pontiagudas para forçar a peça: um arranhão na mesa vira um ponto de falha de adesão para sempre.

## 7.11 Adesão em impressões com duas cores e dois materiais

Na dupla extrusão, a adesão tem uma complicação extra: dois materiais grudando na mesa ao mesmo tempo, com temperaturas diferentes.

**O problema:** o PLA gruda a 60 °C de mesa; o PVA também, mas o PVA úmido não gruda em nada. A torre de purga (Capítulo 6.8) também precisa grudar — uma torre que solta no meio da impressão derruba a troca de material e estraga a peça.

**As soluções:**

- **Brim na peça e na torre.** O brim vale para os dois — a torre com brim não tomba, e a peça com brim não solta. O Cura aplica o brim à torre quando o brim está ligado.
- **Mesa na temperatura do material mais exigente.** Se o PLA pede 60 °C e o outro material pede 70 °C, use 70 °C — a mesa serve aos dois.
- **Primeira camada mais lenta.** Na dupla extrusão, a primeira camada é impressa duas vezes (uma por material) — desça a velocidade da primeira camada para 20 mm/s para as duas grudarem bem.
- **PVA seco, sempre.** O PVA úmido não gruda na mesa, não gruda na peça e entope o bico — é o material que mais sofre com umidade (Capítulo 3.14). Seque o PVA antes de qualquer impressão com suporte solúvel.

> **Na prática:** antes de uma impressão longa com dois materiais, imprima um teste pequeno com os dois — um cubo bicolor de 20 mm, por exemplo. Se o teste sair bom, a impressão longa vai sair boa. Se o teste falhar na adesão, você descobriu em 25 minutos em vez de 8 horas.

[ILUSTRAÇÃO: A base de uma peça impressa sobre raft, com a jangada separada ao lado]

---

# Capítulo 8 — Mover, girar, escalar: dominar a mesa

## 8.1 As ferramentas, com valores numéricos
![A ferramenta Move, com os campos de posição X, Y e Z](imagens/cap-08-01.png)


As quatro ferramentas do Capítulo 2.8 (Move, Rotate, Scale, Mirror) funcionam de dois jeitos: arrastando as alças na mesa ou digitando números no painel. Os números são o caminho preciso; as alças são o caminho rápido.

**Move (Mover, `M`).** O painel mostra a posição X, Y e Z do centro do modelo. Digite os valores e pressione Enter. Os botões "Center" e "Center X/Y" centralizam o modelo na mesa. **Drop Down Model** (ou o botão de seta para baixo) baixa o modelo até a base encostar na mesa — use sempre que o modelo parecer flutuando.

**Rotate (Girar, `R`).** O painel mostra o ângulo em cada eixo. Digite 90 em Z e a peça gira um quarto de volta na mesa. Os botões "Lay Flat" (deitar) e "Select Face to Align" (escolher a face que fica para baixo) são os mais úteis: "Lay Flat" coloca a maior face plana para baixo automaticamente; "Select Face" deixa você clicar na face que deve encostar na mesa.

**Scale (Escalar, `S`).** O painel mostra o tamanho em milímetros e em porcentagem. Digite o tamanho final em milímetros (por exemplo, 40 mm de largura) e o Cura calcula a porcentagem. O cadeado entre os eixos mantém a proporção — destrave para escalar só num eixo (útil para corrigir uma peça que saiu com a medida errada numa direção).

**Mirror (Espelhar, `T`).** Três botões, um por eixo. Clique e a peça vira ao contrário naquele eixo. Não há valor numérico — é um interruptor.

> **Dica:** depois de qualquer transformação, confira a barra de status: ela mostra as dimensões finais do modelo. Se você escalou para 150% sem perceber, a barra de status entrega — antes de gastar filamento.

## 8.2 Posicionar na mesa: centro, cantos e flutuação

**Centro é o padrão.** O Cura coloca os modelos no centro da mesa, e é ali que a impressão é mais precisa — o centro é onde a mesa é mais plana e onde o bico se move com menos vibração. Centralize sempre que não houver motivo para fazer diferente.

**Modelo flutuando.** Se a base do modelo não encosta na mesa (o modelo aparece suspenso, com sombra embaixo), a impressora vai imprimir no ar. O Cura avisa com uma cor diferente, mas não impede. Use "Drop Down Model" para baixar. Modelos importados de alguns programas vêm com a origem fora da base — é a causa mais comum de flutuação.

**Modelo fora da mesa.** Se parte do modelo passa da borda da mesa, o Cura mostra a parte fora em cinza e o botão Slice avisa. Diminua a escala ou gire o modelo para caber.

[ILUSTRAÇÃO: Um modelo flutuando acima da mesa, com o botão de baixar destacado]

## 8.3 Girar para imprimir melhor
![A ferramenta Rotate, com os ângulos de rotação](imagens/cap-08-02.png)


Girar a peça muda três coisas ao mesmo tempo: a resistência (Capítulo 5.4), a necessidade de suporte (Capítulo 6) e o acabamento (a face de cima sai melhor que a de baixo). O procedimento para decidir a orientação:

1. **Identifique a face mais importante** — a que vai ser vista ou a que precisa de acabamento. Ela vai para cima.
2. **Identifique o esforço principal** — a direção em que a peça vai ser forçada. Ela vai para o plano da mesa.
3. **Minimize o suporte** — gire até os balanços ficarem abaixo de 45° ou desaparecerem.
4. **Confira no Preview** — olhe as camadas e os suportes gerados antes de decidir.

> **Na prática:** a orientação ideal raramente é a orientação em que o modelo foi desenhado. Modelos baixados da internet vêm na orientação do autor, não na melhor orientação para imprimir. Gire sem dó — o modelo não se ofende.

## 8.4 Espelhar: pares simétricos

Espelhar cria a versão "ao contrário" de uma peça — o pé esquerdo a partir do pé direito, a tampa espelhada, o suporte do outro lado. É essencial para pares: imprima o original e o espelhado, e você tem o par completo.

**Cuidado:** espelhar também espelha textos e relevos. Se a peça tem um texto gravado ("ESQUERDO", por exemplo), o texto sai ao contrário no espelho. Para peças com texto, modele as duas versões em vez de espelhar.

## 8.5 Organizar na mesa: várias peças de uma vez
![A mesa com os três modelos do projeto de demonstração organizados: cubo, cilindro e vaso](imagens/cap-13-02.png)


Imprimir várias peças na mesma mesa economiza tempo (um único aquecimento, uma única impressão) e é o jeito certo de produzir lotes. As ferramentas:

- **Arrange All Models (`Ctrl + Shift + A`):** espalha todos os modelos sem sobreposição, respeitando a distância mínima entre peças. É o ponto de partida.
- **Multiply Selected Model:** cria N cópias do modelo selecionado e organiza todas.
- **Arraste manual:** posicione as peças à mão quando a organização automática deixar espaço desperdiçado — por exemplo, encaixando uma peça pequena no vão entre duas grandes.

**Distância entre peças.** Deixe pelo menos 2–3 mm entre as peças, para o bico não esbarrar numa peça ao imprimir a vizinha. O Cura respeita essa distância no arranjo automático, mas se você posicionar à mão, confira no Preview se o caminho do bico passa perto demais de uma peça já impressa.

[ILUSTRAÇÃO: Várias cópias do mesmo modelo organizadas na mesa, com espaço entre elas]

## 8.6 One at a Time (impressão sequencial)

Por padrão, o Cura imprime **todas as peças ao mesmo tempo, camada por camada** (All at Once): faz a camada 1 de todas as peças, depois a camada 2 de todas, e assim por diante. O modo **One at a Time** (Print Sequence, em Special Modes) muda isso: imprime a primeira peça inteira, depois a segunda inteira, e assim por diante.

**Vantagens:** se uma peça falhar, as outras já impressas estão prontas; peças altas não sofrem com o bico passando por cima das vizinhas; o acabamento melhora porque o bico não viaja tanto. **Desvantagens:** o cabeçote de impressão precisa de espaço para passar por cima das peças já prontas — o Cura mostra um volume de segurança ao redor de cada peça, e peças altas demais não cabem no modo sequencial (o cabeçote bateria nelas). Na S5, o modo sequencial funciona bem para peças baixas (até a altura do gantry, definida na impressora).

**Quando usar:** lotes de peças baixas e iguais, quando você quer poder retirar as peças prontas sem esperar o lote inteiro, ou quando uma peça do lote costuma falhar e você não quer perder as outras junto.

> **Atenção:** no modo sequencial, a ordem de impressão é a ordem da lista de objetos. Se quiser uma peça primeiro, arraste-a para o topo da lista.

[ILUSTRAÇÃO: O modo de impressão sequencial, com o volume de segurança ao redor de cada peça]

## 8.7 Copiar, duplicar e agrupar

- **Duplicar (`Ctrl + D`):** cria uma cópia idêntica do modelo selecionado, com os mesmos ajustes por modelo. É o caminho para lotes.
- **Agrupar (Group):** junta vários modelos num grupo que se move junto. Útil para conjuntos que formam uma peça só (uma caixa e sua tampa, posicionadas juntas).
- **Desagrupar (Ungroup):** separa o grupo de volta.

> **Dica:** agrupe peças que precisam manter a posição relativa — por exemplo, as partes de um modelo dividido para impressão sem suporte. Se você mover uma parte sem o grupo, o encaixe desencontra.

## 8.8 Medindo antes de imprimir

Antes de mandar o G-code, meça o modelo na tela — não depois, na peça impressa. A ferramenta Scale mostra as dimensões exatas em milímetros, e a barra de status repete as dimensões do modelo selecionado. Confira três medidas:

1. **A maior dimensão:** cabe na mesa? A S5 tem 330 × 240 mm de mesa e 300 mm de altura. Se alguma dimensão passar disso, escale ou divida o modelo.
2. **A menor espessura:** há alguma parede com menos de 0,8 mm? Paredes abaixo de duas linhas (0,8 mm) saem frágeis ou somem — engrosse no modelo ou ligue "Print Thin Walls".
3. **A altura:** quantas camadas vai ter? Altura dividida por 0,15 mm dá o número de camadas — e uma ideia do tempo.

**A régua da mesa.** A grade da mesa tem linhas a cada 10 mm. Use-a para estimar a olho: um modelo que ocupa 10 quadrados tem cerca de 100 mm. Para medidas exatas, use o painel de Scale — a régua é estimativa, o painel é medida.

> **Na prática:** imprima uma vez um cubo de calibração de 20 mm e meça com paquímetro. Se o cubo medir 20,0 mm, a sua impressora está calibrada e as medidas da tela são confiáveis. Se medir 19,6 mm, há encolhimento ou fluxo baixo — e todas as medidas da tela precisam de correção (Capítulo 11.20).

## 8.9 Importando modelos: STL, 3MF e OBJ

O Cura abre vários formatos de modelo — e cada um guarda informações diferentes:

| Formato | O que guarda | Quando usar |
|---|---|---|
| `.stl` | Só a geometria (a malha de triângulos) | O padrão universal — todo repositório oferece STL |
| `.3mf` | Geometria + posição + impressora + material + perfil + ajustes | Projetos do Cura e modelos com informações de impressão |
| `.obj` | Geometria + cores e texturas | Modelos com cor (o Cura ignora a cor no fatiamento) |
| `.x3d`, `.gltf` | Geometria + cena | Raro em impressão 3D — converta para STL |

**STL é o formato de trabalho.** Baixou um modelo? Provavelmente é STL. O STL não guarda unidade de medida — o Cura assume milímetros. Se o modelo vier em polegadas (de um programa americano antigo), ele abre 25,4 vezes maior, e o Cura pergunta se você quer converter — escolha milímetros.

**3MF é o formato de projeto.** Quando você salva o projeto no Cura (File → Save Project), ele salva um `.3mf` com tudo — modelos, posições, ajustes. Quando você abre um `.3mf` baixado da internet, pode vir com ajustes de outra pessoa embutidos: o Cura pergunta se você quer aplicar os ajustes do arquivo ou manter os seus. Leia a pergunta com calma — aplicar os ajustes de outro perfil sem querer é uma forma rápida de imprimir com temperaturas erradas.

**Modelos com erro.** Nem todo STL abre limpo: buracos na malha, faces invertidas, volumes sobrepostos. O Cura tenta corrigir com as Mesh Fixes (Apêndice A.11) e avisa quando não consegue. Se o modelo abrir com partes faltando ou com o Preview cheio de falhas, o modelo precisa de reparo — use um programa de reparo de malha (o Mesh Tools do Marketplace ajuda a diagnosticar) ou baixe outra versão do modelo.

> **Atenção:** o aviso de segurança da 5.14.1 é sobre arquivos `.3mf` de fonte não confiável. STL não tem esse problema — é só geometria. 3MF pode carregar mais informações, e é aí que estava a vulnerabilidade corrigida. Mantenha o Cura atualizado e não abra `.3mf` de fonte desconhecida numa versão antiga.

## 8.10 A mesa cheia: lotes e produção

Imprimir uma peça por vez é o começo. Imprimir lotes — dez, vinte peças na mesma mesa — é a produção. As regras mudam quando a mesa enche:

**Tempo total vs. tempo por peça.** Dez peças impressas juntas levam menos tempo que dez peças impressas separadas — um só aquecimento, uma só primeira camada, viagens compartilhadas. Mas se uma peça falhar no lote, as outras podem falhar junto (o bico arrasta a peça solta e bate nas vizinhas). Para lotes, o modo One at a Time (seção 8.6) isola o risco: cada peça é impressa inteira antes da próxima.

**Organização do lote.** Use Multiply Selected Model para criar as cópias e Arrange All Models para organizar. Deixe 3–5 mm entre as peças — mais que o mínimo de 2 mm, porque num lote o risco de uma peça soltar e atingir a vizinha é maior.

**Filamento do lote.** Some o filamento de todas as peças antes de imprimir — o Preview mostra o total. Um lote que precisa de 150 g não cabe num rolo com 100 g. E lembre-se: se o filamento acabar no meio do lote, você perde o lote inteiro, não uma peça.

**O lote como teste.** Antes de imprimir um lote de vinte peças para um pedido, imprima uma peça só e teste. Se a peça de teste sair boa, imprima o lote. Se sair ruim, você perdeu uma peça — não vinte.

> **Na prática:** o lote ideal para a S5 é de 4 a 8 peças médias, ou 10 a 20 peças pequenas. Acima disso, o risco de uma falha estragar o lote inteiro cresce mais rápido que a economia de tempo. Divida lotes grandes em dois lotes médios — é mais seguro e quase tão rápido.

## 8.11 Escala: quando aumentar e quando diminuir
![A ferramenta Scale, com os fatores de escala](imagens/cap-08-03.png)


Escalar um modelo é fácil — digitar 150% no painel de Scale. Saber quando escalar é o difícil:

**Quando aumentar:** a peça é pequena demais para a função (um gancho que não cabe o dedo, uma caixa que não cabe o objeto), o detalhe é fino demais para o bico (texto ilegível, relevo que some), ou a peça precisa ser mais forte (mais material, mais paredes — escalar aumenta tudo junto).

**Quando diminuir:** a peça não cabe na mesa, o tempo é longo demais para o objetivo (um protótipo em escala reduzida testa a forma em metade do tempo), ou o material é caro e a versão menor basta para o teste.

**O que a escala muda além do tamanho:** tudo escala junto — paredes, furos, folgas, espessuras. Uma peça escalada para 50% tem paredes com metade da espessura: uma parede de 0,8 mm vira 0,4 mm (uma linha só) e a peça fica frágil. Uma peça escalada para 200% tem folgas dobradas: um encaixe com 0,25 mm de folga vira 0,5 mm e fica solto.

**A regra da escala:** escale para testar a forma, não para corrigir a função. Se a peça precisa ser maior para funcionar, modele maior — não escale. Se a peça precisa ser menor para caber, escale — mas confira as paredes e as folgas depois, porque elas mudaram junto.

> **Atenção:** escalar sem o cadeado de proporção destravado escala só num eixo — e distorce o modelo. Um cubo escalado 150% só em X vira um paralelepípedo, não um cubo maior. Use a escala sem trava só quando a distorção for intencional (corrigir uma medida errada numa direção, Capítulo 11.20).

[ILUSTRAÇÃO: Um grupo de modelos selecionados juntos na mesa]

---

# Capítulo 9 — Pré-visualização: ver a impressão antes dela existir

## 9.1 A vista de camadas

Depois de clicar em Slice, o estágio **Preview** mostra a peça como ela vai ser impressa — camada por camada, linha por linha. O controle de camadas fica à direita: um controle deslizante vertical que sobe e desce pelas camadas, e um campo onde você digita o número da camada para ir direto a ela.

**O que olhar, em ordem:**

1. **Camada 1 (a primeira).** Arraste o controle até o fundo. A primeira camada deve estar completa, sem falhas, cobrindo a base do modelo. Se houver buracos aqui, a impressão falha (Capítulo 11.6).
2. **As camadas do meio.** Suba o controle devagar e observe as paredes, o preenchimento e os suportes aparecendo. Procure por ilhas soltas (partes que começam no ar), paredes que somem e preenchimento que não encosta na parede.
3. **A última camada.** O topo deve estar fechado, sem buracos. Se o topo mostra o preenchimento por baixo, volte e suba o número de camadas do topo (Capítulo 4.5).

> **Dica:** passe o Preview inteiro pelo menos uma vez antes de cada impressão importante. Leva dois minutos e pega 90% dos erros de fatiamento — modelo flutuando, suporte faltando, parede sumindo. É o hábito que separa quem imprime bem de quem imprime muito e erra muito.

## 9.2 Esquemas de cor: o que cada cor significa

O Preview colore as linhas por **tipo de linha** (Line Type), e cada cor é um elemento da peça. O esquema padrão:

| Cor | Tipo de linha | O que é |
|---|---|---|
| Vermelho | Parede externa (Outer Wall) | A superfície visível da peça |
| Verde | Parede interna (Inner Wall) | As paredes por dentro da casca |
| Amarelo | Preenchimento (Infill) | O interior da peça |
| Azul claro | Topo/Base (Skin) | As camadas sólidas do topo e da base |
| Azul escuro | Suporte | O material de suporte |
| Ciano | Saia/Aba/Jangada | Skirt, brim ou raft |
| Roxo | Viagem (Travel) | O bico se movendo sem extrudar |
| Laranja | Retração / Prime | O filamento recuando ou voltando |

Outros esquemas de cor (no menu "Color Scheme") mostram outras informações:

- **Speed (Velocidade):** pinta as linhas pela velocidade — azul devagar, vermelho rápido. Mostra onde o Cura desacelera (paredes externas, primeira camada) e onde acelera (preenchimento, viagens).
- **Layer Thickness (Espessura de camada):** pinta pela altura da camada — útil com camadas adaptativas (Capítulo 4.9), para ver onde a camada afinou.
- **Flow (Fluxo):** pinta pela quantidade de material — mostra onde o fluxo aumenta ou diminui.
- **Material:** pinta por extrusor — essencial na dupla extrusão, para ver qual bico imprime cada parte.

> **Na prática:** o esquema de tipo de linha é o que você vai usar sempre. Troque para velocidade quando a peça sair com defeito de velocidade (cantos estourados, curvas ruins) e para material quando imprimir com dois bicos.

[ILUSTRAÇÃO: A pré-visualização colorida por tipo de linha, com paredes, preenchimento e suporte visíveis]

## 9.3 Tempo, filamento e custo

Depois de fatiar, o Cura mostra três números no canto inferior direito (e no Preview):

- **Tempo estimado:** quanto a impressão vai durar. É uma estimativa do fatiador, não uma promessa: a impressora real pode levar 5–15% a mais, por causa de acelerações e aquecimentos que o cálculo simplifica.
- **Filamento:** o peso em gramas e o comprimento em metros. Confira se há filamento suficiente no rolo antes de imprimir — um rolo "quase no fim" que acaba no meio da impressão é uma das falhas mais frustrantes.
- **Custo:** o valor em dinheiro, calculado a partir do preço do rolo cadastrado no material (Capítulo 3.8). Sem preço cadastrado, o custo não aparece.

**Como o tempo se distribui:** numa impressão típica, o preenchimento e as paredes internas levam a maior parte do tempo; as paredes externas são lentas por milímetro, mas são poucas; as viagens (bico se movendo sem imprimir) somam minutos preciosos em peças com muitas ilhas. Se o tempo estimado parece alto demais, o Capítulo 10 mostra onde cortar.

## 9.4 O G-code gerado: o que há dentro

O arquivo `.gcode` é um arquivo de texto com milhares de linhas de comandos. Você não precisa ler G-code para imprimir bem, mas entender a estrutura ajuda a diagnosticar problemas:

- **Cabeçalho:** comentários com o perfil, o material, o tempo estimado e o filamento usado — o Cura escreve um resumo no início do arquivo.
- **Start G-code:** os comandos de preparação (aquecer, limpar o bico, posicionar) definidos na impressora.
- **O corpo:** comandos `G0`/`G1` (movimentos, com ou sem extrusão), `M104`/`M109` (temperatura do bico), `M140`/`M190` (temperatura da mesa), `M106` (ventilador). Cada linha é um movimento ou um ajuste.
- **End G-code:** os comandos de finalização (esfriar, afastar o bico, desligar motores).

**Para inspecionar:** abra o `.gcode` num editor de texto qualquer. O cabeçalho com o resumo é legível; o corpo é uma lista longa de coordenadas. Se a impressora reclamar de um comando, o número da linha no erro aponta para o lugar exato.

> **Dica:** nunca edite o G-code à mão para "corrigir" uma impressão, a não ser que você saiba exatamente o que cada comando faz. O lugar de corrigir é no Cura, nos parâmetros — o G-code é consequência, não causa.

[ILUSTRAÇÃO: O controle de camadas do Preview, na camada do meio de uma peça]

## 9.5 Erros que só o Preview mostra

Alguns problemas são invisíveis na mesa do Prepare e óbvios no Preview:

- **Ilhas no ar:** partes do modelo que começam numa camada sem nada por baixo — aparecem como manchas soltas no Preview. Precisam de suporte ou de uma orientação diferente.
- **Paredes que somem:** uma parede fina demais some em algumas camadas — aparece como falha no Preview. A solução é o ajuste de paredes finas (Apêndice A.11) ou engrossar o modelo.
- **Suporte dentro de furo:** o suporte gerado dentro de um furo pequeno, que será impossível de remover. Aparece em azul escuro dentro do furo — bloqueie com paint-on supports (Capítulo 6.5).
- **Preenchimento que não encosta na parede:** um vão entre o amarelo (preenchimento) e o vermelho (parede) indica sobreposição insuficiente — suba o Infill Overlap (padrão 10%).
- **Primeira camada incompleta:** falhas na camada 1 são visíveis no fundo do controle de camadas — e são o erro mais caro de ignorar.

## 9.6 Estimando o custo de verdade

O custo que o Cura mostra é só o custo do filamento — e o custo real de uma impressão tem mais itens. Para saber quanto uma peça custa de verdade, some:

| Item | Como calcular | Exemplo (cubo 20 mm) |
|---|---|---|
| Filamento | Peso × preço por grama | 8 g × R$ 0,12/g = R$ 0,96 |
| Energia | Potência × tempo × tarifa | 0,15 kW × 0,5 h × R$ 0,80/kWh = R$ 0,06 |
| Desgaste (bico, mesa) | Rateio por hora de impressão | ~R$ 0,10 por hora |
| Falhas e testes | O custo das impressões que deram errado | Varia — anote |
| Seu tempo | O tempo que você gastou preparando | Não entra na conta, mas existe |

**O preço por grama.** Um rolo de PLA de 1 kg por R$ 120 custa R$ 0,12 por grama. Um rolo de 750 g por R$ 150 custa R$ 0,20 por grama — quase o dobro, embora o rolo pareça mais barato. Cadastre o preço e o peso do rolo no material (Capítulo 3.8) e o Cura calcula o custo do filamento sozinho; o resto da tabela é para você somar quando precisar de um custo real — por exemplo, para precificar uma peça que vai vender.

> **Dica:** o custo do filamento é quase sempre o menor item da conta. O que pesa de verdade é o tempo — o seu tempo de preparo e o tempo da impressora ocupada. Uma peça que leva 10 horas custa 10 horas de impressora, mesmo que o filamento custe R$ 5. Leve isso em conta antes de prometer prazos.

## 9.7 Comparando dois fatiamentos

Mudou um parâmetro e quer saber se melhorou ou piorou? O Cura não tem um botão de "comparar", mas o método é simples:

1. **Fatie com os ajustes atuais** e anote tempo, filamento e custo (ou tire uma foto da tela).
2. **Mude um parâmetro só** e fatie de novo. Anote os novos números.
3. **Compare os números e o Preview.** O tempo caiu? O filamento subiu? O Preview mostra alguma diferença nas camadas críticas?
4. **Salve os dois G-codes** com nomes diferentes (`peca-v1.gcode`, `peca-v2.gcode`) se for imprimir os dois para comparar na peça real.

**O que comparar:** tempo (quanto mais rápido, melhor — se a qualidade se mantiver), filamento (quanto menos, melhor — se a resistência se mantiver), e o Preview nas camadas críticas (primeira camada, suportes, topo). Um fatiamento 10% mais rápido que piora o topo não é melhor — é só mais rápido.

> **Na prática:** a comparação mais honesta é imprimir as duas versões e testar. Dois G-codes, duas peças, um teste de resistência ou de encaixe. Números na tela são estimativas; peça na mão é fato.

## 9.8 O Preview como ferramenta de ensino

O Preview não serve só para conferir antes de imprimir — serve para aprender como o Cura pensa. Use-o como ferramenta de estudo:

- **Mude um parâmetro e olhe o Preview.** Suba o preenchimento de 15% para 50% e veja o amarelo ficar mais denso. Mude o padrão de Grid para Gyroid e veja o desenho mudar. Ligue o suporte e veja o azul escuro aparecer. Cada mudança no painel tem um reflexo visual imediato no Preview — e ver é aprender.
- **Siga o caminho do bico.** No Preview, com o esquema de tipo de linha, siga com os olhos o caminho do bico numa camada: parede externa, paredes internas, preenchimento, viagens em roxo. Você vai entender por que a impressão demora — e onde o tempo vai.
- **Mostre para alguém.** O Preview é a melhor forma de explicar impressão 3D para quem nunca viu: "olha, a impressora vai desenhar isto, camada por camada, nesta ordem". Cinco minutos de Preview ensinam mais que meia hora de explicação.

> **Dica:** quando estiver aprendendo um parâmetro novo, fatie o cubo de 20 mm com o parâmetro ligado e desligado e compare os dois Previews lado a lado (fatie, anote, mude, fatie de novo). A diferença visual entre os dois é a definição do parâmetro — melhor que qualquer texto.

## 9.9 Lendo o tempo estimado

O tempo estimado pelo Cura é uma estimativa do fatiador — e entender o que entra na conta ajuda a interpretar o número:

**O que a estimativa inclui:** os movimentos de impressão (com aceleração e jerk), as viagens, as retrações, as trocas de extrusor e a torre de purga. **O que ela não inclui (ou inclui mal):** o aquecimento inicial do bico e da mesa, o tempo de nivelamento, e as pausas. Na prática, a impressão real leva **5–15% a mais** que o estimado — some essa margem quando planejar.

**Por que o tempo estimado muda tanto com um parâmetro só:** porque o tempo é a soma de milhares de movimentos, e um parâmetro como a altura de camada muda o número de movimentos (mais camadas, mais movimentos). Subir a camada de 0,2 para 0,3 mm corta o número de camadas em um terço — e o tempo cai quase na mesma proporção.

**O tempo por camada.** No Preview, dá para estimar o tempo por camada dividindo o tempo total pelo número de camadas. Uma camada típica leva 20–60 segundos; camadas com muito preenchimento levam mais; camadas com pouco material levam menos. Se uma camada específica parecer lenta demais no Preview (muito amarelo, muitas viagens em roxo), é ali que o tempo está indo.

> **Na prática:** nunca prometa um horário de término baseado no tempo estimado — prometa baseado no estimado mais 15%. É melhor entregar 20 minutos antes que 20 minutos depois. E para impressões longas, some também o tempo de aquecimento e nivelamento (5–10 minutos) antes do primeiro milímetro de filamento.

[ILUSTRAÇÃO: Um suporte gerado dentro de um furo, visível no Preview em azul escuro]

---

# Capítulo 10 — Velocidade, viagem e resfriamento

## 10.1 Print Speed (velocidade de impressão)
![Os ajustes de velocidade: impressão a 70 mm/s e viagem a 150 mm/s](imagens/cap-10-01.png)


**O que é:** a velocidade do bico enquanto deposita material. **Quando mexer:** quando a impressão demora demais ou quando a qualidade cai. **Valor inicial:** 70 mm/s na S5 com PLA. **Exemplo concreto:** o cubo de 20 mm a 70 mm/s sai em poucos minutos; a 30 mm/s, leva quase o dobro do tempo, mas as paredes saem mais lisas; a 100 mm/s, leva menos tempo, mas os cantos estouram e as curvas ficam imprecisas.

A velocidade de impressão é um valor de referência: o Cura calcula as velocidades específicas a partir dela. No perfil da S5 com PLA:

| Velocidade | Como é calculada | Valor com Print Speed 70 mm/s |
|---|---|---|
| Print Speed | Valor base | 70 mm/s |
| Wall Speed | 45/70 da velocidade de impressão | 45 mm/s |
| Outer Wall Speed | 35/70 da velocidade de parede | 23 mm/s |
| Top/Bottom Speed | 35/70 da velocidade de impressão | 35 mm/s |
| Infill Speed | Igual à de impressão | 70 mm/s |
| Support Speed | Definida na impressora | 23 mm/s |
| Initial Layer Speed | Definida na impressora | 17,25 mm/s |
| Travel Speed | Definida na impressora | 150 mm/s |

**A regra de ouro da velocidade:** a parede externa é sempre a mais lenta, porque é a que se vê. O preenchimento pode ser rápido, porque ninguém vê. Se você quer ganhar tempo sem perder qualidade, suba a velocidade do preenchimento e das paredes internas, e deixe a parede externa devagar.

> **Atenção:** velocidade alta demais causa vibração (ghosting/ringing — Capítulo 11.14), cantos estourados e subextrusão em curvas. Se a peça piorou quando você subiu a velocidade, o problema não é o material — é a física. Desça 10 mm/s de cada vez até o defeito sumir.

## 10.2 Travel Speed (velocidade de viagem)

**O que é:** a velocidade do bico quando ele se move sem depositar material — de um ponto a outro da peça. **Quando mexer:** quase nunca; viagem rápida economiza tempo, mas viagem rápida demais causa vibração e imprecisão. **Valor inicial:** 150 mm/s na S5. **Exemplo concreto:** numa peça com muitas ilhas (como uma grade), o bico viaja dezenas de vezes por camada — cada viagem a 120 mm/s leva frações de segundo, mas somadas são minutos.

A viagem não deposita material, então ela não afeta a qualidade da superfície — mas afeta o **stringing** (fios): quanto mais tempo o bico passa viajando com filamento quente vazando, mais fios aparecem. Viagem rápida demais, porém, pode fazer o bico bater numa parte já impressa. O padrão de 150 mm/s é um bom equilíbrio.

## 10.3 Retração: distância, velocidade, combing e Z Hop
![Os ajustes de viagem e retração: 6,5 mm a 45 mm/s](imagens/cap-10-02.png)


A retração é o recuo do filamento dentro do bico durante as viagens, para o material não vazar e formar fios (stringing). É o ajuste mais importante do acabamento — e o mais mal compreendido.

**Retraction Distance (distância de retração, padrão 6,5 mm):** quanto o filamento recua. Na S5, que tem extrusão Bowden (o motor empurra o filamento por um tubo de ~60 cm até o bico), a distância é longa: 6,5 mm. Em impressoras de extrusão direta, 0,5–2 mm bastam. **Quando mexer:** se há fios entre as partes (stringing), suba 0,5 mm de cada vez; se há falhas no início das linhas (o filamento demora a voltar), desça 0,5 mm.

**Retraction Speed (velocidade de retração, padrão 45 mm/s):** a velocidade do recuo. Rápida demais, o filamento pode moer no extrusor; devagar demais, o vazamento continua durante o recuo. O padrão de 45 mm/s funciona para PLA; TPU pede retração mais lenta (o material flexível não gosta de recuo brusco).

**Retraction Minimum Travel (viagem mínima para retrair, padrão 1,5 mm):** o Cura só retrai quando a viagem é maior que esse valor. Viagens curtíssimas não precisam de retração — retrair a cada milímetro desgasta o filamento e atrasa a impressão.

**Combing (penteado, padrão All):** em vez de viajar em linha reta por cima da peça impressa (vazando material pelo caminho), o bico viaja **por dentro** da peça já impressa, onde o vazamento não aparece. As opções são Off (desligado — viagem reta), All (sempre por dentro), Within Infill (só dentro do preenchimento) e No Skin (por dentro, exceto no topo e na base). "All" é o padrão e o mais seguro contra fios — ao custo de viagens mais longas.

**Z Hop (elevação Z, desligado por padrão):** o bico sobe 1 mm durante as viagens, para não raspar na peça. **Quando ligar:** quando o bico arrasta na peça e deixa marcas, ou quando há peças altas na mesa no modo sequencial. O preço é o tempo: cada viagem ganha dois movimentos verticais.

> **Na prática:** stringing tem três causas, nesta ordem: temperatura alta demais, retração curta demais, viagem lenta demais. Antes de subir a retração, desça a temperatura 5 °C e veja se os fios somem. Retração longa demais causa outro problema — falhas no início das linhas — então suba devagar, de 0,5 mm em 0,5 mm.

[ILUSTRAÇÃO: O caminho de viagem do bico (em roxo) contornando a peça por dentro, com o combing ligado]

## 10.4 Ventilador e pontes
![Os ajustes de resfriamento: ventilador a 100%](imagens/cap-10-03.png)


O ventilador de resfriamento (part cooling fan) sopra ar sobre o material recém-depositado, endurecendo-o rápido. É essencial para PLA e para pontes e balanços — e prejudicial para ABS.

**Cool Fan Speed (velocidade do ventilador, padrão 100% para PLA):** o ventilador trabalha a 100% depois das primeiras camadas. **Cool Fan Speed Min** (também 100% para PLA) é a velocidade mínima. **Cool Fan Full at Height (altura em que o ventilador chega ao máximo, padrão 0,5 mm):** nas primeiras camadas o ventilador fica desligado ou baixo, para a primeira camada grudar bem; a partir de 0,5 mm de altura, ele vai para o máximo.

**Cool Min Layer Time (tempo mínimo por camada, padrão 5 s, 10 s no material PLA):** se uma camada é tão pequena que imprimiria em menos tempo que o mínimo, o Cura desacelera o bico ou liga o ventilador mais forte — para a camada anterior ter tempo de esfriar antes de receber a próxima. É o que evita que torres finas derretam e tombem.

**Pontes e ventilador:** pontes precisam de ventilação máxima e velocidade baixa. O ajuste **Bridge Fan Speed** (dentro de Bridge Settings) coloca o ventilador em 100% durante as pontes, mesmo que o resto da peça use menos.

> **Atenção:** ventilador em 100% desde a primeira camada é um erro clássico — a primeira camada esfria rápido demais e não gruda. O padrão do Cura (ventilador cheio só a partir de 0,5 mm) existe por um motivo. Se você mudou isso, volte.

## 10.5 Aceleração e Jerk

**Aceleração** é o quão rápido o bico ganha velocidade; **Jerk** é o quão brusca é a mudança de direção. Os dois controlam a suavidade do movimento — e, portanto, a vibração e a qualidade dos cantos.

Na S5 com PLA, os dois vêm **desligados** por padrão (Acceleration Enable e Jerk Enable em False): o Cura deixa a impressora usar os seus próprios limites (a aceleração da máquina é 3000 mm/s², definida na impressora). Ligar o controle no Cura permite limitar a aceleração por tipo de linha — por exemplo, aceleração menor na parede externa (cantos mais precisos) e maior no preenchimento (mais rápido).

**Quando mexer:** quando a peça mostra **ghosting** (ondulações repetidas ao lado de detalhes — Capítulo 11.14) ou quando os cantos estouram. Desça a aceleração da parede externa para 500–1000 mm/s² e veja se as ondulações somem. **Quando não mexer:** se a peça está boa, não toque — aceleração é ajuste fino, e o padrão da impressora já é bom.

[ILUSTRAÇÃO: O esquema de cores por velocidade no Preview: azul devagar, vermelho rápido]

## 10.6 Onde ganhar tempo sem perder qualidade

Se a impressão está lenta demais, corte nesta ordem — do menor impacto na qualidade para o maior:

1. **Suba a velocidade do preenchimento** (Infill Speed) para 70–80 mm/s. Ninguém vê o preenchimento.
2. **Suba a velocidade das paredes internas** (Inner Wall Speed). A parede externa continua devagar.
3. **Desça o preenchimento** de 20% para 15% ou 10%, se a peça permitir.
4. **Suba a altura de camada** de 0,2 mm para 0,28 mm. O acabamento piora, mas o tempo cai quase pela metade.
5. **Desligue o ironing** e reduza o número de paredes, se a peça permitir.

E nunca corte aqui: velocidade da primeira camada (a adesão depende dela), ventilação em pontes, e a parede externa em peças de apresentação.

> **Dica:** o maior ganho de tempo quase nunca está na velocidade — está na altura de camada e no preenchimento. Dobrar a velocidade de 70 para 140 mm/s economiza menos tempo que subir a camada de 0,15 para 0,3 mm, porque a impressora raramente atinge a velocidade máxima em trajetos curtos: ela passa mais tempo acelerando e freando que andando.

## 10.7 Calibração de retração passo a passo

A retração certa é a menor que elimina os fios. Calibre assim, uma vez por material:

1. **Baixe um modelo de teste de retração** — duas torres finas separadas por um vão (o plugin Calibration Shapes gera um, ou busque "retraction test" nos repositórios).
2. **Imprima com os valores padrão** (6,5 mm, 45 mm/s, 200 °C). Olhe os fios entre as torres.
3. **Se houver fios, desça a temperatura 5 °C e imprima de novo.** Repita até 190 °C ou até os fios sumirem. Anote a temperatura em que sumiram.
4. **Se ainda houver fios na melhor temperatura, suba a retração 0,5 mm** e imprima de novo. Repita até os fios sumirem — ou até 8 mm.
5. **Se surgirem falhas no início das linhas, você passou do ponto:** desça 0,5 mm e fique com o valor anterior.
6. **Anote os valores finais** no perfil do material e salve um perfil próprio com o nome do rolo.

O processo leva três ou quatro impressões de teste de dez minutos cada — e resolve o stringing de uma vez, para aquele rolo, naquela impressora. Sem calibração, você vai ajustar a retração no chute a cada impressão.

> **Atenção:** cada rolo é um rolo. Dois PLAs de marcas diferentes, na mesma impressora, podem pedir retrações diferentes. Calibre por rolo — ou pelo menos por marca — e anote na caixa do rolo os valores que funcionaram.

## 10.8 Torre de temperatura: o teste que decide tudo

A torre de temperatura é um modelo que muda a temperatura do bico a cada altura — por exemplo, de 230 °C na base até 190 °C no topo, em degraus de 5 °C. Em uma única impressão, você vê como o material se comporta em cada temperatura: onde há stringing, onde as camadas grudam mal, onde a superfície fica lisa.

**Como usar:**

1. Gere a torre com o plugin Calibration Shapes (Capítulo 12.4) ou baixe um modelo de torre e configure as mudanças de temperatura com o pós-processamento (Extensions → Post-Processing → ChangeAtZ).
2. Imprima a torre com o material novo.
3. Examine a torre: a melhor temperatura é a mais baixa em que as camadas grudam bem e a superfície fica lisa, sem fios. Geralmente é 5–10 °C abaixo da temperatura em que o stringing começa.
4. Anote a temperatura na caixa do rolo e no perfil do material.

**Por que a torre vale mais que a tabela:** a tabela deste guia diz que PLA imprime a 200 °C — mas o seu rolo, na sua impressora, no seu ambiente, pode preferir 195 °C ou 210 °C. A torre mede o seu caso concreto, não a média. Faça uma torre para cada material novo que comprar — é o teste de dez minutos que economiza horas de ajuste.

## 10.9 Aceleração e jerk na prática

Aceleração e jerk são os ajustes menos intuitivos do Cura — e os que mais assustam quem está começando. A ideia central é simples: a impressora não consegue mudar de velocidade instantaneamente. Quando o bico chega num canto e precisa virar 90°, ele precisa frear, virar e acelerar de novo. A aceleração diz o quão rápido ele freia e acelera; o jerk diz o quão brusca pode ser a mudança de direção sem frear.

**O que acontece quando a aceleração é alta demais:** o bico freia e acelera bruscamente, a estrutura vibra, e a vibração desenha ondulações na parede (ghosting, Capítulo 11.13). Os cantos também estouram — o bico chega rápido demais no canto e deposita material demais antes de virar.

**O que acontece quando a aceleração é baixa demais:** a impressão fica lenta — o bico passa mais tempo acelerando e freando que imprimindo. Em peças com muitos cantos e detalhes, a aceleração baixa pode dobrar o tempo.

**Os valores da S5:** a aceleração da máquina é 3000 mm/s² e o jerk é 20 mm/s, definidos na impressora. O Cura deixa esses valores com a impressora por padrão (os controles vêm desligados). Para ajustar no Cura, ligue **Acceleration Enable** e **Jerk Enable** e configure por tipo de linha:

| Tipo de linha | Aceleração sugerida | Jerk sugerido | Por quê |
|---|---|---|---|
| Parede externa | 500–1000 mm/s² | 8–10 mm/s | A superfície visível precisa de calma |
| Parede interna | 1500–2000 mm/s² | 15 mm/s | Precisão moderada, mais velocidade |
| Preenchimento | 3000 mm/s² | 20 mm/s | Ninguém vê — velocidade máxima |
| Topo/base | 1000–1500 mm/s² | 10–15 mm/s | O topo precisa fechar bem |
| Suporte | 3000 mm/s² | 20 mm/s | O suporte não precisa de acabamento |

> **Atenção:** estes são valores de partida, não verdades absolutas. Cada impressora vibra de um jeito — a sua S5 pode aceitar aceleração maior ou pedir menor. O teste é o ghosting: se as ondulações sumirem com aceleração menor na parede externa, você achou o valor certo. Se não sumirem nem com 500 mm/s², o problema é mecânico (correia frouxa, estrutura bamba), não de ajuste.

## 10.10 Velocidade e qualidade: o teste do cubo

A forma mais rápida de encontrar a sua velocidade ideal é o teste do cubo: imprima o cubo de 20 mm em várias velocidades e compare.

1. **Imprima o cubo a 70 mm/s** (o padrão) e guarde como referência.
2. **Imprima o cubo a 80 mm/s** e compare lado a lado com o primeiro: as paredes estão iguais? Os cantos estouraram? Há ghosting?
3. **Imprima o cubo a 40 mm/s** e compare: as paredes ficaram mais lisas? Valeu o tempo extra?
4. **Escolha a velocidade em que a qualidade para de melhorar.** Se o cubo a 40 mm/s está igual ao de 60 mm/s, não há motivo para imprimir a 40 mm/s — você só perde tempo. Se o cubo a 80 mm/s está visivelmente pior, 60 mm/s é o seu teto.

**O resultado típico:** para a maioria das S5 com PLA, 60 mm/s é o equilíbrio — 40 mm/s melhora pouco e custa muito tempo; 80 mm/s piora os cantos e o ghosting aparece. Mas cada máquina é uma máquina: a sua pode aceitar 80 mm/s sem problemas, ou pode pedir 50 mm/s. O teste do cubo mede a sua máquina, não a média.

> **Na prática:** faça o teste do cubo sempre que trocar de bico ou de material. A velocidade ideal muda com o bico (0,25 mm pede mais calma) e com o material (PETG pede mais calma que PLA). Três cubos de 25 minutos cada e você sabe a velocidade certa para meses.

## 10.11 Resfriamento em peças pequenas

Peças pequenas têm um problema que peças grandes não têm: cada camada é tão pequena que imprime em segundos — e a camada anterior ainda está quente e mole quando a próxima chega. O resultado é uma peça que derrete sobre si mesma, com detalhes borrados e torres que tombam.

**O que o Cura faz:** o **tempo mínimo por camada** (Cool Min Layer Time, padrão 5 s, 10 s no material PLA) desacelera o bico quando a camada é pequena demais — o bico anda devagar para dar tempo da camada esfriar. Se nem desacelerando dá tempo, o **Cool Lift Head** afasta o bico e espera.

**O que você pode fazer:**

- **Imprima duas cópias ao mesmo tempo.** Enquanto o bico imprime uma peça, a outra esfria. É o truque mais simples e mais eficaz para peças pequenas — e o motivo pelo qual imprimir duas miniaturas juntas sai melhor que imprimir uma só.
- **Suba o tempo mínimo por camada para 10–15 s** em torres muito finas.
- **Ligue o Cool Lift Head** se as torres continuarem derretendo.
- **Desça a temperatura do bico em 5 °C** — material mais frio endurece mais rápido.
- **Confira o ventilador:** em peças pequenas, o ventilador em 100% desde cedo é essencial — mas não na primeira camada, que precisa grudar.

> **Dica:** se você imprime muitas peças pequenas, faça um "sacrifício" — uma torre fina ao lado da peça, só para o bico ter onde esperar enquanto a peça esfria. A torre não serve para nada, exceto dar tempo. É desperdício de filamento? Um pouco. Mas é mais barato que uma peça derretida.

[ILUSTRAÇÃO: A torre de temperatura: um modelo que muda a temperatura a cada altura]

---

# Capítulo 11 — Solução de problemas: 20 fichas

Cada ficha segue o mesmo formato: **Você vê** (o sintoma), **Causa provável** (o que está acontecendo) e **Faça** (o que ajustar, em ordem). Comece sempre pelo primeiro item da lista de "Faça" — é o mais provável e o mais barato. Só passe para o próximo se o primeiro não resolver.

## 11.1 Stringing (fios finos entre as partes)

**Você vê:** fios finos de plástico ligando partes separadas da peça, como teia de aranha. A peça sai coberta de fiozinhos, principalmente entre torres e detalhes.

**Causa provável:** o filamento vaza do bico durante as viagens. As causas, em ordem: temperatura alta demais (o material fica líquido demais e escorre), retração curta demais (o recuo não puxa o material de volta), viagem lenta demais (o bico passa tempo demais no ar vazando).

**Faça:**
1. Desça a temperatura do bico em 5 °C e imprima de novo. PLA a 200 °C raramente faz fio; a 215 °C, quase sempre faz.
2. Suba a retração em 0,5 mm (de 6,5 mm para 7,0 mm) e teste. Não passe de 8 mm em Bowden sem testar — retração longa demais causa falhas no início das linhas.
3. Confira o combing: deixe em "All" (o padrão), para o bico viajar por dentro da peça.
4. Suba a velocidade de viagem para 150 mm/s — menos tempo no ar, menos vazamento.
5. Se o filamento estala ao imprimir, ele está úmido: seque o rolo antes de culpar os ajustes.

> **Dica:** um isqueiro passado rapidamente sobre a peça remove os fios que sobraram — mas isso é acabamento, não solução. A solução é a temperatura e a retração.

## 11.2 Warping (cantos levantando)

**Você vê:** os cantos da base da peça levantam da mesa durante a impressão, curvando para cima. A peça termina torta, com a base empenada.

**Causa provável:** o material contrai ao esfriar, e os cantos — que esfriam primeiro — puxam para cima. Piora com ABS, com peças grandes e com mesa fria. O ventilador forte nas primeiras camadas também contribui.

**Faça:**
1. Troque o skirt por brim (Capítulo 7.3) — a aba segura os cantos. Para peças grandes, use brim de 12–15 mm.
2. Suba a temperatura da mesa em 5–10 °C (PLA: de 60 °C para 65–70 °C).
3. Desligue o ventilador nas primeiras camadas — o padrão já faz isso (ventilador cheio só a partir de 0,5 mm), mas confira se você não mudou.
4. Se for ABS: imprima com a impressora fechada (a S5 tem volume aquecido — use-o) e sem ventilador. ABS em ambiente aberto empena sempre.
5. Limpe a mesa com álcool isopropílico — gordura de dedo reduz a adesão nos cantos primeiro.

## 11.3 Subextrusão (faltando material)

**Você vê:** linhas finas e falhadas, com buracos entre elas; a peça parece "magra", com paredes que se separam e topo que mostra o preenchimento. Em casos graves, o bico imprime no ar em alguns trechos.

**Causa provável:** menos material sai do bico do que o Cura pede. Causas comuns: bico parcialmente entupido, filamento patinando no extrusor, temperatura baixa demais para a velocidade, diâmetro de filamento errado no material (1,75 mm cadastrado quando o rolo é 2,85 mm), ou fluxo abaixo de 100%.

**Faça:**
1. Confira o diâmetro do filamento no material: Generic PLA na S5 usa 2,85 mm. Se estiver 1,75 mm, o Cura manda menos da metade do material necessário.
2. Suba a temperatura do bico em 5–10 °C — material frio demais não flui.
3. Desça a velocidade de impressão em 10 mm/s — velocidade alta demais para a temperatura pede mais material do que o bico consegue derreter.
4. Limpe o bico: faça um cold pull (puxar o filamento a frio) ou troque o bico se ele estiver gasto.
5. Suba o fluxo (Flow) para 105% e teste. Se 105% resolver, o problema era calibração de fluxo — calibre o fluxo de verdade (Apêndice A.5) em vez de deixar 105% para sempre.

## 11.4 Sobre-extrusão (material demais)

**Você vê:** a peça sai "gorda" — linhas que transbordam umas sobre as outras, cantos com excesso de material, superfície áspera e irregular, detalhes pequenos que somem embaixo de material extra.

**Causa provável:** mais material sai do que o Cura pede. Causas: fluxo acima de 100% sem motivo, temperatura alta demais (o material sai líquido demais e espalha), diâmetro de filamento errado (2,85 mm cadastrado quando o rolo é 1,75 mm — o Cura manda material demais), ou primeira camada com o bico perto demais da mesa.

**Faça:**
1. Confira o diâmetro do filamento no material (2,85 mm para a S5).
2. Volte o fluxo para 100% se você tinha subido.
3. Desça a temperatura do bico em 5 °C.
4. Confira o nivelamento: bico perto demais da mesa esmaga a primeira camada e o excesso aparece nas camadas seguintes.
5. Se o problema é só nos cantos, desça a velocidade da parede externa — cantos estourados são velocidade, não fluxo.

## 11.5 Camadas separando (delaminação)

**Você vê:** a peça separa em camadas — dá para ver as linhas entre as camadas e, ao forçar, a peça abre como um folheado. As camadas não grudaram umas nas outras.

**Causa provável:** as camadas esfriaram demais antes de receber a próxima, ou a temperatura está baixa demais para fundir uma camada na outra. Piora com ventilador forte, temperatura baixa, altura de camada alta e materiais como ABS e PETG.

**Faça:**
1. Suba a temperatura do bico em 10 °C.
2. Desça o ventilador: para PLA, 100% é o padrão, mas em peças com paredes grossas e pouca ventilação necessária, 70–80% gruda melhor.
3. Desça a altura de camada (de 0,2 mm para 0,15 mm) — camadas mais finas grudam melhor entre si.
4. Desça a velocidade de impressão — camadas mais lentas têm mais tempo quente para fundir.
5. Se for ABS: feche a impressora e desligue o ventilador. Delaminação em ABS aberto é esperada, não é defeito de ajuste.

## 11.6 Primeira camada falhando

**Você vê:** a primeira camada não gruda, descola no meio da impressão, sai com falhas entre as linhas, ou o filamento sai enrolado no bico em vez de grudar na mesa.

**Causa provável:** quase sempre nivelamento ou mesa suja — não é parâmetro de fatiamento. As causas, em ordem: mesa desnivelada (bico longe demais num canto), mesa suja (gordura), temperatura da mesa baixa, primeira camada rápida demais, ou filamento úmido.

**Faça:**
1. Limpe a mesa com álcool isopropílico e não toque na área de impressão.
2. Nivele a mesa (a S5 tem nivelamento automático — rode-o) e confira a distância do bico: a primeira camada deve sair levemente "amassada", com as linhas grudadas umas nas outras.
3. Desça a velocidade da primeira camada para 20 mm/s.
4. Suba o fluxo da primeira camada para 105–110%.
5. Suba a temperatura da mesa em 5 °C.
6. Se nada resolver, troque o skirt por brim — e se o brim também não grudar, o problema é a mesa, não o Cura: limpe com água e detergente e seque bem.

> **Na prática:** a primeira camada é o único momento em que você pode salvar a impressão sem perder nada. Fique olhando os primeiros minutos: se a primeira camada sair errada, cancele, ajuste e recomece. Insistir numa primeira camada ruim é jogar filamento fora.

## 11.7 Suporte grudado (não sai)

**Você vê:** o suporte não solta da peça — precisa de alicate, quebra junto com a peça, ou deixa a superfície toda marcada ao sair.

**Causa provável:** o suporte está perto demais da peça (distância Z pequena), a interface está densa demais, ou a temperatura está alta demais (o suporte funde com a peça).

**Faça:**
1. Suba a distância Z do suporte em 0,15 mm (de 0,3 mm para 0,45 mm, com camada de 0,15 mm).
2. Desça a densidade da interface do suporte de 100% para 75%.
3. Troque o padrão do suporte para Zigzag (sai mais fácil que Grid).
4. Desça a temperatura do bico em 5 °C — menos fusão entre suporte e peça.
5. Se o suporte for interno (dentro de um furo), bloqueie com paint-on supports na próxima vez — suporte dentro de furo pequeno quase nunca sai bem.

## 11.8 Costura visível (linha vertical na peça)

**Você vê:** uma linha vertical na lateral da peça, onde cada camada começa e termina. Em peças redondas, a linha é bem visível e regular.

**Causa provável:** a costura está sempre no mesmo lugar — o padrão (Sharpest Corner) não tem canto para esconder numa peça redonda, então a costura forma uma linha.

**Faça:**
1. Mude o alinhamento da costura para Random (aleatório) — a linha some e viram pontinhos espalhados.
2. Se a peça tem cantos, confira se o alinhamento está em Sharpest Corner e se a posição está em Back (atrás) — a costura vai para o canto de trás.
3. Desça a velocidade da parede externa — costura marcada demais às vezes é excesso de material no início da linha, e velocidade menor reduz o excesso.
4. Ajuste a retração: se há uma bolinha no início de cada camada, a retração está curta; se há uma falha, está longa.

[ILUSTRAÇÃO: Uma peça com a costura visível em linha vertical na lateral]

## 11.9 Topo com buracos (pillowing)

**Você vê:** o topo da peça tem buracos, afundamentos ou mostra o padrão do preenchimento por baixo — como um travesseiro furado.

**Causa provável:** poucas camadas sólidas no topo, preenchimento baixo demais para sustentar o topo, ou resfriamento insuficiente (o topo afunda antes de endurecer).

**Faça:**
1. Suba o número de camadas do topo de 8 para 10–12 (ou a espessura de 0,8 mm para 1,2 mm).
2. Suba o preenchimento de 15% para 25% — mais apoio por baixo do topo.
3. Suba o ventilador para 100% no topo, se não estiver.
4. Desça a velocidade do topo/base (Top/Bottom Speed) para 25–30 mm/s — camadas do topo mais lentas fecham melhor.
5. Se o problema persistir, ligue o ironing (Capítulo 4.7) — a passada extra fecha os últimos buracos.

## 11.10 Peça soltando da mesa no meio da impressão

**Você vê:** a peça estava grudada e, horas depois, soltou — o bico empurra a peça solta pela mesa e a impressão vira um emaranhado.

**Causa provável:** adesão insuficiente para a duração da impressão, contração acumulada (warping progressivo) ou uma batida do bico numa parte já impressa (warping localizado que levanta a peça até o bico).

**Faça:**
1. Use brim — sempre, em impressões longas. É o seguro mais barato que existe.
2. Confira se a mesa esfriou no meio da impressão (queda de energia, porta aberta, corrente de ar). A S5 mantém a mesa aquecida, mas uma janela aberta ao lado derruba a temperatura local.
3. Desligue o ventilador nas primeiras camadas e reduza-o nas camadas seguintes, se o material permitir.
4. Se o bico bateu na peça, há warping localizado: suba a temperatura da mesa e use brim maior.
5. Em impressões acima de 8 horas, considere dividir o modelo em partes menores.

## 11.11 Filamento entupindo (clog)

**Você vê:** o bico para de extrudar no meio da impressão, ou extruda falhado; o extrusor faz "tec-tec" (o motor pula passos) e o filamento não avança.

**Causa provável:** bico entupido (resíduo carbonizado, poeira, filamento de outro material com temperatura diferente), temperatura baixa demais, ou filamento úmido que forma bolhas e trava.

**Faça:**
1. Pause a impressão e faça um cold pull: aqueça o bico a 200 °C (PLA), empurre filamento até sair, esfrie até 90 °C e puxe com força — o filamento sai com a sujeira grudada.
2. Se o cold pull não resolver, troque o bico — bicos são consumíveis e baratos.
3. Confira a temperatura: se você trocou de material sem trocar a temperatura (PLA a 180 °C, por exemplo), o material não derrete direito e entope.
4. Seque o filamento úmido antes de imprimir — filamento úmido entope e faz bolhas.
5. Nunca deixe filamento parado no bico quente por horas sem imprimir: o material degrada dentro do bico e vira carvão.

## 11.12 Camadas deslocadas (layer shift)

**Você vê:** a peça sai com um "degrau" no meio — as camadas acima do degrau estão deslocadas para o lado em relação às de baixo, como se a peça tivesse sido empurrada.

**Causa provável:** a impressora perdeu passos — o bico bateu em alguma coisa (uma parte empenada, um suporte solto, um grampo da mesa), a correia está frouxa, ou a velocidade/aceleração está alta demais para a mecânica.

**Faça:**
1. Confira se há algo obstruindo o movimento: grampos da mesa, suporte solto, peça empenada que levanta no caminho do bico.
2. Aperte as correias X e Y — correia frouxa é a causa mecânica mais comum.
3. Desça a velocidade de impressão e a aceleração.
4. Confira se o modelo tem partes que empenam e levantam no caminho do bico — use brim para segurar.
5. Se o deslocamento é sempre na mesma altura, há algo naquela altura: um cabo, um grampo, um defeito no modelo.

## 11.13 Ghosting / ringing (ondulações ao lado de detalhes)

**Você vê:** ondulações repetidas na superfície, sempre ao lado de um detalhe (um furo, um canto, um texto) — como um eco do detalhe na parede.

**Causa provável:** vibração da impressora. O bico muda de direção bruscamente no detalhe e a vibração se propaga pela parede, desenhando ondas.

**Faça:**
1. Desça a velocidade da parede externa para 30–35 mm/s.
2. Ligue o controle de aceleração no Cura e desça a aceleração da parede para 500–1000 mm/s².
3. Confira se a impressora está numa superfície firme e nivelada — mesa bamba amplifica a vibração.
4. Aperte os parafusos da estrutura da impressora, se for o caso.
5. Aceite um pouco de ghosting em peças rápidas: é física, não defeito de ajuste — e some quase todo quando a parede externa fica mais lenta.

## 11.14 Peça frágil (quebra fácil)

**Você vê:** a peça quebra com pouca força, abre entre as camadas ou racha ao apertar um parafuso.

**Causa provável:** poucas paredes, preenchimento baixo, orientação errada (o esforço separa as camadas) ou material inadequado (PLA onde precisava PETG).

**Faça:**
1. Suba as paredes para 4 (1,6 mm) antes de subir o preenchimento.
2. Suba o preenchimento para 30–40%.
3. Reoriente a peça para que o esforço aconteça no plano das camadas (Capítulo 5.4).
4. Suba a temperatura do bico em 5–10 °C — camadas mais quentes fundem melhor.
5. Se ainda quebrar, troque o material: PETG ou nylon no lugar do PLA.

## 11.15 Detalhes pequenos somem ou derretem

**Você vê:** textos, relevos e detalhes finos saem borrados, derretidos ou simplesmente não aparecem.

**Causa provável:** detalhe menor que o bico consegue imprimir (o bico de 0,4 mm não faz detalhe de 0,2 mm), camadas pequenas demais que não esfriam (o calor acumula e derrete o detalhe) ou velocidade alta demais para o detalhe.

**Faça:**
1. Desça a altura de camada para 0,1–0,12 mm — detalhe fino pede camada fina.
2. Confira o tempo mínimo por camada (Cool Min Layer Time): se a camada imprime em menos de 5–10 s, o Cura desacelera — confira se o ajuste está ligado.
3. Imprima duas cópias do modelo ao mesmo tempo: enquanto o bico imprime uma, a outra esfria.
4. Se o detalhe é menor que 0,4 mm, ele não vai sair com bico 0,4 mm — use bico 0,25 mm ou aumente o detalhe no modelo.
5. Desça a temperatura do bico em 5 °C — material mais frio endurece mais rápido.

## 11.16 Bolhas e estalos durante a impressão

**Você vê:** a impressão faz barulhinhos de estalo, o filamento sai com bolhas e a superfície fica cheia de furinhos.

**Causa provável:** filamento úmido. A água dentro do filamento vira vapor no bico quente e explode em microbolhas.

**Faça:**
1. Seque o filamento: 4–6 horas num secador de filamento a 45–50 °C (PLA) ou no forno elétrico com termostato confiável — nunca no forno a gás sem controle de temperatura.
2. Guarde o rolo em saco fechado com sílica depois de seco.
3. Se o rolo está aberto há semanas num lugar úmido, seque antes de culpar qualquer ajuste.
4. PLA úmido também faz stringing pior — se os fios e as bolhas apareceram juntos, é umidade.

## 11.17 Superfície áspera ou com caroços

**Você vê:** a parede externa sai áspera, com caroços e irregularidades, em vez de lisa.

**Causa provável:** sobre-extrusão leve, temperatura alta demais, filamento úmido, ou retração desregulada deixando bolinhas no início de cada linha.

**Faça:**
1. Desça a temperatura do bico em 5 °C.
2. Confira o fluxo — volte para 100% se tinha subido.
3. Seque o filamento (ficha 11.16).
4. Confira a costura: se os caroços formam uma linha, é a costura (ficha 11.8).
5. Ligue o ironing no topo, se o problema for só no topo.

## 11.18 Impressão muito lenta

**Você vê:** o tempo estimado é muito maior que o esperado — uma peça pequena leva horas.

**Causa provável:** altura de camada baixa demais, velocidade baixa, preenchimento alto demais, ou ironing e suportes desnecessários ligados.

**Faça:**
1. Suba a altura de camada de 0,1 mm para 0,2 mm — o tempo cai pela metade.
2. Desça o preenchimento para 15%.
3. Desligue o ironing se não precisar de topo liso.
4. Confira se há suportes ligados sem necessidade — suporte dobra o tempo em peças com muitos balanços.
5. Suba a velocidade do preenchimento e das paredes internas (Capítulo 10.6).

## 11.19 G-code não abre na impressora / impressora não reconhece

**Você vê:** a impressora diz que não reconhece o arquivo, ou o arquivo nem aparece na lista.

**Causa provável:** arquivo errado (`.stl` em vez de `.gcode`), cartão ou pen drive com problema, ou o G-code foi gerado para outra impressora (sabor de G-code errado).

**Faça:**
1. Confira a extensão: tem que ser `.gcode` (ou `.ufp`, o formato da UltiMaker, se a sua impressora usar).
2. Confira se a impressora escolhida no Cura é a certa — G-code da S5 (Griffin) numa impressora Marlin pode não funcionar.
3. Formate o cartão/pen drive em FAT32 e copie o arquivo de novo.
4. Renomeie o arquivo para um nome curto, sem acentos e sem espaços.
5. Se a impressora é de rede, envie pelo Monitor em vez de usar mídia removível.

## 11.20 A peça sai com a medida errada

**Você vê:** a peça impressa mede diferente do modelo — 20 mm no desenho, 19,6 mm ou 20,4 mm na peça.

**Causa provável:** encolhimento do material, fluxo descalibrado, ou escala errada no Cura (o modelo foi importado em polegadas em vez de milímetros, por exemplo).

**Faça:**
1. Meça com paquímetro em três direções e anote o erro — é sistemático (sempre menor) ou aleatório?
2. Se o erro é proporcional (tudo 2% menor), é encolhimento: ajuste a compensação de encolhimento no material ou escale o modelo em 102%.
3. Se o erro é só numa direção, confira a escala naquele eixo (ferramenta Scale) — pode ter escalado sem perceber.
4. Se as paredes estão grossas demais, calibre o fluxo: imprima um cubo de parede única e meça a espessura real da parede.
5. Se o modelo veio em polegadas (25,4× maior), o Cura pergunta na importação — escolha milímetros.

## 11.21 Como diagnosticar qualquer problema em 10 minutos

Quando a peça sai errada e nenhuma ficha parece se aplicar, siga este roteiro — ele resolve a maioria dos casos sem você saber o nome do problema:

1. **Olhe a peça e descreva o defeito numa frase.** "A peça tem fios entre as torres." "Os cantos levantaram." "As camadas separaram." Uma frase clara já elimina metade das hipóteses.
2. **Pergunte quando o defeito aparece.** Na primeira camada? No meio? No topo? Só em peças altas? Só com um material? O momento do defeito aponta a causa: primeira camada é adesão e nivelamento; meio é temperatura e fluxo; topo é resfriamento e camadas sólidas.
3. **Imprima o cubo de 20 mm com o perfil padrão.** Se o cubo sair bom, o problema está no modelo ou nos ajustes que você fez — volte os ajustes para o padrão e reintroduza um por vez. Se o cubo sair ruim, o problema está na impressora ou no material — nivelamento, bico, filamento úmido.
4. **Mude uma coisa só.** Escolha a hipótese mais provável, mude um parâmetro, imprima de novo. Se melhorar, você achou; se piorar, volte e tente a próxima hipótese. Mudar duas coisas ao mesmo tempo é a forma mais rápida de não aprender nada.
5. **Anote o que funcionou.** Um caderno com "problema → causa → solução" vale mais que qualquer guia — é a sua experiência, e ela acumula.

> **Na prática:** 90% dos problemas de impressão 3D têm quatro causas: primeira camada, temperatura, filamento úmido e orientação. Se você verificar essas quatro antes de mexer nos parâmetros avançados, vai resolver a maioria dos casos em minutos — e vai parecer que entende muito mais do que realmente entende. Com o tempo, vai entender de verdade.

## 11.22 Tabela rápida de sintomas

Quando não souber por onde começar, procure o sintoma na tabela e siga a primeira sugestão:

| Sintoma | Verifique primeiro | Depois | Capítulo |
|---|---|---|---|
| Fios entre as partes | Temperatura (−5 °C) | Retração (+0,5 mm) | 11.1 |
| Cantos levantando | Brim | Mesa (+5–10 °C) | 11.2 |
| Linhas finas e falhadas | Diâmetro do filamento | Temperatura (+5–10 °C) | 11.3 |
| Peça "gorda" | Fluxo (volte a 100%) | Temperatura (−5 °C) | 11.4 |
| Camadas separando | Temperatura (+10 °C) | Ventilador (desça) | 11.5 |
| Primeira camada não gruda | Mesa limpa + nivelamento | Velocidade da 1ª camada (20 mm/s) | 11.6 |
| Suporte não sai | Distância Z (+0,1 mm) | Interface (75%) | 11.7 |
| Linha vertical na peça | Costura em Random | Velocidade da parede externa | 11.8 |
| Topo com buracos | Camadas do topo (10–12) | Preenchimento (25%) | 11.9 |
| Peça solta no meio | Brim | Corrente de ar / mesa | 11.10 |
| Bico entupido | Cold pull | Troca de bico | 11.11 |
| Degrau no meio da peça | Obstrução / correia | Velocidade e aceleração | 11.12 |
| Ondulações na parede | Parede externa mais lenta | Aceleração menor | 11.13 |
| Peça quebra fácil | Paredes (4) | Orientação | 11.14 |
| Detalhes somem | Altura de camada (0,1 mm) | Tempo mínimo por camada | 11.15 |
| Bolhas e estalos | Seque o filamento | — | 11.16 |
| Superfície áspera | Temperatura (−5 °C) | Fluxo (100%) | 11.17 |
| Impressão lenta | Altura de camada (0,15 mm) | Preenchimento (20%) | 11.18 |
| Impressora não lê o arquivo | Extensão (.gcode) | Impressora certa no Cura | 11.19 |
| Medida errada | Paquímetro + encolhimento | Fluxo calibrado | 11.20 |

## 11.23 Quando o problema é o modelo, não a impressora

Nem todo defeito é de fatiamento ou de impressora. Alguns modelos têm problemas de origem — e nenhum ajuste do Cura resolve:

- **Paredes mais finas que o bico.** Um modelo com parede de 0,2 mm não imprime com bico de 0,4 mm — a parede some ou sai falhada. A solução é engrossar o modelo no programa de modelagem ou ligar "Print Thin Walls" (Apêndice A.2).
- **Partes flutuando no ar.** Um modelo com partes desconectadas que flutuam acima da mesa imprime no ar — ou cai. A solução é baixar as partes até a mesa ou ligar suporte.
- **Malha com buracos.** Um modelo com a malha aberta (buracos na superfície) fatia com falhas — o Cura não sabe o que é dentro e o que é fora. A solução é reparar a malha (Mesh Fixes, Apêndice A.11) ou baixar outra versão do modelo.
- **Escala errada.** Um modelo desenhado em centímetros e importado como milímetros sai 10 vezes maior; um modelo em polegadas sai 25,4 vezes maior. A solução é escalar no Cura (ferramenta Scale) — e conferir as dimensões antes de fatiar (Capítulo 8.8).
- **Detalhes menores que o bico.** Texto de 2 mm, relevos de 0,1 mm, furos de 0,3 mm — o bico de 0,4 mm não reproduz. A solução é aumentar o detalhe no modelo ou trocar para o bico 0,25 mm.

**Como saber se é o modelo:** imprima o cubo de 20 mm com o perfil padrão. Se o cubo sair bom, a impressora e os ajustes estão bons — o problema é o modelo. Se o cubo sair ruim, o problema é a impressora ou os ajustes — e o modelo é inocente.

> **Na prática:** antes de culpar o Cura por uma peça ruim, abra o modelo no Preview e olhe com calma: as paredes estão lá? O preenchimento encosta nas paredes? Há ilhas no ar? O Preview mostra o modelo como o Cura o entende — e muitas vezes o Cura entende o modelo de um jeito diferente do que você imaginava. Ver o modelo pelos olhos do fatiador é o primeiro passo para consertar o modelo.

## 11.24 Problemas que não são problemas

Algumas coisas parecem defeito e são comportamento normal — conhecer a lista evita horas de ajuste à toa:

- **As linhas de camada são visíveis.** É normal — impressão FDM é feita de camadas, e as linhas aparecem de perto. Só é defeito se as linhas forem irregulares (umas grossas, outras finas). Linhas regulares e uniformes são o acabamento esperado; para escondê-las, use camada fina ou lixe a peça.
- **A costura aparece.** É normal — toda camada começa e termina em algum lugar. Só é defeito se a costura estiver numa face visível quando podia estar escondida (Capítulo 4.6).
- **A base é mais áspera que o topo.** É normal — a base encosta na mesa (ou no brim, ou no raft) e copia a textura dela. O topo é alisado pelo bico; a base não.
- **A peça faz barulho ao esfriar.** É normal — o plástico contrai e estala ao esfriar. Os estalos nos primeiros minutos depois da impressão são a peça se acomodando.
- **O tempo real é maior que o estimado.** É normal — a estimativa não inclui aquecimento e nivelamento, e a impressora real é 5–15% mais lenta que o cálculo (Capítulo 9.9).
- **O filamento faz um pouco de fio.** Um ou dois fios finos numa peça complexa são normais — remova com um isqueiro passado rápido. Só é problema quando os fios são muitos e grossos (Capítulo 11.1).
- **O suporte deixa marcas.** É normal — a face que encosta no suporte sempre sai mais áspera. Só é problema quando as marcas são profundas a ponto de comprometer a peça (Capítulo 6.7).

> **Na prática:** antes de tentar "consertar" alguma coisa, pergunte: "isso é um defeito ou é o processo?" A impressão 3D doméstica tem limites físicos — linhas de camada, costura, marcas de suporte — e aceitar os limites é parte de imprimir bem. O objetivo não é uma peça perfeita; é uma peça que funciona e está bonita o suficiente para o uso dela.

---

# Capítulo 12 — Imprimir de verdade: arquivo, rede, plugins e backup

## 12.1 Salvar em arquivo ou USB

Depois de fatiar, o botão no canto inferior direito oferece o destino conforme o que está disponível:

- **Save to File:** salva o `.gcode` onde você escolher. É o caminho universal — funciona com qualquer impressora, com ou sem rede.
- **Save to Removable Drive:** aparece quando há um cartão SD ou pen drive conectado. Salva direto na mídia, pronto para levar à impressora.
- **Print via Network / Save to... :** aparece quando há uma impressora em rede configurada — envia o trabalho direto, sem mídia.

**Nome do arquivo.** O Cura sugere um nome com o modelo, o perfil e o tempo estimado. Aceite o padrão ou renomeie para algo que você reconheça na impressora — na tela pequena da impressora, "cubo-20mm_PLA_Normal_25min.gcode" é mais útil que "arquivo1.gcode". Evite acentos e espaços no nome: algumas impressoras não lidam bem com eles.

> **Dica:** salve o G-code e o projeto `.3mf` com o mesmo nome base (`cubo-20mm.gcode` e `cubo-20mm.3mf`), na mesma pasta. Daqui a um mês, quando quiser reimprimir, você acha os dois juntos — e o `.3mf` lembra os ajustes que o `.gcode` não lembra.

## 12.2 Monitor e impressão em rede (UltiMaker Connect)

O estágio **Monitor** mostra as impressoras que o Cura encontra na rede local. Para a S5, a conexão usa o **UltiMaker Connect** — o sistema da impressora que recebe trabalhos pela rede, mostra o progresso e permite pausar ou cancelar à distância.

**Como conectar:** a impressora e o computador precisam estar na mesma rede. No Cura, vá em Settings → Printer → Manage Printers, selecione a S5 e clique em "Connect" — ou, no Monitor, clique em "Add Printer" e deixe o Cura procurar. A impressora aparece com nome, endereço e estado (disponível, imprimindo, pausada).

**O que o Monitor mostra:** o progresso em porcentagem, o tempo restante, a temperatura do bico e da mesa em tempo real, a camada atual e a imagem da câmera (se a impressora tiver). **O que o Monitor permite:** pausar a impressão (para trocar o filamento, por exemplo), cancelar, e enviar o próximo trabalho quando a impressora liberar.

> **Atenção:** enviar por rede não dispensa a conferência no Preview. O Monitor mostra a impressão acontecendo; o Preview mostra a impressão antes de acontecer. São momentos diferentes do mesmo cuidado.

[ILUSTRAÇÃO: O estágio Monitor, com a S5 conectada e uma impressão em andamento]

## 12.3 Impressão em duas cores e dois materiais

A S5 tem dois bicos, e o Cura aproveita isso de duas formas:

**Dois materiais (PLA + PVA).** O uso clássico é o suporte solúvel do Capítulo 6.9: a peça num material, o suporte no outro. A configuração é por modelo ou por parte: selecione a parte, escolha o extrusor dela no painel (o seletor de extrusor fica no topo do painel de configurações por modelo), e o Cura fatia cada parte com o seu bico.

**Duas cores (PLA + PLA).** Dois rolos de PLA de cores diferentes, um em cada bico. O modelo precisa ser dividido em duas partes (no programa de modelagem), cada parte associada a um extrusor. O resultado é uma peça bicolor, sem troca de filamento manual. O custo é a torre de purga (Capítulo 6.8) e o tempo de cada troca.

**Modelos com duas partes:** quando você abre um arquivo com dois volumes (um `.3mf` com duas malhas, por exemplo), o Cura mostra os dois na lista de objetos e permite associar cada um a um extrusor. É assim que se imprime um modelo bicolor desenhado para isso.

> **Na prática:** duas cores é um recurso de apresentação — use para peças que precisam de duas cores de verdade (um logo, um texto em relevo, uma peça decorativa). Para o resto, uma cor só é mais rápida, mais barata e menos sujeita a falhas.

## 12.4 Marketplace e plugins

O **Marketplace** (no menu do Cura) é a loja de extensões do programa: plugins gratuitos mantidos pela UltiMaker e pela comunidade. Os mais úteis para quem está começando:

- **Calibration Shapes:** gera modelos de calibração (torre de temperatura, teste de retração, teste de tolerância) direto no Cura, sem baixar arquivo.
- **Tab Anti-Warping:** adiciona abas de adesão nos cantos do modelo — um meio-termo entre brim e nada.
- **Auto-Orientation:** sugere a melhor orientação para o modelo, com base nos balanços.
- **Mesh Tools:** ferramentas de análise e reparo de malha — mostra onde o modelo tem problemas.
- **OctoPrint Connection:** conecta o Cura ao OctoPrint, para quem usa um servidor de impressão.

**Como instalar:** Marketplace → escolha o plugin → Install. O Cura reinicia para ativar. **Como remover:** Marketplace → Installed → Remove. Plugins são opcionais: o Cura funciona completo sem nenhum deles.

> **Atenção:** plugin de terceiro é código de terceiro. Instale só plugins do Marketplace oficial, com boa avaliação e manutenção recente. Um plugin abandonado pode travar o Cura numa versão nova — e o sintoma é o programa não abrir (Capítulo 1.14).

## 12.5 Backup de perfis, materiais e impressoras

Tudo o que você personalizou — impressoras, materiais, perfis — vive na pasta de configuração do Cura. Se o computador formatar ou o programa corromper, você perde tudo, a não ser que tenha backup.

**Onde ficam os arquivos:**

| Sistema | Pasta de configuração |
|---|---|
| Windows | `C:\Users\<usuário>\AppData\Roaming\cura\5.14` |
| macOS | `~/Library/Application Support/cura/5.14` |
| Linux | `~/.local/share/cura/5.14` |

**O que copiar:** as subpastas `definitions` (impressoras personalizadas), `materials` (materiais personalizados), `quality` (perfis de impressão) e `user` (preferências). Copie a pasta `5.14` inteira para um pen drive ou nuvem, uma vez por mês — e sempre antes de atualizar o Cura para uma versão nova.

**Para restaurar:** feche o Cura, copie a pasta de volta para o lugar, abra o Cura. Impressoras, materiais e perfis reaparecem.

> **Dica:** o backup mais importante é o dos perfis que você testou e aprovou. Um perfil que levou três impressões de teste para acertar vale mais que o filamento que você gastou nele — guarde-o como guarda qualquer trabalho.

## 12.6 O Cura no dia a dia

Depois de dominar o básico, o seu uso diário do Cura vai ser curto e repetitivo — e é assim que deve ser:

1. Abra o modelo.
2. Confira os três elementos (impressora, material, perfil).
3. Ajuste só o que o modelo pede — geralmente suporte e adesão.
4. Fatie, olhe o Preview, salve.
5. Imprima.

A maioria das impressões não precisa de ajuste nenhum além do perfil Normal. Os capítulos deste guia existem para os casos em que precisa — e para você saber, quando precisar, exatamente onde mexer e o que esperar.

> **Na prática:** crie uma pasta por projeto, com o modelo original, o `.3mf`, o `.gcode` e uma foto da peça pronta. Daqui a seis meses, quando alguém pedir "aquela peça de novo", você reimprime em cinco minutos — sem lembrar de nada, porque está tudo guardado.

## 12.7 Organizando os seus arquivos

Com o tempo, os arquivos se acumulam — modelos baixados, G-codes gerados, projetos salvos, perfis exportados. Sem organização, você perde mais tempo procurando arquivo que imprimindo. Uma estrutura que funciona:

```
impressao-3d/
├── modelos/              # arquivos .stl e .3mf baixados ou modelados
│   ├── utilidades/
│   ├── decoracao/
│   └── reposicao/
├── projetos/             # arquivos .3mf do Cura, um por peça
│   ├── cubo-20mm.3mf
│   └── suporte-celular.3mf
├── gcode/                # arquivos .gcode prontos para imprimir
│   ├── cubo-20mm.gcode
│   └── suporte-celular.gcode
├── perfis/               # backups de perfis exportados (.curaprofile)
├── materiais/            # materiais exportados (.xml.fdm_material)
└── fotos/                # foto da peça pronta, para referência
```

**Regras da estrutura:** o modelo original fica em `modelos/` e nunca é apagado; o projeto `.3mf` fica em `projetos/` com o mesmo nome do modelo; o G-code fica em `gcode/` com o mesmo nome; a foto da peça pronta fica em `fotos/`. Quando quiser reimprimir, procure pelo nome em `gcode/`; quando quiser ajustar, abra o `.3mf` em `projetos/`; quando quiser o modelo original, está em `modelos/`.

**Backup da pasta inteira.** Copie a pasta `impressao-3d/` para um pen drive ou nuvem uma vez por mês, junto com o backup da configuração do Cura (seção 12.5). O backup do Cura guarda os perfis; o backup da pasta guarda o trabalho. Perder um é ruim; perder os dois é começar do zero.

## 12.8 Imprimindo sem o computador por perto

Você não precisa deixar o computador ligado durante a impressão. O fluxo completo é: fatiar no computador, salvar o G-code numa mídia removível (cartão SD ou pen drive) ou enviar pela rede, e imprimir a partir da impressora — o computador pode ser desligado depois que o trabalho foi enviado.

**Por mídia removível:** salve o G-code no cartão, leve até a impressora, selecione o arquivo na tela da impressora e imprima. É o método mais simples e o mais confiável — não depende de rede, de computador ligado ou de nada além da impressora.

**Por rede (UltiMaker Connect):** envie pelo Monitor (seção 12.2) e acompanhe pelo computador ou pelo celular. A impressora guarda o trabalho internamente — se o computador desligar, a impressão continua.

**O que não fazer:** não imprima por USB direto do computador com o Cura aberto esperando — se o computador suspender, travar ou perder a conexão USB, a impressão para no meio. A impressão por USB direto é a forma mais frágil de imprimir; use-a só para testes rápidos.

> **Dica:** se a impressão é longa (mais de 8 horas), prefira a mídia removível ou a rede — e confira o filamento antes de sair de casa. Uma impressão longa que acaba o filamento no meio é uma impressão perdida, e o filamento que "dá para terminar" quase nunca dá.

## 12.9 Pós-processamento: scripts que mudam o G-code

O menu Extensions → Post-Processing guarda scripts que modificam o G-code depois do fatiamento — sem você precisar editar o arquivo à mão. Os mais úteis:

- **ChangeAtZ (Mudar em Z):** muda um ajuste numa altura específica da impressão. É assim que se faz a torre de temperatura (Capítulo 10.8): a cada altura, uma temperatura diferente. Também serve para pausar a impressão numa camada e trocar o filamento — é assim que se imprime uma peça com duas cores num só bico, trocando o rolo no meio.
- **Pause at Height (Pausar na altura):** pausa a impressão numa camada escolhida. Use para embutir algo na peça — um ímã, uma porca, um objeto — no meio da impressão: pause, coloque o objeto, retome, e a peça fecha por cima dele.
- **Filament Change (Troca de filamento):** o mesmo que pausar, mas com o comando de troca — a impressora retrai o filamento, espera você carregar o novo e retoma. É o caminho para peças com faixas de cor sem dupla extrusão.
- **Display Filename and Layer (Mostrar nome e camada):** mostra o nome do arquivo e a camada atual na tela da impressora — útil para acompanhar impressões longas.

**Como usar:** Extensions → Post-Processing → Modify G-Code → Add a Script → escolha o script e configure. O script aparece na lista e é aplicado a cada fatiamento até você removê-lo. Os scripts ficam guardados no projeto `.3mf` — se você abrir o projeto em outro computador, os scripts vão junto.

> **Atenção:** pós-processamento modifica o G-code gerado — e o Preview não mostra o efeito de todos os scripts (a pausa, por exemplo, não aparece no Preview). Confira o G-code gerado antes de imprimir quando usar um script novo, e teste com uma peça pequena antes de aplicar numa impressão longa.

## 12.10 O dia da primeira impressão longa

Uma impressão de mais de 8 horas é um compromisso — com a impressora, com o filamento e com a sua paciência. O checklist da primeira impressão longa:

- [ ] **Filamento suficiente:** o Preview mostra o consumo. Tenha pelo menos 20% a mais do que o necessário — rolos "quase no fim" acabam no meio.
- [ ] **Filamento seco:** um rolo úmido falha no meio de uma impressão longa, quando você não está olhando. Seque o rolo antes.
- [ ] **Mesa limpa e brim ligado:** impressões longas são as que mais soltam. Brim largo, mesa limpa, sem corrente de ar.
- [ ] **Primeira camada conferida:** fique olhando os primeiros 30 minutos. Se a primeira camada sair boa, a impressão provavelmente vai até o fim. Se sair ruim, cancele agora — não daqui a 6 horas.
- [ ] **Impressora fechada:** feche a porta da S5 e afaste-a de janelas e ventiladores. Corrente de ar numa impressão longa é warping garantido.
- [ ] **Energia estável:** se a sua região tem quedas de energia, uma impressão longa é um risco. A S5 retoma algumas impressões após queda de energia — mas não conte com isso.
- [ ] **Plano B:** se a impressão falhar no meio, o que você faz? Reimprime tudo ou divide o modelo? Decida antes, não durante.

> **Na prática:** a primeira impressão longa deve ser uma peça que você quer muito — não um teste. A motivação de ver a peça pronta sustenta a espera. E quando terminar, fotografe: a primeira impressão longa é um marco, e a foto é a prova de que você chegou lá.

## 12.11 O Cura em impressoras compartilhadas

Se mais de uma pessoa usa a mesma impressora — em casa, num makerspace, numa escola — o Cura precisa de algumas regras para não virar bagunça:

**Perfis por pessoa.** Cada pessoa cria os seus perfis com o seu nome no título ("PLA — Maria — funcional 0,2 mm"). Perfis sem dono são alterados por todo mundo e ninguém sabe o que mudou. O backup mensal (seção 12.5) vale em dobro aqui — se alguém apagar um perfil, o backup restaura.

**A fila de impressão.** Quem fatia primeiro, imprime primeiro — e quem está imprimindo não é interrompido. O Monitor mostra quem está imprimindo e quanto falta; respeite a fila. Se precisar da impressora com urgência, combine antes — não cancele a impressão dos outros.

**Filamento compartilhado.** Anote no rolo quem usou quanto — ou, mais simples, cada pessoa tem os seus rolos. Rolo compartilhado sem controle acaba no meio da impressão de alguém, e ninguém sabe de quem era a vez de comprar outro.

**Configuração compartilhada.** As Preferências do Cura são por computador, não por pessoa — se duas pessoas usam o mesmo computador, combinem o idioma, o tema e a pasta de salvamento. E nunca apague a impressora ou o material do outro "para organizar" — organize criando, não apagando.

> **Na prática:** a regra de ouro da impressora compartilhada é a mesma da cozinha compartilhada — deixe como encontrou, ou melhor. Mesa limpa, filamento guardado, perfis com nome, fila respeitada. A impressora compartilhada que funciona é a que tem regras claras e todo mundo cumpre.

## 12.12 Impressão noturna: deixar imprimindo sozinho

A maioria das impressões longas acontece à noite, com a impressora sozinha. É seguro — desde que com alguns cuidados:

- **Impressora em local adequado.** Sobre uma superfície firme e nivelada, longe de cortinas, papéis e materiais inflamáveis. A S5 é uma impressora fechada, o que reduz o risco — mas o local continua importando.
- **Primeira camada conferida.** Nunca deixe uma impressão longa sozinha sem conferir a primeira camada. Fique os primeiros 30 minutos — se a primeira camada estiver boa, a impressão provavelmente vai até o fim sozinha.
- **Câmera e monitoramento.** Se a impressora tem câmera (ou se você instalar uma), acompanhe pelo celular. O Monitor do Cura mostra o progresso; a câmera mostra a peça. Ver a peça de longe é melhor que não ver.
- **Detector de fumaça no ambiente.** Uma medida barata e sensata para qualquer impressora 3D — como para qualquer eletrodoméstico que fica ligado à noite.
- **Filamento e energia.** Confira o filamento (seção 12.10) e evite imprimir à noite durante tempestades com quedas de energia frequentes.

> **Atenção:** nunca deixe a impressora imprimindo sozinha num ambiente sem ninguém por perto por mais de 12 horas sem nenhuma forma de monitoramento — nem câmera, nem sensor. Impressão 3D é um processo térmico com partes móveis; o risco é baixo, mas não é zero. Uma câmera barata e um detector de fumaça são o seguro mais barato que existe.

[ILUSTRAÇÃO: A janela do Marketplace, com os plugins instalados listados]

---

# Capítulo 13 — Projetos: 11 peças para imprimir e aprender

Cada projeto traz o objetivo, os ajustes principais e o que observar. Imprima na ordem — cada projeto usa um recurso novo e reutiliza os anteriores. Todos usam a S5, bico 0,4 mm, Generic PLA e perfil Normal (0,15 mm), salvo indicação contrária.

## 13.1 Organizador de mesa

**O que é:** uma caixinha com divisórias para guardar parafusos, clipes e peças pequenas. **O que aprende:** paredes, preenchimento e topo — a base de tudo.

**Ajustes:** paredes 3 (1,2 mm), preenchimento 15%, sem suporte (as divisórias são verticais). **Como imprimir:** com a abertura para cima. As divisórias internas são paredes verticais — imprimem sem suporte e sem dificuldade.

**O que observar:** as divisórias devem sair retas e com espessura uniforme. Se alguma divisória sair falhada, a parede está fina demais para o modelo — suba para 4 paredes. Se o fundo da caixa mostrar o preenchimento, suba o número de camadas da base.

> **Na prática:** faça primeiro a versão pequena (uma caixa de 60 × 40 mm com duas divisórias) e só depois a versão grande. O organizador é um projeto que cresce com o uso — imprima mais módulos iguais e empilhe.

## 13.2 Suporte de celular

**O que é:** um suporte inclinado que segura o celular em pé na mesa. **O que aprende:** orientação e balanço — o suporte tem uma parte inclinada que testa o limite do ângulo sem suporte.

**Ajustes:** paredes 4 (1,6 mm — vai segurar peso), preenchimento 25%, brim ligado. **Como imprimir:** deitado, com a base maior na mesa. A inclinação de 60° da parte que segura o celular imprime sem suporte se o ângulo de balanço estiver em 50° e o resfriamento em 100% — o balanço é curto.

**O que observar:** se a parte inclinada sair caída, ligue o suporte (Tree) só naquela região com paint-on supports. Se o suporte tombar durante a impressão, o problema é a base — aumente o brim.

## 13.3 Vaso em modo espiral

**O que é:** um vaso impresso em **modo espiral** (Spiralize Outer Contour) — uma única parede contínua subindo em espiral, sem camadas, sem preenchimento e sem topo. **O que aprende:** o modo especial mais bonito do Cura.

**Ajustes:** ligue **Spiralize Outer Contour** (em Special Modes), paredes 1, preenchimento 0%, camadas do topo 0, altura de camada 0,2 mm. **Como imprimir:** o modelo `vaso.stl` de demonstração foi desenhado para isso — uma forma simples, sem detalhes que exijam suporte.

**O que observar:** o vaso sai com uma superfície lisa e contínua, sem costura — porque não há início e fim de camada. Se aparecerem falhas na parede, suba o fluxo para 105% ou desça a velocidade. Se a base ficar fraca, suba as camadas da base para 5.

> **Dica:** o modo espiral só funciona com modelos de parede única e sem topo — o Cura ignora o interior do modelo e imprime só a casca. Não use modo espiral em modelos com detalhes internos: eles somem.

[ILUSTRAÇÃO: O vaso impresso em modo espiral, com a parede única e contínua]

## 13.4 Caixa com tampa

**O que é:** uma caixa e sua tampa, impressas separadamente, que encaixam. **O que aprende:** tolerância e encaixe — o projeto mais útil para quem quer imprimir peças que funcionam juntas.

**Ajustes:** paredes 3, preenchimento 20%, sem suporte. **A folga:** desenhe a tampa com 0,25 mm de folga em cada lado em relação à caixa (Capítulo 5.6). Se você baixou o modelo pronto, a folga já vem no desenho — imprima como está.

**Como imprimir:** a caixa com a abertura para cima; a tampa deitada, com a face externa para cima. Imprima as duas na mesma mesa, com as configurações por modelo se quiser ajustes diferentes.

**O que observar:** a tampa deve entrar com uma leve pressão e sair com um puxão — nem solta, nem presa. Se não entrar, lixe levemente a borda da tampa ou aumente a folga no próximo desenho. Se entrar solta, a folga está grande demais — imprima a tampa com 101% de escala.

## 13.5 Gancho de parede

**O que é:** um gancho para pendurar chaves, fones ou ferramentas. **O que aprende:** resistência e orientação — o gancho é o teste clássico de "a peça aguenta?".

**Ajustes:** paredes 4, preenchimento 30%, brim ligado. **Como imprimir:** deitado, com a curva no plano da mesa — o esforço de puxar acontece ao longo das camadas (Capítulo 5.4). Imprimir em pé é o erro clássico: o gancho quebra na linha entre duas camadas no primeiro uso.

**O que observar:** pendure peso progressivamente — primeiro as chaves, depois algo mais pesado. Se quebrar, suba as paredes para 5 e o preenchimento para 40%. Se quebrar de novo, troque o material para PETG.

## 13.6 Brinquedo articulado

**O que é:** um brinquedo com partes móveis impressas juntas — por exemplo, um peixe com as escamas articuladas ou um boneco com braços que mexem. **O que aprende:** folga para articulação e impressão de partes móveis sem montagem.

**Ajustes:** paredes 3, preenchimento 15%, sem suporte (as articulações são desenhadas para imprimir sem suporte). **A folga:** as juntas precisam de 0,3–0,5 mm de folga para mover depois de impressas (Capítulo 5.6).

**Como imprimir:** deitado, na orientação do modelo. Não use brim nas articulações — o brim gruda as partes móveis.

**O que observar:** depois de imprimir, mova as articulações com cuidado — a primeira movimentação "quebra" as microadesões entre as partes. Se uma junta não mover, não force: passe um estilete na junta para separar. Se mover solta demais, a folga estava grande.

## 13.7 Luminária (difusor)

**O que é:** um difusor de luminária — uma cúpula que espalha a luz. **O que aprende:** paredes finas, translucidez e modo espiral em peças maiores.

**Ajustes:** paredes 2, preenchimento 0%, altura de camada 0,15 mm para a superfície ficar mais lisa. Use PLA branco ou translúcido — a luz passa pelo material e o efeito é o da luminária.

**Como imprimir:** com a abertura para baixo. A cúpula é uma casca — sem preenchimento, sem topo.

**O que observar:** a espessura da parede decide quanta luz passa: 2 paredes deixam passar mais luz; 3 paredes deixam menos e a luminária fica mais resistente. Teste com uma lâmpada de LED fria — nunca com lâmpada incandescente, que esquenta e deforma o PLA.

## 13.8 Peça de reposição

**O que é:** a reposição de uma peça quebrada — um botão, um suporte, uma engrenagem de um eletrodoméstico. **O que aprende:** medir, modelar (ou adaptar) e imprimir uma peça que precisa funcionar.

**Ajustes:** paredes 4, preenchimento 40%, material conforme o uso (PETG se a peça esquenta ou sofre esforço). **Como medir:** paquímetro em todas as dimensões da peça original — e confira o Capítulo 5.6 para as folgas.

**Como imprimir:** na orientação que deixa o esforço no plano das camadas. Se a peça original quebrou num lugar, oriente a impressão para que a linha de quebra não coincida com uma linha entre camadas.

**O que observar:** compare a peça impressa com a original lado a lado antes de instalar. Se a medida estiver errada, o Capítulo 11.20 ensina a diagnosticar. Uma peça de reposição que "quase" encaixa não serve — meça de novo e ajuste.

## 13.9 Engrenagem

**O que é:** uma engrenagem funcional — para um projeto, um brinquedo ou uma reposição. **O que aprende:** precisão dimensional e dentes que precisam encaixar.

**Ajustes:** paredes 4, preenchimento 50%, altura de camada 0,15 mm (os dentes saem mais precisos), material PETG ou nylon se a engrenagem vai trabalhar de verdade.

**Como imprimir:** deitada, com os dentes no plano da mesa. A precisão dos dentes depende da calibração de fluxo — calibre antes (Apêndice A.5).

**O que observar:** gire a engrenagem com a sua par e sinta: deve girar suave, sem travar e sem folga excessiva. Se travar, os dentes estão grossos demais — desça o fluxo em 2% ou aumente a folga no modelo. Se girar solta, o inverso.

## 13.10 Porta-copos

**O que é:** um porta-copos com relevo — o projeto mais rápido do guia, ideal para testar um material novo. **O que aprende:** topo sólido e relevo — o desenho do topo aparece no acabamento.

**Ajustes:** paredes 3, preenchimento 20%, camadas do topo 10 (o topo é a face que se vê — precisa fechar bem). **Como imprimir:** com o relevo para cima, para o desenho ficar na face visível.

**O que observar:** o topo deve sair liso e sem buracos (Capítulo 11.9). Se o relevo sair borrado, desça a altura de camada para 0,12 mm. É um ótimo modelo para testar um rolo novo: se o porta-copos sair bom, o rolo está bom.

## 13.11 Luminária em espiral

**O que é:** uma luminária impressa em modo espiral, com parede única e forma orgânica — a combinação dos projetos 13.3 e 13.7. **O que aprende:** o modo espiral em escala maior, com atenção ao resfriamento.

**Ajustes:** modo espiral ligado, paredes 1, preenchimento 0%, altura de camada 0,2 mm, ventilador em 100%. **Como imprimir:** com a abertura para baixo, em PLA translúcido ou branco.

**O que observar:** numa peça alta em modo espiral, o resfriamento é crítico — cada camada precisa esfriar antes da próxima subir. Se a parede ondular, desça a velocidade para 30 mm/s. O resultado é uma luminária leve, translúcida e sem nenhuma costura.

[ILUSTRAÇÃO: A luminária em espiral com a luz acesa, mostrando a parede translúcida]

## 13.12 Roteiro de 7 dias

Um plano para fazer os 11 projetos em uma semana, sem pressa e sem desperdício:

| Dia | Projeto | Recurso novo |
|---|---|---|
| 1 | Porta-copos (13.10) + cubo de calibração | Topo sólido, teste de material |
| 2 | Organizador de mesa (13.1) | Paredes e divisórias |
| 3 | Gancho de parede (13.5) | Orientação e resistência |
| 4 | Vaso em modo espiral (13.3) | Modo espiral |
| 5 | Caixa com tampa (13.4) | Tolerância e encaixe |
| 6 | Suporte de celular (13.2) + brinquedo articulado (13.6) | Balanço e folga de articulação |
| 7 | Luminária (13.7) ou luminária em espiral (13.11) + peça de reposição (13.8) ou engrenagem (13.9) | Escolha o projeto do seu interesse |

## 13.13 Como continuar aprendendo

- **Imprima os modelos de calibração** do plugin Calibration Shapes (Capítulo 12.4) sempre que trocar de material ou de bico.
- **Leia o Apêndice A** como referência — não de uma vez, mas quando precisar de um parâmetro específico.
- **Participe de uma comunidade** de impressão 3D — fóruns e grupos onde as pessoas mostram peças e problemas. Ver o problema dos outros é a forma mais rápida de aprender sem gastar filamento.
- **Modele a sua primeira peça.** O Cura fatia; modelar é o próximo passo. Comece com um programa simples (Tinkercad, para peças básicas) e avance para um CAD (FreeCAD, Fusion 360) quando precisar de precisão.
- **Guarde um caderno de impressão:** para cada peça importante, anote material, perfil, ajustes e o resultado. Daqui a um ano, esse caderno vale mais que qualquer guia — é a sua experiência, registrada.

## 13.14 Variações dos projetos

Cada projeto deste capítulo é um ponto de partida, não um destino. Variações para continuar praticando depois de imprimir os 11:

- **Organizador (13.1):** faça módulos empilháveis — caixas que encaixam umas nas outras, com divisórias móveis. O desafio é a tolerância: os módulos precisam encaixar sem folga e sem prender.
- **Suporte de celular (13.2):** faça uma versão com ângulo ajustável — duas partes articuladas com um parafuso impresso. O desafio é a folga da articulação (Capítulo 5.6).
- **Vaso (13.3):** faça um vaso com textura — use o Fuzzy Skin (Apêndice A.13) na parede externa e compare com o vaso liso. O desafio é o acabamento: a textura esconde as linhas de camada.
- **Caixa com tampa (13.4):** faça uma caixa com trava — uma lingueta que prende a tampa. O desafio é a flexibilidade: a trava precisa dobrar sem quebrar, o que pede PETG ou TPU.
- **Gancho (13.5):** faça um gancho duplo ou um suporte para fones de ouvido — o mesmo princípio, mais carga. O desafio é a resistência: suba as paredes e o preenchimento até aguentar.
- **Brinquedo articulado (13.6):** faça um brinquedo com mais articulações — um dinossauro, um robô. O desafio é imprimir muitas partes móveis juntas sem que grudem.
- **Luminária (13.7):** faça uma luminária com duas cores — a base numa cor, o difusor em outra, usando os dois bicos da S5. O desafio é a dupla extrusão (Capítulo 12.3).
- **Peça de reposição (13.8):** meça uma peça quebrada da sua casa e modele a reposição. O desafio é a medição — e é o projeto mais útil de todos.
- **Engrenagem (13.9):** faça um par de engrenagens que trabalham juntas e uma caixa de redução simples. O desafio é a precisão dos dentes e a folga entre elas.
- **Porta-copos (13.10):** faça um jogo de seis porta-copos com desenhos diferentes no topo — use o ironing para o acabamento e compare os desenhos. O desafio é a repetição: seis peças iguais, com o mesmo acabamento.
- **Luminária em espiral (13.11):** faça uma luminária maior, com 200 mm de altura, em modo espiral. O desafio é o resfriamento em peças altas — desça a velocidade e observe a parede.

> **Na prática:** o melhor projeto depois deste guia é o que resolve um problema seu — um suporte que falta, uma peça que quebrou, um organizador que não existe do tamanho que você precisa. Impressão 3D é uma ferramenta; o guia ensina a ferramenta, mas o uso é seu.

## 13.15 Do projeto ao presente: imprimindo para outros

Imprimir para outra pessoa é diferente de imprimir para você: a peça precisa sair certa na primeira vez, porque não há uma segunda chance fácil — e porque a outra pessoa não sabe o que é "primeira camada" ou "stringing", ela só sabe se a peça funciona e se está bonita.

**O checklist de uma peça para presente ou para um pedido:**

1. **Imprima um teste para você primeiro.** Nunca entregue a primeira impressão de um modelo novo — imprima uma para você, avalie, ajuste, e só então imprima a definitiva.
2. **Escolha o material pela pessoa, não pela peça.** Uma peça para uma criança pede PLA (seguro, sem cheiro); uma peça para o carro pede PETG ou ABS (resiste ao calor); uma peça para a cozinha pede PETG (o PLA amolece com água quente).
3. **Acabamento conta.** Lixe as marcas de suporte, tire os fios com um isqueiro passado rápido, e confira a peça sob luz forte antes de entregar. O que você não vê na sua bancada, a outra pessoa vê na mão dela.
4. **Diga o que a peça aguenta.** "Não deixe no sol", "não lave com água quente", "não pendure mais que 2 kg" — uma frase evita uma peça quebrada e uma decepção.
5. **Guarde o projeto.** A pessoa vai pedir outra igual — ou uma maior, ou de outra cor. Com o `.3mf` guardado (Capítulo 12.7), a segunda é só imprimir.

> **Dica:** imprimir para outros é o melhor teste do que você aprendeu. Se a peça sobrevive ao uso de outra pessoa por um mês, o seu fluxo de trabalho está bom. Se quebrar na primeira semana, volte ao Capítulo 5 — a orientação ou o material estavam errados, e agora você sabe onde melhorar.

## 13.16 Montando um kit de calibração

Um kit de calibração é um conjunto de modelos de teste que você imprime sempre que algo muda — material novo, bico novo, impressora nova, ou quando uma peça sai errada e você não sabe por quê. Monte o seu kit com estes modelos, todos gerados pelo plugin Calibration Shapes ou baixados dos repositórios:

| Teste | Modelo | O que calibra |
|---|---|---|
| Cubo de calibração | Cubo de 20 mm | Precisão dimensional e fluxo |
| Torre de temperatura | Torre com degraus de 5 °C | Temperatura ideal do rolo |
| Teste de retração | Duas torres com vão | Distância de retração |
| Teste de tolerância | Pinos e furos de folgas variadas | Folga de encaixe |
| Teste de balanço | Peça com ângulos de 30° a 80° | Ângulo máximo sem suporte |
| Teste de ponte | Pontes de 10 a 50 mm | Comprimento máximo de ponte |
| Teste de fluxo | Cubo de parede única | Fluxo (espessura real da parede) |

**Como usar o kit:** imprima o kit inteiro quando trocar de material ou de bico — leva cerca de duas horas no total — e anote os resultados numa folha: temperatura ideal, retração ideal, folga ideal, ângulo máximo, ponte máxima, fluxo. Essa folha é o perfil do seu material na sua impressora, medido de verdade. Guarde a folha com o rolo — quando abrir um rolo igual, os valores já estão lá.

> **Na prática:** o kit de calibração é o que separa quem "acha" os valores de quem "sabe" os valores. Achar é rápido e erra sempre; saber leva duas horas e acerta por meses. Faça o kit uma vez por material e nunca mais ajuste no chute.

## 13.17 Checklist final do guia

Você leu o guia inteiro — ou pulou direto para cá. De qualquer forma, este é o resumo de tudo o que importa, numa página só:

**Antes de imprimir:**
- [ ] Impressora, material e perfil conferidos — os três elementos.
- [ ] Modelo na mesa, dentro dos limites, base encostada, orientação decidida.
- [ ] Suporte só se necessário — e só onde necessário.
- [ ] Brim ligado, salvo se a peça grudar bem sozinha.
- [ ] Preview conferido: primeira camada, suportes, topo.
- [ ] Filamento suficiente no rolo, rolo seco, mesa limpa.

**Durante a impressão:**
- [ ] Primeiros 30 minutos observados — a primeira camada decide tudo.
- [ ] Se a primeira camada falhar, cancele e ajuste — não insista.

**Depois da impressão:**
- [ ] Peça retirada com a mesa fria, suporte removido com calma, marcas lixadas.
- [ ] Projeto `.3mf` salvo, G-code guardado, foto da peça pronta.
- [ ] Anotação no caderno: material, perfil, ajustes, resultado.

**Quando algo der errado:**
- [ ] Capítulo 11 — procure o sintoma na tabela rápida (11.22).
- [ ] Mude uma coisa só por vez.
- [ ] Imprima o cubo de 20 mm com o perfil padrão para separar problema de modelo de problema de impressora.

**Para continuar:**
- [ ] Monte o kit de calibração (13.16) e calibre cada material novo.
- [ ] Faça backup dos perfis todo mês (12.5).
- [ ] Modele a sua primeira peça — o Cura fatia, mas a criação é sua.

Boa impressão.

## 13.18 O que imprimir quando não sabe o que imprimir

Sem ideia de projeto? A falta de ideia é normal — e há fontes infinitas de projetos bons:

- **Um problema da sua casa.** Olhe ao redor: um cabo sem organizador, uma tampa quebrada, um suporte que falta, uma peça do aspirador que sumiu. O melhor projeto é o que resolve um problema que você vê todo dia.
- **Um presente para alguém.** Pense numa pessoa e numa coisa que ela usa todo dia — um porta-copos, um suporte de celular, um organizador. Imprimir para alguém dá um prazo e um propósito que imprimir para você não dá.
- **Um modelo de repositório com muitos downloads.** Nos repositórios, os modelos com milhares de downloads e dezenas de fotos de impressões são os que funcionam — baixe um deles e imprima como está, para aprender como um modelo bom se comporta.
- **Uma peça do kit de calibração (13.16).** Se não há projeto, calibre: imprima a torre de temperatura do material novo, o teste de tolerância, o teste de balanço. Calibração é projeto — e o resultado serve para todos os projetos seguintes.
- **Uma variação de um projeto deste guia (13.14).** Pegue o organizador e faça um maior; pegue o gancho e faça um duplo; pegue o vaso e faça um com textura. Variar é criar — e é mais fácil que começar do zero.

> **Na prática:** o bloqueio criativo na impressão 3D dura até a primeira peça útil. Imprima qualquer coisa útil — um gancho, um porta-copos — e a próxima ideia vem sozinha, porque você vai olhar para a peça pronta e pensar "e se eu fizesse uma maior, com duas divisórias, em PETG?". A ideia seguinte nasce da peça anterior.

## 13.19 Depois do guia: o que estudar em seguida

Este guia cobre o Cura do começo ao domínio dos ajustes — mas a impressão 3D vai além do fatiador. Os próximos passos, em ordem:

1. **Modelagem 3D.** O Cura fatia modelos prontos; modelar os seus próprios modelos é o passo que mais multiplica o que você pode fazer. Comece com o Tinkercad (gratuito, no navegador, para peças simples) e avance para o FreeCAD (gratuito, para peças mecânicas precisas) ou o Fusion 360 (para projetos complexos). Uma semana de Tinkercad e você já modela organizadores, suportes e caixas sob medida.
2. **Materiais avançados.** Depois de dominar PLA e PETG, experimente nylon (peças mecânicas), TPU (peças flexíveis) e os materiais com fibra (peças rígidas). Cada material novo pede uma torre de temperatura e um teste de retração — o kit de calibração (13.16) serve para todos.
3. **Pós-processamento.** Lixar, pintar, selar e colar transformam uma peça impressa numa peça acabada. Aprenda a lixar em etapas (120 → 220 → 400), a usar primer antes de pintar e a selar peças que vão para fora.
4. **Manutenção da impressora.** Limpar o bico, trocar a mesa, apertar correias, lubrificar eixos — a impressora é uma máquina e precisa de manutenção. Uma impressora bem cuidada imprime bem por anos; uma negligenciada falha cada vez mais.
5. **Outros fatiadores.** Depois de dominar o Cura, experimente o PrusaSlicer ou o OrcaSlicer — os conceitos são os mesmos, os nomes mudam. Conhecer dois fatiadores é entender a impressão 3D de verdade, não só um programa.

> **Na prática:** o aprendizado não termina — ele muda de assunto. Hoje é o Cura; amanhã é a modelagem; depois é o material novo. Cada assunto novo usa tudo o que você aprendeu nos anteriores. O guia fica aqui para consulta — volte ao Capítulo 11 quando algo der errado e ao Apêndice A quando precisar de um parâmetro. Boa impressão, e até a próxima peça.

---

*UltiMaker Cura — Guia Completo. Versão coberta: UltiMaker Cura 5.14.1, com a Ultimaker S5 (bico 0,4 mm) e Generic PLA como referência. Licença CC BY-NC-SA 4.0. Baixe sempre a versão atualizada no link oficial: github.com/ils15/tutoriais-impressao-3d*

*Os valores padrão citados neste guia foram lidos nos arquivos de definição e de perfil do UltiMaker Cura 5.14.1. Se a sua versão for outra, os valores podem diferir em detalhes — confira sempre na sua tela antes de anotar um número como definitivo.*

---

# Apêndice A — Os parâmetros do UltiMaker Cura explicados um a um

Este apêndice explica os parâmetros do Cura um a um, agrupados por categoria — para consulta rápida. Cada entrada segue o formato: *o que é*, *valor padrão* (Ultimaker S5, bico AA 0,4 mm, Generic PLA, perfil Normal 0,15 mm, quando aplicável) e *quando mexer*. Os valores foram lidos nos arquivos de definição e de perfil da versão 5.14.1. Quando um valor não pôde ser confirmado nos arquivos, a entrada diz isso.

## A.1 Quality (Qualidade)

### Layer Height (Altura de camada)

O que é: a espessura de cada camada impressa. Padrão: 0,15 mm no perfil Normal de referência (a altura varia conforme a intenção: 0,06 mm Extra Fine, 0,1 mm Fine, 0,15 mm Normal, 0,2 mm Fast, 0,3 mm Extra Fast — não há intenção de 0,4 mm para o bico AA 0,4 mm com PLA na 5.14.1). Quando mexer: para mais detalhe, desça para 0,12 ou 0,1 mm; para imprimir mais rápido, suba para 0,28 ou 0,3 mm. O limite prático é 75% do diâmetro do bico.

### Initial Layer Height (Altura da primeira camada)

O que é: a espessura da primeira camada, a que gruda na mesa. Padrão: 0,3 mm. Quando mexer: suba para 0,35 mm se a mesa estiver levemente desnivelada; desça para 0,2 mm se quiser uma base mais precisa numa mesa bem nivelada. Uma primeira camada grossa perdoa desnível; uma fina exige mesa perfeita.

### Line Width (Largura da linha)

O que é: a largura de cada linha de filamento depositada. Padrão: 0,4 mm (igual ao diâmetro do bico). Quando mexer: quase nunca no começo. Aumentar para 0,5 mm imprime mais rápido e mais forte, com menos detalhe; diminuir para 0,3 mm melhora o detalhe fino, com mais tempo.

### Initial Layer Line Width (Largura da linha da primeira camada)

O que é: a largura da linha só na primeira camada. Padrão: 100% da largura de linha (0,4 mm). Quando mexer: suba para 110–120% se a primeira camada não grudar bem — linhas mais largas cobrem mais mesa e grudam melhor.

### Wall Line Width (Largura da linha da parede)

O que é: a largura das linhas que formam as paredes. Padrão: 0,4 mm. Quando mexer: para paredes mais fortes, suba para 0,45–0,5 mm; para detalhe fino nas paredes, desça para 0,35 mm. O Cura recalcula o número de linhas da parede a partir da espessura desejada.

### Outer Wall Line Width (Largura da parede externa)

O que é: a largura só da parede mais externa — a que se vê. Padrão: 0,4 mm. Quando mexer: para uma superfície mais lisa, desça para 0,35 mm; a parede externa mais fina desenha curvas com mais precisão.

### Inner Wall Line Width (Largura da parede interna)

O que é: a largura das paredes internas (as que ficam entre a externa e o preenchimento). Padrão: 0,4 mm. Quando mexer: suba para 0,45 mm para imprimir mais rápido sem tocar na superfície visível.

### Top/Bottom Line Width (Largura da linha do topo e da base)

O que é: a largura das linhas das camadas sólidas do topo e da base. Padrão: 0,4 mm. Quando mexer: suba para 0,45 mm se o topo mostrar falhas entre as linhas; linhas mais largas fecham melhor.

### Infill Line Width (Largura da linha do preenchimento)

O que é: a largura das linhas do preenchimento. Padrão: 0,4 mm. Quando mexer: suba para 0,5–0,6 mm para imprimir o preenchimento mais rápido — o preenchimento não precisa de precisão, e linhas mais largas cobrem a mesma área com menos passadas.

### Skirt/Brim Line Width (Largura da linha da saia e da aba)

O que é: a largura das linhas do skirt e do brim. Padrão: 0,4 mm. Quando mexer: raramente — só se o brim estiver soltando (suba para 0,45 mm, para a aba grudar mais).

### Support Line Width (Largura da linha do suporte)

O que é: a largura das linhas do suporte. Padrão: 0,4 mm. Quando mexer: suba para 0,5 mm se o suporte estiver fraco e quebrando durante a impressão.

### Adaptive Layers (Camadas adaptativas)

O que é: varia a altura de camada ao longo da peça — fina nos detalhes, grossa nas partes retas. Padrão: desligado. Quando mexer: em miniaturas e peças orgânicas, quando quiser qualidade sem pagar o tempo de uma impressão toda fina. Veja o Capítulo 4.9.

### Adaptive Layer Height Variation (Variação da camada adaptativa)

O que é: quanto a altura de camada pode variar para cima e para baixo. Padrão: 0,1 mm. Quando mexer: suba para 0,15 mm para economizar mais tempo (com menos qualidade nas curvas); desça para 0,05 mm para variação mais sutil.

### Adaptive Layer Height Threshold (Limiar da camada adaptativa)

O que é: a partir de que inclinação da superfície a camada afina. Padrão: confira na sua tela — o valor varia conforme o perfil. Quando mexer: raramente; o padrão funciona para a maioria dos modelos orgânicos.

## A.2 Shell (Paredes / Casca)

### Wall Thickness (Espessura da parede)

O que é: a espessura total da parede da peça. Padrão: 0,8 mm (2 linhas de 0,4 mm). Quando mexer: para peças mais fortes, suba para 1,2–1,6 mm; para peças leves, desça para 0,4 mm (1 linha). A espessura e o número de linhas são dois controles para a mesma coisa — mude um e o outro acompanha.

### Wall Line Count (Número de linhas da parede)

O que é: quantas linhas formam a parede. Padrão: 2. Quando mexer: 3–4 para peças funcionais, 1 para vasos em modo espiral. É o controle preferido — mais direto que a espessura em milímetros.

### Outer Wall Inset (Recuo da parede externa)

O que é: quanto a parede externa recua para dentro, para compensar a expansão do material. Padrão: 0 mm (o valor é definido na impressora; confira na sua tela). Quando mexer: se as medidas externas da peça saem sistematicamente maiores que o desenho, recue 0,02–0,05 mm.

### Alternate Extra Wall (Parede extra alternada)

O que é: adiciona uma parede extra em camadas alternadas, para reforçar a peça sem gastar tanto quanto uma parede em todas as camadas. Padrão: desligado. Quando mexer: em peças altas que precisam de rigidez extra sem o custo de mais uma parede em todas as camadas.

### Fill Gaps Between Walls (Preencher falhas entre paredes)

O que é: preenche os vãos que sobram entre as paredes quando a geometria não fecha em números inteiros de linhas. Padrão: confira na sua tela. Quando mexer: ligue se houver falhas visíveis entre as paredes no Preview; desligue se o preenchimento de falhas criar excesso de material.

### Fill Perimeter Gaps (Preencher falhas de perímetro)

O que é: semelhante ao anterior, mas para falhas no perímetro externo. Padrão: confira na sua tela. Quando mexer: quando o Preview mostra vãos no contorno da peça.

### Horizontal Expansion (Expansão horizontal)

O que é: expande ou encolhe todas as paredes horizontalmente, em milímetros. Padrão: 0 mm. Quando mexer: para compensar encolhimento (valores negativos) ou para ajustar furos que saem pequenos (valores positivos pequenos, 0,05–0,1 mm, alargam os furos). É o ajuste fino de tolerância.

### Z Seam Alignment (Alinhamento da costura)

O que é: onde cada camada começa e termina. Padrão: Sharpest Corner (canto mais afiado). Quando mexer: Random para peças redondas, User Specified para esconder a costura num lugar exato. Veja o Capítulo 4.6.

### Z Seam Position (Posição da costura)

O que é: para onde a costura vai quando o alinhamento permite. Padrão: Back (atrás). Quando mexer: Front, Left ou Right, conforme o lado que fica escondido na sua peça.

### Seam Corner Preference (Preferência de canto da costura)

O que é: em peças com vários cantos, qual canto a costura prefere. Padrão: confira na sua tela. Quando mexer: raramente — só quando a costura cai sempre no canto errado.

### Print Thin Walls (Imprimir paredes finas)

O que é: força a impressão de paredes mais finas que o bico. Padrão: desligado. Quando mexer: ligue quando uma parede fina some da impressão — o Cura tenta imprimi-la com uma linha só, mesmo que ela seja mais fina que o bico.

### Ignore Small Z Gaps (Ignorar pequenos vãos em Z)

O que é: ignora vãos verticais muito pequenos no modelo, tratando-os como sólidos. Padrão: desligado. Quando mexer: em modelos com microfalhas de modelagem que criam vãos de décimos de milímetro.

### Minimum Wall Line Width (Largura mínima da parede)

O que é: a largura mínima aceita para uma linha de parede. Padrão: confira na sua tela. Quando mexer: raramente — é um limite de segurança do fatiador.

## A.3 Top/Bottom (Topo e base)

### Top Thickness (Espessura do topo)

O que é: a espessura total das camadas sólidas do topo. Padrão: 0,8 mm. Quando mexer: suba para 1,0–1,2 mm se o topo mostra o preenchimento por baixo (Capítulo 11.9).

### Bottom Thickness (Espessura da base)

O que é: a espessura total das camadas sólidas da base. Padrão: 0,6 mm. Quando mexer: suba para 1,0 mm se a base vai ser lixada ou se a peça apoia peso por baixo.

### Top Layers (Camadas do topo)

O que é: o número de camadas sólidas no topo. Padrão: 8. Quando mexer: é o mesmo ajuste que a espessura, contado em camadas — suba para 10–12 em peças com preenchimento baixo.

### Bottom Layers (Camadas da base)

O que é: o número de camadas sólidas na base. Padrão: 6. Quando mexer: suba para 8 se a base mostrar falhas.

### Top Pattern (Padrão do topo)

O que é: o desenho das linhas do topo. Padrão: Lines (linhas). Quando mexer: Zigzag fecha melhor em algumas geometrias; Concentric dá um acabamento circular bonito em peças redondas.

### Bottom Pattern (Padrão da base)

O que é: o desenho das linhas da base. Padrão: Lines. Quando mexer: igual ao topo — o padrão da base quase nunca se vê, então mude só se houver falha de fechamento.

### Top/Bottom Pattern (Padrão de topo e base)

O que é: quando topo e base usam o mesmo padrão, este é o controle único. Padrão: Lines. Quando mexer: veja Top Pattern e Bottom Pattern.

### Skin Overlap (Sobreposição da pele)

O que é: quanto as linhas do topo e da base avançam para dentro da parede, para grudar nela. Padrão: 5%. Quando mexer: suba para 10% se houver um vão entre o topo e a parede no Preview; desça se o topo transbordar para fora da parede.

### Skin Expand Distance (Distância de expansão da pele)

O que é: quanto a pele se expande além do contorno. Padrão: 0 mm. Quando mexer: raramente — só em modelos com bordas finas no topo.

### Ironing (Alisamento)

O que é: uma passada extra do bico quente sobre o topo, para alisar. Padrão: desligado. Quando mexer: em tampas e peças de apresentação, quando o topo precisa ficar liso. Veja o Capítulo 4.7.

### Ironing Flow (Fluxo do ironing)

O que é: quanto material sai durante a passada de alisamento. Padrão: 10%. Quando mexer: suba para 15–20% se o topo continuar áspero; desça para 5% se houver excesso de material nas bordas.

### Ironing Line Spacing (Espaçamento das linhas do ironing)

O que é: a distância entre as linhas da passada de alisamento. Padrão: 0,1 mm. Quando mexer: desça para 0,08 mm para um alisamento mais fino (e mais lento).

### Ironing Inset (Recuo do ironing)

O que é: quanto a passada de alisamento recua da borda do topo. Padrão: confira na sua tela. Quando mexer: suba se o ironing deixar excesso de material na borda da peça.

### Ironing Only Highest Layer (Alisar só a camada mais alta)

O que é: aplica o ironing só no topo mais alto da peça, ignorando topos intermediários. Padrão: desligado. Quando mexer: ligue para economizar tempo quando só o topo principal precisa ficar liso.

## A.4 Infill (Preenchimento)

### Infill Density (Densidade do preenchimento)

O que é: quanto do interior da peça é preenchido. Padrão: 15% no perfil da S5 com PLA (o padrão da definição base é 20%, mas o perfil da S5 define 15%). Quando mexer: 10% para peças decorativas, 20–30% para uso diário, 40–60% para peças funcionais. Veja o Capítulo 5.1.

### Infill Pattern (Padrão do preenchimento)

O que é: o desenho do preenchimento. Padrão: Grid (grade); o perfil usa Zigzag quando a densidade passa de 80%. Quando mexer: Triangles para rigidez, Cubic para compressão em 3D, Gyroid para esforço em todas as direções. Veja o Capítulo 5.3.

### Infill Line Width (Largura da linha do preenchimento)

O que é: a largura das linhas do preenchimento. Padrão: 0,4 mm. Quando mexer: suba para 0,5–0,6 mm para imprimir mais rápido.

### Infill Overlap Percentage (Sobreposição do preenchimento)

O que é: quanto o preenchimento avança para dentro da parede, para grudar nela. Padrão: 10%. Quando mexer: suba para 15–20% se o Preview mostrar um vão entre o preenchimento e a parede; desça para 5% se o preenchimento transbordar e marcar a parede externa.

### Infill Before Walls (Preenchimento antes das paredes)

O que é: a ordem de impressão dentro da camada — preenchimento primeiro, paredes depois (ou o contrário). Padrão: desligado (paredes primeiro). Quando mexer: ligue se as paredes externas estiverem com marcas do preenchimento; o preenchimento impresso primeiro não empurra a parede.

### Infill Layer Height (Altura de camada do preenchimento)

O que é: permite imprimir o preenchimento com camadas mais grossas que as paredes — por exemplo, paredes a 0,1 mm e preenchimento a 0,2 mm. Padrão: igual à altura de camada. Quando mexer: em impressões finas (0,1 mm), dobre a altura do preenchimento para economizar tempo sem perder qualidade na superfície.

### Infill Support Angle (Ângulo de suporte do preenchimento)

O que é: o ângulo a partir do qual o preenchimento precisa de apoio interno. Padrão: confira na sua tela. Quando mexer: raramente.

### Infill Wipe Distance (Distância de limpeza do preenchimento)

O que é: quanto o bico "limpa" o filamento no fim de uma linha de preenchimento. Padrão: confira na sua tela. Quando mexer: se houver excesso de material nos cantos do preenchimento.

### Infill Randomization (Aleatorização do preenchimento)

O que é: desloca levemente o padrão de preenchimento a cada camada, para evitar o acúmulo de defeitos no mesmo lugar. Padrão: desligado. Quando mexer: em peças com defeitos repetidos na mesma posição.

### Gradual Infill Steps (Passos de preenchimento gradual)

O que é: aumenta a densidade do preenchimento perto do topo e da base, onde a peça precisa de mais apoio, e deixa o meio mais leve. Padrão: 0 (desligado). Quando mexer: para economizar material em peças altas — o meio fica com 10% e o topo com 30%, por exemplo.

### Gradual Infill Step Height (Altura do passo gradual)

O que é: a altura de cada passo do preenchimento gradual. Padrão: confira na sua tela. Quando mexer: junto com o Gradual Infill Steps.

### Support Infill Rate (Densidade do suporte)

O que é: a densidade do material de suporte. Padrão: 15%. Quando mexer: suba para 25% se a parte suspensa for pesada; desça para 10% se o suporte for leve. Veja o Capítulo 6.7.

### Zig Zaggify Infill (Preenchimento em zigue-zague)

O que é: conecta as linhas do preenchimento em zigue-zague, em vez de linhas separadas — o bico não precisa parar e recomeçar a cada linha. Padrão: confira na sua tela. Quando mexer: ligue para ganhar velocidade em preenchimentos de linhas.

## A.5 Material

### Printing Temperature (Temperatura de impressão)

O que é: a temperatura do bico durante a impressão. Padrão: 200 °C para o Generic PLA no perfil Normal. (O acréscimo de 5 °C — que levaria a 205 °C — só existe no perfil Fast.) Quando mexer: sempre que trocar de rolo — use o meio da faixa escrita no rolo e ajuste com uma torre de temperatura. Desça 5 °C para menos stringing; suba 5–10 °C para melhor adesão entre camadas.

### Printing Temperature Initial Layer (Temperatura da primeira camada)

O que é: a temperatura do bico só na primeira camada. Padrão: igual à temperatura de impressão. Quando mexer: suba 5 °C se a primeira camada não grudar — material mais quente gruda melhor na mesa.

### Final Printing Temperature (Temperatura final de impressão)

O que é: a temperatura do bico nas últimas camadas. Padrão: igual à temperatura de impressão. Quando mexer: raramente — só em materiais que precisam esfriar no fim.

### Build Plate Temperature (Temperatura da mesa)

O que é: a temperatura da mesa aquecida. Padrão: 60 °C para o Generic PLA. Quando mexer: suba 5–10 °C se a peça descolar ou empenar; desça se a base ficar mole demais (o PLA amolece acima de 60 °C em peças finas).

### Build Plate Temperature Initial Layer (Temperatura da mesa na primeira camada)

O que é: a temperatura da mesa só na primeira camada. Padrão: igual à temperatura da mesa. Quando mexer: suba 5 °C para a primeira camada grudar melhor.

### Diameter (Diâmetro do filamento)

O que é: o diâmetro do filamento carregado. Padrão: 2,85 mm para a S5 (o filamento Ultimaker). Quando mexer: sempre que trocar de rolo — confira o diâmetro escrito no rolo. Diâmetro errado é a causa mais boba e mais destrutiva de sub e sobre-extrusão (Capítulo 11.3).

### Flow (Fluxo)

O que é: quanto material sai, em porcentagem do calculado. Padrão: 100%. Quando mexer: calibre o fluxo uma vez por material (imprima um cubo de parede única e meça a espessura real da parede) e anote o valor certo; ajuste temporário de ±5% resolve sub ou sobre-extrusão. Nunca deixe um fluxo de emergência (105–110%) como permanente sem calibrar.

### Initial Layer Flow (Fluxo da primeira camada)

O que é: o fluxo só na primeira camada. Padrão: 100%. Quando mexer: suba para 105–110% se a primeira camada não preencher a mesa — o material extra "amassa" e gruda melhor.

### Retraction Distance (Distância de retração)

O que é: quanto o filamento recua nas viagens. Padrão: 6,5 mm na S5 (Bowden). Quando mexer: suba 0,5 mm de cada vez contra stringing; desça se houver falhas no início das linhas. Veja o Capítulo 10.3.

### Retraction Speed (Velocidade de retração)

O que é: a velocidade do recuo. Padrão: 25 mm/s. Quando mexer: desça para 15–20 mm/s com TPU (o material flexível não gosta de recuo brusco); suba para 30–35 mm/s se a retração parecer lenta demais.

### Retraction Prime Speed (Velocidade de retorno da retração)

O que é: a velocidade com que o filamento volta depois da retração. Padrão: igual à velocidade de retração (o perfil define `=retraction_speed`). Quando mexer: desça se houver bolhas no início das linhas — o retorno brusco pode empurrar material demais.

### Retraction Minimum Travel (Viagem mínima para retrair)

O que é: o Cura só retrai quando a viagem é maior que esse valor. Padrão: 1,5 mm. Quando mexer: suba para 2 mm se houver muitas retrações curtas desgastando o filamento; desça para 1 mm se houver fios em viagens curtas.

### Retraction Combing (Combing da retração)

O que é: o bico viaja por dentro da peça impressa, em vez de em linha reta por cima dela. Padrão: All (sempre). Quando mexer: desligue (Off) se as viagens ficarem longas demais e o tempo subir muito; use "Within Infill" como meio-termo.

### Retraction Hop (Z Hop)

O que é: o bico sobe durante as viagens, para não raspar na peça. Padrão: desligado. Quando mexer: ligue quando o bico deixar marcas de arrasto na peça. O valor padrão de elevação é 1 mm.

### Material Shrinkage (Encolhimento do material)

O que é: quanto o material encolhe ao esfriar, em porcentagem. Padrão: o Generic PLA indica 100,2% em X/Y e 100,1% em Z (cerca de 0,2% de compensação). Quando mexer: se as peças saem sistematicamente menores que o desenho, ajuste a compensação — ou escale o modelo. Veja o Capítulo 11.20.

### Standby Temperature (Temperatura de espera)

O que é: a temperatura do bico que não está imprimindo, na dupla extrusão. Padrão: 100 °C para o Generic PLA (o material define a temperatura de espera). Quando mexer: suba se o bico parado demorar demais para voltar à temperatura de impressão; desça se o material parado degradar com o calor.

## A.6 Speed (Velocidade)

### Print Speed (Velocidade de impressão)

O que é: a velocidade de referência do bico enquanto deposita material. Padrão: 60 mm/s. Quando mexer: desça para 40–50 mm/s para mais qualidade; suba para 70–80 mm/s para mais velocidade, observando ghosting e cantos. Veja o Capítulo 10.1.

### Infill Speed (Velocidade do preenchimento)

O que é: a velocidade das linhas de preenchimento. Padrão: 60 mm/s. Quando mexer: suba para 70–80 mm/s para ganhar tempo — o preenchimento não se vê.

### Wall Speed (Velocidade da parede)

O que é: a velocidade das paredes internas. Padrão: calculado como 55/70 da velocidade de impressão (cerca de 47 mm/s com Print Speed 60). Quando mexer: suba para ganhar tempo em peças com muitas paredes internas.

### Outer Wall Speed (Velocidade da parede externa)

O que é: a velocidade da parede visível. Padrão: calculado como 45/50 da velocidade de parede (cerca de 43 mm/s). Quando mexer: desça para 25–30 mm/s para a melhor superfície possível; é o ajuste que mais melhora o acabamento.

### Inner Wall Speed (Velocidade da parede interna)

O que é: a velocidade das paredes que ficam entre a externa e o preenchimento. Padrão: confira na sua tela. Quando mexer: suba para ganhar tempo sem tocar na superfície visível.

### Top/Bottom Speed (Velocidade do topo e da base)

O que é: a velocidade das camadas sólidas do topo e da base. Padrão: calculado como 40/70 da velocidade de impressão (cerca de 35 mm/s). Quando mexer: desça para 25 mm/s se o topo mostrar falhas; suba para 45 mm/s se o topo já sai bom e você quer tempo.

### Support Speed (Velocidade do suporte)

O que é: a velocidade das linhas do suporte. Padrão: 60 mm/s. Quando mexer: suba para 70 mm/s — o suporte não precisa de acabamento.

### Support Interface Speed (Velocidade da interface do suporte)

O que é: a velocidade da camada de interface do suporte (a que encosta na peça). Padrão: 40 mm/s. Quando mexer: desça para 30 mm/s se a face suspensa sair ruim — a interface mais lenta apoia melhor.

### Travel Speed (Velocidade de viagem)

O que é: a velocidade do bico sem extrudar. Padrão: 120 mm/s. Quando mexer: suba para 150 mm/s para ganhar tempo em peças com muitas viagens; desça para 80–100 mm/s se o bico bater nas peças ou vibrar demais. Veja o Capítulo 10.2.

### Initial Layer Speed (Velocidade da primeira camada)

O que é: a velocidade da primeira camada. Padrão: 30 mm/s. Quando mexer: desça para 20 mm/s se a primeira camada não grudar; nunca suba acima de 35 mm/s — a adesão depende da calma da primeira camada.

### Initial Layer Travel Speed (Velocidade de viagem da primeira camada)

O que é: a velocidade de viagem só na primeira camada. Padrão: confira na sua tela. Quando mexer: desça se o bico arrastar material na primeira camada.

### Skirt/Brim Speed (Velocidade da saia e da aba)

O que é: a velocidade das linhas do skirt e do brim. Padrão: confira na sua tela. Quando mexer: desça se o brim soltar — brim lento gruda melhor.

### Prime Tower Speed (Velocidade da torre de purga)

O que é: a velocidade de impressão da torre de purga. Padrão: confira na sua tela. Quando mexer: raramente — a torre não precisa de acabamento.

### Maximum Speed (Velocidade máxima)

O que é: o teto de velocidade do bico, definido na impressora (300 mm/s na S5 em X e Y). Quando mexer: nunca, salvo se você souber que a sua impressora aguenta mais — e quase nunca aguenta com qualidade.

### Acceleration (Aceleração)

O que é: o quão rápido o bico ganha velocidade. Padrão: controle desligado no Cura; a impressora usa 3000 mm/s². Quando mexer: ligue o controle e desça a aceleração da parede externa para 500–1000 mm/s² contra ghosting. Veja o Capítulo 10.5.

### Jerk (Jerk)

O que é: o quão brusca é a mudança de direção. Padrão: controle desligado no Cura; a impressora usa 20 mm/s. Quando mexer: junto com a aceleração, contra ghosting e cantos estourados.

## A.7 Travel (Viagem)

### Combing Mode (Modo de combing)

O que é: o caminho que o bico faz nas viagens — por dentro da peça ou em linha reta. Padrão: All. Quando mexer: Off para viagens mais curtas (com mais risco de fios), Within Infill como meio-termo. Veja o Capítulo 10.3.

### Retraction settings (Ajustes de retração)

O que é: distância, velocidade, viagem mínima e Z Hop — todos detalhados na seção A.5. Quando mexer: contra stringing, nesta ordem: temperatura, distância de retração, velocidade de viagem.

### Travel Avoid Distance (Distância para evitar a peça)

O que é: quanto o bico desvia para não passar por cima de partes já impressas. Padrão: confira na sua tela. Quando mexer: suba se o bico bater em partes impressas durante as viagens.

### Avoid Printed Parts When Travelling (Evitar partes impressas nas viagens)

O que é: o bico contorna as partes já impressas em vez de passar por cima. Padrão: ligado. Quando mexer: desligue se as viagens ficarem longas demais — o desvio custa tempo.

### Avoid Supports When Travelling (Evitar suportes nas viagens)

O que é: o bico contorna os suportes nas viagens. Padrão: ligado. Quando mexer: desligue se o suporte for baixo e o desvio custar mais tempo que o risco.

### Z Hop When Retracted (Z Hop ao retrair)

O que é: o bico sobe durante as viagens com retração. Padrão: desligado. Quando mexer: ligue quando o bico arrastar na peça. Veja o Capítulo 10.3.

### Z Hop Height (Altura do Z Hop)

O que é: quanto o bico sobe. Padrão: 1 mm. Quando mexer: suba para 2 mm se o bico continuar raspando; desça para 0,5 mm para economizar tempo.

### Z Hop Only When Collides (Z Hop só quando colide)

O que é: o bico só sobe quando a viagem passaria por cima de uma parte impressa. Padrão: confira na sua tela. Quando mexer: ligue para ter o benefício do Z Hop sem o custo em todas as viagens.

## A.8 Cooling (Resfriamento)

### Cool Fan Speed (Velocidade do ventilador)

O que é: a velocidade do ventilador de resfriamento durante a impressão. Padrão: 100% para PLA. Quando mexer: desça para 50–70% em peças com paredes grossas (melhor adesão entre camadas); desligue para ABS (0–30%). Veja o Capítulo 10.4.

### Cool Fan Speed Min (Velocidade mínima do ventilador)

O que é: a velocidade mínima do ventilador. Padrão: 100% para PLA. Quando mexer: junto com a velocidade máxima — os dois definem a faixa de ventilação.

### Cool Fan Full at Height (Altura do ventilador máximo)

O que é: a altura a partir da qual o ventilador trabalha no máximo. Padrão: 0,5 mm. Quando mexer: suba para 1,0 mm se a primeira camada descolar por resfriamento precoce; desça para 0,3 mm se as camadas iniciais deformarem por calor.

### Cool Fan Full at Layer (Camada do ventilador máximo)

O que é: o mesmo controle, contado em camadas em vez de milímetros. Padrão: confira na sua tela. Quando mexer: junto com a altura.

### Cool Min Layer Time (Tempo mínimo por camada)

O que é: se uma camada imprimiria em menos tempo que o mínimo, o Cura desacelera ou ventila mais. Padrão: 5 s na definição base (o material PLA define 10 s). Quando mexer: suba para 10–15 s em torres finas que derretem; desça para 3 s se as camadas pequenas ficarem com marcas de espera.

### Cool Min Speed (Velocidade mínima de resfriamento)

O que é: a velocidade mínima do bico quando o tempo mínimo por camada força uma desaceleração. Padrão: confira na sua tela. Quando mexer: raramente — é um limite de segurança.

### Cool Lift Head (Levantar a cabeça para esfriar)

O que é: se a camada é tão pequena que nem desacelerando dá tempo de esfriar, o bico se afasta e espera. Padrão: desligado. Quando mexer: ligue em miniaturas com torres muito finas — o bico espera longe da peça, sem derreter o detalhe.

### Bridge Fan Speed (Velocidade do ventilador nas pontes)

O que é: o ventilador durante as pontes. Padrão: 100% (dentro de Bridge Settings). Quando mexer: sempre 100% para pontes — é o que segura o filamento no ar.

### Bridge Skin Fan Speed (Ventilador na pele da ponte)

O que é: o ventilador nas camadas sólidas sobre pontes. Padrão: confira na sua tela. Quando mexer: 100% para fechar bem o topo sobre uma ponte.

## A.9 Support (Suporte)

### Generate Support (Gerar suporte)

O que é: liga ou desliga o suporte. Padrão: desligado. Quando mexer: ligue quando houver balanços acima de 50° ou partes suspensas. Veja o Capítulo 6.1.

### Support Structure (Estrutura do suporte)

O que é: Normal, Tree ou Lightning. Padrão: Normal. Quando mexer: Tree para miniaturas e peças orgânicas, Lightning para protótipos rápidos. Veja o Capítulo 6.2–6.4.

### Support Placement (Posicionamento do suporte)

O que é: de onde o suporte pode nascer — só da mesa (Touching Buildplate) ou também da peça (Everywhere). Padrão: Everywhere. Quando mexer: Touching Buildplate quando o suporte nascendo da peça marcaria uma superfície importante — o suporte só sobe da mesa.

### Support Overhang Angle (Ângulo de balanço do suporte)

O que é: o ângulo a partir do qual um balanço precisa de suporte. Padrão: 50°. Quando mexer: suba para 55–60° para gerar menos suporte; desça para 45° se os balanços saírem tortos. Veja o Capítulo 6.6.

### Support Pattern (Padrão do suporte)

O que é: o desenho do suporte. Padrão: Zigzag. Quando mexer: Grid para mais sustentação, Lines para mais economia. Zigzag é o equilíbrio — e sai mais fácil que Grid.

### Support Density (Densidade do suporte)

O que é: a densidade do material de suporte. Padrão: 15%. Quando mexer: veja Support Infill Rate na seção A.4.

### Support Z Distance (Distância Z do suporte)

O que é: o espaço vertical entre o suporte e a peça. Padrão: calculado como `ceil(0,3 / layer_height) × layer_height` — 0,3 mm com camada de 0,15 mm. Quando mexer: suba 0,1 mm para soltar mais fácil, desça 0,1 mm para melhorar a face suspensa. Veja o Capítulo 6.7.

### Support Top Distance (Distância do topo do suporte)

O que é: a distância entre o topo do suporte e a base da peça — na S5, igual à distância Z. Padrão: igual a Support Z Distance. Quando mexer: junto com a distância Z.

### Support Bottom Distance (Distância da base do suporte)

O que é: a distância entre a base do suporte e a peça abaixo dele (quando o suporte nasce da peça). Padrão: igual a Support Z Distance. Quando mexer: junto com a distância Z.

### Support X/Y Distance (Distância XY do suporte)

O que é: o espaço lateral entre o suporte e as paredes da peça. Padrão: 0,7 mm. Quando mexer: suba para 1,0 mm se o suporte grudar na lateral da peça; desça para 0,5 mm se o suporte ficar longe demais e a borda da parte suspensa cair.

### Support Interface Enable (Interface do suporte)

O que é: uma camada densa entre o suporte e a peça. Padrão: ligada na S5 com PLA. Quando mexer: desligue para o suporte sair mais fácil (com pior acabamento na face); mantenha ligada para o melhor acabamento.

### Support Interface Density (Densidade da interface)

O que é: a densidade da camada de interface. Padrão: 100%. Quando mexer: desça para 75% se o suporte grudar demais na peça.

### Support Interface Pattern (Padrão da interface)

O que é: o desenho da camada de interface. Padrão: confira na sua tela. Quando mexer: Concentric dá uma face mais lisa em peças redondas.

### Support Roof / Floor (Teto e piso do suporte)

O que é: as camadas sólidas no topo (roof) e na base (floor) do suporte. Padrão: confira na sua tela. Quando mexer: mais camadas de teto melhoram a face suspensa; mais camadas de piso firmam o suporte.

### Support Use Towers (Usar torres no suporte)

O que é: o suporte usa torres cilíndricas em vez de paredes contínuas em alguns casos. Padrão: ligado. Quando mexer: desligue se as torres tombarem durante a impressão.

### Support Tower Diameter (Diâmetro da torre de suporte)

O que é: a espessura das torres de suporte. Padrão: confira na sua tela. Quando mexer: suba se as torres tombarem; desça para economizar material.

### Support Join Distance (Distância de junção do suporte)

O que é: suportes próximos se juntam num só. Padrão: confira na sua tela. Quando mexer: suba para juntar suportes vizinhos e economizar material.

### Support Horizontal Expansion (Expansão horizontal do suporte)

O que é: o suporte se expande para os lados, para cobrir melhor a parte suspensa. Padrão: 0 mm. Quando mexer: suba 0,5–1,0 mm se a borda da parte suspensa cair fora do suporte.

### Support Extruder (Extrusor do suporte)

O que é: qual bico imprime o suporte — na S5, o 1 ou o 2. Padrão: o mesmo da peça. Quando mexer: escolha o extrusor 2 com PVA para suporte solúvel. Veja o Capítulo 6.9.

### Support Infill Angle (Ângulo do preenchimento do suporte)

O que é: a direção das linhas do suporte. Padrão: confira na sua tela. Quando mexer: raramente.

### Tree Support Branch Angle (Ângulo dos galhos da árvore)

O que é: o ângulo máximo de abertura dos galhos do suporte em árvore. Padrão: confira na sua tela. Quando mexer: suba se a árvore não alcançar a parte suspensa; desça se os galhos ficarem frágeis.

### Tree Support Branch Diameter (Diâmetro dos galhos da árvore)

O que é: a espessura dos galhos. Padrão: confira na sua tela. Quando mexer: suba para árvores mais firmes em peças altas.

### Tree Support Branch Distance (Distância dos galhos da árvore)

O que é: a distância entre os pontos onde os galhos tocam a peça. Padrão: confira na sua tela. Quando mexer: desça para mais pontos de contato (melhor sustentação, mais marcas); suba para menos marcas.

### Lightning Support (Suporte relâmpago)

O que é: a estrutura Lightning, descrita no Capítulo 6.4. Padrão: desligado (a estrutura padrão é Normal). Quando mexer: escolha Lightning no Support Structure para protótipos rápidos.

### Prime Tower (Torre de purga)

O que é: a torre onde o bico limpa o material ao trocar de extrusor. Padrão: desligado. Quando mexer: ligue sempre que usar os dois extrusores. Veja o Capítulo 6.8.

## A.10 Build Plate Adhesion (Adesão à mesa)

### Build Plate Adhesion Type (Tipo de adesão)

O que é: Skirt, Brim ou Raft. Padrão: Brim na S5 com PLA. Quando mexer: Skirt para peças com base grande, Raft para casos extremos. Veja o Capítulo 7.

### Skirt Line Count (Linhas da saia)

O que é: quantas linhas o skirt desenha ao redor da peça. Padrão: 1. Quando mexer: suba para 2–3 se quiser mais purga do bico antes de começar a peça.

### Skirt Gap (Distância da saia)

O que é: a distância entre o skirt e a peça. Padrão: 3 mm. Quando mexer: desça para 2 mm se o skirt estiver longe demais para servir de teste de nivelamento.

### Skirt Minimum Length (Comprimento mínimo da saia)

O que é: o comprimento mínimo de filamento do skirt. Padrão: confira na sua tela. Quando mexer: suba para purgar mais material antes da peça.

### Brim Line Count (Linhas da aba)

O que é: quantas linhas o brim tem. Padrão: 20. Quando mexer: suba para 30 em peças altas ou que empenam; desça para 10 em peças com base grande.

### Brim Width (Largura da aba)

O que é: a largura total do brim. Padrão: 8,0 mm. Quando mexer: suba para 12–15 mm em peças que levantam os cantos; desça para 5 mm em peças que já grudam bem.

### Brim Gap (Espaço da aba)

O que é: o espaço entre o brim e a peça. Padrão: 0 mm (o brim gruda na peça). Quando mexer: suba para 0,1–0,2 mm se o brim estiver difícil de remover — o brim solta mais fácil, mas segura menos.

### Brim Only on Outside (Aba só por fora)

O que é: o brim só ao redor da peça, sem entrar em furos e cavidades. Padrão: confira na sua tela. Quando mexer: ligue para não ter brim dentro de furos.

### Raft Airgap (Distância de ar do raft)

O que é: o espaço entre o raft e a peça, que permite separar os dois. Padrão: 0,25 mm no perfil da S5 com PLA (o padrão da definição base é 0,3 mm). Quando mexer: suba para 0,3 mm se o raft grudar demais; desça para 0,2 mm se a peça soltar do raft durante a impressão.

### Raft Margin (Margem do raft)

O que é: quanto o raft avança além da peça. Padrão: 15 mm. Quando mexer: suba para 20 mm em peças que empenam muito.

### Raft Top Layers (Camadas do topo do raft)

O que é: quantas camadas sólidas o raft tem no topo. Padrão: confira na sua tela. Quando mexer: suba se a base da peça sair marcada pelo raft.

### Raft Base Thickness (Espessura da base do raft)

O que é: a espessura da primeira camada do raft. Padrão: confira na sua tela. Quando mexer: suba se o raft soltar da mesa.

## A.11 Mesh Fixes (Correções de malha)

### Union Overlapping Volumes (Unir volumes sobrepostos)

O que é: quando dois volumes do modelo se sobrepõem, o Cura trata como um sólido só. Padrão: ligado. Quando mexer: desligue se o modelo tiver partes que devem permanecer separadas (peças articuladas impressas juntas, por exemplo).

### Remove All Holes (Remover todos os furos)

O que é: fecha todos os furos do modelo. Padrão: desligado. Quando mexer: ligue em modelos com furos indesejados vindos de erro de modelagem.

### Extensive Stitching (Costura extensiva)

O que é: tenta fechar buracos na malha do modelo costurando as bordas. Padrão: desligado. Quando mexer: ligue quando o modelo tiver buracos e o fatiamento sair com falhas.

### Keep Disconnected Faces (Manter faces desconectadas)

O que é: mantém faces soltas do modelo em vez de descartá-las. Padrão: desligado. Quando mexer: ligue se partes do modelo sumirem no fatiamento.

### Maximum Resolution (Resolução máxima)

O que é: o nível de detalhe que o fatiador considera — curvas são aproximadas por segmentos, e este valor define o menor segmento. Padrão: confira na sua tela. Quando mexer: desça para mais detalhe em curvas (com mais tempo de fatiamento); suba para fatiar mais rápido modelos muito detalhados.

### Maximum Travel Resolution (Resolução máxima de viagem)

O que é: o mesmo, para os movimentos de viagem. Padrão: confira na sua tela. Quando mexer: junto com a resolução máxima.

### Maximum Deviation (Desvio máximo)

O que é: quanto a aproximação por segmentos pode se afastar da curva original. Padrão: confira na sua tela. Quando mexer: desça para curvas mais fiéis; suba para fatiar mais rápido.

## A.12 Special Modes (Modos especiais)

### Spiralize Outer Contour (Modo espiral)

O que é: imprime a peça como uma única parede contínua subindo em espiral, sem camadas, sem preenchimento e sem topo. Padrão: desligado. Quando mexer: para vasos e luminárias (Capítulo 13.3). Não combina com camadas adaptativas nem com suporte.

### Print Sequence (Sequência de impressão)

O que é: All at Once (todas as peças juntas, camada por camada) ou One at a Time (uma peça inteira por vez). Padrão: All at Once. Quando mexer: One at a Time para lotes de peças baixas (Capítulo 8.6).

### Surface Mode (Modo de superfície)

O que é: como o Cura trata modelos que são só uma superfície, sem volume fechado — imprime a superfície como parede (Surface) ou tenta fechar o volume (Normal). Padrão: Normal. Quando mexer: Surface para modelos de casca fina que o Cura insiste em tratar como sólidos.

### Slicing Tolerance (Tolerância de fatiamento)

O que é: como o fatiador decide o que está dentro e fora do modelo — Middle (no meio da linha), Inclusive (inclui tudo) ou Exclusive (exclui tudo). Padrão: Middle. Quando mexer: Inclusive se as paredes finas sumirem; Exclusive se as paredes saírem grossas demais.

### Jerk / Acceleration Control (Controle de jerk e aceleração)

O que é: liga o controle de aceleração e jerk no Cura, em vez de deixar para a impressora. Padrão: desligado. Quando mexer: contra ghosting (Capítulo 10.5).

## A.13 Experimental

### Fuzzy Skin (Pele difusa)

O que é: adiciona uma textura rugosa e aleatória à parede externa — a peça sai com uma superfície áspera, que esconde as linhas de camada e dá pegada. Padrão: desligado. Quando mexer: em peças que vão ser manuseadas (cabos, suportes) ou quando quiser esconder defeitos da parede. Os ajustes são a espessura e a densidade da textura.

### Wire Printing (Impressão de arame)

O que é: imprime a peça como uma estrutura de arame — só as bordas, sem paredes cheias. Padrão: desligado. Quando mexer: para peças decorativas leves e vazadas — o efeito é uma estrutura rendilhada.

### Coasting (Desaceleração no fim da linha)

O que é: o bico para de extrudar um pouco antes do fim da linha, deixando a pressão residual empurrar o material restante. Padrão: desligado. Quando mexer: contra bolhas no fim das linhas e contra stringing — o coasting reduz a pressão no bico antes da viagem.

### Coasting Volume (Volume de coasting)

O que é: quanto material o coasting deixa de extrudar. Padrão: confira na sua tela. Quando mexer: junto com o coasting — suba se as bolhas persistirem, desça se houver falhas no fim das linhas.

### Minimum Coasting Volume (Volume mínimo de coasting)

O que é: o volume mínimo para o coasting atuar. Padrão: confira na sua tela. Quando mexer: junto com o coasting.

### Wipe (Limpeza)

O que é: o bico "limpa" o material no fim de uma linha, movendo-se sem extrudar. Padrão: desligado. Quando mexer: contra stringing leve, combinado com a retração.

### Draft Shield (Escudo de rascunho)

O que é: imprime uma parede fina ao redor da peça, para protegê-la de correntes de ar. Padrão: desligado. Quando mexer: para ABS em ambiente com corrente de ar — o escudo segura o ar quente ao redor da peça.

### Infill Overhang Angle (Ângulo de balanço do preenchimento)

O que é: o ângulo a partir do qual o preenchimento precisa de suporte interno. Padrão: confira na sua tela. Quando mexer: raramente.

### Support Tree (Suporte em árvore — experimental)

O que é: nas versões anteriores, o suporte em árvore era experimental; na 5.14, é uma estrutura padrão (Capítulo 6.3). Quando mexer: escolha Tree no Support Structure — não procure mais na categoria Experimental.

### Slicing Tolerance (Tolerância — experimental em algumas versões)

O que é: veja a seção A.12. Em algumas versões, a tolerância de fatiamento fica em Experimental; na 5.14, está em Special Modes.

> **Atenção:** a categoria Experimental é, como o nome diz, experimental — os recursos podem mudar de lugar, mudar de nome ou sumir de uma versão para outra. Use-os quando precisar, mas não construa o seu fluxo de trabalho em cima deles. E nunca ligue dois recursos experimentais ao mesmo tempo sem testar: as interações entre eles são a parte menos testada do programa.

## A.14 Dual (Dupla extrusão)

### Prime Tower Enable (Torre de purga)

O que é: liga a torre de purga — uma torre impressa ao lado da peça onde o bico limpa o material ao trocar de extrusor. Padrão: desligado. Quando mexer: ligue sempre que usar os dois extrusores (dois materiais ou duas cores). Veja o Capítulo 6.8.

### Prime Tower Size (Tamanho da torre de purga)

O que é: o lado da base quadrada da torre. Padrão: 20 mm. Quando mexer: suba para 25–30 mm se a troca de material deixar resíduos na peça — torre maior limpa melhor; desça para 15 mm para economizar material em trocas simples.

### Prime Tower Minimum Volume (Volume mínimo da torre)

O que é: o volume mínimo de material purgado a cada troca. Padrão: confira na sua tela. Quando mexer: suba se a cor anterior contaminar a peça na troca.

### Prime Tower Position X / Y (Posição da torre)

O que é: onde a torre fica na mesa. Padrão: perto da peça, no canto. Quando mexer: afaste a torre da peça se ela interferir no caminho do bico, ou aproxime para economizar viagens.

### Prime Tower Flow (Fluxo da torre)

O que é: quanto material sai na torre. Padrão: 100%. Quando mexer: raramente — a torre não precisa de acabamento.

### Prime Tower Wipe (Limpeza na torre)

O que é: o bico limpa o excesso na torre antes de voltar para a peça. Padrão: confira na sua tela. Quando mexer: ligue se houver borrões de material na peça após as trocas.

### Support Extruder (Extrusor do suporte)

O que é: qual bico imprime o suporte. Padrão: o mesmo da peça. Quando mexer: escolha o extrusor 2 com PVA ou BVOH para suporte solúvel (Capítulo 6.9).

### Infill Extruder (Extrusor do preenchimento)

O que é: qual bico imprime o preenchimento. Padrão: o mesmo da peça. Quando mexer: em peças de dois materiais, o preenchimento pode ser impresso com o material mais barato — por exemplo, a casca em PLA colorido e o interior em PLA branco.

### Outer Wall Extruder (Extrusor da parede externa)

O que é: qual bico imprime a parede externa. Padrão: o mesmo da peça. Quando mexer: na impressão bicolor, a parede externa de cada parte usa o extrusor daquela parte — é assim que se faz uma peça com duas cores na superfície.

### Switch Extruder Retraction Amount (Retração na troca de extrusor)

O que é: quanto o filamento recua quando o bico é trocado. Padrão: confira na sua tela. Quando mexer: suba se houver vazamento do bico parado durante a impressão do outro material — o bico parado continua quente e o material vaza.

### Switch Extruder Retraction Speed (Velocidade da retração na troca)

O que é: a velocidade do recuo na troca de extrusor. Padrão: confira na sua tela. Quando mexer: junto com a quantidade de retração na troca.

### Nozzle Switch Retraction Distance (Distância de retração na troca de bico)

O que é: o recuo do filamento quando o cabeçote troca de bico. Padrão: confira na sua tela. Quando mexer: junto com os ajustes de troca de extrusor.

### Extruder Prime Position (Posição de purga do extrusor)

O que é: onde o bico faz a purga ao ser ativado. Padrão: confira na sua tela. Quando mexer: raramente — a posição padrão já evita a peça.

---

# Apêndice B — Glossário

**3MF (.3mf).** Formato de arquivo de projeto do Cura (e formato de modelo 3D). O `.3mf` guarda os modelos, suas posições na mesa, a impressora, o material, o perfil e os ajustes por modelo. É o formato para salvar o seu trabalho — o `.gcode` serve para imprimir, o `.3mf` serve para guardar.

**ABS (Acrilonitrila Butadieno Estireno).** Plástico de engenharia, resistente a calor e impacto, usado em peças mecânicas. Imprime a 240–250 °C, com mesa a 80–100 °C e sem ventilador. Empena fácil e exige ambiente fechado — a S5 tem volume aquecido para isso.

**Aceleração (Acceleration).** O quão rápido o bico ganha velocidade. Aceleração alta imprime mais rápido, mas vibra mais; aceleração baixa é mais precisa, mas mais lenta. Na S5, a aceleração da máquina é 3000 mm/s².

**Adesão à mesa (Build Plate Adhesion).** O quanto a primeira camada gruda na mesa. Skirt, brim e raft são as três estratégias do Cura (Capítulo 7).

**Altura de camada (Layer Height).** A espessura de cada camada impressa. 0,2 mm é o padrão de referência; 0,1 mm é mais detalhado e mais lento; 0,3 mm é mais rápido e mais grosso.

**Anisotropia.** A característica das peças impressas de serem fortes no plano da camada e fracas entre as camadas. A orientação da peça decide onde fica a fraqueza (Capítulo 5.4).

**AppImage.** Formato de distribuição de programas para Linux: um único arquivo executável que carrega todas as dependências. O Cura para Linux é distribuído oficialmente como AppImage.

**Balanço (Overhang).** Uma parte do modelo que avança para fora sem apoio por baixo. Até 50° em relação à vertical, imprime sem suporte; acima disso, precisa de suporte ou de uma orientação diferente.

**Bico (Nozzle).** A peça de metal por onde sai o filamento derretido. O diâmetro do bico (0,4 mm na S5 de referência) decide a largura da linha e o detalhe mínimo. Bicos AA são de uso geral; BB, para suporte solúvel; CC, para materiais com fibra.

**Bowden.** Sistema de extrusão em que o motor fica longe do bico e empurra o filamento por um tubo. A S5 usa Bowden — por isso a retração é longa (6,5 mm). O oposto é a extrusão direta (direct drive), em que o motor fica no cabeçote.

**Brim (Aba).** Uma aba de material impressa grudada na base da peça, aumentando a área de contato com a mesa. É a adesão padrão na S5 com PLA (Capítulo 7.3).

**Bridge (Ponte).** Um trecho de filamento impresso no ar, ligando dois pontos de apoio. O Cura imprime pontes devagar e com ventilação total.

**Build Plate (Mesa).** A superfície onde a peça é impressa. Na tela do Cura, é o retângulo com a grade; na impressora, é a mesa aquecida de vidro.

**BVOH.** Material de suporte solúvel em água, alternativa ao PVA — dissolve mais rápido e em água fria. Usado no segundo bico da S5.

**Camada (Layer).** Cada fatia horizontal do modelo. Uma peça de 20 mm com camadas de 0,15 mm tem 133 camadas.

**Canto (Corner).** A junção de duas paredes. Cantos afiados escondem a costura; cantos arredondados mostram mais as linhas de camada.

**Célula (Cell).** Cada unidade do padrão de preenchimento — por exemplo, cada quadrado da grade (Grid).

**Cold Pull.** Técnica de limpeza do bico: aquecer, empurrar filamento, esfriar e puxar com força, trazendo a sujeira grudada no filamento.

**Combing (Penteado).** O bico viaja por dentro da peça já impressa, em vez de em linha reta por cima dela, para o vazamento não aparecer. O padrão é "All" (Capítulo 10.3).

**Costura (Z Seam).** O ponto onde cada camada começa e termina — uma marquinha vertical na lateral da peça. O alinhamento da costura decide onde ela fica (Capítulo 4.6).

**CPE.** Plástico de engenharia (copoliéster), alternativa ao ABS com menos empenamento. Imprime a 240–260 °C.

**CuraEngine.** O motor de fatiamento do Cura — o programa que transforma o modelo em G-code. É de código aberto (AGPL-3.0) e é usado por outros fatiadores também.

**Delaminação.** A separação entre camadas — a peça abre como um folheado. Causada por temperatura baixa, ventilador forte ou altura de camada alta (Capítulo 11.5).

**Encolhimento (Shrinkage).** A contração do plástico ao esfriar. O PLA encolhe pouco (cerca de 0,2%); o ABS encolhe bem mais. A compensação de encolhimento ajusta o modelo para sair na medida certa.

**Extrusão direta (Direct Drive).** Sistema em que o motor do extrusor fica no cabeçote, junto ao bico. A retração é curta (0,5–2 mm). O oposto é o Bowden.

**Extrusor (Extruder).** O conjunto que empurra o filamento para o bico. Na S5 há dois extrusores (dois bicos). Não confunda com o bico: o extrusor empurra, o bico derrete e deposita.

**Fatiamento (Slicing).** O processo de cortar o modelo 3D em camadas e gerar o G-code. O botão Slice executa o fatiamento.

**Fatiador (Slicer).** O programa que fatia — o Cura, neste guia.

**Filamento (Filament).** O material de impressão em forma de fio, enrolado num rolo. PLA, PETG, ABS e TPU são os filamentos mais comuns.

**Flow (Fluxo).** Quanto material sai, em porcentagem do calculado. 100% é o padrão; 105% sai mais material; 95% sai menos.

**Fuzzy Skin (Pele difusa).** Recurso experimental que adiciona uma textura rugosa à parede externa, escondendo as linhas de camada.

**G-code.** O arquivo de texto com as instruções que a impressora executa — movimentos, temperaturas, velocidades. É o produto final do fatiamento.

**Ghosting / Ringing.** Ondulações repetidas na superfície, ao lado de detalhes, causadas por vibração (Capítulo 11.13).

**Griffin.** O sabor de G-code da UltiMaker — o dialeto de comandos que a S5 entende. Outros sabores comuns são Marlin e RepRap.

**Gyroid.** Padrão de preenchimento ondulado que resiste igualmente em todas as direções. É o preferido para peças funcionais.

**Infill (Preenchimento).** O interior da peça — o material que preenche o espaço entre as paredes. A densidade (15% no padrão) e o padrão (Grid, Triangles, Gyroid) decidem a resistência e o peso.

**Ironing (Alisamento).** Uma passada extra do bico quente sobre o topo, para alisar a superfície (Capítulo 4.7).

**Jerk.** O quão brusca é a mudança de direção do bico. Jerk alto é mais rápido e mais vibrante; jerk baixo é mais suave e mais preciso.

**Linha (Line).** Cada traço de filamento depositado pelo bico. Paredes, preenchimento e topo são feitos de linhas.

**Lightning (Relâmpago).** Estrutura de suporte mínima, em forma de raio — gasta pouco material e sai fácil (Capítulo 6.4).

**Mesa aquecida (Heated Bed).** A mesa da impressora com aquecimento. PLA usa 60 °C; ABS usa 80–100 °C. A mesa quente ajuda a primeira camada a grudar e evita empenamento.

**Modelo (Model).** O arquivo 3D (`.stl`, `.3mf`, `.obj`) que você abre no Cura para fatiar.

**Monitor.** O estágio do Cura que mostra as impressoras em rede e acompanha a impressão em andamento.

**Nylon (Poliamida).** Plástico de engenharia muito resistente, usado em engrenagens e peças mecânicas. Absorve umidade rápido — guarde seco.

**One at a Time (Um por vez).** Modo de impressão sequencial: imprime uma peça inteira por vez, em vez de todas juntas camada por camada (Capítulo 8.6).

**Overhang (Balanço).** Veja Balanço.

**Paint-on Supports (Suportes pintados).** Recurso da 5.14: pintar diretamente no modelo onde o suporte vai e onde não vai (Capítulo 6.5).

**Parede (Wall).** As linhas que formam a casca externa da peça. O número de paredes (padrão 2) é o ajuste que mais influencia a resistência.

**Pele (Skin).** As camadas sólidas do topo e da base da peça.

**Perfil de impressão (Print Profile).** O conjunto de ajustes de fatiamento — altura de camada, velocidade, paredes, suportes. O perfil Normal (0,15 mm) é a referência deste guia.

**PETG (Polietileno Tereftalato de Etileno Glicol).** Plástico funcional, resistente a calor e impacto, mais fácil que o ABS e mais forte que o PLA. Imprime a 230–240 °C.

**Pillowing.** O topo da peça com buracos, mostrando o preenchimento por baixo — como um travesseiro furado (Capítulo 11.9).

**PLA (Ácido Polilático).** O filamento mais comum e mais fácil — imprime a 200 °C, com mesa a 60 °C e ventilador em 100%. É o material de referência deste guia.

**Plater (Mesa).** Outro nome para a mesa virtual do Cura, usado em outros fatiadores.

**Preenchimento (Infill).** Veja Infill.

**Prepare.** O estágio do Cura onde se prepara a impressão — mesa, modelos e configurações.

**Preview.** O estágio do Cura que mostra a peça fatiada, camada por camada, antes de imprimir.

**Prime Tower (Torre de purga).** Uma torre impressa ao lado da peça, onde o bico limpa o material ao trocar de extrusor na dupla extrusão (Capítulo 6.8).

**PVA (Álcool Polivinílico).** Material de suporte solúvel em água, usado no segundo bico da S5. Dissolve em água morna.

**Raft (Jangada).** Uma base grossa impressa sob a peça inteira, para casos extremos de adesão (Capítulo 7.4).

**Recommended (Recomendado).** O modo de configuração simples do Cura, com poucos controles. O oposto é o Custom (Personalizado).

**Resfriamento (Cooling).** O ventilador que sopra ar sobre o material recém-depositado, endurecendo-o. Essencial para PLA e pontes; prejudicial para ABS.

**Retração (Retraction).** O recuo do filamento dentro do bico durante as viagens, para não vazar e formar fios. Na S5, 6,5 mm a 25 mm/s (Capítulo 10.3).

**Skirt (Saia).** Linhas impressas ao redor da peça, sem encostar nela, para preparar o bico (Capítulo 7.2).

**Spiralize (Modo espiral).** Modo especial que imprime a peça como uma única parede contínua subindo em espiral — para vasos e luminárias (Capítulo 13.3).

**STL (.stl).** O formato mais comum de modelo 3D — uma malha de triângulos que descreve a superfície da peça.

**Stringing.** Fios finos de plástico entre partes separadas da peça, como teia de aranha (Capítulo 11.1).

**Subextrusão.** Menos material saindo do que o necessário — linhas finas e falhadas (Capítulo 11.3).

**Sobre-extrusão.** Material demais saindo — peça "gorda", com excesso nas bordas (Capítulo 11.4).

**Suporte (Support).** Material impresso só para segurar partes suspensas do modelo, removido depois (Capítulo 6).

**Suporte em árvore (Tree Support).** Suporte que cresce como galhos de árvore, tocando a peça em poucos pontos (Capítulo 6.3).

**Tolerância.** A folga entre peças que encaixam. A folga certa para PLA na S5 é 0,2–0,3 mm para encaixes deslizantes (Capítulo 5.6).

**Topo (Top).** As camadas sólidas que fecham a parte de cima da peça.

**TPU (Poliuretano Termoplástico).** Filamento flexível — imprime peças que dobram: capas, juntas, pés. Imprime a 220–230 °C, com retração lenta.

**Travel (Viagem).** O movimento do bico sem depositar material — de um ponto a outro da peça. A velocidade de viagem na S5 é 120 mm/s.

**UltiMaker Connect.** O sistema da impressora que recebe trabalhos pela rede e permite acompanhar a impressão pelo Monitor.

**Volume de impressão (Build Volume).** O espaço máximo que a impressora consegue imprimir — 330 × 240 × 300 mm na S5.

**Warping.** Os cantos da peça levantando da mesa durante a impressão, por contração do material ao esfriar (Capítulo 11.2).

**Z Hop.** A elevação do bico durante as viagens, para não raspar na peça. Desligado por padrão; 1 mm quando ligado.

**Z Seam (Costura).** O ponto onde cada camada começa e termina (Capítulo 4.6).

**Aderência (Adhesion).** A força com que a primeira camada gruda na mesa. Aderência boa é a base de toda impressão bem-sucedida.

**Bico entupido (Clogged Nozzle).** O bico bloqueado por resíduo, poeira ou material degradado — o filamento não sai ou sai falhado (Capítulo 11.11).

**Calibração (Calibration).** O processo de ajustar a impressora e os parâmetros para que as medidas e o comportamento sejam os esperados — cubo de calibração, torre de temperatura, teste de retração.

**Cura (Cura).** O processo de endurecimento do material após a deposição — no caso da impressão FDM, o resfriamento do filamento derretido.

**Desmoldante (Release Agent).** Uma substância aplicada na mesa para a peça soltar mais fácil — a cola bastão funciona como desmoldante para PETG no vidro.

**FDM (Fused Deposition Modeling).** A tecnologia de impressão 3D que deposita filamento derretido camada por camada. É a tecnologia da S5 e de quase todas as impressoras domésticas.

**Filamento flexível (Flexible Filament).** Filamento que dobra depois de impresso — TPU é o exemplo mais comum.

**Gantry.** A estrutura que move o cabeçote de impressão nos eixos X e Z. Na S5, o gantry é a ponte que carrega os dois bicos.

**Hotend.** O conjunto que derrete o filamento — bloco aquecedor, bico e dissipador. É a parte quente da impressora.

**Lixa (Sanding).** O acabamento manual com lixa para tirar marcas de suporte, costura e linhas de camada. Lixa 220–400 para PLA; lixa úmida dá acabamento melhor.

**Mesa de vidro (Glass Bed).** A mesa da S5 — plana, lisa e fácil de limpar. O PETG pode arrancar lascas do vidro; use cola bastão como desmoldante.

**Microadesão (Micro-adhesion).** A pequena adesão entre partes móveis impressas juntas (como as articulações de um brinquedo) — a primeira movimentação quebra essa adesão e libera a junta.

**Nivelamento (Bed Levelling).** O ajuste da distância entre o bico e a mesa em toda a área de impressão. A S5 tem nivelamento automático — rode-o sempre que a primeira camada falhar.

**Pausa (Pause).** A interrupção temporária da impressão — para trocar o filamento, por exemplo. O Monitor permite pausar e retomar.

**Pós-processamento (Post-Processing).** Scripts que modificam o G-code depois do fatiamento — por exemplo, mudar a temperatura numa altura específica (para torres de temperatura) ou pausar numa camada (para trocar o filamento).

**Prime (Purga).** A extrusão de material para limpar o bico antes de começar a imprimir — o skirt e a torre de purga são formas de purga.

**Rolo (Spool).** O carretel com o filamento enrolado. Um rolo padrão tem 750 g ou 1 kg.

**Temperatura de transição vítrea (Glass Transition Temperature).** A temperatura em que o plástico amolece — para o PLA, cerca de 60 °C. É por isso que peças de PLA deformam no sol ou com água quente.

**Vazamento (Oozing).** O filamento derretido escorrendo do bico parado — a causa do stringing.

**Ventilador de resfriamento (Part Cooling Fan).** O ventilador que sopra ar sobre a peça recém-impressa, endurecendo o material. Não confunda com o ventilador do hotend, que esfria o dissipador e nunca desliga.

**Volume aquecido (Heated Build Volume).** O volume fechado e aquecido da S5, que mantém o ar ao redor da peça quente — essencial para ABS e nylon.

---

# Apêndice C — Menus e atalhos

## C.1 Menus principais

### Menu File (Arquivo)

| Comando | O que faz |
|---|---|
| Open File(s) | Abre um modelo (`.stl`, `.3mf`, `.obj`) |
| Open Project | Abre um projeto `.3mf` salvo |
| Save Project | Salva o projeto `.3mf` com modelos e ajustes |
| Save Project As | Salva o projeto com outro nome |
| Export | Exporta o modelo selecionado como `.stl` ou `.3mf` |
| Slice | Fatia o modelo (o mesmo que o botão Slice) |
| Save G-code | Salva o G-code gerado |
| Print via Network | Envia o trabalho para uma impressora em rede |
| Recent Files | Lista os arquivos abertos recentemente |
| Quit | Fecha o programa |

### Menu Edit (Editar)

| Comando | O que faz |
|---|---|
| Undo | Desfaz a última ação |
| Redo | Refaz a última ação desfeita |
| Select All Models | Seleciona todos os modelos na mesa |
| Arrange All Models | Organiza todos os modelos sem sobreposição |
| Delete Selected Model | Apaga o modelo selecionado |
| Multiply Selected Model | Cria cópias do modelo selecionado |
| Center Selected Model | Centraliza o modelo selecionado |
| Preferences | Abre as preferências do programa |

### Menu View (Ver)

| Comando | O que faz |
|---|---|
| Top / Front / Left / Right | Coloca a câmera na vista escolhida |
| Isometric | Coloca a câmera em perspectiva isométrica |
| Zoom In / Zoom Out | Aproxima ou afasta a vista |
| Reset Camera | Volta a vista inicial |
| Show Wireframe | Mostra o modelo como malha de arame |
| Show Overhang | Destaca os balanços do modelo em cores |

### Menu Settings (Configurações)

| Comando | O que faz |
|---|---|
| Printer → Add Printer | Abre o assistente de adição de impressora |
| Printer → Manage Printers | Gerencia as impressoras cadastradas |
| Material → Manage Materials | Gerencia os materiais cadastrados |
| Profile → Create / Update / Export / Import | Gerencia os perfis de impressão |
| Configure Setting Visibility | Escolhe quais parâmetros aparecem no painel |
| Preferences | Abre as preferências do programa |

### Menu Extensions (Extensões)

| Comando | O que faz |
|---|---|
| Marketplace | Abre a loja de plugins |
| Installed Plugins | Lista os plugins instalados |
| Post-Processing | Scripts que modificam o G-code gerado (por exemplo, mudar a temperatura numa altura específica) |

### Menu Help (Ajuda)

| Comando | O que faz |
|---|---|
| Show First Run Wizard | Reabre o assistente inicial |
| Report a Bug | Abre a página de reporte de problemas no GitHub |
| About | Mostra a versão do Cura |
| Check for Updates | Verifica se há versão nova |

## C.2 Atalhos de teclado

No Mac, troque `Ctrl` por `Cmd` em todos os atalhos. As letras são iguais nos três sistemas.

| Atalho | O que faz |
|---|---|
| `Ctrl + O` | Abrir arquivo |
| `Ctrl + S` | Salvar projeto `.3mf` |
| `Ctrl + Shift + S` | Salvar projeto com outro nome |
| `Ctrl + Z` | Desfazer |
| `Ctrl + Y` ou `Ctrl + Shift + Z` | Refazer |
| `Ctrl + A` | Selecionar todos os modelos |
| `Ctrl + Shift + A` | Organizar todos os modelos na mesa |
| `Ctrl + D` | Duplicar o modelo selecionado |
| `Delete` | Apagar o modelo selecionado |
| `Ctrl + 1` | Estágio Prepare |
| `Ctrl + 2` | Estágio Preview |
| `Ctrl + 3` | Estágio Monitor |
| `M` | Ferramenta Move (Mover) |
| `R` | Ferramenta Rotate (Girar) |
| `S` | Ferramenta Scale (Escalar) |
| `T` | Ferramenta Mirror (Espelhar) |
| `F` | Centralizar a vista no modelo selecionado |
| `Ctrl + 0` | Voltar a vista inicial |
| `Ctrl + +` / `Ctrl + -` | Zoom in / zoom out |
| `Ctrl + P` | Imprimir (enviar para a impressora, quando disponível) |
| `Ctrl + Q` | Sair do programa |
| `Setas do teclado` | Mover o modelo selecionado em passos pequenos |
| `Shift + Setas` | Mover o modelo selecionado em passos grandes |
| `Espaço` (com modelo selecionado) | Alternar a seleção do modelo |

## C.3 Atalhos do mouse

| Ação | O que faz |
|---|---|
| Botão esquerdo + arrastar | Selecionar ou mover o modelo (com a ferramenta Move) |
| Botão direito + arrastar | Girar a vista |
| Botão do meio + arrastar | Mover a vista (pan) |
| Rodinha | Zoom |
| Duplo clique num modelo | Selecionar o modelo |
| Botão direito num modelo | Abrir o menu de contexto |
| Arrastar arquivo para a janela | Abrir o modelo |

## C.4 Os menus de contexto e a barra de ferramentas

### Menu de contexto do modelo (botão direito sobre um modelo)

| Comando | O que faz |
|---|---|
| Center Selected Model | Centraliza o modelo na mesa |
| Arrange All Models | Organiza todos os modelos sem sobreposição |
| Multiply Selected Model | Cria cópias do modelo |
| Delete Selected Model | Apaga o modelo |
| Set Per-Model Settings | Abre as configurações por modelo |
| Group Models / Ungroup Models | Agrupa ou desagrupa modelos |
| Merge Models | Funde modelos sobrepostos num só |

### Menu de contexto da mesa (botão direito na área vazia)

| Comando | O que faz |
|---|---|
| Open File(s) | Abre um modelo |
| Arrange All Models | Organiza todos os modelos |
| Select All Models | Seleciona todos os modelos |
| Clear Build Plate | Remove todos os modelos da mesa |

### Barra de ferramentas de objeto (canto inferior esquerdo, com modelo selecionado)

| Ferramenta | Atalho | O que faz |
|---|---|---|
| Move | `M` | Move o modelo |
| Rotate | `R` | Gira o modelo |
| Scale | `S` | Escala o modelo |
| Mirror | `T` | Espelha o modelo |
| Support painting | — | Pinta regiões de suporte (novidade da 5.14) |
| Per-Model Settings | — | Configurações só para o modelo selecionado |

### Barra de estágios (topo da janela)

| Botão | Atalho | O que faz |
|---|---|---|
| Prepare | `Ctrl + 1` | Prepara a impressão |
| Preview | `Ctrl + 2` | Mostra a peça fatiada |
| Monitor | `Ctrl + 3` | Acompanha a impressão em rede |
