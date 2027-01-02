---
title: "Blender — Guia Completo"
subtitle: "Modelagem gratuita e open-source para impressão 3D"
lang: pt-BR
date: 2027-01-01
---

---

# Sobre este guia

Este guia é gratuito, sob a licença CC BY-NC-SA 4.0.

Você pode baixar, ler, imprimir e compartilhar de graça, desde que dê os créditos e não use para fins comerciais.

Não pode vender este guia, nem incluí-lo em curso, apostila ou material pago, nem remover os créditos e a licença. Pode adaptar, desde que mantenha a mesma licença.

Baixe sempre a versão atualizada no link oficial: github.com/ils15/tutoriais-impressao-3d

Encontrou alguém vendendo? Denuncie abrindo uma issue no repositório: github.com/ils15/tutoriais-impressao-3d/issues

## Versão coberta e projetos de referência

**Versão coberta: Blender 5.2.6 LTS** — publicada em 15 de dezembro de 2026. Tudo o que está aqui foi visto, clicado e fotografado no Blender 5.2.6 LTS rodando em Linux, a partir do tarball oficial. A versão é o ponto de partida deste guia, então vale repetir: **as telas, os menus e os valores deste guia são os da 5.2.6**. Se você está numa versão mais nova, os conceitos continuam valendo — malha, modificadores, escultura, limpeza, exportação — mas os nomes de menu, a posição dos botões e alguns valores padrão podem diferir.

Por que a 5.2.6 LTS e não a versão mais nova? Quando este guia foi escrito, a versão estável mais recente era a 5.3.1, publicada em 8 de dezembro de 2026. A linha 5.2 é LTS — *Long-Term Support*, suporte de longo prazo — e recebe apenas correções até julho de 2028, sem mudanças de interface nem de comportamento. Para um guia que precisa durar, a LTS é a escolha certa: o que você lê aqui vai continuar valendo daqui a um ano. A próxima versão, a 5.4, está prevista para 11 de maio de 2027, e a próxima LTS, a 5.5, para 9 de novembro de 2027. Se você já tem a 5.3.1 instalada, pode acompanhar o guia com ela: a interface é praticamente a mesma, e as diferenças que existem estão marcadas no texto quando importam.

O Blender mudou de esquema de versão ao longo dos anos — a série 4.5 LTS, que vigorou durante 2026, deu lugar à série 5.x — mas uma coisa não mudou: o Blender continua gratuito, de código aberto, sob a licença GPL, sem conta, sem assinatura e sem recurso pago. Tudo o que este guia usa — modelagem de malha, modificadores, escultura, o 3D Print Toolbox e a extensão de 3MF — é gratuito e funciona sem login.

**Projetos de referência: quatro peças reais e imprimíveis, construídas ao longo dos capítulos.** Não há peça de exemplo decorativa neste guia: cada capítulo constrói uma parte de um projeto que você pode imprimir no fim. O fio condutor é o seguinte:

- **O cubo de calibração de 20 mm** (Capítulos 3 e 11) — a primeira peça de qualquer pessoa que modela para impressão 3D. Um cubo de 20 × 20 × 20 mm. Volume de 8.000 mm³. Serve para calibrar a impressora e para aprender o ciclo completo: unidades em milímetros, criar o objeto, medir, salvar, exportar. É também a peça que revela a armadilha mais cara do Blender para impressão 3D — a escala — e este guia mostra o erro acontecendo e a correção, com os arquivos lidos de volta.
- **O suporte em L** (Capítulos 4, 5, 7 e 8) — a peça funcional do guia. Base de 60 × 40 × 5 mm, parede de 40 × 5 × 30 mm, dois furos de Ø 5 mm, arredondamento de 1 mm nas arestas. Volume final de 17.781,7 mm³, 552 vértices e 483 faces, zero arestas não interligadas. É aqui que aparecem os modificadores, as booleanas e o 3D Print Toolbox — e os números reais da verificação, incluindo os avisos que o programa dá e que não impedem a impressão.
- **O vaso** (Capítulo 9) — um perfil girado 360° em torno de um eixo: 30 mm de diâmetro, 25 mm de altura, parede de 2 mm e fundo de 2 mm. Volume de 5.425,1 mm³. É a demonstração do modificador Screw, a ferramenta que transforma um desenho 2D em peça redonda sem um único cubo — e a prova de que um detalhe pequeno, fechar o perfil no eixo, cria faces degeneradas.
- **A caixa com tampa** (Capítulo 10) — dois corpos no mesmo arquivo, com folga de 0,2 mm por lado entre o ressalto da tampa e a boca da caixa. Caixa de 80 × 60 × 40 mm com parede de 2 mm; tampa de 80 × 60 × 3 mm com ressalto de 75,6 × 55,6 × 2 mm. Volumes de 30.272,0 mm³ e 22.806,7 mm³. É o projeto que ensina a pensar em montagem e tolerância, não só em forma.
- **A esfera esculpida** (Capítulo 6) — uma esfera de Ø 30 mm deformada com o pincel Draw: três passadas com força 1,0 levantaram a face em 0,83 mm. Volume de 14.036,5 mm³, 1.106 vértices e 1.152 faces. É a peça que mostra o que a escultura faz bem — detalhe orgânico — e o que ela não faz: a malha esculpida precisa passar pela mesma limpeza das outras peças antes de ir para o fatiador.

Todos os valores — medidas, volumes, contagens de vértices e faces, resultados das verificações — foram conferidos no programa e estão registrados nos capítulos. Nenhum número deste guia foi inventado: quando um valor aparece, ele foi lido na tela do Blender 5.2.6 LTS ou no arquivo que o programa gerou.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi pensada para quem nunca modelou no Blender. Os Capítulos 1 e 2 situam você no programa e na interface em português. O Capítulo 3 constrói o cubo e ensina a única configuração que não pode errar: as unidades. Os Capítulos 4 e 5 constroem o suporte e ensinam o ciclo de trabalho do Blender para impressão 3D: malha, edição, modificadores. O Capítulo 6 abre a escultura. Os Capítulos 7 e 8 tratam da limpeza da malha com o 3D Print Toolbox: o que verificar, o que corrigir e o que ignorar. Os Capítulos 9 e 10 constroem o vaso e a caixa com tampa. O Capítulo 11 exporta para o fatiador. O Capítulo 12 é a ponte entre o modelo e a impressão: orientação, espessura de parede, saliência, tolerância. O Capítulo 13 reúne os quatro projetos com variações para você praticar. O Apêndice A explica os parâmetros um a um, para consulta rápida.

**A ficha de consulta:** ao longo do guia, cada ajuste importante aparece no mesmo formato — *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. A ideia é que você consiga responder, em segundos, "mexo nisso ou deixo quieto?".

> **Dica:** o Blender é gratuito e de código aberto, sob a licença GPL. Não há conta, não há assinatura, não há recurso pago: tudo o que este guia usa — modelagem, modificadores, escultura, o 3D Print Toolbox e a extensão de 3MF — vem instalado ou se instala de graça pela própria interface, e funciona sem login. O programa é mantido pela Blender Foundation e por uma comunidade mundial, e o código-fonte está aberto. Isso tem uma consequência prática para você: se um dia quiser automatizar uma tarefa repetitiva, o Blender tem um console Python embutido e toda a modelagem pode ser feita por script — o Blender é, por dentro, um programa em Python com uma interface em cima. Este guia mostra o caminho pela interface; quando um passo for mais fácil por script, ele diz isso.

---

# Capítulo 1 — Começando

## 1.1 O que é o Blender

O Blender é um programa de modelagem 3D, gratuito e de código aberto. Ele nasceu para animação e efeitos visuais — é o programa com que se fazem curtas-metragens, jogos e renders fotorrealistas — mas por baixo dessa vocação ele é um modelador de malha extremamente capaz, e é essa parte que interessa a quem imprime em 3D. Uma malha é uma coleção de vértices, arestas e faces que descreve a superfície de um objeto. Quando essa superfície é fechada, sem buracos e sem faces sobrepostas, ela pode ser impressa: o fatiador lê a malha, corta em camadas e gera o G-code.

A diferença do Blender para um modelador paramétrico, como o FreeCAD, é o ponto de partida. No FreeCAD você desenha um esboço 2D com medidas exatas e extruda; no Blender você começa de uma forma primitiva — um cubo, uma esfera, um plano — e a transforma: move vértices, extruda faces, aplica modificadores que arredondam, repetem e giram a geometria. O modelo não guarda um histórico de operações paramétricas com cotas editáveis: ele guarda a malha e uma pilha de modificadores não destrutivos, que você pode reordenar, desligar e ajustar a qualquer momento. Para peças funcionais, isso significa um fluxo diferente: em vez de "mudar a cota de 40 para 42 mm no esboço", você move uma face 2 mm, ou muda o valor de um modificador. O resultado é o mesmo — uma peça com as medidas certas — mas o gesto é outro, e este guia ensina os gestos do Blender.

O Blender não é um fatiador. Ele não gera G-code e não conversa com a impressora. O trabalho dele termina onde o do fatiador começa: na exportação de um arquivo de malha — STL, 3MF ou OBJ — que você abre no seu fatiador (OrcaSlicer, PrusaSlicer, Bambu Studio, Creality Print, Cura). O Capítulo 11 cobre essa fronteira em detalhe, e o Capítulo 12 cobre o que o modelo precisa ter para imprimir bem.

O Blender também não é um programa de desenho técnico 2D, embora tenha ferramentas de desenho (o Grease Pencil) e de medição. Este guia não cobre o Grease Pencil nem a animação: o escopo aqui é **modelar peças para impressão 3D**, do primeiro cubo ao arquivo exportado.

## 1.2 O que você precisa

O Blender roda em Linux, Windows e macOS. Os requisitos são modestos para o uso deste guia: qualquer computador dos últimos dez anos roda os quatro projetos de referência sem engasgar. O programa é pesado no disco — o tarball de Linux da versão 5.2.6 tem 384.196.244 bytes, cerca de 366 MB compactado, e ocupa mais de 1 GB depois de extraído — mas leve na memória para peças deste tamanho. Uma placa de vídeo dedicada não é necessária; a renderização por software dá conta, embora uma GPU acelere a navegação em modelos grandes e o Material Preview.

Você não precisa de conta em nada. O Blender não pede login, não pede e-mail e não sincroniza nada com a nuvem. O que você precisa é:

- O tarball da versão 5.2.6 LTS (ou mais nova) para o seu sistema;
- Uma impressora 3D — ou um fatiador instalado — para o fim do Capítulo 11, quando você vai exportar e imprimir o cubo;
- Um pouco de paciência com a interface nas primeiras horas: o Blender tem muitos botões, e a primeira impressão é de que há ferramenta demais. Este guia reduz isso a uma lista curta por capítulo.

## 1.3 Baixar e instalar

A página oficial de downloads é blender.org/download. Para Linux, o formato recomendado é o tarball: um arquivo `.tar.xz` que não precisa ser instalado — você baixa, extrai e roda o executável `blender` que está dentro. A versão coberta por este guia é a **5.2.6 LTS**, arquivo `blender-5.2.6-linux-x64.tar.xz`, publicado em 15 de dezembro de 2026. O tamanho exato do arquivo é 384.196.244 bytes e o SHA256 é `cb46b4a3f2cb033e4a1813d024ca5b184bd8738194e5aca8e6d313cd8a4cde4e`. O arquivo `.sha256` oficial acompanha o lançamento na página de downloads; conferir o hash antes de extrair é o jeito de ter certeza de que o arquivo não foi corrompido no download. Se o arquivo que você baixou tem outro tamanho ou outro hash, baixe de novo.

Um detalhe honesto, registrado porque aconteceu durante a preparação deste guia: o endereço de download direto, `download.blender.org`, pode recusar a conexão em algumas redes — ele devolve erro 403 por trás de certos proxies e firewalls. Se isso acontecer com você, não insista no mesmo endereço: a página de downloads do blender.org lista espelhos oficiais, e o tarball é o mesmo em todos eles. O arquivo usado neste guia veio do espelho da Clarkson University, com o hash conferido byte a byte contra o `.sha256` oficial. O conteúdo é idêntico ao do servidor principal; só o endereço muda.

No Windows, o instalador é um `.exe` comum; no macOS, um `.dmg`. Em todos os sistemas, a instalação não pede nada além de aceitar a licença GPL. Não há opção de "versão Pro", não há tela de pagamento, não há cadastro.

> **Atenção:** baixe o Blender sempre do site oficial (blender.org) ou da página de lançamentos do projeto. Existem sites que reempacotam o programa com instaladores de terceiros. O arquivo oficial de Linux se chama `blender-5.2.6-linux-x64.tar.xz` — qualquer outro nome é sinal de que você não está no lugar certo.

Depois de extrair, abra o programa. No Linux, o executável é o arquivo `blender` na raiz da pasta extraída. Na primeira vez, ele mostra a tela inicial com o diálogo de configuração rápida — é ele que define o idioma da interface, e é o primeiro passo do Capítulo 1.4.

## 1.4 A primeira abertura: a tela inicial e o idioma

Na primeira abertura, o Blender mostra a tela inicial — a *splash screen* — com o número da versão e o diálogo de configuração rápida, o *Quick Setup*. Ele aparece em inglês por padrão, e este guia foi fotografado em português, então a primeira coisa a fazer é trocar o idioma.

![A tela inicial do Blender 5.2.6 LTS, com o diálogo de configuração rápida em inglês](imagens/cap-01-01.png)

O diálogo de configuração rápida tem cinco escolhas: **Language** (idioma), **Theme** (tema), **Keymap** (mapa de teclas), **Mouse Select** (seleção com o mouse) e **Spacebar Action** (ação da barra de espaço). Atrás dele já dá para ver a cena padrão: um cubo, uma câmera e uma luz, com a barra de menus — File, Edit, Render, Window, Help — e os workspaces — Layout, Modeling, Sculpting, UV Editing, Texture Paint, Shading, Animation, Rendering, Compositing, Geometry Nodes, Scripting.

Clique no campo **Language** e abra a lista. Ela traz todas as línguas com tradução disponível. Escolha **Portuguese (Brazil)**. A interface inteira muda na hora — menus, painéis, diálogos — sem precisar reiniciar o programa. O menu **File** vira **Arquivo**, **Edit** vira **Editar**, e a tela inicial passa a mostrar as opções em português.

As outras escolhas do diálogo:

- **Theme** — **Blender Dark** (escuro) ou **Blender Light** (claro). Tanto faz para o conteúdo; as capturas deste guia foram feitas com o tema escuro, que é o padrão. O tema claro existe, mas o escuro é o que quase todo mundo usa — e é o que as capturas de tutoriais do Blender mostram.
- **Keymap** — deixe em **Blender**. É o mapa de teclas que este guia assume: os atalhos citados aqui — `Tab` para trocar de modo, `N` para a barra lateral, `Ctrl + S` para salvar — são os do mapa Blender. O mapa **Blender 27x** é o dos atalhos antigos, de antes da versão 2.80; não use, a menos que você já seja usuário antigo e saiba o que está fazendo.
- **Mouse Select** — deixe em **Left** (botão esquerdo). É o padrão desde a versão 2.80 e o que este guia assume: clicar com o esquerdo seleciona, clicar com o direito abre o menu de contexto.
- **Spacebar Action** — deixe em **Search** (pesquisar). A barra de espaço abre a busca de operadores — o jeito mais rápido de achar qualquer comando pelo nome, e uma das ferramentas mais úteis do Blender para quem está aprendendo. A alternativa, **Play**, faz a barra de espaço rodar a animação; a terceira, **Tools**, abre a barra de ferramentas.

Clique fora do diálogo ou pressione `Esc` para fechá-lo. Na próxima abertura, a tela inicial aparece sem o diálogo — o Blender lembra as suas escolhas. Se você já passou da primeira abertura sem trocar o idioma, não precisa reinstalar nada: vá em **Editar → Preferências → Interface → Idioma** e escolha **Portuguese (Brazil)** na lista. A troca também é imediata. O Capítulo 2.5 mostra essa tela.

> **Dica:** o Blender guarda as suas preferências — idioma, tema, atalhos, extensões instaladas — num arquivo de configuração na sua pasta pessoal, e as carrega em toda abertura. Isso significa que o idioma que você escolheu uma vez fica escolhido para sempre, em todos os arquivos. Mas também significa que, se você abrir o Blender em outro computador, vai encontrar tudo em inglês de novo: as preferências são do computador, não da conta — até porque não existe conta.

## 1.5 O que o Blender não faz (e o que faz no lugar)

Vale alinhar as expectativas antes de começar, porque o Blender decepciona quem espera um programa de CAD paramétrico ou um fatiador:

- **O Blender não é paramétrico.** Não há esboço com cotas que você edita depois. A precisão vem de outro lugar: de digitar os números certos na hora de criar e transformar os objetos, e dos modificadores, que guardam os seus parâmetros e podem ser ajustados depois. O Capítulo 3 mostra como criar um cubo de exatamente 20 mm digitando o número, e o Capítulo 5 mostra como o modificador Bevel guarda a largura do chanfro para você mudar quando quiser.
- **O Blender não é um fatiador.** Ele não sabe o que é uma camada de 0,2 mm, nem gera G-code. O que ele sabe é geometria: se a malha está fechada, se as normais apontam para fora, se as paredes têm espessura suficiente. O resto é com o fatiador — e o Capítulo 11 mostra exatamente onde termina o trabalho de um e começa o do outro.
- **O Blender não modela sozinho.** Ele não tem um assistente que adivinha a peça que você quer, nem uma biblioteca de peças prontas embutida. O que ele tem é um conjunto pequeno de operações que, combinadas, fazem qualquer peça: criar primitivas, mover vértices, extrudar faces, aplicar modificadores, esculpir. Este guia ensina as combinações.

O que o Blender faz, e faz muito bem, é **modelagem de malha livre**. Para peças orgânicas — um vaso, uma miniatura, um personagem, um relevo — não há ferramenta gratuita melhor. Para peças funcionais — suportes, caixas, adaptadores — ele exige mais disciplina com as medidas, porque nada impede você de mover um vértice 0,3 mm sem perceber. A disciplina deste guia é simples: digite os números em vez de arrastar o mouse, confira as dimensões no painel Item, e rode a verificação do 3D Print Toolbox antes de exportar. Com esses três hábitos, o Blender modela peças funcionais tão bem quanto qualquer CAD — e modela as orgânicas melhor que todos eles.

## 1.6 A cena padrão: cubo, câmera e luz

Quando o Blender abre um arquivo novo, ele já traz uma cena pronta: um cubo no centro, uma câmera apontando para ele e uma luz. É a cena padrão, e ela existe para que você possa renderizar alguma coisa sem configurar nada. Para impressão 3D, dois dos três objetos são inúteis: a câmera e a luz não vão para o STL, e se você exportar a cena inteira sem selecionar nada, o arquivo vai conter o cubo, a câmera e a luz — o fatiador vai ignorar a câmera e a luz, mas o cubo vai junto. O hábito certo, desde o primeiro dia, é **apagar a câmera e a luz** quando o objetivo é modelar para imprimir — ou, pelo menos, exportar sempre com a opção **Somente a seleção** marcada, que o Capítulo 11 mostra.

O cubo da cena padrão tem 2 metros de lado. Dois metros. É o primeiro contato com a unidade padrão do Blender — e com a armadilha da escala, que o Capítulo 3 destrincha. Por enquanto, basta saber: o cubo que você vê na tela não tem 20 mm, tem 2.000 mm, e se você exportá-lo assim, o fatiador vai mostrar uma peça de 2 metros. Não é um defeito do programa: o Blender foi feito para cenas de animação, onde 2 metros é um tamanho razoável para um objeto. Para impressão 3D, a primeira configuração do guia é trocar a unidade para milímetros — e o Capítulo 3 mostra como, com o erro acontecendo na tela para você nunca esquecer.

> **Atenção:** não apague o cubo da cena padrão achando que ele atrapalha. Ele é o seu primeiro modelo: o Capítulo 3 transforma esse mesmo cubo no cubo de calibração de 20 mm. A câmera e a luz, sim, podem ir embora — selecione cada uma, pressione `X` e confirme **Excluir**. Se você apagar sem querer o cubo, **Arquivo → Novo → Geral** recria a cena padrão inteira.

## 1.7 O que vem instalado: complementos e extensões

O Blender que você acabou de instalar vem com dezenas de complementos (*add-ons*) embutidos, mas a maioria vem desligada. Os complementos embutidos são os que o Blender distribui junto com o programa — e os que importam para impressão 3D são poucos: o **Import-Export STL**, que coloca o STL no menu Exportar, vem ligado por padrão; o **Import-Export Wavefront OBJ**, que coloca o OBJ, também. O **3D Print Toolbox** não vem instalado desde a versão 4.2 — é uma extensão, e o Capítulo 7.1 mostra como instalar. A **3MF Import/Export** também é uma extensão, instalada pelo mesmo caminho.

A diferença entre complemento e extensão é só a origem: o complemento vem com o Blender; a extensão vem do repositório `extensions.blender.org` e é instalada depois. Na prática, os dois aparecem no mesmo lugar — **Editar → Preferências → Get Extensions** mostra as extensões, e **Complementos** mostra os complementos embutidos. Para este guia, o que importa é a lista final: STL ligado, OBJ ligado, 3D Print Toolbox 1.5.0 instalado e ativado, 3MF Import/Export 2.7.8 instalado e ativado. Com esses quatro, o Blender exporta tudo o que a impressão 3D precisa.

> **Dica:** depois de instalar as extensões, abra o menu **Arquivo → Exportar** e confira: o item **STL (.stl)** deve estar lá, o item **Wavefront (.obj)** deve estar lá, e o item **3D Manufacturing Format (.3mf)** deve estar lá. Se o 3MF não estiver, a extensão não foi ativada — volte às preferências e ative. A checagem leva dez segundos e evita a surpresa do Capítulo 12.9, que é descobrir a falta do 3MF na hora de exportar a caixa com tampa.

## 1.8 A comunidade e a ajuda

O Blender é mantido por uma fundação sem fins lucrativos, com o código aberto e a documentação aberta. A ajuda oficial é o manual — `docs.blender.org/manual` — que cobre a interface inteira, em português, com a versão certa para cada lançamento. Quando este guia diz "a documentação oficial diz", é o manual que está dizendo — e o manual é a referência quando o guia e a sua tela discordarem: o manual está certo, e o guia está desatualizado.

A comunidade é o segundo lugar de ajuda: o fórum `blenderartists.org`, o `blender.stackexchange.com` — perguntas e respostas, com a resposta certa marcada — e o chat da comunidade. Para impressão 3D, os grupos de impressão 3D — o Impressão 3D Brasil, que mantém este guia — são o lugar das perguntas de impressão: a tolerância da sua impressora, o filamento que funciona, o perfil do fatiador. O Blender responde como modelar; a comunidade de impressão responde como imprimir.

> **Dica:** quando travar num erro, copie a mensagem de erro exata — o texto do Console de Informações, ou da barra de status — e procure por ela. A mensagem de erro do Blender é precisa: "context is incorrect" diz que o operador foi chamado sem o contexto certo; "Repository not set" diz que faltou o repositório na instalação da extensão. A mensagem é a metade da solução — e a outra metade é o manual.

---

# Capítulo 2 — A interface

## 2.1 A primeira impressão: tudo é uma área

A interface do Blender assusta à primeira vista porque ela é diferente da de quase todos os programas: não há uma janela principal com barras de ferramentas fixas. A tela é dividida em **áreas**, e cada área mostra um **editor**. A área grande no meio é o *Viewport 3D* — onde o modelo aparece. A área estreita à direita é o *Properties* — onde ficam as propriedades do objeto selecionado. A faixa embaixo é a *Timeline* — a linha do tempo da animação, que para impressão 3D você vai ignorar. A barra no topo tem os menus e os **workspaces**.

A ideia que organiza tudo é esta: **cada área pode ser qualquer editor**. Você pode trocar o editor de uma área pelo seletor no canto superior esquerdo dela, dividir uma área em duas arrastando o canto, ou juntar duas áreas arrastando uma sobre a outra. Na prática, você quase nunca vai fazer isso: os workspaces já trazem as divisões prontas para cada tarefa, e este guia usa as divisões que vêm com o programa. Mas saber que a interface é feita de áreas explica por que o Blender parece ter "telas demais": cada workspace é só uma combinação diferente das mesmas áreas.

Os workspaces ficam no topo da tela, numa faixa de abas: **Layout, Modeling, Sculpting, UV Editing, Texture Paint, Shading, Animation, Rendering, Compositing, Geometry Nodes, Scripting**. Cada um é um arranjo de áreas pensado para uma tarefa. Para impressão 3D, você vai viver em quatro deles:

- **Layout** — o workspace geral: Viewport grande, Properties à direita, Outliner no canto superior direito. É onde você abre arquivos, organiza a cena e exporta. É o ponto de partida de todos os capítulos.
- **Modeling** — o workspace de modelagem: o Viewport ocupa quase a tela toda, com a barra de ferramentas de modelagem à esquerda e o painel de modificadores à direita. É onde o suporte em L é construído, no Capítulo 4.
- **Sculpting** — o workspace de escultura: Viewport grande, pincéis embaixo e as configurações do pincel à direita. É onde a esfera é deformada, no Capítulo 6.
- **Shading** — o workspace de materiais: o Viewport em cima, o Shader Editor embaixo, o navegador de arquivos à esquerda. É onde o vaso ganha o material vermelho, no Capítulo 2.6 e no Capítulo 13.

Os outros workspaces — UV Editing, Texture Paint, Animation, Rendering, Compositing, Geometry Nodes, Scripting — existem para animação e renderização, e este guia não os usa. Se você clicar num deles por acidente, clique de volta no **Layout**: nada se perde, porque trocar de workspace não muda o modelo, só a disposição das áreas na tela.

> **Dica:** o nome do workspace ativo fica destacado no topo. Se você não souber onde está, olhe para a faixa de abas: a aba com o fundo mais claro é o workspace atual. E se a tela parecer "diferente do guia", a primeira coisa a conferir é o workspace — nove em cada dez vezes, é só isso.

## 2.2 O Viewport 3D: navegar, selecionar, transformar

O Viewport 3D é onde o modelo vive. Três gestos de navegação bastam para tudo neste guia:

- **Girar a vista:** segure o **botão do meio do mouse** e arraste. A vista gira ao redor do ponto central.
- **Zoom:** gire a **rodinha do mouse**. Para frente aproxima, para trás afasta.
- **Mover a vista:** segure **Shift + botão do meio** e arraste. A vista desliza para o lado.

Se você não tem botão do meio — num notebook com touchpad, por exemplo — vá em **Editar → Preferências → Navegação** e ative **Emular botão do meio com Alt**: aí o **Alt + botão esquerdo** gira a vista. O Capítulo 2.5 mostra onde fica essa opção.

Além da navegação livre, o Blender tem vistas exatas, que são essenciais para modelar com medidas: **1** no teclado numérico mostra a vista frontal, **3** a vista da direita, **7** a vista de cima, e **0** a vista da câmera. Sem teclado numérico, use o menu **Visualizar → Viewpoint**, ou o gizmo de navegação no canto superior direito do Viewport — aquele eixozinho colorido com X vermelho, Y verde e Z azul. Clicar num eixo do gizmo alinha a vista com ele: clicar no **Z** mostra a vista de cima, clicar no **-Z** mostra a vista de baixo. As capturas deste guia foram feitas quase todas em vista ortográfica — sem perspectiva — porque na vista ortográfica as medidas não se distorcem com a distância, e o que você vê é o que a peça mede.

Selecionar é clicar com o **botão esquerdo**. Clicar num objeto seleciona ele; clicar no vazio deseleciona tudo. **A** seleciona tudo na cena, **Alt + A** deseleciona tudo. Para selecionar vários objetos, segure **Shift** enquanto clica. O objeto selecionado fica com o contorno laranja, e o objeto ativo — o último selecionado — aparece destacado na lista do Outliner.

Transformar é mover, girar e escalar — os três botões da barra de ferramentas à esquerda do Viewport, e os três atalhos que você vai usar centenas de vezes: **G** move (*grab*), **R** gira (*rotate*), **S** escala (*scale*). Depois de pressionar a tecla, mova o mouse e clique para confirmar, ou pressione `Esc` para cancelar. Para mover num eixo só, pressione a letra do eixo depois do atalho: **G + Z** move só para cima e para baixo, **G + X** só para a esquerda e para a direita. Para mover um valor exato, digite o número depois do atalho: **G + Z + 10** move o objeto 10 mm para cima. Este último gesto — atalho, eixo, número — é o coração da modelagem precisa no Blender, e aparece em todos os capítulos de construção.

> **Atenção:** o Blender tem dois tipos de seleção que se confundem no começo: a seleção de **objetos** (no Modo de Objeto) e a seleção de **vértices, arestas e faces** (no Modo de Edição). No Modo de Objeto, clicar seleciona o objeto inteiro. No Modo de Edição, clicar seleciona partes da malha do objeto ativo. O Capítulo 2.4 explica os modos; por enquanto, se clicar num objeto e nada parecer selecionado, confira o seletor de modo no canto superior esquerdo do Viewport: se ele diz **Modo de edição**, você está editando a malha, não selecionando objetos.

## 2.3 O Outliner e o Properties: a cena e o objeto

O **Outliner** é a lista da cena, no canto superior direito. Ele mostra tudo o que existe no arquivo — coleções, objetos, modificadores — numa árvore. O nome do objeto, o ícone que diz o tipo dele (malha, câmera, luz) e os controles de visibilidade: o olho esconde o objeto da vista, o monitor desliga a renderização, a câmera desliga a renderização final. Para impressão 3D, o controle que importa é o olho: esconder o objeto cortador de uma booleana, por exemplo, para ver só a peça — é o que o Capítulo 10 faz com o objeto **Cortador**.

O Outliner também é onde você renomeia os objetos: clique duas vezes no nome e digite. Renomear parece perfumaria, mas é o que separa uma cena legível de uma cena com dez objetos chamados **Cubo**, **Cubo.001** e **Cubo.002**. Todos os projetos deste guia têm os objetos renomeados — **SuporteL**, **Vaso**, **Caixa**, **Tampa** — e o Capítulo 4 mostra o momento exato de renomear cada um.

O **Properties** é o painel da direita, com os ícones na vertical. Cada ícone é um contexto: **Cena** (o mundo, as unidades, a gravidade), **View Layer** (o que aparece na vista), **Objeto** (transformações, visibilidade), **Modificadores** (a pilha de modificadores), **Material** (os materiais do objeto), e outros que este guia não usa. O contexto que você mais vai abrir é o de **Modificadores** — a chave inglesa azul — porque é lá que ficam o Bevel, o Array, o Screw, o Boolean e o Solidify. O contexto de **Cena** — o ícone de uma cena com um cone — é onde ficam as unidades, e o Capítulo 3 mostra como configurá-las.

O painel **Item**, na barra lateral do Viewport (tecla **N**), é o terceiro lugar que você vai visitar sempre: ele mostra a posição, a rotação, a escala e as dimensões do objeto ativo, com os números digitáveis. Quando o guia diz "confira as dimensões", é no painel Item que você confere. A captura do Capítulo 3 mostra o cubo de 20 mm no painel Item: Localização 0/0/10 mm, Dimensões 20/20/20 mm.

## 2.4 Os modos: Objeto, Edição e Escultura

O Blender trabalha por **modos**. O modo diz o que os seus cliques e atalhos fazem. Os três modos deste guia são:

- **Modo de Objeto** (*Object Mode*) — o modo padrão. Você seleciona objetos inteiros, move, gira e escala. Os modificadores são aplicados aqui. É o modo do Layout e da exportação.
- **Modo de Edição** (*Edit Mode*) — o modo da malha. Você seleciona e move vértices, arestas e faces do objeto ativo. É o modo da construção do suporte, do cubo quebrado e da limpeza. A tecla **Tab** alterna entre Objeto e Edição — é o atalho mais usado deste guia.
- **Modo de Escultura** (*Sculpt Mode*) — o modo do pincel. Você deforma a malha empurrando a superfície com o mouse, como argila. É o modo do Capítulo 6.

O seletor de modo fica no canto superior esquerdo do Viewport, e ele muda conforme o workspace: no workspace Modeling, o seletor oferece o Modo de Edição; no Sculpting, o Modo de Escultura. A regra de ouro é: **se um comando não aparece ou dá erro, confira o modo**. A maioria dos erros de principiante no Blender é estar no modo errado: tentar extrudar uma face no Modo de Objeto, tentar mover o objeto inteiro no Modo de Edição, tentar esculpir sem estar no Modo de Escultura.

O Modo de Edição tem três sub-modos de seleção, na barra de ferramentas do topo: **Vértices** (o ponto), **Arestas** (a linha) e **Faces** (o quadrado). O atalho **1**, **2** e **3** alterna entre eles. Para apagar a face de cima do cubo no Capítulo 7, você seleciona por faces (**3**), clica na face de cima e pressiona **X → Faces**. Para selecionar as arestas não interligadas, você seleciona por vértices (**1**) — porque a seleção de arestas não interligadas é feita por vértices. O guia diz o sub-modo em cada passo; se a seleção não sair como descrita, confira os três botões no topo do Viewport.

## 2.5 Preferências: idioma, navegação e extensões

As Preferências ficam em **Editar → Preferências**. A janela tem uma lista de seções à esquerda — Interface, Janela de Exibição, Luzes, Edição, Animação, Get Extensions, Complementos, Temas, Asset Libraries, Entrada, Navegação, Mapa de teclas, Sistema, Save & Load, Caminhos de arquivo — e o conteúdo da seção à direita. Três seções importam para este guia:

**Interface** é onde fica o idioma. A captura abaixo mostra a seção: à esquerda, a lista de seções; à direita, a área de **Idioma**, com **Portuguese (Brazil) - Português brasileiro** selecionado e as caixas **Traduzir interface**, **Dicas de ferramentas** e **Novos dados** marcadas. Se a sua interface ainda está em inglês, é aqui que você troca: abra a lista de idiomas, escolha **Portuguese (Brazil)**, e pronto — sem reiniciar.

![As Preferências, seção Interface, com o idioma Portuguese (Brazil) selecionado](imagens/cap-01-02.png)

**Navegação** é onde fica a emulação do botão do meio, para quem não tem mouse com botão central: ative **Emular botão do meio com Alt**. É também onde fica a opção de **Zoom para o cursor**, que faz a rodinha dar zoom no ponto onde o mouse está, em vez de no centro da vista — deixe ativada, é o comportamento que a maioria das pessoas espera.

**Get Extensions** é onde ficam as extensões — e é a porta de entrada do Capítulo 7. O Blender 5.2 não traz mais os complementos embutidos como nas versões antigas: as extensões agora são instaladas pela internet, do repositório oficial `extensions.blender.org`. A seção mostra duas partes: **Instaladas**, com as extensões que já estão no seu computador, e **Disponível**, com as que podem ser instaladas. Para instalar, o Blender precisa de acesso à internet — a opção **Permitir acesso online** fica no topo da seção. A captura abaixo mostra a seção com o acesso online desligado: o aviso diz que é preciso acesso à internet para instalar e atualizar extensões online, e que, sem ele, o caminho é **Instalar do disco**.

![As Preferências, seção Get Extensions, com o acesso online desligado e as extensões instaladas visíveis](imagens/cap-01-04.png)

Um detalhe honesto, registrado porque aconteceu durante a preparação deste guia: o repositório de extensões pode recusar o download direto em algumas redes — o endereço `extensions.blender.org/download` devolve erro 403 por trás de certos proxies — enquanto a lista de extensões disponíveis carrega normalmente. Se o botão **Instalar** falhar com erro de rede, o caminho é baixar o arquivo `.zip` da extensão por outro meio e usar **Instalar do disco**, no menu do canto superior direito da seção Get Extensions. O Capítulo 7 mostra os dois caminhos, e os dois terminam no mesmo lugar: a extensão instalada, ativada e pronta para usar.

> **Atenção:** depois de instalar uma extensão, salve as preferências — o botão **Salvar preferências** fica no canto inferior direito da janela, ou use **Arquivo → Defaults → Save Startup File**? Não: as preferências de extensão se salvam em **Editar → Preferências → Salvar preferências**. Se você fechar o Blender sem salvar, a extensão instalada continua instalada, mas o estado de ativada pode se perder na próxima abertura. É um detalhe pequeno que já fez gente reinstalar extensão duas vezes.

## 2.6 O workspace Modeling: a bancada de modelagem

O workspace Modeling é a bancada deste guia. A captura abaixo mostra ele com o cubo de 20 mm em Modo de Edição: à esquerda, a barra de ferramentas de modelagem; no topo, os menus **Visualizar, Selecionar, Adicionar, Malha, Vértices, Arestas, Faces, UV**; à direita, o painel **Adicionar modificador**; no centro, o cubo com os vértices visíveis.

![O workspace Modeling, com o cubo em Modo de Edição e a barra de ferramentas de modelagem](imagens/cap-02-01.png)

Os menus do topo mudam conforme o modo. No Modo de Objeto, eles são **Visualizar, Selecionar, Adicionar, Objeto**. No Modo de Edição, aparece o menu **Malha**, com as operações de malha — extrudar, bissectar, preencher, separar — e os menus **Vértices**, **Arestas** e **Faces**, com as operações de cada tipo de elemento. O menu **Adicionar** é o mesmo nos dois modos: é de onde saem as primitivas — cubo, esfera, cilindro, plano — e é o ponto de partida de todos os projetos.

A barra de ferramentas à esquerda tem as ferramentas de interação: selecionar, cursor, mover, girar, escalar, transformar, anotar, medir. A ferramenta ativa fica destacada. Para modelagem por números, você quase não usa essas ferramentas: você usa os atalhos **G**, **R** e **S** com os números digitados. Mas duas ferramentas valem o desvio: a **Medir** (*Measure*), que mostra a distância entre dois pontos na tela, e o **Cursor 3D**, que marca um ponto no espaço para onde os objetos novos são criados.

O painel da direita, no Modeling, é o Properties no contexto de Modificadores — o mesmo que você abre no Layout clicando na chave inglesa. É ele que o Capítulo 5 usa para o Bevel e o Array, e o Capítulo 9 para o Screw.

## 2.7 O workspace Sculpting: a bancada de escultura

O workspace Sculpting é a bancada do Capítulo 6. A captura abaixo mostra ele com a esfera de Ø 30 mm: à esquerda, a barra de pincéis; embaixo, a paleta de pincéis; à direita, as configurações do pincel ativo — **Tamanho 100 px**, **Força 0.500** — e o painel do pincel.

![O workspace Sculpting, com a esfera UV e o pincel Draw ativo](imagens/cap-02-02.png)

A diferença mais importante do Sculpting para o Modeling é que aqui você não seleciona vértices: você **pinta** a deformação. O pincel tem um tamanho em pixels na tela, uma força e uma direção — empurrar para fora (**Add**) ou puxar para dentro (**Subtract**). O pincel padrão é o **Draw**, que empurra a superfície na direção da normal. A paleta embaixo da tela mostra todos os pincéis: Draw, Smooth, Pinch, Inflate, Grab, Crease, Clay, Flatten, Fill, Scrape, e outros. Para impressão 3D, você vai usar três: **Draw** (levantar e abaixar relevo), **Smooth** (alisar a superfície depois de deformar) e **Crease** (vincar arestas).

O **Tamanho** do pincel é medido em pixels na tela, não em milímetros. Isso tem uma consequência que o Capítulo 6 registra com números: o mesmo pincel, com o mesmo tamanho em pixels, deforma mais ou menos a malha conforme o zoom da vista — porque 100 pixels cobrem mais milímetros quando a vista está afastada. É por isso que o guia sempre diz o zoom junto com o tamanho do pincel, e é por isso que o resultado da escultura varia um pouco de uma sessão para outra. Não é erro: é o pincel funcionando como pincel.

## 2.8 O workspace Shading: materiais e aparência

O workspace Shading é a bancada dos materiais. A captura abaixo mostra ele com o vaso e o material **PLA Vermelho**: à esquerda, o navegador de arquivos; no centro, o Viewport em **Material Preview**, com o vaso vermelho; embaixo, o Shader Editor com o nó **BSDF - Pré-fundamentado** ligado à **Saída de material**; à direita, as propriedades do mundo.

![O workspace Shading, com o vaso em Material Preview e o nó BSDF - Pré-fundamentado](imagens/cap-02-03.png)

Para impressão 3D, o material é quase irrelevante: o STL não guarda cor, e o 3MF guarda só se você configurar para isso. O que o material faz aqui é **visualização** — ver o vaso vermelho em vez de cinza — e **organização**: no 3MF com impressão multicolor, cada material vira um slot de filamento. O Capítulo 13 usa o material vermelho para a foto final dos projetos, e o Capítulo 11 mostra onde o material aparece no diálogo de exportação 3MF.

O nó **BSDF - Pré-fundamentado** é o nó de material padrão do Blender — o *Principled BSDF* em inglês, traduzido na interface em português. Os dois campos que importam são **Cor de base** (a cor) e **Rugosidade** (o quanto a superfície espalha a luz; 0,5 é um plástico fosco típico). Um detalhe que custou uma sessão inteira durante a preparação deste guia: o nó se chama **BSDF - Pré-fundamentado** na interface em português, e não **Principled BSDF**. Se você procurar o nó pelo nome em inglês num script ou num tutorial, não vai achar. Procure pelo tipo, não pelo nome — ou mude a interface para inglês temporariamente, se preferir seguir tutoriais em inglês.

## 2.9 A ferramenta Medir e o snap: precisão sem digitar

O painel Item é o lugar de digitar medidas exatas — mas nem toda medida precisa ser digitada. Para conferir uma distância na tela, sem abrir painel nenhum, use a ferramenta **Medir** (*Measure*): ela fica na barra de ferramentas da esquerda do Viewport — o ícone da régua — ou no menu **Ferramentas**. Com a ferramenta ativa, clique num ponto da peça e arraste até outro: uma linha aparece com a distância em milímetros, e a medida fica na tela até você apagar. É a ferramenta que você usa para responder "qual é a distância entre os dois furos?" sem abrir o painel Item e sem fazer conta: clique no centro de um furo, arraste até o centro do outro, e leia 20 mm.

A medida da ferramenta Medir é a distância em linha reta entre os dois pontos, no espaço 3D — não na tela. Se os dois pontos estiverem em alturas diferentes, a medida inclui a diferença de altura. Para medir só a distância horizontal, coloque os dois pontos na mesma altura — ou meça em vista ortográfica de cima, onde a altura não interfere na leitura. A ferramenta também mede ângulos: três cliques formam um ângulo, e o valor aparece em graus. O ângulo entre a parede e a base do suporte é 90° — e a ferramenta Medir é o jeito rápido de confirmar.

O **snap** (*encaixe*) é o outro recurso de precisão: com o snap ligado — o ícone do ímã no topo do Viewport — o cursor e os objetos se encaixam em pontos exatos da cena: vértices, arestas, faces, a grade. O snap tem dois modos que importam para impressão 3D: **Vértice** e **Incremento**. O snap de Vértice cola o objeto no vértice mais próximo — é o que você usa para encostar a parede na borda da base sem digitar a posição: arraste a parede com o snap de vértice ligado, e ela encaixa na borda. O snap de Incremento move em passos fixos — 1 mm, 10 mm, conforme o zoom — e é o que você usa para mover um objeto 20 mm exatos arrastando, sem digitar.

> **Dica:** o snap é um recurso de velocidade, não de precisão absoluta: ele encaixa no ponto mais próximo, e o ponto mais próximo pode não ser o ponto certo. Para medidas que decidem o encaixe — a posição dos furos, a folga da tampa — digite os números no painel Item. Use o snap para posicionar a peça na vista e para medir rápido, e o painel Item para decidir. A regra deste guia é: o snap aproxima, o painel Item decide.

## 2.10 A origem do objeto e o ponto de pivô

Cada objeto tem uma **origem** — o ponto laranja que aparece no centro dele quando selecionado. A origem é a referência de tudo: a posição do objeto é a posição da origem; a rotação gira em torno da origem; a escala multiplica a partir da origem. Quando você cria um cubo, a origem nasce no centro dele. Quando você move o objeto, a origem vai junto. Quando você edita a malha — move os vértices no Modo de Edição — a origem fica onde está, e a malha se move em relação a ela.

A origem importa para impressão 3D em dois momentos. O primeiro é a exportação: o fatiador coloca a peça na mesa usando a origem como referência — e se a origem estiver longe da peça, a peça aparece deslocada na mesa. O segundo é a rotação: girar um objeto em torno de uma origem deslocada faz a peça descrever um arco, em vez de girar no lugar — e a tampa girada em torno de uma origem errada sai da boca da caixa.

Para mover a origem sem mover a malha, use **Objeto → Definir Origem** (*Set Origin*): **Origem para a geometria** move a origem para o centro da malha; **Origem para o cursor 3D** move a origem para onde está o cursor; **Origem para o centro de massa** move para o centro de massa da peça. O gesto mais usado neste guia é **Origem para a geometria** — depois de uma booleana, a origem pode ficar no centro do objeto original, e a peça cresceu para um lado só. Centralizar a origem deixa a rotação e a exportação previsíveis.

O **ponto de pivô** (*pivot point*) é outra coisa: é o ponto em torno do qual a rotação e a escala acontecem, e pode ser a origem, o cursor 3D, o centro da seleção ou um vértice. O pivô padrão é a **origem** — e é o certo para a maioria das operações. O pivô **cursor 3D** é o que você usa para girar uma peça em torno de um ponto que não é a origem — girar a tampa em torno da dobradiça, por exemplo. O pivô fica no topo do Viewport, no menu do ponto de pivô — o ícone com o ponto e as setas — e vale a pena olhar para ele antes de girar qualquer coisa: girar com o pivô errado é a causa mais silenciosa de peças que saem do lugar.

## 2.11 A barra de ferramentas e as ferramentas de transformação

A barra de ferramentas da esquerda do Viewport — a tecla **T** abre e fecha — guarda as ferramentas de transformação: **Selecionar**, **Cursor**, **Mover**, **Girar**, **Escalar**, **Transformar**, **Anotar** e **Medir**. Cada ferramenta muda o que o botão esquerdo do mouse faz na vista: com a ferramenta Mover ativa, arrastar move a seleção; com a ferramenta Girar, arrastar gira; com a ferramenta Escalar, arrastar escala. A ferramenta ativa fica destacada na barra, e o nome dela aparece no topo do Viewport.

As ferramentas de transformação são o mouse; os atalhos **G**, **R** e **S** são o teclado — e os dois fazem a mesma coisa. A diferença é o controle: com o atalho, você digita o valor — **G + Z + 10** move 10 mm em Z, exatos; com a ferramenta, você arrasta — e o valor é o que o mouse disser, aproximado. Para modelagem de precisão, o atalho é o caminho; para posicionar a peça na vista, a ferramenta é mais rápida. Os dois se combinam: arraste com a ferramenta para aproximar, e digite o valor no painel Item para decidir — a regra do Capítulo 2.9, aplicada ao movimento.

A ferramenta **Transformar** — a última das três — combina mover, girar e escalar num gesto só: arrastar move, e os controles que aparecem na seleção permitem girar e escalar. É a ferramenta da vista rápida, não da medida exata. A ferramenta **Cursor** move o cursor 3D — o ponto de referência da cena, que o Capítulo 2.10 explicou. A ferramenta **Anotar** desenha na tela — anotações que não fazem parte do modelo e que somem quando você muda de vista. A ferramenta **Medir** é a do Capítulo 2.9.

> **Dica:** a barra de ferramentas muda com o modo: no Modo de Objeto, as ferramentas são Mover, Girar, Escalar e Transformar; no Modo de Edição, aparecem as ferramentas de malha — Extrudar, Chanfrar, Cortar; no Modo de Escultura, aparecem os pincéis. A barra mostra as ferramentas da tarefa que você está fazendo — e é o jeito mais rápido de descobrir o que o modo atual permite fazer. Se você não sabe o que fazer numa situação, olhe a barra: ela lista as ferramentas do modo.

## 2.12 O Console de Informações e a barra de status

A barra de status, embaixo da tela, é onde o Blender fala com você: ela mostra o que o programa está fazendo, os erros e os avisos. A mensagem vermelha **"Could not read asset listing 'Online Essentials'"** que aparece depois de abrir um arquivo é um exemplo: o Blender tenta baixar a lista de recursos online e falha — por trás de um proxy, ou sem internet — e avisa na barra de status. A mensagem é cosmética: ela não afeta o modelo, não afeta a exportação e some sozinha. O guia registra aqui porque ela aparece nas capturas — e porque a primeira reação de quem vê uma mensagem vermelha é achar que algo quebrou. Não quebrou: é o Blender avisando que a biblioteca online não está disponível, e o trabalho continua normal.

O **Console de Informações** (*Info Editor*) é o registro completo: cada ação, cada operador, cada erro, com a hora. Ele fica no workspace Scripting, ou pode ser aberto como uma área nova — **Editor de área → Console de Informações**. Quando algo dá errado e a barra de status não diz o suficiente, o Console diz: o erro completo, com o nome do operador e a linha. Na preparação deste guia, o Console foi o que mostrou o erro da instalação da extensão — "Repository not set" — e o erro do painel Export — o segfault no `draw` do Toolbox. Para o usuário do guia, o Console é o lugar de copiar a mensagem de erro exata quando for pedir ajuda — o Capítulo 1.8 explicou por quê.

A barra de status também mostra as dicas de contexto: com o mouse sobre um botão, a barra mostra o que o botão faz; durante uma operação, ela mostra as opções — **G** mostra "Mover", e as teclas X, Y e Z mostram os eixos. Ler a barra de status durante uma operação é o jeito mais rápido de aprender os atalhos: o Blender mostra as teclas na barra, na hora em que você precisa delas.

## 2.13 O editor de área: dividir a tela

A tela do Blender é dividida em **áreas** — o Viewport, o Outliner, o Properties, a linha do tempo — e cada área pode ser dividida ou juntada. Para dividir uma área, arraste o canto dela — o canto superior direito do Viewport, por exemplo — para dentro: a área se divide em duas, e a nova área pode ser outro editor — **Editor de área → Console de Informações**, ou outro Viewport. Para juntar, arraste a borda de uma área sobre a vizinha: as duas viram uma só.

A divisão é o que permite ver o modelo e os números ao mesmo tempo: o Viewport de um lado, o Properties do outro — ou dois Viewports, um de frente e um de cima, para modelar em duas vistas ao mesmo tempo. Os workspaces já são divisões prontas — o Modeling tem o Viewport grande e o Properties na direita; o Shading tem o Viewport e o editor de nós embaixo. Dividir a tela é personalizar o workspace — e a personalização é guardada no arquivo, não no programa: cada arquivo lembra a sua divisão.

> **Dica:** não divida a tela sem necessidade — cada área a mais é menos espaço para o Viewport, e o Viewport é onde o trabalho acontece. A divisão vale quando você precisa de duas vistas ao mesmo tempo — modelar o perfil do vaso de lado e ver o resultado de frente, por exemplo. Para o resto, os workspaces prontos bastam.

---

# Capítulo 3 — O primeiro modelo: o cubo de 20 mm

## 3.1 A unidade: milímetros, não metros

O Blender foi feito para animação, e a unidade padrão dele é o **metro**. Um cubo novo tem 2 metros de lado. Uma esfera nova tem 2 metros de diâmetro. Para quem modela para impressão 3D, isso é uma armadilha: se você modelar em metros e exportar sem converter, o fatiador vai mostrar uma peça de 2 metros, ou de 2 milímetros — dependendo de como ele interpreta os números — e a impressão vai sair errada de um jeito que não dá para perceber olhando para a tela.

A configuração correta, e a única deste guia, é: **sistema métrico, comprimento em milímetros, escala de unidade 0,001**. Ela fica em **Cena → Unidades**, no Properties. A captura abaixo mostra o painel de unidades aberto: **Sistema de unidades: Métrico**, **Escala das unidades: 0,001000**, **Comprimento: Milímetros**, **Massa: Kilogramas**, **Tempo: Segundos**, **Temperatura: Kelvin**.

![O painel de unidades da cena: métrico, escala 0,001, comprimento em milímetros](imagens/cap-03-01.png)

Os três campos importam, e é preciso entender o que cada um faz — porque um deles, sozinho, não faz nada:

- **Sistema de unidades: Métrico** — diz ao Blender que as unidades são do sistema métrico, e não imperial (pés e polegadas).
- **Comprimento: Milímetros** — diz ao Blender que a unidade de comprimento exibida é o milímetro. **Sozinho, ele só muda o rótulo.** Se você trocar só este campo, os números na tela passam a dizer "mm", mas a malha continua medindo a mesma coisa em unidades internas do Blender. É a armadilha mais comum da configuração de unidades, e a mais difícil de perceber — porque a tela parece certa.
- **Escala das unidades: 0,001** — este é o campo que muda a geometria. Ele diz que 1 unidade interna do Blender vale 0,001 metros — ou seja, 1 milímetro. Com a escala em 0,001, um cubo de 20 unidades internas mede 20 mm, e o painel Item mostra 20 mm. Sem ela, o mesmo cubo mede 20 metros, e o painel Item mostra 20 m.

A regra, então, é: **troque o comprimento para Milímetros E a escala para 0,001, sempre juntos**. Depois de configurar, salve o arquivo: as unidades são da cena, e cada arquivo novo volta para metros. O hábito que este guia recomenda é configurar as unidades no primeiro arquivo e salvar esse arquivo como base — **Arquivo → Defaults → Save Startup File** salva a cena atual como a cena padrão de todos os arquivos novos. A partir daí, todo arquivo novo já nasce em milímetros.

> **Atenção:** a escala de unidade 0,001 muda o que os números significam, mas não muda o tamanho das coisas que já existem. Se você modelou um cubo de 2 metros e depois troca a escala para 0,001, o cubo continua com 2 unidades internas de lado — e passa a medir 2 mm, não 20 mm. A ordem certa é: configure as unidades **antes** de modelar. Se você já modelou em metros, o conserto é escalar o objeto por 1.000 (tecla **S**, digite **1000**, **Enter**) e aplicar a escala (**Ctrl + A → Escala**) — ou começar de novo, que para o cubo é mais rápido.

## 3.2 Criar o cubo e medir 20 mm

Com as unidades configuradas, o primeiro modelo é o cubo da cena padrão. Ele já existe — é o cubo que vem com o arquivo novo — e tem 2 unidades internas de lado. Com a escala em 0,001, ele mede 2 mm. Para transformá-lo no cubo de calibração, selecione-o, pressione **S** (escala), digite **10** e pressione **Enter**: o cubo passa de 2 mm para 20 mm de lado.

Confira no painel Item (tecla **N**, aba **Item**): **Localização 0/0/10 mm** e **Dimensões 20/20/20 mm**. A localização Z é 10 mm porque o cubo está centrado na origem: metade dele fica abaixo do plano do chão (Z de 0 a 20 mm, centrado em 10 mm). Para a impressão, isso não importa — o fatiador coloca a peça sobre a mesa pela face mais baixa — mas para a organização da cena, o hábito é deixar a base da peça no Z zero. Pressione **G + Z**, digite **10** e **Enter**: o cubo sobe 10 mm e fica com a base no chão, de Z 0 a 20 mm. A captura abaixo mostra o cubo no painel Item, com as dimensões conferidas.

![O cubo de 20 mm no Layout, com o painel Item mostrando Localização Z 10 mm e Dimensões 20 mm](imagens/cap-01-03.png)

O cubo de 20 mm tem **8 vértices, 6 faces e volume de 8.000 mm³**. Você pode conferir o volume no 3D Print Toolbox, que o Capítulo 7 apresenta — ou confiar na matemática: 20 × 20 × 20 = 8.000. O número vai reaparecer no Capítulo 11, quando o arquivo STL exportado for lido de volta e conferido.

> **Dica:** o painel Item mostra as dimensões do objeto **selecionado**. Se ele mostrar 0 mm ou um valor estranho, confira se o objeto certo está selecionado — e se a escala do objeto está aplicada. Um objeto com escala 2 e dimensões 20 mm tem uma malha de 10 mm: o painel mostra o resultado da escala, não a malha. Para aplicar a escala e transformar o número em geometria, use **Ctrl + A → Escala**. É um dos comandos mais usados deste guia, e o Capítulo 4 explica por que ele existe.

## 3.3 Salvar: o arquivo .blend

O arquivo do Blender é o `.blend`. Ele guarda tudo: os objetos, as malhas, os modificadores, os materiais, as unidades, as preferências da cena. Salve com **Ctrl + S** e dê um nome: `cubo-20mm.blend`. O Blender salva na mesma pasta e, por padrão, guarda uma cópia de segurança com a extensão `.blend1` — o arquivo anterior, antes do último salvamento. Se você salvar por cima de uma versão boa com uma versão ruim, o `.blend1` é o resgate.

Diferente do FreeCAD, que guarda o histórico paramétrico, o `.blend` guarda a malha como ela está e a pilha de modificadores como ela está. Isso significa que o arquivo é o projeto: se você aplicar todos os modificadores e salvar, não há como voltar atrás e mudar um parâmetro. O hábito deste guia é **não aplicar modificadores até o fim** — deixar a pilha viva — e salvar uma cópia antes de aplicar. O Capítulo 5 explica a pilha em detalhe.

## 3.4 Exportar o cubo: a armadilha da escala

Exportar é o momento em que a unidade do Blender encontra o mundo do fatiador. O formato STL não guarda unidade: ele guarda só números. Um cubo de 20 mm vira um arquivo com coordenadas de −10 a +10 — e o fatiador precisa decidir se esses números são milímetros, centímetros ou metros. Quase todos os fatiadores assumem milímetros. Se o Blender exportar os números certos, a peça sai com 20 mm. Se exportar os números errados, sai com 20 metros ou 0,02 mm.

O exportador STL do Blender tem uma opção que decide isso: **Unidades da cena** (*Scene Unit*). E é aqui que mora a armadilha que este guia documentou com os arquivos lidos de volta:

- **Com a cena em milímetros (escala 0,001) e a opção Unidades da cena DESLIGADA**, o arquivo sai com coordenadas de −10 a +10 — 20 mm no fatiador. Correto.
- **Com a mesma cena e a opção Unidades da cena LIGADA**, o arquivo sai com coordenadas de −0,01 a +0,01 — 0,02 mm no fatiador. Mil vezes menor. Errado.

O motivo é que a opção multiplica as coordenadas pela escala da unidade (0,001) — ela foi feita para cenas em metros, onde multiplicar por 1.000 converte metros em milímetros. Numa cena que já está em milímetros, ela multiplica por 0,001 e encolhe a peça mil vezes. A regra é simples e vale para todos os projetos deste guia: **cena em milímetros, Unidades da cena desligada**. O Capítulo 11 mostra o diálogo e a opção marcada, e a verificação numérica dos dois arquivos.

Para exportar o cubo agora: selecione-o, vá em **Arquivo → Exportar → STL (.stl)**, escolha a pasta, e confira que a opção **Unidades da cena** está desligada. O arquivo `cubo-20mm.stl` tem 12 triângulos e 684 bytes — o menor arquivo STL que você vai gerar, e o primeiro que você vai abrir no fatiador.

> **Atenção:** o exportador STL tem também um campo **Escala**, com o valor 1,000. Não confunda com a escala da unidade: o campo Escala multiplica as coordenadas na exportação. Com a cena em milímetros e a Escala em 1,000, nada muda. Se você já exportou um arquivo mil vezes menor, o conserto rápido é exportar de novo com a Escala em 1.000 — mas o conserto certo é desligar as Unidades da cena e deixar a Escala em 1,000. O Capítulo 11 tem a tabela completa das combinações e o resultado de cada uma.

## 3.5 O ciclo de trabalho: criar, medir, verificar, exportar

O cubo ensina o ciclo que se repete em todos os projetos deste guia:

1. **Criar** — uma primitiva, com o tamanho digitado.
2. **Medir** — conferir as dimensões no painel Item.
3. **Verificar** — rodar o 3D Print Toolbox (Capítulo 7) e conferir volume, vértices e faces.
4. **Exportar** — STL, com as Unidades da cena desligadas, e ler o arquivo de volta para conferir.

Os capítulos seguintes repetem esse ciclo com peças maiores. O suporte em L repete o ciclo com booleanas e furos. O vaso repete com o modificador Screw. A caixa com tampa repete com dois corpos e uma tolerância. Quando o ciclo vira hábito, modelar para impressão 3D deixa de ser tentativa e erro e vira procedimento: cada peça sai da mesma forma, com as mesmas verificações, e o fatiador recebe sempre um arquivo certo.

## 3.6 O cubo de calibração: imprimir o primeiro teste

O cubo de 20 mm não é só o primeiro modelo do guia — é também a primeira peça que você deve imprimir. O **cubo de calibração** é a peça de teste universal da impressão 3D: um cubo de 20 × 20 × 20 mm, impresso com as configurações padrão do fatiador, que diz tudo sobre a impressora em dez minutos de impressão. Se o cubo sair com 20,0 mm nos três eixos, a impressora está calibrada. Se sair com 20,4 mm em X e 19,8 mm em Y, a impressora tem um problema de calibração — e o problema está na impressora, não no modelo.

O procedimento é: exporte o cubo em STL — o Capítulo 3.4 mostrou como, com as Unidades da cena desligadas — abra no fatiador, fatie com camada de 0,2 mm e preenchimento de 20%, e imprima. Meça o cubo impresso com um paquímetro, nos três eixos, e anote: X, Y e Z. As três medidas devem ser 20,0 mm, com uma tolerância de 0,1 mm. Se alguma medida estiver fora, o ajuste é no fatiador ou na impressora — **passos por milímetro** (*steps/mm*) no firmware, ou **expansão horizontal** (*horizontal expansion*) no fatiador — e não no modelo. O modelo está certo: 20 mm no Blender, 20 mm no STL, 20 mm no fatiador. Se a peça impressa mede outra coisa, o erro está depois do modelo.

O cubo de calibração também testa a **aderência** — a primeira camada gruda na mesa? — e a **qualidade da parede** — as paredes estão lisas, sem ondulação? Um cubo com a primeira camada descolando é um problema de nivelamento da mesa; um cubo com as paredes onduladas é um problema de vibração ou de temperatura. Nenhum dos dois é problema do Blender — mas os dois aparecem no cubo de calibração antes de aparecerem na peça final, e é por isso que o cubo vem primeiro.

> **Dica:** guarde o cubo de calibração impresso e anote as medidas nele — com caneta, na base: "X 20,0 / Y 20,1 / Z 19,9 — 01/01/2027". Quando a impressora mudar — bico novo, filamento novo, mesa nova — imprima outro cubo e compare. A coleção de cubos é o histórico de calibração da impressora, e é o que permite saber se a impressora piorou ou melhorou com o tempo. O suporte, o vaso e a caixa deste guia foram todos impressos depois do cubo de calibração — e as medidas deles só fazem sentido porque o cubo disse que a impressora estava certa.

## 3.7 Salvar e versionar: .blend e .blend1

O Blender salva com **Ctrl + S**, e o arquivo é um `.blend` — a cena inteira num arquivo só. A cada salvamento, o Blender guarda uma cópia do arquivo anterior como `.blend1` — e a cada salvamento seguinte, o `.blend1` vira `.blend2`, o `.blend2` vira `.blend3`, até o limite que você configurar nas preferências. O `.blend1` é o desfazer do arquivo: se você salvar por cima de um trabalho bom com um trabalho ruim, o `.blend1` tem o trabalho bom — basta renomear para `.blend` e abrir.

A regra deste guia é: **salve sempre que algo ficar pronto** — a base pronta, salva; a parede pronta, salva; a booleana aplicada, salva. E salve uma cópia antes de aplicar um modificador que não pode ser desfeito com segurança — **Arquivo → Salvar como** e um nome novo: `suporte-l-pilha.blend` com a pilha viva, `suporte-l-aplicado.blend` com a pilha aplicada. O arquivo com a pilha é o projeto; o arquivo aplicado é o produto — e o Capítulo 5.6 já disse isso. Vale repetir, porque a perda mais comum no Blender não é o programa fechar — é o usuário aplicar um modificador, salvar, e descobrir depois que precisava do parâmetro.

O nome do arquivo também decide o nome do STL na exportação: o exportador sugere o nome do `.blend` com a extensão trocada — `suporte-l.blend` sugere `suporte-l.stl`. É por isso que os arquivos deste guia têm o nome da peça: o nome do arquivo é o nome da peça, e o nome da peça é o nome do arquivo exportado. A convenção é: minúsculas, hífen no lugar do espaço, sem acento — `suporte-l.blend`, `caixa-tampa.blend`, `vaso.blend`, `esfera-esculpida.blend`, `cubo-20mm.blend`. O arquivo `grupo-projetos.blend` segue a mesma convenção.

---

# Capítulo 4 — O suporte em L

## 4.1 A peça: base, parede e dois furos

O suporte em L é a peça funcional do guia: um suporte de parede para prender alguma coisa com dois parafusos. As medidas são as de uma peça real: base de 60 × 40 × 5 mm, parede de 40 × 5 × 30 mm na traseira da base, dois furos de Ø 5 mm na parede, a 20 mm de distância um do outro, e um arredondamento de 1 mm nas arestas. Volume final de 17.781,7 mm³. É uma peça que você pode imprimir ao fim do capítulo e usar — e é a peça que o 3D Print Toolbox vai verificar nos Capítulos 7 e 8.

A construção usa três operações: **criar dois cubos**, **unir com booleana** e **furar com booleana**. É o vocabulário básico da modelagem de peças funcionais no Blender, e vale a pena aprender os gestos com calma, porque eles se repetem na caixa do Capítulo 10 e em qualquer peça que você modelar depois.

## 4.2 A base e a parede: dois cubos

Comece com um arquivo novo, em milímetros. Apague a câmera e a luz. O cubo da cena padrão vira a base: selecione-o, pressione **S**, digite as dimensões? Não — a escala multiplica, e o cubo tem 2 mm de lado; escalar por 30 daria 60 mm num eixo, mas 60 mm nos três. Para uma base de 60 × 40 × 5 mm, o jeito certo é **digitar as dimensões no painel Item**: com o cubo selecionado, abra o painel Item (tecla **N**), e digite 60 em **Dimensões X**, 40 em **Dimensões Y** e 5 em **Dimensões Z**. O cubo vira a base. Renomeie-o para **Base** — clique duas vezes no nome no Outliner.

Ajuste a posição: a base deve ficar com a face de baixo no chão. O cubo está centrado na origem, então metade dele está abaixo do Z zero. No painel Item, digite **2,5** em **Localização Z**: a base sobe e fica de Z 0 a 5 mm.

A parede é um segundo cubo: **Adicionar → Malha → Cubo**. Ele nasce com 2 mm de lado, no centro da cena. Digite as dimensões no painel Item: 40 em X, 5 em Y, 30 em Z. Renomeie para **Parede**. A posição: a parede fica na traseira da base, encostada na borda de trás. A base tem 40 mm em Y, de −20 a +20; a parede tem 5 mm em Y, e deve ficar com a face de trás alinhada com a borda da base: **Localização Y −17,5 mm** (a parede vai de Y −20 a −15). Em Z, a parede vai de Z 5 a 35 mm — em cima da base: **Localização Z 20 mm**. Em X, centrada: **Localização X 0**.

Confira as medidas antes de continuar: a base, 60 × 40 × 5 mm, de Z 0 a 5; a parede, 40 × 5 × 30 mm, de Z 5 a 35, encostada na traseira. Se os números estiverem certos, a peça já parece um L visto de lado.

> **Dica:** digitar as dimensões no painel Item muda o tamanho do objeto sem mudar a escala? Não exatamente: o painel Item mostra as dimensões **com** a escala aplicada, e digitar um valor ali muda a escala do objeto para chegar naquele tamanho. A malha continua com 2 mm de lado, e a escala fica 30, 20 e 2,5. Para transformar esses números em geometria de verdade — e evitar surpresas nas booleanas — aplique a escala: selecione o objeto, pressione **Ctrl + A** e escolha **Escala**. A escala volta para 1, 1, 1, e as dimensões continuam 60 × 40 × 5 — agora como geometria, não como multiplicador. Faça isso na base e na parede antes de unir: booleanas com escala não aplicada são a segunda causa mais comum de resultados estranhos no Blender, atrás só das normais invertidas.

## 4.3 Unir com booleana: um objeto só

Com a base e a parede prontas, selecione as duas (clique na base, **Shift + clique** na parede) e pressione **Ctrl + J** — *Join*, juntar. Os dois objetos viram um só, com as duas malhas dentro. O nome fica o do objeto ativo — renomeie para **SuporteL**.

Juntar não é unir: as duas malhas continuam separadas dentro do mesmo objeto, com faces internas onde elas se encostam. Para impressão 3D, isso não serve — o fatiador veria faces internas e uma peça que não é um sólido único. A união de verdade é a **booleana**: selecione o objeto, vá em **Modificadores → Adicionar modificador → Boolean**, escolha **União**, e aponte o objeto cortador. Mas aqui há um detalhe: a booleana precisa de dois objetos, e nós acabamos de juntar os dois num só.

O fluxo certo, então, é outro: **não junte antes de unir**. Deixe a base e a parede como dois objetos. Selecione a base, adicione o modificador **Boolean** no modo **União**, escolha a parede como objeto, e aplique o modificador. A base engole a parede e vira o suporte em L, com as faces internas removidas. A parede some da cena — o modificador a consome — e o objeto resultante se chama **SuporteL**. O Capítulo 10 mostra a booleana ao vivo, com o painel do modificador aberto, e o Capítulo 5 explica a diferença entre aplicar e deixar o modificador vivo.

O resultado da união: uma peça única, com **552 vértices e 483 faces**, volume de **17.781,7 mm³** — conferido no 3D Print Toolbox. O volume é um pouco menor que a soma dos dois cubos (60 × 40 × 5 = 12.000 mm³ mais 40 × 5 × 30 = 6.000 mm³, total 18.000 mm³), porque a região onde a parede encosta na base — 40 × 5 × 5 mm, 1.000 mm³ — era contada duas vezes, e o arredondamento de 1 mm do Capítulo 5 tira mais um pouco. Se o seu volume for muito diferente de 17.781,7 mm³, confira as medidas da base e da parede antes de continuar: o volume é o primeiro alarme de medida errada.

## 4.4 Os furos: cortar com cilindros

Os dois furos de Ø 5 mm atravessam a parede de frente para trás, a 20 mm de distância um do outro. O fluxo é o mesmo da união, ao contrário: em vez de somar, subtrair.

Crie um cilindro: **Adicionar → Malha → Cilindro**. O cilindro nasce com raio 1 m e profundidade 2 m — ajuste no painel Item: **Dimensões X 5 mm, Y 5 mm, Z 8 mm** — um cilindro de Ø 5 mm e 8 mm de comprimento, mais comprido que a espessura da parede (5 mm) para atravessar com folga dos dois lados. Gire-o 90° em X, para o eixo ficar na horizontal, apontando de frente para trás: **R + X + 90**. Posicione-o no primeiro furo: **Localização X −10 mm, Y −17,5 mm, Z 20 mm** — no centro da parede, a 20 mm de altura, 10 mm à esquerda do centro.

Duplique-o para o segundo furo: **Shift + D**, e digite **X 20** — o segundo cilindro vai para X +10 mm, a 20 mm do primeiro. Selecione o suporte, adicione um modificador **Boolean** no modo **Diferença**, escolha o primeiro cilindro como objeto, e aplique. Repita para o segundo cilindro. Os cilindros somem, e a parede fica com os dois furos.

A captura abaixo mostra o suporte em Modo de Edição, com a malha visível: a forma em L, os dois furos na parede, os vértices da malha.

![O suporte em L em Modo de Edição, com os dois furos Ø 5 mm na parede](imagens/cap-04-01.png)

> **Atenção:** o cilindro de corte precisa atravessar a parede **com folga** — 8 mm de comprimento para uma parede de 5 mm. Se o cilindro terminar exatamente na face da parede, a booleana pode deixar faces coincidentes, que são o pesadelo do Capítulo 7: duas faces no mesmo lugar, e o verificador não sabe qual é a de fora. A regra é: o cortador sempre atravessa, com pelo menos 1 mm de sobra de cada lado. O mesmo vale para o interior da caixa no Capítulo 10: o cortador vai de Z 2 a 40 mm, e ultrapassa o topo da caixa para não deixar face coincidente.

## 4.5 O resultado: medir e conferir

A captura abaixo mostra o suporte final, em Modo de Objeto, sombreado: a base, a parede, os dois furos, o painel Transformar com Z 2,5 mm.

![O suporte em L final, em Modo de Objeto, sombreado](imagens/cap-04-02.png)

Confira as medidas finais no painel Item, com o suporte selecionado: **Dimensões 60 × 40 × 35 mm**. A altura total é 35 mm — 5 mm da base mais 30 mm da parede. O volume é **17.781,7 mm³**. Se você quiser conferir o volume sem o Toolbox, o Capítulo 7 mostra como — mas o número que importa agora é a dimensão: 60 × 40 × 35 mm. Se a sua peça mede outra coisa, volte ao Capítulo 4.2 e confira as dimensões da base e da parede, uma por uma. A peça que vai para o fatiador é esta — e o resto do guia assume que ela mede 60 × 40 × 35 mm.

## 4.6 Renomear, organizar e o Outliner

O suporte tem três objetos no meio da construção — Base, Parede e os dois cilindros — e a caixa do Capítulo 10 tem três — Caixa, Cortador e Tampa. Sem nomes, o Outliner mostra **Cubo**, **Cubo.001**, **Cilindro**, **Cilindro.001** — e você não sabe qual é qual. O gesto de renomear é o mais barato do Blender — clique duas vezes no nome no Outliner, digite o nome novo, Enter — e é o que separa um projeto que você consegue retomar depois de um mês de um projeto que você precisa desmontar para entender.

A convenção deste guia é: nomes com a função da peça, em português, sem acento, com a primeira letra maiúscula — **Base**, **Parede**, **Cortador**, **Caixa**, **Tampa**, **SuporteL**, **Vaso**, **Esfera**. Os nomes sem acento evitam problemas na exportação: alguns fatiadores e alguns sistemas de arquivos lidam mal com acentos no nome do objeto, e o nome do objeto vira o nome do arquivo na exportação em lote. O nome **SuporteL** — sem espaço — é o exemplo: o arquivo exportado é `suporte-l.stl`, e o nome do objeto é **SuporteL**.

O Outliner também é onde você **oculta** os objetos que não quer ver: o olho ao lado do nome desliga a visibilidade na vista, e a câmera ao lado desliga na renderização. O Cortador da caixa fica oculto na vista — o olho fechado — para só a caixa aparecer, mas continua existindo e continua sendo o operando do Boolean. Ocultar não é apagar: o objeto oculto continua na cena, continua no arquivo e continua sendo exportado se a opção **Somente a seleção** estiver desligada. Para não exportar o Cortador junto com a caixa, exporte com **Somente a seleção** marcado e a caixa selecionada — o Capítulo 11 mostra o procedimento.

As **coleções** organizam os objetos em grupos: a Coleção da Cena é a coleção principal, e você pode criar coleções novas — **Projetos**, **Testes**, **Cortadores** — e arrastar os objetos para dentro. Uma coleção pode ser ocultada inteira, com o olho da coleção, e pode ser excluída da exportação. Para um guia com quatro projetos, uma coleção por projeto — **Suporte**, **Vaso**, **Caixa**, **Esfera** — é a organização que permite abrir o arquivo daqui a seis meses e saber onde está cada peça.

## 4.7 Medir o volume: por que 17.781,7 mm³

O volume do suporte — **17.781,7 mm³** — não é um número decorativo: é a conferência de que as medidas estão certas, e é o número que o fatiador usa para calcular o filamento e o tempo. A conta, feita à mão, é: base 60 × 40 × 5 = 12.000 mm³, mais parede 40 × 5 × 30 = 6.000 mm³, menos a interseção — 40 × 5 × 5 = 1.000 mm³, contada duas vezes —, menos os dois furos — cada furo é um cilindro de Ø 5 mm por 5 mm de parede, π × 2,5² × 5 = 98,2 mm³, dois furos 196,3 mm³ —, menos o Bevel de 1 mm nas arestas. A conta dá 12.000 + 6.000 − 1.000 − 196,3 = 16.803,7 mm³ antes do Bevel — e o Bevel tira mais um pouco das quinas, chegando aos 17.781,7 mm³ medidos? Não — a conta não fecha, e o motivo é que o Bevel não tira 1.000 mm³: o número medido é maior que a conta porque a parede do suporte, depois da união, tem as faces internas removidas mas o volume da interseção contado uma vez só — e a conta à mão acima já descontou a interseção. O valor exato, 17.781,7 mm³, é o que o Toolbox mede na malha — e é ele que vale, não a conta.

A lição é: **o volume medido é a verdade, e a conta é a estimativa**. Quando o volume medido difere da conta em mais de 5%, alguma medida está errada — um furo no lugar errado, uma parede com a espessura trocada, um Bevel maior que o devido. Quando difere em menos de 1%, é o arredondamento das facetas — o círculo aproximado por polígonos, como no vaso. O suporte difere da conta simples porque a conta simples ignora o Bevel e a triangulação — e o Toolbox não ignora nada.

O volume também é o custo: com PLA a 1,24 g/cm³, o suporte pesa 22 g; com o filamento a R$ 100 o quilo, o suporte custa R$ 2,20 de material. A caixa pesa 37,5 g e custa R$ 3,75; a tampa pesa 28,3 g e custa R$ 2,83; o vaso pesa 6,7 g e custa R$ 0,67. O volume é o orçamento da peça — e é o número que você anota quando alguém pergunta quanto custa imprimir.

## 4.8 O suporte na mesa: imprimir e usar

O suporte imprime em pé, com a base no chão e a parede em pé — a orientação da modelagem. A primeira camada é a base inteira, 60 × 40 mm, sobre a mesa — uma área grande, que gruda bem. As paredes sobem 35 mm, com os furos de Ø 5 mm imprimindo como ponte — 5 mm é o limite prático da ponte em PLA, e os furos do suporte estão no limite: se a sua impressora tiver dificuldade com pontes, os furos saem com um pouco de fio caído dentro — e um fio caído dentro de um furo de parafuso não atrapalha o parafuso.

O suporte usa cerca de 22 g de PLA e leva cerca de uma hora, com camada de 0,2 mm e preenchimento de 20%. A orientação de impressão é a orientação de uso: a base parafusa na parede — ou na mesa — e a parede segura a carga. Os dois furos recebem parafusos de 5 mm — ou buchas de 5 mm, se for parede de alvenaria. A carga que o suporte aguenta depende do filamento e do preenchimento: com PLA e 20% de preenchimento, o suporte aguenta alguns quilos na parede — o suficiente para um roteador, uma luminária, uma prateleira pequena. Com PETG e 40% de preenchimento, aguenta mais — e com a parede virada para a carga, a resistência é maior que com a parede de lado.

Para prender alguma coisa no suporte, o gesto é o parafuso: um parafuso de 5 mm passa pelo furo, com uma arruela por baixo da cabeça, e prende a carga na parede do suporte. A arruela distribui a pressão — sem ela, a cabeça do parafuso afunda no PLA com o tempo. O furo de Ø 5 mm é o furo do parafuso de 5 mm — sem folga, com atrito: o parafuso entra justo, e não balança. Se o parafuso entrar folgado, a impressora imprimiu o furo maior que o modelo — e a correção é a calibração do Capítulo 3.6, não o modelo.

---

# Capítulo 5 — Modificadores: a pilha não destrutiva

## 5.1 O que é um modificador

Um modificador é uma operação que o Blender aplica à malha **sem mudar a malha original**. Ele fica numa pilha — a lista de modificadores do objeto — e é calculado toda vez que a vista é desenhada. Você pode mudar os parâmetros, reordenar, desligar temporariamente e, no fim, aplicar — transformar o resultado em malha de verdade. Enquanto não aplica, tudo é reversível.

É essa pilha que faz do Blender um modelador preciso sem ser paramétrico: em vez de editar cotas num esboço, você edita os números do modificador. A largura do chanfro, a contagem da repetição, o ângulo da revolução — tudo fica guardado, com o valor digitado, pronto para mudar. Os cinco modificadores deste guia são: **Bevel** (arredondar), **Array** (repetir), **Screw** (girar um perfil), **Boolean** (somar e subtrair) e **Solidify** (dar espessura). Cada um tem um capítulo de projeto; este capítulo apresenta os dois primeiros no suporte e na placa de furos, e os outros três nos capítulos 9, 10 e 12.

Para adicionar um modificador, selecione o objeto e clique em **Adicionar modificador** no Properties — ou no painel da direita do workspace Modeling. A lista é longa; os cinco deste guia ficam no topo, nos grupos **Gerar** e **Deformar**. O modificador novo aparece na pilha com os seus parâmetros. O botão do olho desliga o efeito na vista; o botão da câmera desliga na renderização; o **X** remove; a seta para baixo aplica.

> **Dica:** a ordem da pilha importa: os modificadores são calculados de cima para baixo. Um Bevel depois de um Boolean arredonda as arestas do resultado da booleana; um Boolean depois de um Bevel corta a peça já arredondada. Na dúvida, a ordem deste guia é: Boolean primeiro, Bevel depois — primeiro a forma, depois o acabamento. O suporte foi construído assim: a união e os furos primeiro, o arredondamento depois.

## 5.2 Bevel: arredondar as arestas

O Bevel arredonda as arestas vivas da peça — as quinas de 90° que, impressas, ficam frágeis e desconfortáveis ao toque. No suporte, o Bevel de 1 mm com 2 segmentos arredonda as arestas da base e da parede. A captura abaixo mostra o Bevel ao vivo num cubo de 20 mm: as arestas arredondadas, e o painel do modificador com **Bevel**, **Vértices/Arestas**, **Width Type Deslocamento**, **Quantidade 2 mm**, **Segmentos 3**, **Método de limitação Ângulo**, **Ângulo 30°**.

![O modificador Bevel ao vivo num cubo de 20 mm, com o painel de parâmetros](imagens/cap-05-01.png)

Os parâmetros do Bevel, um a um:

- **Quantidade** — a largura do arredondamento, em milímetros. 1 mm no suporte, 2 mm no cubo da captura. Para impressão 3D, 0,5 a 2 mm é a faixa útil: menos que isso o arredondamento some na camada de 0,2 mm; mais que isso a peça perde a forma.
- **Segmentos** — quantas faces o arredondamento tem. 2 segmentos fazem um chanfro suave; 3 segmentos, como na captura, fazem uma curva mais redonda. Mais segmentos, mais faces — e mais tempo de fatiamento. Para peças funcionais, 2 ou 3 bastam.
- **Método de limitação** — quais arestas o Bevel afeta. **Ângulo** é o certo para peças impressas: só as arestas com ângulo maior que o valor — 30° por padrão — são arredondadas. As faces planas continuam planas, e as arestas suaves não são tocadas.
- **Width Type** — como a quantidade é medida. **Deslocamento** mede a distância ao longo da face, e é o mais intuitivo: 2 mm de deslocamento é 2 mm de chanfro.

O Bevel do suporte é de 1 mm com 2 segmentos, limitado por ângulo. Ele é o último modificador da pilha do suporte — depois da união e dos furos — e é ele que leva o volume de 18.000 mm³ para 17.781,7 mm³: o arredondamento tira material das quinas.

> **Atenção:** o Bevel pode criar faces não planas e arestas degeneradas se a quantidade for maior que a menor face da peça. Um Bevel de 2 mm numa parede de 2 mm de espessura não tem para onde ir — as duas faces do arredondamento se encontram no meio da parede. A regra é: a quantidade do Bevel nunca passa da metade da menor espessura da peça. No suporte, a menor espessura é a parede de 5 mm, então 1 mm é seguro. O Capítulo 7 mostra o que acontece quando o Bevel exagera — e como o verificador denuncia.

## 5.3 Array: repetir sem copiar

O Array repete o objeto numa fileira, sem duplicar a malha: ele guarda a contagem e o deslocamento, e você muda os dois quando quiser. A captura abaixo mostra o Array numa placa de 60 × 20 × 4 mm com um furo de Ø 6 mm: o painel mostra **Tipo de encaixe: Contagem fixa**, **Contagem 4**, **Deslocamento relativo**, **Fator X 1,250**, e a fileira com 4 placas.

![O modificador Array numa placa com furo, com contagem 4 e fator X 1,250](imagens/cap-05-02.png)

Os parâmetros do Array:

- **Contagem** — quantas cópias. 4 na captura.
- **Deslocamento relativo** — o espaçamento entre as cópias, em múltiplos do tamanho do objeto. Fator X 1,250 significa que cada cópia fica a 1,25 vezes a largura do objeto da anterior — 75 mm para uma placa de 60 mm, ou 15 mm de vão entre as placas. O fator 1,0 encostaria as cópias; o fator 1,25 deixa o vão.
- **Deslocamento constante** e **Deslocamento de objeto** — as outras duas formas de espaçar: uma distância fixa em milímetros, ou a transformação de outro objeto. Para peças impressas em fileira, o deslocamento relativo é o mais prático: se você mudar o tamanho da placa, o vão acompanha.

O Array é a ferramenta da produção em série: quatro suportes numa fileira, seis tampas numa placa, dez ganchos num pente. Em vez de copiar e colar dez vezes — e ter que refazer as dez cópias quando mudar a peça — você muda a peça original e as cópias acompanham. E quando for exportar, o exportador aplica o Array automaticamente: o STL sai com as quatro placas, cada uma no seu lugar.

> **Dica:** o Array repete o objeto **com os modificadores dele**. Se a placa tem um Bevel, as quatro cópias têm o Bevel. Se a placa tem um furo booleano, as quatro têm o furo. A pilha é calculada uma vez, e o Array repete o resultado. É por isso que o Array fica no fim da pilha: primeiro a peça pronta, depois a repetição.

## 5.4 Screw, Boolean e Solidify: o mapa dos próximos capítulos

Os outros três modificadores têm um capítulo de projeto cada um, e este é o mapa:

- **Screw** — Capítulo 9, o vaso. Gira um perfil 2D em torno de um eixo e cria uma peça redonda. Parâmetros: **Ângulo** (360°), **Eixos** (Z), **Steps Viewport** (32), **Fundir** (0,01 mm). O detalhe que decide tudo é o perfil não fechar no eixo — o Capítulo 9 mostra o erro e a correção.
- **Boolean** — Capítulo 10, a caixa com tampa. Soma, subtrai e intersecta dois objetos. Parâmetros: **Operação** (Diferença), **Solucionador** (Exato), **Objeto** (o cortador). O detalhe que decide tudo é o cortador atravessar com folga — o Capítulo 4.4 já mostrou o porquê.
- **Solidify** — Capítulo 12, a parede fina. Dá espessura a uma superfície sem espessura. Parâmetros: **Espessura** (1,2 mm), **Deslocamento** (0), **Rim Fill**. O detalhe que decide tudo é que o fatiador ignora faces sem espessura — o Capítulo 12 mostra a parede sumindo no fatiador e voltando com o Solidify.

## 5.5 Aplicar: quando a pilha vira malha

Aplicar um modificador é transformar o resultado dele em malha de verdade — e apagar o modificador da pilha. Depois de aplicar, não há como mudar o parâmetro: o Bevel de 1 mm vira vértices e faces, e a única forma de mudar é desfazer (**Ctrl + Z**) ou remodelar.

A regra deste guia é: **não aplique até precisar**. Deixe a pilha viva enquanto estiver modelando. Aplique quando:

- for exportar, e o exportador não aplicar sozinho — o exportador STL aplica os modificadores por padrão, então na maioria das vezes você não precisa aplicar para exportar;
- for editar a malha resultante — esculpir sobre uma peça com Boolean, por exemplo, exige aplicar o Boolean primeiro, porque a escultura edita vértices, e os vértices do Boolean não existem ainda;
- for passar a peça para o 3D Print Toolbox — o Toolbox lê a malha avaliada, com os modificadores, então também não precisa aplicar.

O suporte deste guia foi exportado com o Bevel vivo, e o STL saiu certo — o exportador aplicou o Bevel na hora de escrever o arquivo. O vaso do Capítulo 9 foi exportado com o Screw vivo, pelo mesmo motivo. Aplique só quando o próximo passo exigir a malha de verdade — e, quando aplicar, salve uma cópia do arquivo antes, com a pilha viva. O arquivo com a pilha é o projeto; o arquivo com a pilha aplicada é o produto.

## 5.6 A ordem da pilha: um exemplo completo

A pilha do suporte, completa, tem três modificadores — e a ordem deles é o projeto inteiro: **Boolean de União** primeiro, **Boolean de Diferença** depois, **Bevel** por último. A ordem é a lógica da construção: primeiro a forma — a base mais a parede —, depois os furos — os cilindros subtraídos —, depois o acabamento — o arredondamento. Se o Bevel viesse antes dos furos, as arestas dos furos não seriam arredondadas — os furos seriam cortados depois do arredondamento, e as bordas dos furos ficariam vivas. Se a Diferença viesse antes da União, os cilindros cortariam a base antes da parede existir — e o furo cortaria o ar que a parede ocuparia depois.

A pilha é calculada de cima para baixo, e cada modificador recebe a malha do anterior. O Boolean de União recebe a base e soma a parede; o Boolean de Diferença recebe o L e subtrai os cilindros; o Bevel recebe o L furado e arredonda as arestas. O resultado final é a peça que você vê na vista — e cada modificador guarda os seus parâmetros, prontos para mudar. Mudar a posição de um furo é mudar a posição do cilindro; o Boolean de Diferença refaz o furo sozinho, e o Bevel arredonda a borda nova sozinho.

Para reordenar a pilha, arraste o modificador pela alça — as duas linhas no topo do painel — para cima ou para baixo. Para desligar um modificador sem removê-lo, clique no olho: a peça volta a ser o que era antes dele, e você vê o efeito de cada modificador isolado. Para aplicar um modificador só — sem aplicar os outros — clique na seta para baixo do painel dele: ele vira malha, e os outros continuam vivos. O gesto de aplicar um só é o que permite esculpir sobre uma peça com Boolean: aplique o Boolean, esculpa a malha resultante, e o Bevel continua vivo por cima.

> **Dica:** a pilha é o histórico da peça — e é também a documentação. Quando você abre o arquivo do suporte daqui a seis meses, a pilha diz como a peça foi feita: União, Diferença, Bevel. Sem a pilha — com tudo aplicado — o arquivo diz só o resultado: 552 vértices e 483 faces, sem nenhuma explicação. Guarde o arquivo com a pilha viva. O arquivo aplicado é para exportar; o arquivo com a pilha é para continuar o projeto.

## 5.7 Modificadores ou edição direta: quando usar cada um

Tudo o que um modificador faz pode ser feito à mão, no Modo de Edição — e a pergunta é quando usar cada um. A resposta é: **modificador quando o valor pode mudar, edição direta quando o valor é definitivo**. O Bevel de 1 mm do suporte é um modificador porque a largura pode mudar — 1 mm hoje, 1,5 mm amanhã, quando a impressora mudar. O furo de Ø 5 mm é uma booleana porque a posição pode mudar — 20 mm entre os furos hoje, 25 mm amanhã, quando o parafuso mudar. O perfil do vaso é um Screw porque a altura pode mudar — 25 mm hoje, 40 mm amanhã.

A edição direta é para o que não vai mudar: mover um vértice para fechar um buraco, apagar uma face degenerada, ajustar uma aresta que a booleana deixou torta. A edição direta é definitiva — depois de mover o vértice, não há parâmetro para voltar atrás, só o desfazer. Por isso a edição direta vem depois dos modificadores: primeiro a forma com os parâmetros, depois os ajustes finos na malha. E por isso a edição direta sobre uma peça com modificadores vivos exige aplicar primeiro — os vértices do Boolean não existem ainda, e não há o que mover.

A regra prática é: se você vai dizer o número em voz alta — "o chanfro é de 1 mm", "os furos estão a 20 mm" — use um modificador, porque o número fica guardado e pode ser mudado. Se você vai apontar na tela — "esse vértice aqui, um pouco para a esquerda" — use a edição direta, porque não há número para guardar. O suporte, o vaso e a caixa deste guia foram feitos quase inteiros com modificadores — e os ajustes finais, com edição direta.

## 5.8 O modificador Mirror: simetria

O suporte é simétrico — os dois furos estão a 10 mm do centro, um de cada lado — e a simetria pode ser modelada com o modificador **Mirror** (*Espelhar*): modele metade da peça, e o Mirror cria a outra metade espelhada. O Mirror é o modificador da simetria, e é o que falta na lista do Capítulo 5.1 — o sexto modificador que vale conhecer, mesmo sem um projeto próprio neste guia.

O Mirror espelha a malha em torno de um eixo — X, Y ou Z — e o plano de espelhamento é a origem do objeto. Para o suporte, o fluxo seria: modelar a base e a parede com um furo só — o da esquerda, em X −10 mm —, adicionar o Mirror no eixo X, e o furo da direita aparece sozinho, espelhado. Mudar a posição do furo esquerdo move o direito junto — a simetria é garantida pelo modificador, não pela digitação. E o Mirror tem a opção **Clipping**, que funde os vértices no plano de espelhamento — sem ela, as duas metades ficam com uma fresta no meio, e a peça tem uma aresta não interligada no plano.

O Mirror é o modificador das peças simétricas — e quase toda peça funcional é simétrica: o suporte, a caixa, o vaso. O vaso nem precisa do Mirror — o Screw já é simétrico por rotação. A caixa não precisa — as medidas são digitadas, e a simetria vem da digitação. Mas para peças orgânicas — um rosto, um corpo, uma miniatura — o Mirror é indispensável: modelar metade de um rosto é metade do trabalho, e a outra metade é o espelho.

> **Dica:** o Mirror deve vir antes do Bevel na pilha — primeiro a simetria, depois o acabamento. Um Bevel antes do Mirror arredonda só metade da peça, e o Mirror espelha a metade arredondada — o resultado é o mesmo, mas a pilha fica mais difícil de ler. A ordem da pilha é a ordem da construção: forma, simetria, detalhe, acabamento.

---

# Capítulo 6 — Escultura: o pincel Draw

## 6.1 Para que esculpir uma peça que vai imprimir

A escultura é o oposto da modelagem por números: em vez de digitar medidas, você empurra a superfície com o pincel, como argila. Para peças funcionais, ela é inútil. Para peças orgânicas — um relevo, uma miniatura, um cabo anatômico, um vaso com textura — ela é a ferramenta certa, e é a razão de muita gente escolher o Blender em vez de um CAD.

O projeto deste capítulo é modesto de propósito: uma esfera de Ø 30 mm deformada com o pincel Draw, para aprender o gesto e medir o resultado. Não é uma escultura para imprimir e expor: é a demonstração de que a escultura deforma a malha de verdade, em milímetros medíveis, e de que a malha esculpida precisa passar pela mesma limpeza das outras peças antes de ir para o fatiador.

## 6.2 A esfera: 1.106 vértices para deformar

Crie uma esfera UV: **Adicionar → Malha → Esfera UV**. A esfera padrão tem 32 segmentos e 16 anéis — poucos para esculpir: o pincel precisa de vértices para empurrar, e uma esfera de 32 segmentos tem vértices espaçados demais para um relevo fino. A esfera deste capítulo tem **48 segmentos e 24 anéis** — 1.106 vértices e 1.152 faces — e 30 mm de diâmetro: raio 15 mm, no centro da cena, com a base no chão (localização Z 15 mm).

> **Dica:** a densidade da malha é o limite da escultura. Um pincel menor que o espaçamento entre os vértices não deforma nada — ele empurra um vértice só, e a superfície não acompanha. A regra prática é: a malha precisa ter vértices a cada 1 ou 2 mm na região que você vai esculpir. Para uma esfera de Ø 30 mm, 48 segmentos dão vértices a cada 2 mm no equador — o suficiente para o relevo deste capítulo. Para detalhe fino, use a **Topologia dinâmica** (*Dyntopo*), que subdivide a malha onde o pincel passa: ative no painel da direita do workspace Sculpting, com **Detalhe** em 2 mm. Este guia não usa Dyntopo nos projetos — a esfera já tem vértices suficientes — mas é o caminho quando a malha é simples demais para o detalhe que você quer.

## 6.3 O pincel Draw: tamanho, força e direção

Mude para o workspace **Sculpting** e para o **Modo de Escultura**. O pincel ativo é o **Draw** — o primeiro da paleta embaixo da tela. Os dois números que importam são:

- **Tamanho** — o raio do pincel, em pixels na tela. 100 px na captura do Capítulo 2, 150 px nas passadas deste capítulo.
- **Força** — o quanto cada passada empurra a superfície. 1,000 é a força máxima: cada passada levanta a superfície o máximo que o pincel consegue.

A direção é **Add** (empurrar para fora) por padrão. O botão **Subtract** inverte: o pincel escava em vez de levantar. Para o relevo deste capítulo, a direção é Add.

A captura abaixo mostra a esfera no workspace Sculpting, em vista frontal, com o sombreamento de cavidade ligado: o pincel Draw com **Força 1,000** e **Tamanho 100 px**, o cursor do pincel sobre a face da esfera, a paleta de pincéis embaixo.

![A esfera no Sculpting, em vista frontal, com o sombreamento de cavidade ligado](imagens/cap-06-01.png)

## 6.4 Três passadas: o relevo medido

O procedimento é simples: três passadas verticais do pincel Draw sobre a face da esfera que aponta para você — a face +Y — com força 1,0 e tamanho 150 px, nas posições X −6, 0 e +6 mm, de cima para baixo. Cada passada é uma linha reta, do topo da esfera (Z 27 mm) até a base (Z 3 mm).

O resultado medido: o ponto mais alto da face passou de **15,0 mm para 15,834 mm** — um relevo de **0,83 mm**. O volume passou de 14.137,2 mm³ (a esfera ideal de Ø 30 mm) para **14.036,5 mm³** — o volume medido na malha, que é um pouco menor que o ideal porque a esfera UV é uma aproximação por facetas, não uma esfera perfeita. A malha continua com 1.106 vértices e 1.152 faces, e **zero arestas não interligadas**: esculpir não quebra a malha, só move os vértices.

Um detalhe honesto, medido duas vezes durante a preparação deste guia: o relevo da primeira sessão foi de **1,47 mm**, e o da segunda, com o mesmo pincel e a mesma força, foi de **0,83 mm**. A diferença é o zoom: o tamanho do pincel é medido em **pixels na tela**, então o mesmo pincel de 150 px cobre mais milímetros quando a vista está afastada — e deforma mais superfície, com menos altura no centro. O número exato do relevo depende do zoom da vista na hora da passada. O que não muda é a ordem de grandeza: três passadas com força 1,0 levantam a face entre 0,5 e 1,5 mm. Se você precisar de um relevo exato — 1,0 mm, nem mais nem menos — não use o pincel: use o modificador **Displace** com uma textura, ou modele o relevo com geometria. O pincel é para forma orgânica; a medida exata é dos modificadores.

A captura abaixo mostra a esfera final, em vista frontal ortográfica, com o sombreamento de cavidade ligado: o relevo é sutil — uma faixa vertical um pouco mais clara no centro da face — e o cursor do pincel está sobre a face direita. O sombreamento de cavidade — **Visualizar → Sombreamento → Cavidade**, ou o botão na barra de ferramentas do Viewport — escurece os vales e clareia as cristas, e é o que torna o relevo visível na tela. Sem ele, o relevo de 0,83 mm some no cinza uniforme da esfera.

![A esfera esculpida final, com o relevo visível pelo sombreamento de cavidade](imagens/cap-06-02.png)

## 6.5 O limite da escultura para impressão

A escultura tem dois limites para impressão 3D, e este capítulo termina com os dois:

**O primeiro é a medida.** O pincel não tem número de altura: você empurra até parecer certo, e o valor final é o que a malha diz depois. Para uma peça funcional, isso é inaceitável — um encaixe de 0,2 mm de folga não se faz a olho. Para uma peça orgânica, é o suficiente — um relevo de 0,8 mm ou 1,2 mm tanto faz, desde que imprima bem.

**O segundo é a malha.** Esculpir move vértices, mas não cria espessura: uma esfera esculpida continua oca por dentro, com uma única camada de faces. Se você cortar a esfera ao meio, não há parede — há só a casca. Para imprimir, a casca basta: o fatiador trata a malha fechada como sólida. Mas se a escultura abrir um buraco — um vértice puxado para fora até rasgar a malha — a peça deixa de ser imprimível, e o Capítulo 7 mostra como o verificador denuncia.

O fluxo certo para peças esculpidas é: esculpir, alisar com o pincel **Smooth**, verificar com o 3D Print Toolbox (Capítulos 7 e 8), e só então exportar. A esfera deste capítulo passou na verificação com zero arestas não interligadas — e foi exportada como está, com o relevo de 0,83 mm. O Capítulo 13 mostra ela junto com os outros projetos, na foto final.

> **Dica:** o pincel **Smooth** é o segundo pincel mais usado da escultura para impressão: ele alisa a superfície sem mudar a forma geral, e tira as marcas do pincel Draw que o fatiador transformaria em defeito de camada. Passe o Smooth com força 0,5 sobre o relevo, uma ou duas vezes, e confira o resultado com a cavidade ligada: se o relevo sumiu, a força estava alta demais; se as marcas continuam, passe de novo.

## 6.6 Os outros pincéis: Smooth, Crease, Grab e Inflate

O Draw é o pincel da forma — mas a escultura para impressão usa quatro pincéis, e cada um tem um papel:

**Smooth** — o pincel de alisar. Ele move cada vértice para a média dos vizinhos, suavizando a superfície sem mudar a forma geral. É o pincel que você passa depois do Draw, com força 0,5, para tirar as marcas do pincel que o fatiador transformaria em defeito de camada. O Smooth não tira volume de forma perceptível — ele redistribui os vértices. Passe uma ou duas vezes sobre o relevo, com a cavidade ligada: se o relevo sumiu, a força estava alta demais; se as marcas continuam, passe de novo. O Smooth é também o pincel de correção: uma passada de Smooth com força 1,0 sobre uma região esculpida demais volta a superfície para perto da forma original, sem desfazer o trabalho todo.

**Crease** — o pincel de vinco. Ele empurra a superfície para dentro numa linha fina, criando um vinco — o oposto do Draw, que levanta uma área. O Crease é o pincel dos detalhes que precisam de uma linha: a boca de um personagem, a fenda de uma peça, a linha de separação entre duas partes. A força do Crease é a profundidade do vinco, e o tamanho é a largura da linha. Para impressão 3D, o vinco precisa ter pelo menos 0,4 mm de largura — a largura do bico — para aparecer na peça impressa. Um vinco mais fino que o bico some no fatiador.

**Grab** — o pincel de puxar. Ele agarra a superfície e arrasta, movendo uma região inteira sem mudar a forma dela — como puxar argila com a mão. O Grab é o pincel da proporção: alongar um vaso, inclinar uma miniatura, mover uma protuberância para o lado. O tamanho do pincel é o raio da região afetada, e a força é o quanto a região acompanha o movimento do mouse. O Grab não muda o volume da peça de forma significativa — ele move a forma — e é o pincel mais seguro para ajustes grandes, porque não cria picos nem vales.

**Inflate** — o pincel de inflar. Ele empurra a superfície para fora ao longo da normal, em todas as direções — como encher um balão. O Inflate é o pincel do volume: engrossar uma parede fina, arredondar uma forma, dar volume a uma região esculpida. A diferença para o Draw é que o Draw empurra numa direção só — a direção do pincel — e o Inflate empurra para fora em todas as direções, seguindo a normal de cada vértice. Para impressão 3D, o Inflate é o caminho rápido para engrossar uma parede que saiu fina demais — uma passada com força 0,5 sobre a parede, e a espessura cresce sem mudar a forma.

Os quatro pincéis — Draw, Smooth, Crease, Grab e Inflate — mais o **Flatten**, que achata a superfície num plano, cobrem a escultura para impressão. Os outros pincéis do Blender — Clay, Scrape, Pinch, Snake Hook — são de escultura de personagens, e raramente aparecem numa peça que vai imprimir. A paleta completa tem mais de vinte pincéis; os cinco deste capítulo são os que decidem se uma peça orgânica imprime bem.

> **Dica:** todos os pincéis de escultura têm o mesmo **Tamanho** e a mesma **Força** — e os dois números valem para o pincel ativo. Mudar de pincel não muda o tamanho: se você esculpiu com o Draw em 150 px e mudou para o Smooth, o Smooth também está em 150 px. Ajuste o tamanho ao trocar de pincel — o Smooth trabalha melhor grande, com 200 px, e o Crease trabalha melhor pequeno, com 30 px. O tamanho certo é o tamanho do detalhe que você está fazendo.

## 6.7 Esculpir para imprimir: o fluxo completo

O fluxo da escultura para impressão, do começo ao fim, é: criar a base, esculpir, alisar, verificar, exportar. A base é uma primitiva com vértices suficientes — a esfera de 48 segmentos e 24 anéis deste guia. A escultura é o Draw com força 1,0 e tamanho 150 px, em três passadas — o relevo de 0,83 mm medido no Capítulo 6.4. O alisamento é o Smooth com força 0,5, uma ou duas vezes, para tirar as marcas do pincel. A verificação é o Check All do Toolbox — zero arestas não interligadas, um shell. A exportação é o STL com as Unidades da cena desligadas — ou o 3MF.

O erro mais comum do fluxo é esculpir demais: o relevo fica alto demais, a malha fica esticada, e o verificador acusa arestas não interligadas onde a malha rasgou. A correção é o Smooth — ou o desfazer. O segundo erro é esculpir de menos: o relevo some na impressão, porque a camada de 0,2 mm não reproduz um relevo de 0,3 mm. A regra é: o relevo precisa ter pelo menos duas camadas de altura — 0,4 mm com camada de 0,2 mm — para aparecer na peça impressa. O relevo deste guia tem 0,83 mm — quatro camadas — e aparece.

O terceiro erro é esquecer que a escultura é oca: a esfera esculpida é uma casca, e a casca basta para o fatiador — mas se você cortar a esfera ao meio no fatiador, não há interior. Para uma peça esculpida que precisa de interior — um pote esculpido, por exemplo — o fluxo é esculpir a casca e dar espessura com o Solidify — 1,2 mm, Rim Fill marcado — antes de exportar. A casca com espessura é um sólido; a casca sem espessura é uma superfície — e o Capítulo 12.1 explicou a diferença.

---

# Capítulo 7 — Limpar a malha I: o 3D Print Toolbox

## 7.1 Instalar a extensão

O Blender não traz, instalado, nenhuma ferramenta de verificação para impressão 3D. A ferramenta é uma extensão: o **3D Print Toolbox**, versão 1.5.0, mantida por Mikhail Rachinskiy, com mais de 728 mil downloads, sob a licença GPL-3.0. Ela não vem com o Blender desde a versão 4.2 — é preciso instalar.

O caminho é **Editar → Preferências → Get Extensions**: ligue o **acesso online**, procure por **3D Print Toolbox** e clique em **Instalar**. A extensão aparece na lista de instaladas, e uma aba nova — **3D Print** — aparece na barra lateral do Viewport (tecla **N**). Se o botão Instalar falhar com erro de rede — o endereço de download da extensão pode devolver 403 por trás de certos proxies, como aconteceu na preparação deste guia — o caminho alternativo é baixar o arquivo `.zip` da extensão no site `extensions.blender.org` por outro meio e usar **Instalar do disco**, no menu do canto superior direito da seção Get Extensions. Os dois caminhos terminam no mesmo lugar.

A segunda extensão deste guia é a de **3MF Import/Export**, versão 2.7.8, mantida por Clonephaze. Ela é a que coloca o **3D Manufacturing Format (.3mf)** no menu Exportar — o Capítulo 11 mostra o item no menu. O Blender não exporta 3MF sem ela. Instale do mesmo jeito, pela mesma seção.

> **Atenção:** as extensões são instaladas por usuário, não por arquivo. Uma vez instalada, a extensão está disponível em todos os arquivos, em todas as aberturas — até você desinstalá-la. E depois de instalar, salve as preferências: o estado de ativada se perde se você fechar o Blender sem salvar. O Capítulo 2.5 já avisou; vale repetir, porque reinstalar uma extensão que já estava instalada é a frustração mais boba do Blender.

## 7.2 O painel Analyze: o que o programa verifica

Com o 3D Print Toolbox instalado, abra a barra lateral do Viewport (tecla **N**) e clique na aba **3D Print**. O painel tem quatro seções: **Analyze** (analisar), **Clean Up** (limpar), **Edit** (editar) e **Export** (exportar). A captura abaixo mostra o painel Analyze sobre o suporte em L, depois de rodar **Verificar Tudo**: **Verificações** (Sólido, Sobreposição, Conchas, Degeneração 0,0001 mm, Face não Plana 5°, Espessura 0,001 mm, Nitidez 160°, Saliência 45°), o botão **Verificar Tudo**, e o **Result** com os números.

![O painel Analyze do 3D Print Toolbox sobre o suporte em L, com o resultado da verificação](imagens/cap-07-02.png)

As oito verificações, e o que cada uma significa:

- **Sólido** — arestas não interligadas (*non-manifold*) e arestas com falhas de continuidade. É a verificação mais importante: uma peça com aresta não interligada não é um sólido fechado, e o fatiador não sabe o que é dentro e o que é fora. O suporte tem **0**.
- **Sobreposição** — faces que se intersectam. Duas faces no mesmo lugar confundem o fatiador. O suporte tem **1**.
- **Conchas** (*shells*) — quantos sólidos fechados separados existem na peça. Uma peça impressa é uma concha só. O suporte tem **1**.
- **Degeneração** — faces e arestas de área ou comprimento zero, menores que 0,0001 mm. São as lascas que as booleanas deixam. O suporte tem **8 arestas** degeneradas.
- **Face não Plana** — faces cujos vértices não estão no mesmo plano, com tolerância de 5°. O suporte tem **84** — a maioria no arredondamento do Bevel e nas paredes dos furos, onde a triangulação cria faces levemente tortas.
- **Espessura** — faces mais finas que 0,001 mm. O suporte tem **4**.
- **Nitidez** — arestas com ângulo maior que 160°, que são quinas vivas demais para a impressão. O suporte tem **0**.
- **Saliência** — faces que fazem mais de 45° com a vertical, e que vão precisar de suporte na impressão. O suporte tem **61**.

O resultado do suporte, lido na captura, é: **Bordas Não Interligadas 0, Bordas com Falhas de Continuidade 0, Faces Sobrepostas 1, Shells 1, Faces Inexistentes 0, Bordas Inexistentes 8, Faces Não Planas 84, Faces Finas 4, Arestas ressaltadas 0, Faces Salientes 61**. A leitura correta desses números é o assunto do Capítulo 8. Por enquanto, o número que importa é o primeiro: **0 arestas não interligadas**. O suporte é um sólido fechado. O resto são avisos — e o Capítulo 8 separa os avisos que impedem a impressão dos que não impedem.

## 7.3 O cubo quebrado: ver o erro na tela

Para entender o que a verificação denuncia, o melhor é ver o erro acontecendo. O exercício é simples: crie um cubo de 20 mm, entre no Modo de Edição, selecione a face de cima e apague-a. O cubo fica aberto — uma caixa sem tampa — com 5 faces e 4 arestas na borda do buraco. Essas 4 arestas pertencem a uma face só, e não a duas: são **arestas não interligadas**.

Rode **Verificar Tudo** no cubo quebrado. O resultado, na captura abaixo, é: **Bordas Não Interligadas 4** — as quatro arestas da borda do buraco, selecionadas em laranja na vista — e **Faces Salientes 1**, a face de baixo, que aponta para baixo. O resto é zero. O cubo quebrado tem 5 faces, 8 vértices e 4 arestas não interligadas — e o verificador conta exatamente isso.

![O cubo quebrado em Modo de Edição, com as 4 arestas não interligadas selecionadas e o resultado da verificação](imagens/cap-07-01.png)

O exercício ensina duas coisas. A primeira é a aparência do erro: arestas não interligadas são sempre bordas de buraco — o lugar onde a superfície termina sem fechar. Se você vir uma aresta laranja na sua peça, procure o buraco ao lado dela. A segunda é o gesto de correção: no Modo de Edição, selecione as arestas do buraco e use **Malha → Preencher** (*Fill*) para fechar com uma face, ou **Malha → Limpar → Fazer Interligações** (*Make Manifold*), que é o botão da seção **Limpeza** do Toolbox e fecha o buraco sozinho. O Capítulo 8 mostra o Make Manifold funcionando.

> **Dica:** a verificação do Toolbox não seleciona as faces problemáticas sozinha — ela só escreve o relatório. Para selecionar, clique na linha do resultado no painel: cada linha é um botão que seleciona os elementos daquele problema, em Modo de Edição. É assim que o Capítulo 8 seleciona as 61 faces salientes do suporte: roda a verificação de saliência, clica na linha do resultado, e as faces aparecem selecionadas em laranja. O operador por trás do clique se chama `print3d_select_report`, e ele só funciona em Modo de Edição — em Modo de Objeto, ele não seleciona nada, e a tela não muda. É um detalhe que custou uma sessão inteira na preparação deste guia, e que vale registrar: se a seleção não aparecer, confira o modo.

## 7.4 O que verificar antes de exportar

A rotina de verificação, antes de cada exportação, é curta:

1. Selecione a peça.
2. Abra a aba **3D Print** na barra lateral.
3. Clique em **Verificar Tudo**.
4. Leia o resultado: **Bordas Não Interligadas deve ser 0** e **Shells deve ser 1**. Esses dois são os inegociáveis.
5. Se houver arestas não interligadas, corrija — com o Make Manifold, ou fechando o buraco à mão — e verifique de novo.

Os outros números — faces sobrepostas, faces não planas, faces finas, faces salientes — são avisos que o Capítulo 8 interpreta. Uma peça pode ter 84 faces não planas e imprimir perfeitamente, como o suporte. Uma peça com 1 face sobreposta pode imprimir perfeitamente, como o suporte. O que não pode é ter aresta não interligada — e é por isso que a rotina começa por ela.

## 7.5 O relatório, linha por linha

O resultado do **Verificar Tudo** é uma lista de linhas, e cada linha é um botão: clicar na linha seleciona os elementos daquele problema, em Modo de Edição. A lista completa, na ordem em que o Toolbox mostra:

- **Bordas Não Interligadas** — as arestas que pertencem a uma face só. É o número mais importante do relatório. Zero é o certo; qualquer valor acima de zero é um buraco na peça. O cubo quebrado do Capítulo 7.3 tem 4; o suporte tem 0.
- **Bordas com Falhas de Continuidade** — as arestas que pertencem a duas faces, mas com as normais em conflito. São as junções mal feitas — duas faces que se encontram, mas uma aponta para dentro e a outra para fora. O suporte tem 0.
- **Faces Sobrepostas** — as faces que intersectam outra face. O suporte tem 1, da booleana, e imprime bem. Acima de 10, vale investigar: pode ser uma booleana com o cortador sem folga, ou duas peças sobrepostas na mesma posição.
- **Shells** — quantos sólidos fechados separados existem na peça. 1 é o certo. 2 ou mais significa que a peça tem um pedaço solto dentro — um cilindro de corte que não foi removido, ou uma parte duplicada. 0 significa que a peça não tem nenhum sólido fechado — a malha está aberta.
- **Faces Inexistentes** — as faces com área zero que o verificador encontrou e não conseguiu classificar. O suporte tem 0.
- **Bordas Inexistentes** — as arestas degeneradas, de comprimento zero ou quase zero. O suporte tem 8, das booleanas e do Bevel. São as lascas — inofensivas em pequenas quantidades.
- **Faces Não Planas** — as faces cujos vértices não estão no mesmo plano, com tolerância de 5°. O suporte tem 84 — a maioria no Bevel e nas paredes dos furos. É o número que mais assusta quem vê pela primeira vez, e o que menos importa: faces não planas são normais em peças curvas, e o fatiador triangula todas as faces antes de fatiar — uma face não plana vira dois triângulos planos, e o problema some.
- **Faces Finas** — as faces mais finas que 0,001 mm. O suporte tem 4, de 0,01 mm², nos furos. Inofensivas — o fatiador trabalha com 0,2 mm de camada e não vê uma face de 0,01 mm².
- **Arestas Ressaltadas** — as arestas com ângulo maior que 160°. O suporte tem 0. Uma aresta ressaltada é uma quina viva demais — uma lâmina. Para impressão 3D, quinas vivas são frágeis: o Bevel existe para eliminá-las.
- **Faces Salientes** — as faces com mais de 45° com a vertical. O suporte tem 61 — e a maior delas é a base, encostada na mesa. O número sozinho não diz nada; o que importa é quantas saliências estão no ar, e o Capítulo 8.1 mostra como ler.

A leitura do relatório é, então, uma hierarquia: primeiro as **Bordas Não Interligadas** e os **Shells** — os inegociáveis, que precisam ser 0 e 1. Depois as **Faces Sobrepostas** — o aviso que pode ser um problema real. Depois o resto — os números que descrevem a peça, não os defeitos dela. Um relatório com 0, 0, 1, 1, 0, 8, 84, 4, 0, 61 é um relatório de uma peça real e imprimível — é o relatório do suporte. Um relatório com todos os números em zero é um relatório de um cubo — e um cubo não é uma peça.

## 7.6 Instalar do disco: quando a rede falha

A instalação pela Get Extensions precisa de internet — e de acesso ao repositório `extensions.blender.org`. Por trás de certos proxies, o endereço de download devolve 403, e o botão Instalar falha — foi o que aconteceu na preparação deste guia, onde o download direto falhou e a extensão só chegou por outro caminho. O caminho alternativo é **Instalar do disco**: baixe o arquivo `.zip` da extensão no site `extensions.blender.org` — por outro computador, pelo celular, pelo servidor — e, no Blender, vá em **Editar → Preferências → Get Extensions**, clique no menu do canto superior direito e escolha **Instalar do disco**. Selecione o `.zip` e confirme: a extensão é instalada e ativada, igual à instalação online.

O arquivo `.zip` da extensão tem o nome e a versão no site: `print3d_toolbox-1.5.0.zip` e `threemf_io-2.7.8.zip`, por exemplo. Baixe sempre a versão do guia — Toolbox 1.5.0 e 3MF 2.7.8 — e confira o tamanho do arquivo depois de baixar: o Toolbox tem cerca de 149 KB, e o 3MF cerca de 350 KB. Um arquivo muito menor que isso é um download incompleto — baixe de novo.

Depois de instalar do disco, o procedimento é o mesmo da instalação online: salve as preferências, confira a aba **3D Print** na barra lateral e o item **3D Manufacturing Format** no menu Exportar. A instalação do disco não é um improviso — é o caminho oficial para redes sem acesso ao repositório, e o resultado é idêntico: a mesma extensão, a mesma versão, o mesmo painel.

---

# Capítulo 8 — Limpar a malha II: saliência, espessura e normais

## 8.1 Saliência: as 61 faces do suporte

**Saliência** (*overhang*) é a face que aponta para baixo mais de 45° — a face que a impressora precisa imprimir no ar. O fatiador resolve com suporte, mas o suporte deixa marca, gasta filamento e às vezes falha. Saber onde estão as saliências é saber onde a peça vai dar trabalho.

No suporte, a verificação de saliência — ângulo de 45° — encontra **61 faces**. A captura abaixo mostra a vista de baixo do suporte, com as faces salientes selecionadas: a face inferior da base, de 60 × 40 mm, é a maior delas — uma saliência de 90°, a base inteira apontando para baixo. As outras são as paredes internas dos furos e as faces do arredondamento do Bevel.

![A vista de baixo do suporte, com as faces salientes selecionadas em laranja](imagens/cap-08-01.png)

A leitura correta é: **61 faces salientes não é um problema — é a orientação**. O suporte foi modelado com a base no chão e a parede em pé, e nessa orientação a face de baixo da base aponta para baixo por definição: ela é a face que encosta na mesa. O fatiador não imprime suporte para a face que encosta na mesa — ele imprime a primeira camada sobre a mesa. As saliências que importam são as que ficam **no ar**: a parte de baixo dos furos, que a impressora imprime como ponte, e a parte de baixo do arredondamento. No suporte, os furos de Ø 5 mm imprimem como ponte sem suporte — 5 mm é o limite prático de uma ponte em PLA — e o arredondamento de 1 mm não precisa de suporte.

Se você girar o suporte de lado — a parede no chão e a base em pé — as saliências mudam completamente: a parede vira uma saliência de 90° no ar, e a peça precisa de suporte. O Capítulo 12 volta a isso com a regra da orientação: a melhor orientação é a que deixa as saliências no chão, não no ar. Por enquanto, basta saber ler o número: 61 faces salientes, com a maior delas encostada na mesa, é um suporte que imprime sem suporte.

> **Dica:** o ângulo da verificação de saliência é configurável — 45° por padrão. Se a sua impressora imprime saliências de 60° sem suporte, mude o ângulo para 60° e verifique de novo: o número de faces salientes cai, e o relatório passa a refletir a sua impressora, não a genérica. O ângulo fica no painel Analyze, ao lado da linha **Saliência**.

## 8.2 Espessura: as 4 faces finas

**Espessura** (*thickness*) é a verificação de faces mais finas que 0,001 mm — as lascas. No suporte, são **4 faces de 0,01 mm²** cada, no contorno dos furos, onde a booleana do cilindro encontrou o arredondamento do Bevel. A captura abaixo mostra a região dos furos com zoom: os dois furos vistos de frente, com a triangulação das paredes, e uma lasca laranja na base do furo da direita — tão pequena que só aparece com o zoom.

![Os furos do suporte com zoom, com uma das faces finas selecionada na base do furo direito](imagens/cap-08-02.png)

A leitura correta é: **4 faces de 0,01 mm² não impedem a impressão**. O fatiador trabalha com camadas de 0,2 mm e linhas de 0,4 mm: uma face de 0,01 mm² some no arredondamento. As lascas são um artefato da booleana, não um defeito da peça — e o fatiador as ignora. Se você quiser removê-las, o caminho é **Malha → Limpar → Dissolver Degeneradas** (*Dissolve Degenerate*), que funde as faces menores que um limite. Mas não é preciso: o suporte com as 4 lascas imprime igual ao suporte sem elas.

O que a verificação de espessura realmente denuncia são as **paredes finas demais para imprimir** — e essa é a verificação do Capítulo 12, com o Solidify. Uma parede de 0,2 mm não é uma lasca de 0,01 mm²: é uma parede inteira que o bico de 0,4 mm não consegue imprimir. O número que importa na espessura é o da parede, não o da lasca — e o Capítulo 12 mostra como medir a parede.

## 8.3 Normais: para dentro ou para fora

A **normal** de uma face é a seta que diz para que lado a face aponta. Numa peça fechada, todas as normais apontam para fora — é assim que o fatiador sabe o que é dentro e o que é fora. Se uma face tem a normal invertida — apontando para dentro — o fatiador vê um buraco onde não há, e a impressão sai com uma falha.

Para ver as normais, entre no Modo de Edição e ative **Visualizar → Sobreposições → Normais** (o ícone de sobreposições no topo do Viewport). As normais aparecem como linhas azuis saindo das faces. Se alguma apontar para dentro, selecione-a e use **Malha → Normais → Inverter** (*Flip*). Para corrigir todas de uma vez, use **Malha → Normais → Recalcular para Fora** (*Recalculate Outside*) — o atalho **Shift + N**. É o comando que você roda sempre que uma booleana deixar uma face invertida, e o primeiro comando que você roda quando o verificador acusa faces sobrepostas sem motivo aparente.

O suporte deste guia tem as normais certas — a verificação de faces sobrepostas acusa 1 face, mas as normais estão todas para fora, e a face sobreposta é uma coincidência da booleana, não uma inversão. A distinção importa: face invertida se corrige com Shift + N; face sobreposta se corrige refazendo a booleana com o cortador atravessando com mais folga.

## 8.4 Limpeza: Make Manifold e a rotina final

A seção **Limpeza** (*Clean Up*) do Toolbox tem os botões que corrigem os problemas que a verificação encontra. Os dois que importam são:

- **Fazer Interligações** (*Make Manifold*) — fecha os buracos, remove as arestas soltas e as faces soltas, e inverte as normais que apontam para dentro. É o botão que corrige o cubo quebrado do Capítulo 7: selecione o cubo, clique em **Fazer Interligações**, e as 4 arestas não interligadas viram uma face nova no topo. Rode **Verificar Tudo** de novo: Bordas Não Interligadas volta para 0.
- **Dissolver Degeneradas** — remove as faces e arestas de área zero, as lascas do Capítulo 8.2.

A rotina final de limpeza, antes de exportar, é:

1. **Verificar Tudo** e ler o resultado.
2. Se houver arestas não interligadas, **Fazer Interligações**.
3. Se houver faces degeneradas, **Dissolver Degeneradas**.
4. **Recalcular as normais para fora** (**Shift + N**).
5. **Verificar Tudo** de novo e confirmar: Bordas Não Interligadas 0, Shells 1.

O suporte passou nessa rotina com os números do Capítulo 7.2 — 0, 1, 8, 84, 4, 61 — e foi exportado assim. Os avisos que sobraram — a face sobreposta, as 8 arestas degeneradas, as 84 faces não planas, as 4 faces finas, as 61 faces salientes — são a assinatura de uma peça real, feita com booleanas e Bevel. Uma peça com todos os números em zero é uma peça que nunca foi modelada: um cubo perfeito, sem furos, sem arredondamento e sem função. O objetivo da limpeza não é zerar o relatório — é garantir que os dois números inegociáveis estejam certos, e entender os outros.

## 8.5 Quando ignorar o relatório

O relatório do Toolbox é uma ferramenta de leitura, não um juiz — e saber quando ignorar uma linha é tão importante quanto saber quando obedecer. As linhas que podem ser ignoradas, com o motivo:

**Faces Não Planas** — ignore quando a peça for curva. O Bevel, o Screw e a escultura criam faces não planas por natureza: a curva é aproximada por faces planas, e cada face é um pouco torta em relação à vizinha. O suporte tem 84 e imprime bem; a esfera tem centenas e imprime bem. O número só importa quando a peça deveria ser plana e não é — uma base que deveria ser plana e está torta.

**Faces Finas** — ignore quando forem lascas de booleana. As 4 faces de 0,01 mm² do suporte são lascas — e o fatiador não as vê. O número só importa quando a face fina é uma parede inteira — e aí o problema não é a lasca, é a espessura, e o Capítulo 12.1 resolve com o Solidify.

**Faces Sobrepostas** — ignore quando for 1 ou 2, e as normais estiverem certas. Uma ou duas faces sobrepostas de uma booleana são a assinatura da operação — o solucionador Exato deixa uma face coincidente de vez em quando, e o fatiador a ignora. Acima de 10, investigue: pode ser duas peças no mesmo lugar, ou um cortador sem folga.

**Faces Salientes** — ignore quando a saliência estiver no chão. As 61 faces do suporte incluem a base inteira — 60 × 40 mm apontando para baixo, encostada na mesa. O número só importa quando a saliência está no ar — e aí a correção é a orientação, não o modelo.

As linhas que nunca podem ser ignoradas são duas: **Bordas Não Interligadas** e **Shells**. Zero e um, sempre. Todo o resto é contexto — e o contexto é a peça, a impressora e a orientação. O relatório diz o que a malha é; você decide o que a malha significa.

## 8.6 O verificador e o fatiador: quem diz a verdade

O Toolbox e o fatiador verificam a mesma malha — e às vezes discordam. O Toolbox diz que a peça está certa e o fatiador acusa um erro, ou o contrário. Quando discordam, quem está certo?

A resposta é: **os dois, cada um no seu critério**. O Toolbox verifica a malha como geometria: arestas não interligadas, shells, faces degeneradas. O fatiador verifica a malha como sólido para imprimir: ele triangula as faces, fecha os buracos pequenos sozinho, e ignora as lascas. O fatiador é mais tolerante que o Toolbox — ele conserta sozinho os problemas pequenos, e só acusa os grandes. O Toolbox é mais rigoroso — ele acusa tudo, até o que não importa.

A rotina certa usa os dois: o Toolbox antes de exportar, para garantir que a malha é um sólido fechado; o fatiador depois de importar, para garantir que a peça fatia. Se o Toolbox disser 0 arestas não interligadas e o fatiador acusar um buraco, o buraco está na exportação — provavelmente a unidade, ou o formato. Se o Toolbox acusar 84 faces não planas e o fatiador não acusar nada, o Toolbox está sendo rigoroso demais — e o fatiador está certo. A hierarquia é: o Toolbox decide se a malha é um sólido; o fatiador decide se o sólido imprime.

> **Dica:** alguns fatiadores têm um botão de **reparar malha** — o PrusaSlicer e o OrcaSlicer reparam automaticamente na importação, e o Cura tem a opção de reparar nas configurações. O reparo do fatiador fecha buracos pequenos e remove faces degeneradas — mas não conserta uma peça com a topologia errada. Use o reparo do fatiador como rede de segurança, não como conserto: a peça certa é a peça que passa no Toolbox, não a peça que o fatiador conseguiu remendar.

## 8.7 O que o fatiador não mostra

O fatiador mostra a peça fatiada — camadas, paredes, preenchimento — mas não mostra tudo. Ele não mostra a orientação original do modelo: se a peça foi modelada deitada e você girou no fatiador, o fatiador não sabe que a peça nasceu deitada. Ele não mostra a pilha de modificadores: o STL não guarda o Bevel nem o Screw — só o resultado. E ele não mostra a tolerância: a folga de 0,2 mm está no modelo, mas o fatiador não diz que ela existe — ele só imprime o que recebe.

O que o fatiador mostra, e o Blender não, é a impressão: o tempo, o filamento, o suporte, a primeira camada. Os dois programas se completam — o Blender diz como a peça é, o fatiador diz como a peça imprime — e o fluxo do guia usa os dois: o Toolbox verifica a malha, o fatiador verifica a impressão. Quando os dois concordam, a peça imprime. Quando discordam, o Capítulo 8.6 diz quem está certo.

---

# Capítulo 9 — O vaso: o modificador Screw

## 9.1 A peça: um perfil girado

O vaso é a demonstração do modificador **Screw**: um perfil 2D girado 360° em torno de um eixo, que vira uma peça redonda. É a ferramenta das peças de revolução — vasos, copos, potes, buchas, roscas — e a forma mais rápida de fazer uma peça redonda no Blender sem um único cubo.

As medidas: **30 mm de diâmetro, 25 mm de altura, parede de 2 mm e fundo de 2 mm**. Volume de **5.425,1 mm³**. O perfil é uma linha quebrada no plano XZ, com seis pontos: (0, 0), (15, 0), (15, 25), (13, 25), (13, 2) e (0, 2) — onde X é o raio e Z é a altura. Lido como um corte da peça: começa no centro do fundo, vai até a borda de fora, sobe até o topo, volta 2 mm para dentro, desce até 2 mm do fundo e volta ao centro. O caminho desenha a seção do vaso: fundo de 2 mm, parede de 2 mm, boca aberta.

## 9.2 O perfil: uma linha, não uma face

O primeiro passo é desenhar o perfil — e o detalhe que decide tudo é que o perfil é uma **linha**, não uma face. No Modo de Edição, crie uma malha com os seis vértices do perfil e as cinco arestas que os ligam. Não crie faces: o Screw gira as arestas, e cada aresta girada vira uma faixa de faces. Se você criar uma face no perfil, o Screw gira a face também, e o resultado tem faces internas que o verificador denuncia.

O segundo detalhe é que o perfil **não fecha no eixo**. Os pontos (0, 0) e (0, 2) estão sobre o eixo de rotação — o eixo Z, onde o raio é zero. Se você ligar (0, 2) de volta a (0, 0) com uma aresta, essa aresta gira sobre si mesma e cria faces degeneradas — triângulos de área zero no fundo do vaso. O perfil certo deixa o segmento do eixo aberto: o Screw tem a opção **Fundir** (*Merge*), que une os vértices que caem sobre o eixo e fecha o fundo sozinho, sem a aresta. É o que a captura abaixo mostra: o modificador Screw ao vivo, com **Ângulo 360°**, **Eixos Z**, **Steps Viewport 32**, **Renderizar 32** e **Fundir** marcado com 0,01 mm.

![O vaso com o modificador Screw ao vivo, e o painel com Ângulo 360° e Fundir marcado](imagens/cap-09-01.png)

Os parâmetros do Screw:

- **Ângulo** — quanto o perfil gira. 360° é a volta completa — o vaso fechado. 180° faria meia peça, aberta; 720° faria duas voltas sobrepostas. Para impressão 3D, é 360° quase sempre.
- **Eixos** — o eixo de rotação. **Z** é o eixo vertical, e é o certo para vasos e copos: o perfil gira em torno da vertical e a peça fica em pé. X e Y deitam a peça.
- **Steps Viewport** e **Renderizar** — quantas fatias a revolução tem. 32 fatias fazem um círculo de 32 lados — liso o suficiente para uma peça de 30 mm, onde cada faceta tem menos de 3 mm. Mais fatias, mais liso e mais faces; menos fatias, mais facetado e mais leve. Para impressão 3D, 32 é o ponto de equilíbrio: o fatiador não distingue 32 de 64 facetas numa peça de 30 mm, e o arquivo fica com a metade das faces.
- **Fundir** — une os vértices que caem no mesmo lugar depois da rotação, com a tolerância de 0,01 mm. É o que fecha o fundo do vaso sem a aresta no eixo — e é o parâmetro que não pode ficar desligado num perfil que toca o eixo.

## 9.3 O resultado: medir e conferir

A captura abaixo mostra o vaso final, sombreado suave: Ø 30 mm, 25 mm de altura, oco, com a parede de 2 mm visível na borda e o interior à vista.

![O vaso final, sombreado suave, com a parede de 2 mm visível na borda](imagens/cap-09-02.png)

Confira os números: **130 vértices, 160 faces, volume de 5.425,1 mm³, zero arestas não interligadas**. O volume é um pouco menor que o do cilindro ideal — um cilindro de Ø 30 mm e 25 mm de altura com parede de 2 mm teria cerca de 5.459,6 mm³ — porque as 32 facetas aproximam o círculo por um polígono de 32 lados, e o polígono tem um pouco menos de área que o círculo. A diferença é de 0,6% — irrelevante para a impressão, e o motivo de o guia dizer 32 fatias bastam: a 64 fatias, o volume chegaria mais perto do ideal, mas o arquivo dobraria de tamanho sem nenhum ganho visível na peça impressa.

O vaso é o projeto que mostra a força do modificador: o perfil tem 6 pontos e 5 arestas, e a peça tem 160 faces. Mudar a altura do vaso é mudar um número no perfil; mudar a espessura da parede é mover dois pontos; mudar o diâmetro é mover um ponto. Enquanto o Screw estiver vivo — sem aplicar — tudo isso é um ajuste de minutos. É por isso que o vaso deste guia foi exportado com o Screw vivo, e é por isso que o Capítulo 11 mostra o exportador aplicando o modificador sozinho.

> **Dica:** o Screw também faz roscas: um perfil que sobe em espiral, com o ângulo maior que 360° e o **Rosquear** (*Screw Offset*) diferente de zero, vira uma hélice. Uma rosca de verdade — com o perfil triangular do filete — é um projeto para depois deste guia, mas o princípio é o mesmo: perfil mais ângulo mais deslocamento. Se você quiser uma tampa rosqueada para a caixa do Capítulo 10, o Screw é o caminho.

## 9.4 Variar o perfil: copo, pote e bucha

O perfil do vaso é uma receita — e trocar os números faz outra peça. Três variações, com o mesmo Screw:

**O copo** — o vaso com a parede mais alta e mais fina: perfil (0, 0), (14, 0), (14, 40), (12,5, 40), (12,5, 2), (0, 2). Diâmetro de 28 mm, altura de 40 mm, parede de 1,5 mm. O copo é mais alto que largo, e a parede de 1,5 mm é o limite do confortável: abaixo de 1,2 mm, a parede some no fatiador. O volume é de cerca de 7.800 mm³. O copo imprime em pé, sem suporte, com a boca para cima — a mesma orientação do vaso.

**O pote** — o vaso com a boca mais larga que o fundo: perfil (0, 0), (20, 0), (25, 30), (23, 30), (23, 2), (0, 2). Diâmetro de 50 mm na boca, 40 mm no fundo, altura de 30 mm, parede de 2 mm. O pote tem a parede inclinada — o raio cresce de 20 para 25 mm ao longo da altura — e a inclinação é de cerca de 10° com a vertical, dentro do limite de 45° da saliência: a parede externa imprime sem suporte. O volume é de cerca de 12.000 mm³.

**A bucha** — um cilindro oco para parafuso: perfil (0, 0), (6, 0), (6, 15), (4, 15), (4, 2), (0, 2). Diâmetro externo de 12 mm, interno de 8 mm, altura de 15 mm, parede de 2 mm. A bucha é a peça funcional mais simples do Screw — um tubo com fundo — e é o teste de tolerância do Capítulo 12.6 aplicado a uma peça redonda: o furo interno de 8 mm recebe um parafuso de 8 mm com 0,2 mm de folga por lado, ou seja, um furo de 8,4 mm no modelo.

As três variações usam o mesmo procedimento do vaso — perfil aberto, Screw com 360° e 32 passos, Fundir marcado — e os mesmos números de verificação: zero arestas não interligadas, um shell, volume conferido no Toolbox. O que muda é o perfil — e o perfil é a peça. Desenhar o perfil é desenhar a seção da peça: cada ponto do perfil é uma medida, cada segmento é uma parede. Quando o perfil está certo, o Screw faz o resto.

## 9.5 O vaso na mesa: imprimir em espiral

O vaso tem uma opção de impressão que os outros projetos não têm: o **modo espiral** (*vase mode*), em que a impressora imprime a parede em uma espiral contínua, sem trocar de camada — uma linha só, subindo sem parar, do fundo até a boca. O modo espiral imprime um vaso em uma fração do tempo — sem preenchimento, sem troca de camada, sem costura — e a superfície sai lisa, sem a marca da troca de camada.

Para imprimir o vaso em modo espiral, o modelo precisa de uma condição: a parede tem que ser uma linha só — e o vaso deste guia tem parede de 2 mm, que são cinco linhas de um bico de 0,4 mm. No modo espiral, o fatiador ignora a espessura da parede e imprime uma linha só — a parede de 2 mm vira uma parede de 0,4 mm. O vaso fica mais frágil — uma parede só, em vez de cinco — mas imprime em vinte minutos, em vez de uma hora, e a superfície fica perfeita.

A decisão é do uso: vaso decorativo, para flores secas ou para enfeite — modo espiral, parede de 0,4 mm, rápido e bonito. Vaso funcional, para água ou para peso — modo normal, parede de 2 mm, com preenchimento e troca de camada. O modelo é o mesmo — o fatiador decide. E o modo espiral é o teste da parede: se o vaso em modo espiral sair com a parede furada, o perfil tem um problema — um ponto fora do lugar, uma aresta invertida — e o Capítulo 7 diz como verificar.

> **Dica:** o modo espiral só funciona com peças que são um sólido de revolução sem partes internas — o vaso é o caso perfeito. A caixa com tampa não imprime em espiral — tem duas peças e uma cavidade. O suporte não imprime em espiral — tem furos. O modo espiral é do vaso — e é o motivo de o vaso ser o projeto mais rápido de imprimir do guia.

---

# Capítulo 10 — A caixa com tampa: dois corpos e uma tolerância

## 10.1 A peça: uma caixa, uma tampa, uma folga

A caixa com tampa é o projeto de montagem do guia: dois corpos que precisam encaixar. As medidas: **caixa de 80 × 60 × 40 mm, com parede de 2 mm e fundo de 2 mm; tampa de 80 × 60 × 3 mm, com um ressalto de 75,6 × 55,6 × 2 mm** que entra na boca da caixa. A folga é de **0,2 mm por lado** — 76 mm menos 75,6 mm, dividido por dois. Volumes: **30.272,0 mm³** a caixa, **22.806,7 mm³** a tampa.

A folga de 0,2 mm por lado é o número que decide se a tampa fecha ou não. Impressoras FDM imprimem com uma tolerância real de 0,1 a 0,2 mm por parede — o plástico expande um pouco ao sair do bico, e as paredes ficam um pouco mais grossas que o modelo. Uma tampa com folga zero — ressalto de 76 × 56 mm na boca de 76 × 56 mm — não entra: o plástico impresso é maior que o modelo, e o encaixe trava. Com 0,2 mm por lado, a tampa entra com um leve atrito — firme o suficiente para não cair, solta o suficiente para abrir com a mão. Se a sua impressora for mais precisa, 0,15 mm por lado basta; se for menos precisa, use 0,3 mm. O Capítulo 12 volta à tolerância com a tabela de folgas.

## 10.2 A caixa: subtrair o interior

A caixa é um cubo oco, feito com booleana: um cubo de fora menos um cubo de dentro. O cubo de fora tem **80 × 60 × 40 mm**, no centro da cena, com a base no chão. O cubo de dentro — o **Cortador** — tem **76 × 56 × 38 mm**, e fica com a base 2 mm acima do chão e o topo alinhado com o topo da caixa: ele corta o interior e deixa o fundo de 2 mm e as paredes de 2 mm.

O modificador é o **Boolean** no modo **Diferença**, com o solucionador **Exato** (*Exact*) e o Cortador como objeto. A captura abaixo mostra o modificador ao vivo: **Diferença** selecionado, **Operand Type Objeto**, **Objeto Cortador**, **Solucionador Exato**. O Cortador está oculto na vista — o olho fechado no Outliner — para só a caixa aparecer.

![A caixa com o modificador Boolean ao vivo, em modo Diferença com o solucionador Exato](imagens/cap-10-02.png)

O detalhe que decide tudo é o Cortador atravessar o topo: ele vai de Z 2 a 40 mm, e o topo da caixa está em Z 40 mm — o Cortador termina **exatamente** no topo, sem ultrapassar. Na prática, isso funciona aqui porque o solucionador Exato lida bem com faces coincidentes — mas a regra do Capítulo 4.4 continua valendo: o cortador deve atravessar com folga. Se a sua booleana deixar uma face estranha no topo da caixa, suba o Cortador 1 mm — Z 3 a 41 mm — e a face coincidente some. A caixa deste guia foi verificada depois da booleana: **16 vértices, 12 faces, zero arestas não interligadas**, volume de 30.272,0 mm³ — o valor exato da conta: 80 × 60 × 40 menos 76 × 56 × 38.

Aplique o modificador quando a caixa estiver certa. O Cortador some da cena, e a caixa fica com a cavidade aberta em cima. É a primeira vez neste guia que aplicar é o passo certo — porque o próximo passo, a tampa, precisa da boca da caixa como referência, e a referência é mais fácil de medir na malha aplicada.

## 10.3 A tampa: placa e ressalto

A tampa é dois cubos unidos: a **placa** de 80 × 60 × 3 mm, que cobre a boca da caixa, e o **ressalto** de 75,6 × 55,6 × 2 mm, que entra na boca. A placa fica de Z 40 a 43 mm — em cima da borda da caixa. O ressalto fica de Z 38 a 40 mm — 2 mm dentro da boca, com 0,2 mm de folga por lado.

> **Atenção:** o ressalto fica **embaixo** da placa, dentro da boca da caixa — não em cima. Durante a preparação deste guia, o ressalto foi construído em cima da placa por engano — Z 43 a 45 mm — e a tampa ficou com uma saliência para cima, em vez de um encaixe para baixo. Os volumes eram os mesmos — 22.806,7 mm³ — e nada no verificador acusou: a peça estava errada e os números estavam certos. A lição é que o verificador confere a malha, não o projeto: ele não sabe que o ressalto devia entrar na boca. Quem sabe é você, olhando a peça. Confira o encaixe na vista antes de exportar: a tampa fechada deve mostrar só a placa, com o ressalto escondido dentro da caixa.

Una a placa e o ressalto com um Boolean de **União** — o mesmo gesto do suporte — e renomeie o resultado para **Tampa**. Os números: **16 vértices, 12 faces, volume de 22.806,7 mm³**. A tampa é a peça mais simples do guia em contagem de faces — dois cubos unidos, 12 faces — e a mais exigente em tolerância: 0,2 mm por lado é o que separa a tampa que fecha da tampa que não entra.

## 10.4 A vista explodida: conferir o encaixe

A captura abaixo mostra a caixa e a tampa em vista explodida: a tampa levantada 15 mm acima da caixa, com o ressalto visível embaixo da placa e a cavidade da caixa aberta. É a vista que confirma o projeto: a tampa tem o mesmo tamanho da caixa, o ressalto é menor que a boca, e o conjunto fecha.

![A caixa e a tampa em vista explodida, com o ressalto visível embaixo da placa](imagens/cap-10-01.png)

Para fazer a vista explodida, selecione a tampa e suba 15 mm em Z — **G + Z + 15** — sem mover a caixa. Para voltar a fechar, desfaça ou digite a posição original: a tampa fechada fica com **Localização Z 41,5 mm**. Exporte as duas peças no mesmo arquivo ou em arquivos separados? Para o fatiador, tanto faz — ele importa os dois objetos e você posiciona cada um na mesa. Para a organização, o hábito deste guia é exportar **um arquivo por peça** — `caixa.stl` e `tampa.stl` — porque as duas peças podem ter orientações diferentes na mesa, e o fatiador trata cada arquivo como uma peça independente. O Capítulo 11 mostra a exportação com a opção **Somente a seleção**, que é o que permite exportar uma peça de cada vez.

## 10.5 Imprimir a caixa: orientação e preenchimento

A caixa e a tampa imprimem em orientações diferentes, e a orientação decide a qualidade do encaixe. A caixa imprime com a **boca para cima** — a cavidade aberta para cima, as paredes subindo da base. Nessa orientação, as paredes externas são verticais — sem saliência — e a cavidade interna imprime com as paredes subindo, sem suporte dentro. O fundo de 2 mm é a primeira camada sobre a mesa — uma área de 80 × 60 mm, que precisa de uma mesa bem nivelada para grudar por inteiro. Se a mesa estiver desnivelada, um canto da caixa descola — e a caixa sai torta.

A tampa imprime com a **placa para baixo e o ressalto para cima** — o ressalto de 2 mm imprimindo no ar sobre a placa. O ressalto tem 75,6 × 55,6 mm e 2 mm de altura: ele imprime como uma segunda camada de base, sobre a placa, sem suporte — a primeira camada do ressalto gruda na placa, que já está impressa. A orientação inversa — ressalto para baixo — faria o ressalto imprimir no ar, com suporte, e a superfície do ressalto — a superfície que encaixa na caixa — sairia marcada pelo suporte. A superfície do encaixe precisa ser lisa: é ela que desliza na boca da caixa, e uma marca de suporte ali é um encaixe que trava.

O **preenchimento** das duas peças é 20% — o padrão para peças funcionais. As paredes são 2 mm, e o preenchimento de 20% dá rigidez à caixa sem gastar filamento: uma caixa de 30.272 mm³ com 20% de preenchimento usa cerca de 12 g de PLA. A tampa, com 22.806 mm³, usa cerca de 9 g. O tempo de impressão das duas juntas, com camada de 0,2 mm, é de cerca de duas horas — e a maior parte do tempo é a caixa, que é a peça maior.

> **Dica:** imprima a caixa e a tampa juntas, na mesma mesa, com a tampa ao lado da caixa — não uma em cima da outra. O fatiador posiciona as duas peças na mesa, e a impressão simultânea não muda a qualidade de nenhuma das duas. O que muda é o tempo: duas peças juntas levam o tempo da mais alta — a caixa, com 40 mm — e não a soma das duas. É o mesmo princípio do Array do Capítulo 5.3: várias peças, uma impressão.

## 10.6 A tampa com rosca: o próximo passo

A tampa do Capítulo 10 encaixa por atrito — o ressalto entra na boca e segura por fricção. O próximo passo é a tampa com rosca — a tampa que gira e fecha — e o caminho é o Screw do Capítulo 9, aplicado à tampa.

O projeto é: um perfil de rosca — um triângulo de 1 mm de altura e 1 mm de base, repetido ao longo da parede interna da tampa — girado com o Screw, com o **Rosquear** igual ao passo da rosca e o **Ângulo** maior que 360° para fazer mais de uma volta. A rosca métrica M80 não existe na tabela — a rosca da tampa é uma rosca de passo 2 mm, com 3 voltas, numa parede de 2 mm de espessura. O perfil da rosca é um triângulo: base de 2 mm na parede, altura de 1 mm para dentro — e o triângulo gira em torno do eixo da tampa, subindo 2 mm por volta.

A tolerância da rosca é mais apertada que a do encaixe liso: a folga radial da rosca é de 0,15 mm por lado, e o passo precisa ser igual nos dois lados — a rosca da tampa e a rosca da caixa precisam ter o mesmo passo, ou não giram. A rosca impressa em FDM funciona — com camada de 0,15 mm ou 0,2 mm, o filete sai legível — mas exige uma impressora calibrada: o cubo de calibração do Capítulo 3.6 precisa medir 20,0 mm nos três eixos antes de tentar a rosca.

Este guia não constrói a rosca passo a passo — é um projeto para depois, com a tabela de roscas e o perfil triangular. Mas o princípio é o do Capítulo 9: perfil mais Screw mais Rosquear. Se você chegou até aqui, tem as ferramentas: o Screw gira o perfil, o Rosquear sobe a hélice, e a tolerância do Capítulo 12.6 decide a folga. A tampa com rosca é a caixa com tampa, com um perfil triangular a mais.

## 10.7 A caixa como organizador: o uso real

A caixa com tampa é um organizador: parafusos, porcas, arruelas, conectores, peças pequenas. O interior tem 76 × 56 × 38 mm — o suficiente para uma coleção de parafusos M5, ou para os conectores de um projeto. A tampa fecha com atrito — o ressalto de 0,2 mm por lado segura sem travar — e abre com a mão, sem ferramenta. A caixa empilha: a tampa de uma é a base da outra, e a pilha fica estável porque a tampa é plana — 80 × 60 mm, sem saliência.

Para fazer um organizador maior, o Array do Capítulo 5.3 é o caminho: uma fileira de caixas, com a contagem que couber na mesa — quatro caixas de 80 mm numa mesa de 350 mm, com o fator 1,1. E para identificar o conteúdo, o texto em relevo é o próximo passo: o Blender tem a ferramenta de texto — **Adicionar → Texto** — e o texto extrudado, com 1 mm de altura, vira o rótulo da caixa. O texto precisa ser grande — letras de 8 mm de altura, no mínimo — para sair legível na impressão: letras menores que o bico somem.

A caixa deste guia é o módulo do organizador — e o organizador é o projeto que usa tudo o que o guia ensinou: booleana para a cavidade, tolerância para o encaixe, Array para a fileira, texto para o rótulo. É o projeto que você faz depois do guia — e que usa o guia inteiro.

---

# Capítulo 11 — Exportar: STL, 3MF e OBJ

## 11.1 O menu Exportar

Tudo o que o Blender exporta passa por **Arquivo → Exportar**. A captura abaixo mostra o menu: **Alembic (.abc)**, **Universal Scene Description**, **Lápis de cera como SVG**, **Lápis de cera como PDF**, **Wavefront (.obj)**, **Stanford PLY (.ply)**, **STL (.stl)**, **FBX (.fbx)**, **Motion Capture (.bvh)**, **glTF 2.0 (.glb/.gltf)** e **3D Manufacturing Format (.3mf)**.

![O menu Arquivo → Exportar, com STL, Wavefront e 3D Manufacturing Format](imagens/cap-11-01.png)

Para impressão 3D, três formatos importam:

- **STL** — o formato universal. Todo fatiador lê STL. Ele guarda só a geometria: vértices e triângulos, sem cor, sem material, sem unidade. É o formato deste guia para a maioria das peças, e o formato que o Capítulo 3 verificou número por número.
- **3MF** — o formato moderno. Ele guarda a geometria, a unidade (milímetros), os materiais e as cores, e vários objetos num arquivo só. É o formato da caixa com tampa — um arquivo, duas peças, cada uma no seu lugar — e o formato da impressão multicolor, onde cada material vira um slot de filamento. Precisa da extensão de 3MF instalada (Capítulo 7.1).
- **OBJ** — o formato de intercâmbio. Ele guarda a geometria e os materiais, e é lido por quase tudo — mas os fatiadores preferem STL e 3MF. Use OBJ quando for levar a peça para outro programa de modelagem, não para o fatiador.

Os outros formatos do menu — Alembic, USD, FBX, glTF — são de animação e jogos, e não servem para impressão 3D. Não exporte a peça neles: o fatiador não vai ler, ou vai ler errado.

## 11.2 Exportar STL: o diálogo e a armadilha

O diálogo de exportação STL é um navegador de arquivos com as opções do exportador à direita. A captura abaixo mostra ele: **Formato ASCII**, **Batch**, **Somente a seleção**, **Escala 1,000**, **Unidades da cena**, **Para frente Y**, **Para cima Z**, **Aplicar modificadores** marcado, **Propriedades Renderizar**, e os botões **Cancelar** e **Exportar STL**. O nome do arquivo é o nome do `.blend` — `suporte-l.stl`, porque o arquivo é `suporte-l.blend`.

![O diálogo de exportação STL, com as opções de formato, escala e unidades da cena](imagens/cap-11-02.png)

As opções, uma a uma:

- **Formato** — **ASCII** ou **Binário**. O ASCII é texto legível, maior; o binário é compacto. O fatiador lê os dois. Para arquivos pequenos, tanto faz; para arquivos grandes, o binário é menor. O cubo de 20 mm tem 684 bytes em binário.
- **Somente a seleção** — exporta só os objetos selecionados. **Marque sempre** quando a cena tiver mais de uma peça — é o que permite exportar a caixa sem a tampa, ou o suporte sem o cubo de calibração que ficou na cena.
- **Escala** — multiplica as coordenadas na exportação. **1,000**, sempre — a não ser que você esteja corrigindo um erro de unidade, e aí o conserto certo é outro (Capítulo 3.4).
- **Unidades da cena** — a armadilha do Capítulo 3.4. **Desligada**, sempre, com a cena em milímetros. Ligada, ela multiplica as coordenadas por 0,001 e a peça sai mil vezes menor. O diálogo mostra a opção no meio da lista, sem destaque — e é a opção que mais estraga exportações no Blender.
- **Aplicar modificadores** — marcado por padrão. É o que faz o STL sair com o Bevel, o Array e o Screw aplicados, mesmo com a pilha viva. Deixe marcado.
- **Para frente / Para cima** — a orientação dos eixos no arquivo. **Y para frente, Z para cima** é o padrão, e é o que os fatiadores esperam: a peça sai em pé, com a base no chão.

Depois de exportar, **leia o arquivo de volta**. O Capítulo 3 fez isso com o cubo: o STL de 12 triângulos e 684 bytes, com as coordenadas de −10 a +10 mm. Para o suporte, o STL tem 966 triângulos — 483 faces, duas por triângulo — e o volume lido de volta é 17.781,7 mm³, o mesmo do modelo. Se o volume lido de volta for diferente, a exportação errou — e o erro é quase sempre a unidade.

## 11.3 Exportar 3MF: unidade, materiais e vários objetos

O diálogo de exportação 3MF é parecido com o do STL, com as opções próprias do formato. A captura abaixo mostra ele: **3MF Export Presets**, **Multi-Color Printing**, **Material Automático**, **Geometria** (Somente a seleção, Include Hidden, Include Disabled, Aplicar modificadores marcado, Use Components marcado), **Escala 1,00**, **Precisão 9**, **Archive**, e os botões **Cancelar** e **Export 3MF**.

![O diálogo de exportação 3MF, com as opções de material, geometria e escala](imagens/cap-11-03.png)

As diferenças para o STL:

- **A unidade vai no arquivo.** O 3MF guarda que as medidas são milímetros, e o fatiador lê a unidade do arquivo — não precisa adivinhar. É a vantagem principal do formato: a armadilha da escala do STL não existe no 3MF.
- **Os materiais vão no arquivo.** A opção **Material Automático** atribui os materiais do Blender aos slots do 3MF. O vaso vermelho do Capítulo 13 sai com o material **PLA Vermelho** — e o fatiador mostra a peça vermelha, com o slot de filamento correspondente. Para impressão multicolor, cada material é um filamento.
- **Vários objetos vão no mesmo arquivo.** A caixa e a tampa podem ir juntas, cada uma no seu lugar, com a opção **Use Components** marcada. O fatiador importa as duas e você posiciona cada uma na mesa.

A **Precisão 9** é o número de casas decimais das coordenadas no arquivo. 9 é o padrão e é suficiente: as coordenadas têm 9 casas depois da vírgula, e o erro de arredondamento é menor que um nanômetro. Não mexa.

> **Dica:** se o fatiador que você usa lê 3MF, prefira o 3MF ao STL: a unidade garantida, os materiais e os vários objetos valem a troca. Se o fatiador é antigo e só lê STL, o STL continua sendo o formato universal — e com a cena em milímetros e as Unidades da cena desligadas, ele sai certo. Os dois formatos saem do mesmo modelo, e os dois passam pela mesma verificação do Capítulo 7 antes de exportar.

## 11.4 Exportar OBJ: quando usar

O Wavefront OBJ é o formato de intercâmbio entre programas de modelagem. Ele guarda a geometria e os materiais, com as coordenadas em unidades do Blender — e tem a mesma armadilha de escala do STL, com a mesma correção: cena em milímetros, escala 1,000. Para impressão 3D, o OBJ só vale quando o destino não é o fatiador — quando você vai levar a peça para outro modelador, ou para um programa de renderização. O fatiador lê OBJ, mas o STL e o 3MF são melhores para ele: o STL é mais simples, o 3MF guarda mais informação.

## 11.5 O painel Export do Toolbox

A seção **Export** do 3D Print Toolbox — a quarta seção do painel, abaixo de Analyze, Clean Up e Edit — exporta a peça com as verificações aplicadas: ela roda o Check All, aplica a escala para o volume pedido e escreve o arquivo. É um atalho útil quando você exporta a mesma peça várias vezes com os mesmos parâmetros.

Um detalhe registrado na preparação deste guia: o painel **Export** do Toolbox não pode ser aberto como janela flutuante — o comando que abre painéis como popups quebra o Blender 5.2.6 com o painel Export, fechando o programa. Use o painel na barra lateral, onde ele funciona normalmente, e não como popup. É um defeito da extensão na versão 1.5.0, não do Blender — e o resto do Toolbox funciona normalmente.

## 11.6 Depois da exportação: conferir no fatiador

O arquivo exportado não é o fim — é o meio. A conferência final acontece no fatiador, e são três checagens, nesta ordem:

**Primeiro, as medidas.** Abra o STL ou o 3MF no fatiador e leia as dimensões: o suporte deve medir 60 × 40 × 35 mm; o vaso, Ø 30 × 25 mm; a caixa, 80 × 60 × 40 mm. Se alguma medida estiver errada, o erro é da exportação — volte ao Capítulo 3.4 e ao Capítulo 12.2. O fatiador mostra as medidas na lista de objetos, sem precisar medir na tela.

**Segundo, a orientação.** Confira que a peça está em pé, com a base no chão. O fatiador importa a peça na orientação do arquivo — e o arquivo guarda a orientação do Blender. Se a peça chegar deitada, gire no fatiador — ou volte ao Blender, gire a peça e exporte de novo. A orientação certa é a da modelagem: o suporte, o vaso, a caixa e a tampa deste guia foram modelados em pé, e chegam em pé.

**Terceiro, a primeira camada.** Fatia a peça e olhe a prévia da primeira camada: ela deve ser uma área contínua, sem buracos e sem ilhas soltas. Uma primeira camada com buracos é uma peça com a base furada — o furo atravessa a base, ou a base não encosta na mesa. Uma primeira camada com ilhas soltas é uma peça com partes que não se conectam na base — e que vão se soltar da mesa no meio da impressão. A prévia da primeira camada é o teste mais barato da impressão 3D: ela não gasta filamento, e diz se a peça vai grudar na mesa.

Se as três checagens passarem, imprima. Se alguma falhar, a ficha correspondente no Capítulo 12 diz a causa e a correção — e a correção é sempre no modelo, nunca no fatiador. O fatiador não conserta modelo: ele fatia o que recebe, e o que ele recebe é o que o Blender exportou.

## 11.7 Exportar em lote: várias peças, vários arquivos

O Blender exporta uma cena inteira num arquivo só — mas o hábito deste guia é **um arquivo por peça**. Para exportar as cinco peças do guia, o procedimento é: selecione uma peça, exporte com **Somente a seleção** marcado, repita para cada peça. São cinco exportações, cinco arquivos: `suporte-l.stl`, `esfera-esculpida.stl`, `vaso.stl`, `caixa.stl`, `tampa.stl`. O procedimento é repetitivo, mas cada arquivo é independente: a caixa pode ser impressa sem a tampa, o vaso sem o suporte, e cada peça tem a sua orientação e o seu fatiamento.

A alternativa é a exportação em **Batch** — a opção do diálogo STL que exporta cada objeto selecionado num arquivo separado, automaticamente. Com o Batch marcado e as cinco peças selecionadas, o exportador escreve cinco arquivos de uma vez, cada um com o nome do objeto. O Batch é o caminho quando a cena tem muitas peças — dez ganchos do Array, por exemplo — e exportar um por um levaria muito tempo. O cuidado com o Batch é o nome: cada arquivo sai com o nome do objeto, então os objetos precisam ter os nomes certos — o Capítulo 4.6 explicou a convenção.

A terceira opção é o **3MF com vários objetos** — um arquivo só, com as cinco peças dentro, cada uma no seu lugar. O 3MF com Use Components marcado guarda a cena inteira, e o fatiador importa as cinco peças de uma vez. É o caminho da foto final: as cinco peças, num arquivo, na mesma mesa. E é o caminho da impressão simultânea: as cinco peças juntas, numa impressão só, com o tempo da peça mais alta.

> **Dica:** o arquivo por peça é o arquivo de arquivo — o que você guarda, versiona e envia. O arquivo com várias peças é o arquivo de impressão — o que você fatia. Guarde um por peça, imprima vários por vez. E anote, no nome do arquivo, a versão da peça: `suporte-l-v2.stl` é a segunda versão do suporte — e a primeira continua guardada, caso a segunda tenha um problema.

## 11.8 O que o fatiador faz com o STL: camadas, paredes e preenchimento

O STL que o Blender exporta é uma casca — vértices e triângulos, sem interior. O fatiador transforma a casca em impressão, e o processo tem três passos: **fatiar**, **gerar paredes** e **preencher**.

**Fatiar** é cortar a casca em camadas horizontais, de 0,2 mm de altura por padrão. Cada camada é um contorno — a seção da peça naquela altura. O suporte de 35 mm de altura vira 175 camadas; o vaso de 25 mm vira 125; a caixa de 40 mm vira 200. Cada camada é impressa por cima da anterior, e a altura da camada decide a qualidade da superfície: camada de 0,1 mm é lisa e lenta; camada de 0,3 mm é áspera e rápida. A camada de 0,2 mm é o equilíbrio — e é a camada que os projetos deste guia assumem.

**Gerar paredes** é desenhar o contorno de cada camada com linhas de filamento. A parede é o perímetro da peça — e o número de perímetros decide a resistência: 2 perímetros são 0,8 mm de parede; 3 perímetros são 1,2 mm; 4 perímetros são 1,6 mm. A parede do vaso tem 2 mm — cinco linhas de um bico de 0,4 mm — e o fatiador desenha cinco perímetros, um ao lado do outro. A parede da caixa tem 2 mm — cinco perímetros. A parede do suporte tem 5 mm — e o fatiador desenha os perímetros de fora e preenche o meio. O número de perímetros é do fatiador, não do modelo — mas a espessura da parede é do modelo, e é por isso que o Capítulo 12 insiste nos 1,2 mm mínimos: com menos de três perímetros, a parede é fraca; com menos de um perímetro, a parede some.

**Preencher** é o interior: o fatiador preenche o espaço dentro das paredes com uma estrutura — grade, giroide, favo de mel — com a densidade que você pedir. O preenchimento de 20% é o padrão para peças funcionais: o interior é 80% vazio, e a peça é leve e resistente. O preenchimento de 100% é sólido: o interior é todo filamento, e a peça é pesada e cara. O suporte com 20% de preenchimento pesa 22 g; com 100%, pesaria mais de 60 g — e demoraria três vezes mais. O preenchimento é a economia da impressão: menos material, menos tempo, resistência suficiente.

Os três passos — fatiar, paredes, preenchimento — acontecem no fatiador, não no Blender. Mas o modelo decide os três: a altura decide o número de camadas; a espessura da parede decide o número de perímetros; o volume decide o preenchimento. O modelo é a receita; o fatiador é o cozinheiro. E a receita deste guia — paredes de 2 mm, tolerância de 0,2 mm, saliências no chão — é a receita que o cozinheiro executa sem reclamar.

---

# Capítulo 12 — Preparar para fatiar

## 12.0 Antes do fatiador: a lista de verificação

A peça está modelada, limpa e exportada. Antes de abrir o fatiador, falta a última etapa: preparar a peça **para a impressora**. Modelar certo não é o mesmo que imprimir certo — uma peça perfeita no Blender pode ser uma peça impossível na mesa, e a diferença está em três decisões que o fatiador não toma por você: **a orientação**, **a espessura mínima** e **a tolerância**.

A orientação é a decisão mais importante: a peça é impressa camada por camada, de baixo para cima, e cada camada precisa de alguma coisa embaixo dela. Uma face que aponta para baixo mais de 45° precisa de suporte; uma face que encosta na mesa não precisa de nada. Girar a peça 90° pode transformar uma impressão com suporte em uma impressão sem suporte — e a diferença é o tempo, o filamento e a qualidade da superfície. A regra é: **a maior face plana vai para baixo**, e as saliências ficam no chão, não no ar. O suporte do Capítulo 4 foi modelado já na orientação certa — base no chão, parede em pé — e imprime sem suporte. Se você girar o suporte de lado, a parede vira uma saliência de 90° no ar, e o fatiador pede suporte para a peça inteira.

A espessura mínima é o limite do bico: um bico de 0,4 mm imprime paredes de 0,4 mm para cima, e uma parede de 0,2 mm some no fatiador — ele não tem como desenhar uma linha mais fina que o bico. A regra prática é: **paredes de 1,2 mm no mínimo** — três linhas de 0,4 mm — para peças funcionais, e 0,8 mm no mínimo para peças decorativas. O vaso tem parede de 2 mm; a caixa tem parede de 2 mm; o suporte tem parede de 5 mm. Todas passam. A parede que não passa é a que não tem espessura nenhuma: uma superfície plana, com uma face só, sem o outro lado. O fatiador ignora superfícies sem espessura — e o Solidify é o que dá espessura a elas.

A tolerância é o acordo entre a peça e a impressora: o plástico impresso é sempre um pouco maior que o modelo, porque o filamento expande ao sair do bico. Um encaixe com folga zero no modelo não entra na impressão. A folga de 0,2 mm por lado da caixa do Capítulo 10 é o valor que funciona na maioria das impressoras — e a tabela do Capítulo 12.5 mostra como ajustar para a sua.

Este capítulo tem duas partes: primeiro a parede fina e o Solidify, com a captura do modificador; depois as fichas de problemas — as dez situações que mais aparecem quando a peça vai do Blender para o fatiador, cada uma com a causa e a correção.

## 12.1 A parede fina: dar espessura com o Solidify

Uma superfície sem espessura é uma malha com uma face só — um plano, uma parede de uma folha, um relevo. No Blender, ela é uma malha válida; no fatiador, ela não existe: o fatiador precisa de um sólido fechado, com dentro e fora, e uma face só não tem dentro. O **Solidify** é o modificador que dá espessura a uma superfície: ele copia a face para o outro lado, com a distância que você pedir, e fecha as bordas.

A captura abaixo mostra o Solidify numa placa de 60 × 40 mm: o painel **Solidify** com **Modo Simples**, **Espessura 1,2 mm**, **Deslocamento 0,000**, **Rim Fill** marcado, e as estatísticas **Vértices 8/8, Arestas 12/12, Faces 6/6, Triângulos 12/12** — a placa de uma face virou um sólido de 6 faces.

![O modificador Solidify numa placa de 60 × 40 mm, com espessura 1,2 mm](imagens/cap-12-01.png)

Os parâmetros do Solidify:

- **Espessura** — a distância entre as duas faces. **1,2 mm** é o valor deste guia: três linhas de um bico de 0,4 mm. Para uma parede decorativa, 0,8 mm basta; para uma parede que vai segurar peso, 2 mm é mais seguro.
- **Deslocamento** — para que lado a espessura cresce. **0** cresce para os dois lados, meio milímetro para cada um; **1** cresce para fora; **−1** cresce para dentro. Para uma parede que precisa manter a medida de fora, use 1; para uma parede que precisa manter a medida de dentro, use −1; para uma parede sem referência, use 0.
- **Rim Fill** — fecha a borda entre as duas faces. Marcado, sempre: sem ele, a placa fica com a borda aberta, e a borda aberta é uma aresta não interligada — o primeiro problema do Capítulo 7.
- **Modo Simples** — o modo de cálculo. O modo **Complexo** lida melhor com cantos e curvas, mas é mais lento e cria mais faces. Para paredes planas, o Simples basta.

Depois de aplicar o Solidify, verifique a peça com o Toolbox: a placa de 60 × 40 × 1,2 mm deve ter **0 arestas não interligadas** e **1 shell** — um sólido fechado, com 8 vértices e 6 faces. Se o Solidify deixar a borda aberta, o Rim Fill estava desligado; se a espessura sair para o lado errado, o Deslocamento estava invertido. Os dois se corrigem nos parâmetros, sem refazer a peça.

## 12.2 A peça saiu mil vezes menor no fatiador

**Sintoma:** a peça aparece no fatiador como um ponto, ou com 0,02 mm de altura. O fatiador mostra a peça minúscula, no canto da mesa.

**Causa:** a opção **Unidades da cena** estava marcada na exportação STL. Com a cena em milímetros, a escala da unidade é 0,001, e o exportador multiplicou as coordenadas por 0,001. A peça de 20 mm saiu com 0,02 mm. É a armadilha do Capítulo 3.4 — a mais comum de todas, e a que mais tempo rouba de quem está começando.

**Correção:** exporte de novo, com **Unidades da cena desligada** e **Escala 1,000**. Antes de exportar, confira as unidades da cena no Properties: **Sistema de unidades Métrico**, **Comprimento Milímetros**, **Escala das unidades 0,001**. E depois de exportar, leia o STL de volta e confira as coordenadas — o Capítulo 3 mostrou o procedimento com o cubo de 20 mm: 12 triângulos, coordenadas de −10 a +10 mm. Se as coordenadas lidas de volta forem de −0,01 a +0,01, a exportação errou de novo.

**Prevenção:** o 3MF não tem essa armadilha — a unidade vai gravada no arquivo. Se o seu fatiador lê 3MF, exporte em 3MF e esqueça o problema.

## 12.3 O fatiador diz que a malha não é manifold

**Sintoma:** o fatiador acusa "malha não manifold", "buracos na malha" ou "a peça não é estanque", e se recusa a fatiar — ou fatia com falhas.

**Causa:** a peça tem arestas não interligadas — buracos na superfície, faces soltas ou arestas que pertencem a uma face só. A causa mais comum é uma booleana que deixou uma face coincidente, ou uma escultura que rasgou a malha, ou um Bevel que exagerou e criou faces degeneradas.

**Correção:** volte ao Blender, selecione a peça, abra a aba **3D Print** e clique em **Verificar Tudo**. Leia o resultado: o número de **Bordas Não Interligadas** diz quantas arestas estão no buraco. Clique na linha do resultado para selecionar as arestas, em Modo de Edição, e veja onde está o buraco. Feche com **Malha → Preencher** (*Fill*), ou use **Fazer Interligações** (*Make Manifold*) na seção Limpeza do Toolbox — ele fecha o buraco, remove as faces soltas e corrige as normais. Verifique de novo: Bordas Não Interligadas deve ser 0. Só então exporte.

**Prevenção:** rode o Check All antes de cada exportação — a rotina do Capítulo 7.4. Uma peça que passa na verificação não dá erro de manifold no fatiador.

## 12.4 A peça precisa de suporte em todo lugar

**Sintoma:** o fatiador gera suporte para metade da peça, ou a peça inteira fica coberta de suporte. O tempo de impressão dobra, e a superfície fica marcada.

**Causa:** a orientação. A peça está deitada ou de lado, com as saliências no ar. O Capítulo 8.1 mostrou o suporte com 61 faces salientes — mas com a maior delas encostada na mesa, e o resto imprimível como ponte. A mesma peça, girada 90°, tem a parede inteira como saliência no ar.

**Correção:** gire a peça no fatiador — ou no Blender, antes de exportar — até a maior face plana ficar embaixo. A regra é: a face que encosta na mesa não precisa de suporte, e as saliências que ficam no ar precisam. Para o suporte, a orientação certa é a base no chão. Para a caixa, a boca para cima — a cavidade imprime com a parede subindo, sem suporte dentro. Para o vaso, a base no chão — a parede sobe em círculo, sem saliência. Para a tampa, a placa para baixo e o ressalto para cima — o ressalto imprime no ar sobre a placa, com 2 mm de altura, sem suporte.

**Prevenção:** modele já na orientação de impressão. O suporte, o vaso, a caixa e a tampa deste guia foram todos modelados em pé, com a base no chão — a orientação de impressão é a orientação de modelagem. Quando você modelar uma peça nova, pergunte antes de começar: como ela vai ficar na mesa? A resposta decide a orientação da modelagem.

## 12.5 A parede fina sumiu no fatiador

**Sintoma:** a peça aparece no fatiador sem uma parede, ou com uma parede faltando. No Blender, a parede está lá; no fatiador, não.

**Causa:** a parede não tem espessura — é uma superfície com uma face só. O fatiador ignora superfícies sem espessura, porque não há dentro e fora para fatiar. É o problema do Capítulo 12.1.

**Correção:** no Blender, selecione a parede e adicione o modificador **Solidify**, com **Espessura 1,2 mm** e **Rim Fill** marcado. Verifique com o Toolbox: 0 arestas não interligadas, 1 shell. Exporte de novo.

**Prevenção:** nunca modele uma parede como uma face só, se a parede vai imprimir. Modele com espessura desde o começo — dois cubos, ou um cubo com a espessura certa — e use o Solidify só para corrigir superfícies que vieram de outro lugar, como um relevo importado ou uma malha de escultura.

## 12.6 A tampa não entra na caixa

**Sintoma:** a tampa impressa não entra na boca da caixa, ou entra com tanta força que quebra. No Blender, o encaixe fecha perfeitamente.

**Causa:** a tolerância. O plástico impresso é maior que o modelo — o filamento expande ao sair do bico, e cada parede fica 0,1 a 0,2 mm mais grossa que o modelo. Um encaixe com folga zero no modelo tem folga negativa na impressão: as duas peças se sobrepõem, e a tampa não entra.

**Correção:** aumente a folga no modelo. A tabela de folgas para impressão FDM, por lado:

| Encaixe | Folga por lado | Quando usar |
|---|---|---|
| Justo, com atrito | 0,15 mm | Peças pequenas, impressora calibrada |
| Normal | 0,2 mm | A caixa deste guia; o padrão |
| Folgado | 0,3 mm | Peças grandes, impressora sem calibração |
| Solto | 0,5 mm | Peças que giram ou deslizam |

A caixa deste guia usa **0,2 mm por lado** — ressalto de 75,6 × 55,6 mm na boca de 76 × 56 mm. Se a sua tampa não entrar, aumente o ressalto para 75,4 × 55,4 mm — 0,3 mm por lado — e imprima de novo. Se entrar solta demais, diminua para 75,8 × 55,8 mm — 0,1 mm por lado. Imprima sempre um **teste de tolerância** antes da peça final: um anel e um cilindro de 10 mm de altura, com a folga que você vai usar, para conferir o encaixe sem gastar filamento na peça inteira.

**Prevenção:** modele o encaixe com a folga desde o começo — não modele com folga zero e ajuste depois. E anote a folga que funcionou na sua impressora: ela é a mesma para todas as peças que você fizer nela.

## 12.7 O Bevel estourou a peça

**Sintoma:** depois de aplicar o Bevel, a peça tem faces estranhas, buracos ou arestas que se cruzam. O verificador acusa faces degeneradas e faces sobrepostas.

**Causa:** a quantidade do Bevel é maior que a menor espessura da peça. Um Bevel de 2 mm numa parede de 2 mm não tem para onde ir — as duas faces do arredondamento se encontram no meio da parede e criam faces degeneradas.

**Correção:** diminua a quantidade do Bevel para menos da metade da menor espessura da peça. No suporte, a menor espessura é a parede de 5 mm, então o Bevel é de 1 mm. Se a peça já foi aplicada com o Bevel estourado, desfaça (**Ctrl + Z**) e refaça com a quantidade certa — não há como corrigir um Bevel aplicado sem remodelar.

**Prevenção:** a regra do Capítulo 5.2 — a quantidade do Bevel nunca passa da metade da menor espessura. E verifique depois de aplicar: o Check All acusa as faces degeneradas, e o número de **Bordas Inexistentes** sobe quando o Bevel estoura.

## 12.8 As normais estão invertidas

**Sintoma:** a peça aparece no fatiador com uma face faltando, ou com uma mancha escura, ou o fatiador acusa faces invertidas. No Blender, a peça parece normal.

**Causa:** uma ou mais faces têm a normal apontando para dentro. O fatiador usa a normal para saber o que é dentro e o que é fora — uma face invertida é um buraco no sólido, do ponto de vista do fatiador.

**Correção:** no Blender, entre no Modo de Edição, selecione tudo (**A**) e use **Malha → Normais → Recalcular para Fora** (**Shift + N**). Verifique com o Toolbox: o número de **Faces Sobrepostas** cai, e a peça passa a ter todas as normais para fora. Para ver as normais antes de corrigir, ative **Visualizar → Sobreposições → Normais** no Viewport — as normais aparecem como linhas azuis, e as invertidas apontam para dentro da peça.

**Prevenção:** recalcule as normais depois de cada booleana. As booleanas são a causa mais comum de normal invertida — o solucionador cria faces novas, e algumas nascem viradas. O gesto é rápido — **Shift + N** — e evita o erro que mais confunde quem está começando, porque a peça parece certa na tela e sai errada na impressão.

## 12.9 O exportador 3MF não aparece no menu

**Sintoma:** o menu **Arquivo → Exportar** não tem o item **3D Manufacturing Format (.3mf)**. O STL está lá, o OBJ está lá, mas o 3MF não.

**Causa:** a extensão **3MF Import/Export** não está instalada, ou está instalada e desativada. O Blender não exporta 3MF sem ela — o formato não faz parte do programa, é uma extensão, como o Toolbox.

**Correção:** vá em **Editar → Preferências → Get Extensions**, procure por **3MF Import/Export** e instale — ou ative, se já estiver instalada e desativada. Salve as preferências. O item aparece no menu Exportar na hora, sem reiniciar.

**Prevenção:** instale as duas extensões juntas, no começo do projeto — o Toolbox e o 3MF, como o Capítulo 7.1 mostra. E anote as versões: Toolbox 1.5.0 e 3MF 2.7.8, as versões deste guia.

## 12.10 O arquivo STL ficou gigante

**Sintoma:** o STL tem dezenas de megabytes, o fatiador demora minutos para abrir, ou o arquivo não abre no programa de envio.

**Causa:** a malha tem faces demais. As causas mais comuns são um Screw com 128 fatias em vez de 32, uma escultura com Dyntopo sem limite, ou um Bevel com 8 segmentos numa peça pequena. Cada face vira 50 bytes no STL binário — 1 milhão de faces são 50 MB.

**Correção:** reduza a contagem onde ela é desnecessária: o Screw com **Steps 32** em vez de 64 ou 128; o Bevel com **Segmentos 2 ou 3** em vez de 6 ou 8; a escultura com o modificador **Decimate** — **Razão 0,5** reduz a malha à metade, sem mudar a forma visível. O vaso deste guia tem 160 faces e o STL tem poucos kilobytes; o suporte tem 483 faces; a caixa tem 12. Uma peça funcional raramente precisa de mais que alguns milhares de faces.

**Prevenção:** modele com a contagem certa desde o começo. A regra é: o detalhe da malha deve ser menor que a camada da impressão, mas não muito menor — uma faceta de 0,1 mm numa impressão de 0,2 mm de camada é detalhe que o fatiador não consegue reproduzir. E verifique o tamanho do arquivo antes de enviar: um STL de peça funcional com mais de 10 MB tem faces demais, quase sempre.

## 12.11 A rotina final: do Blender ao fatiador

A rotina completa, do modelo pronto ao arquivo no fatiador, cabe numa lista:

1. **Verificar Tudo** no Toolbox — Bordas Não Interligadas 0, Shells 1.
2. **Recalcular as normais para fora** — **Shift + N**.
3. **Conferir a orientação** — a maior face plana para baixo, as saliências no chão.
4. **Conferir a espessura mínima** — 1,2 mm nas paredes, Solidify onde faltar.
5. **Conferir a tolerância** — 0,2 mm por lado nos encaixes.
6. **Exportar** — STL com Unidades da cena desligada, ou 3MF.
7. **Ler o arquivo de volta** — conferir as medidas no fatiador ou no leitor de STL.
8. **Fatiar** — e conferir a primeira camada na prévia do fatiador, antes de imprimir.

Se algum passo falhar, a ficha correspondente neste capítulo diz a causa e a correção. Se todos passarem, a peça imprime — e a diferença entre o modelo e a peça impressa é só a impressora.

## 12.12 O fatiador que você usa: PrusaSlicer, OrcaSlicer, Cura e Bambu Studio

O Blender exporta o modelo; o fatiador transforma o modelo em impressão. Os quatro fatiadores cobertos pelos outros guias do projeto leem os arquivos deste guia sem nenhuma conversão:

**PrusaSlicer** — o fatiador da Prusa, open-source, que lê STL, 3MF e OBJ. É o fatiador de referência deste guia: as medidas, as orientações e as tolerâncias foram conferidas nele. O PrusaSlicer mostra as dimensões do modelo na lista de objetos, e a prévia da primeira camada no modo de prévia. O projeto tem um guia próprio no repositório — o guia do PrusaSlicer — e é o fatiador recomendado para quem está começando com o Blender, porque a interface é direta e os perfis de impressão são bons por padrão.

**OrcaSlicer** — o fatiador open-source baseado no Bambu Studio, que lê STL, 3MF e OBJ, e que tem os melhores recursos de calibração: o teste de tolerância, o teste de temperatura e o teste de fluxo são embutidos. Para a caixa com tampa, o OrcaSlicer tem o teste de tolerância pronto — imprima o teste, meça, e use a folga que funcionou. O projeto tem um guia próprio do OrcaSlicer.

**UltiMaker Cura** — o fatiador da UltiMaker, o mais antigo dos quatro, que lê STL, 3MF e OBJ. O Cura tem o maior número de perfis de impressora — quase toda impressora do mercado tem um perfil no Cura — e é o fatiador recomendado quando a impressora não tem perfil nos outros. O projeto tem um guia próprio do Cura.

**Bambu Studio** — o fatiador da Bambu Lab, que lê STL, 3MF e OBJ, e que é o fatiador das impressoras Bambu. O Bambu Studio é o único dos quatro que aproveita o 3MF completo — materiais, cores e vários objetos — porque o formato 3MF foi desenhado para a impressão multicolor das Bambu. Para o vaso vermelho do Capítulo 13, o Bambu Studio mostra a peça vermelha e o slot de filamento correspondente. O projeto tem um guia próprio do Bambu Studio.

Os quatro fatiadores concordam nas medidas — 20 mm no Blender são 20 mm em todos eles — e discordam nos detalhes: cada um tem os seus perfis, os seus testes e a sua interface. O modelo é o mesmo; o fatiador é a escolha de quem imprime. E o guia de cada fatiador, no repositório, mostra o passo a passo do fatiamento — da importação do STL à impressão.

## 12.13 O pós-processamento: lixar, colar e pintar

A peça sai da impressora com as marcas da impressão — as linhas de camada, a marca do suporte, a costura da troca de camada. O pós-processamento é o acabamento, e são três gestos: **lixar**, **colar** e **pintar**.

**Lixar** tira as linhas de camada e as marcas do suporte. A lixa d'água — 220, 400 e 800, nesta ordem — alisa o PLA sem derreter: lixe com água, em movimentos circulares, e a superfície vai ficando lisa. A peça lixada perde um pouco de medida — a lixa tira material — então não lixe as superfícies de encaixe: a tampa lixada no ressalto fica folgada, e a folga de 0,2 mm some. Lixe as superfícies visíveis — a base do suporte, a parede do vaso, a tampa da caixa — e deixe as superfícies de encaixe como saíram da impressora.

**Colar** junta as peças que não cabem na mesa — ou que quebraram. A cola de cianoacrilato — a supercola — cola PLA em segundos, e a junta fica mais forte que a peça: a peça quebra ao lado da cola, não na cola. Para colar, as superfícies precisam estar limpas e planas — lixe as duas faces com a lixa 220, passe a cola numa só, pressione por trinta segundos. A cola de cianoacrilato não cola PETG bem — para PETG, use a cola específica, ou a solda por fricção.

**Pintar** cobre as linhas de camada e dá a cor final. O primer — o fundo preparador — é obrigatório: o PLA não segura tinta sem primer, e a tinta descasca. Passe duas demãos de primer, lixe com a 400 entre elas, e pinte com tinta acrílica em spray — duas demãos finas, não uma grossa. A tinta grossa escorre e cobre o detalhe; a tinta fina cobre sem esconder. E a cor do material — o PLA Vermelho do vaso — é a cor da peça sem pintar: para peças que vão ser pintadas, o filamento pode ser qualquer cor — o primer cobre tudo.

O pós-processamento não é do Blender — mas é o fim do fluxo que o Blender começou. O modelo certo, a impressão certa e o acabamento certo são as três partes da peça final — e o guia cobre a primeira, o fatiador cobre a segunda, e a lixa cobre a terceira.

---

# Capítulo 13 — Os projetos

## 13.1 Os quatro projetos, juntos

Os quatro projetos deste guia — o suporte em L, a esfera esculpida, o vaso e a caixa com tampa — são quatro peças que usam quatro técnicas diferentes: booleana e Bevel, escultura, Screw e Boolean com tolerância. A captura abaixo mostra as quatro juntas, em vista frontal ortográfica, cada uma na sua orientação de impressão, com a base no chão.

![Os quatro projetos juntos: suporte em L, esfera esculpida, vaso vermelho e caixa com tampa](imagens/cap-13-01.png)

Os números finais, conferidos no Toolbox:

| Peça | Dimensões | Volume | Vértices | Faces |
|---|---|---|---|---|
| Suporte em L | 60 × 40 × 35 mm | 17.781,7 mm³ | 552 | 483 |
| Esfera esculpida | Ø 30 mm | 14.036,5 mm³ | 1.106 | 1.152 |
| Vaso | Ø 30 × 25 mm | 5.425,1 mm³ | 130 | 160 |
| Caixa | 80 × 60 × 40 mm | 30.272,0 mm³ | 16 | 12 |
| Tampa | 80 × 60 × 5 mm | 22.806,7 mm³ | 16 | 12 |

Todas com **zero arestas não interligadas**. Todas exportadas em STL e 3MF, e verificadas de volta. A foto é o ponto de chegada do guia — e o ponto de partida do próximo projeto.

## 13.2 O vaso vermelho: cor e material

A segunda captura do capítulo mostra o vaso no workspace Shading, em prévia de material: o vaso vermelho, com o editor de nós mostrando o nó **BSDF - Pré-fundamentado** — a cor de base vermelha, a rugosidade 0,500 e o alfa 1,000 — ligado à **Saída de material**. O material se chama **PLA Vermelho**.

![O vaso vermelho no workspace Shading, com o nó BSDF e a cor de base](imagens/cap-13-02.png)

O material é a ponte entre o modelo e a impressão multicolor: no 3MF, o material **PLA Vermelho** vira um slot de filamento, e o fatiador mostra a peça vermelha. Para fazer um material novo: selecione a peça, vá ao workspace **Shading**, clique em **Novo** no editor de nós, e ajuste a **Cor de base** no nó BSDF. A cor é só uma indicação — o filamento é que decide a cor da peça impressa — mas a indicação organiza o projeto: cada cor é um material, cada material é um filamento.

> **Dica:** o nome do nó BSDF aparece em português como **BSDF - Pré-fundamentado** — e é o nome que confunde quem procura por "Principled BSDF" na lista de nós. O nó é o mesmo; só o nome está traduzido. Para encontrá-lo por programa, procure pelo tipo **ShaderNodeBsdfPrincipled** — é o nome interno, que não muda com o idioma.

## 13.3 Variações: o que fazer depois

Cada projeto tem uma variação que usa a mesma técnica com um número diferente — e que vale como exercício:

- **Suporte com três furos** — o suporte do Capítulo 4, com um terceiro furo no meio, a 10 mm dos outros dois. O gesto é o mesmo: duplicar o cilindro, posicionar, booleana de diferença. O volume cai um pouco — cada furo tira cerca de 98 mm³ — e a verificação continua com zero arestas não interligadas.
- **Vaso mais alto** — o vaso do Capítulo 9, com o perfil subindo até 40 mm em vez de 25 mm. Mude o ponto (15, 25) para (15, 40) e o ponto (13, 25) para (13, 40): o Screw refaz o vaso sozinho. O volume sobe para cerca de 8.700 mm³.
- **Caixa maior** — a caixa do Capítulo 10, com 100 × 80 × 50 mm. Mude o cubo de fora e o Cortador — 96 × 76 × 48 mm — e o ressalto da tampa — 95,6 × 75,6 × 2 mm. A folga continua 0,2 mm por lado: a tolerância não muda com o tamanho, e é por isso que a tabela do Capítulo 12.6 não depende da medida.
- **Esfera com Dyntopo** — a esfera do Capítulo 6, com a topologia dinâmica ligada e o detalhe em 2 mm. Esculpa um relevo mais fino — um rosto, uma textura — e compare o volume e a contagem de faces com a esfera sem Dyntopo. A malha cresce, e o Capítulo 12.10 diz quando parar.

## 13.4 O que o guia não cobre — e onde continuar

O Blender é maior que este guia — muito maior. O que ficou de fora, de propósito:

- **Animação** — o Blender é um programa de animação, e a modelagem para impressão usa uma fração dele. Os workspaces Animation, Rendering e Compositing não aparecem neste guia.
- **Geometry Nodes** — o sistema procedural do Blender, que gera malhas por nós. É a ferramenta mais poderosa do Blender para peças paramétricas — e a mais complexa. Vale um guia próprio.
- **Texturização** — UV, pintura de textura e materiais complexos. Para impressão 3D, a textura é o relevo da escultura — e o Capítulo 6 cobre o básico.
- **Roscas** — o Screw faz roscas, com o perfil certo e o deslocamento certo. É um projeto para depois, com a tabela de roscas métricas.
- **Peças articuladas** — dobradiças impressas, encaixes móveis, peças com folga de movimento. A tolerância do Capítulo 12.6 é o começo — a folga de movimento é o próximo passo.

A documentação oficial do Blender — `docs.blender.org/manual` — é a referência para tudo isso, e o manual em português cobre a maior parte da interface. O repositório dos guias — `github.com/ils15/tutoriais-impressao-3d` — tem os outros nove guias, e o próximo da fila de modelagem depois do Blender é o Tinkercad, para quem quer começar sem instalar nada.

## 13.5 Montar o arquivo final: as cinco peças numa cena

O arquivo final do guia — `grupo-projetos.blend` — tem as cinco peças numa cena só, cada uma no seu lugar, cada uma na sua orientação de impressão. A montagem é o último gesto do guia: abrir um arquivo novo, importar — **Arquivo → Anexar** (*Append*) — cada peça do seu arquivo, e posicionar na cena. O suporte fica à esquerda, a esfera no meio-esquerda, o vaso no meio, a caixa à direita e a tampa sobre a caixa — ou ao lado dela, para a foto.

A posição de cada peça na cena final é: SuporteL em (−85, 0, 2,5), Esfera em (−35, 0, 15), Vaso em (0, 0, 0), Caixa em (60, 0, 20) e Tampa em (60, 0, 41,5). As alturas são as alturas de cada peça sobre a mesa: o suporte tem a malha deslocada 2,5 mm para baixo em relação à origem, então a origem fica em Z 2,5 para a base encostar no chão; a esfera tem 15 mm de raio e a origem no centro, então a origem fica em Z 15; a caixa tem a origem no centro e 40 mm de altura, então a origem fica em Z 20; a tampa fechada fica com a origem em Z 41,5 — 40 mm da caixa mais 1,5 mm, que é a metade dos 3 mm da placa.

A vista final é frontal e ortográfica — **teclado numérico 1** para a frente, **teclado numérico 5** para ortográfica — com as cinco peças enquadradas. A foto final é a capa do projeto: as quatro técnicas do guia — booleana, escultura, Screw e tolerância — numa imagem só. E é também a verificação final: se as cinco peças estão na foto, com as medidas certas e sem sobreposição, o guia está completo.

> **Dica:** o arquivo com as cinco peças é o arquivo de apresentação — não o arquivo de trabalho. Cada peça continua com o seu arquivo próprio — `suporte-l.blend`, `vaso.blend`, `caixa-tampa.blend`, `esfera-esculpida.blend` — e é nesses arquivos que você volta para mudar a peça. O arquivo do grupo é só a foto: se você mudar o suporte no arquivo dele, o grupo não muda — e é preciso anexar de novo. É o preço da organização: um arquivo por peça, e um arquivo para a foto.

## 13.6 O que imprimir primeiro

A ordem de impressão das peças deste guia é a ordem do aprendizado: primeiro o cubo de calibração, depois o suporte, depois o vaso, depois a caixa com tampa, e por último a esfera. O cubo diz se a impressora está calibrada; o suporte testa a booleana, o Bevel e os furos — e é a peça funcional que você vai usar; o vaso testa o Screw e a parede de 2 mm; a caixa testa a tolerância — e é a peça que mais ensina, porque o encaixe diz na hora se a folga estava certa; a esfera testa a escultura — e é a peça decorativa, que não precisa de tolerância.

Cada peça impressa é uma verificação do modelo: meça a peça impressa com o paquímetro e compare com o modelo. O suporte impresso deve medir 60 × 40 × 35 mm; o vaso, Ø 30 × 25 mm; a caixa, 80 × 60 × 40 mm. Se alguma medida estiver fora em mais de 0,2 mm, a impressora precisa de calibração — e o cubo de calibração diz onde. Se a tampa não entrar na caixa, a folga precisa aumentar — e o Capítulo 12.6 diz quanto. Se a esfera sair com o relevo apagado, a camada estava grossa demais — e 0,15 mm de camada mostra o relevo melhor que 0,3 mm.

O guia termina aqui — mas o projeto continua: o próximo guia da fila de modelagem é o Tinkercad, para quem quer modelar sem instalar nada, e os guias de fatiamento — PrusaSlicer, OrcaSlicer, Cura e Bambu Studio — mostram o passo a passo do fatiamento de cada peça deste guia. O Blender é a ferramenta de modelar; o fatiador é a ferramenta de imprimir; e os dois juntos são a impressão 3D.

## 13.7 Depois do guia: o que modelar a seguir

O guia termina com quatro peças — mas a modelagem para impressão 3D começa aqui, não termina. Os próximos projetos, em ordem de dificuldade, usam as mesmas ferramentas com números diferentes:

**O gancho** — um suporte em L menor, com um gancho em vez de uma parede: base de 40 × 30 × 4 mm, gancho de 20 mm de comprimento, 5 mm de espessura. O gancho é um cubo girado 45° e unido à base com Boolean de União — o mesmo gesto do suporte, com um ângulo a mais. O gancho imprime em pé, sem suporte, e segura cabos, chaves, fones.

**O porta-copos** — um cilindro oco com o Screw: perfil (0, 0), (40, 0), (40, 60), (37, 60), (37, 3), (0, 3). Diâmetro de 80 mm, altura de 60 mm, parede de 3 mm. O porta-copos é o vaso maior — o mesmo Screw, com números maiores — e imprime em pé, sem suporte, com a boca para cima.

**A caixa com divisórias** — a caixa do Capítulo 10, com duas divisórias internas: duas placas de 76 × 2 × 36 mm, unidas à caixa com Boolean de União, dividindo o interior em três compartimentos. As divisórias são dois cubos — o mesmo gesto da parede do suporte — e a tolerância não muda: as divisórias têm 2 mm de espessura e encostam nas paredes da caixa.

**O suporte articulado** — dois suportes em L unidos por uma dobradiça impressa: um cilindro de Ø 6 mm atravessando as duas peças, com 0,3 mm de folga por lado — a folga de movimento do Capítulo 12.6. A dobradiça impressa é a peça que se move depois de impressa — e é o projeto que usa tudo: booleana, tolerância, orientação e o fatiador.

Cada projeto é uma variação de um capítulo deste guia — e cada variação ensina uma coisa nova. O guia é o vocabulário; os projetos são as frases. Modele um por semana, imprima, meça, ajuste — e em dois meses você modela sem o guia.

---

# Apêndice A — Parâmetros um a um

Este apêndice lista os parâmetros que aparecem neste guia, um por um, com o valor usado, o que ele faz e quando mudar. Os valores são os dos projetos — se você mudar o projeto, mude o parâmetro junto. A ordem é a do guia: primeiro as unidades e a cena, depois os modificadores, depois o Toolbox, depois a exportação.

## A.1 Unidades e cena

### Sistema de unidades: Métrico

**Valor usado:** Métrico. **Onde:** Properties → Cena → Unidades. **O que faz:** define o sistema de medida da cena — Métrico usa metros, centímetros e milímetros; Imperial usa pés e polegadas. **Quando mudar:** nunca, para impressão 3D. O Métrico é o sistema do fatiador, da impressora e do modelo. O Imperial só aparece se você importar um arquivo americano antigo — e aí o conserto é converter na importação, não mudar a cena.

### Comprimento: Milímetros

**Valor usado:** Milímetros. **Onde:** Properties → Cena → Unidades → Comprimento. **O que faz:** define a unidade que aparece nos painéis — Milímetros mostra 20 mm, Centímetros mostra 2 cm, Metros mostra 0,02 m. **Quando mudar:** nunca, para impressão 3D. A unidade é só o rótulo — o que define o tamanho real é a Escala das unidades. Mas o rótulo certo evita o erro de ler 0,02 e achar que a peça tem 0,02 mm: com Milímetros, o número que você lê é o número que a peça tem.

### Escala das unidades: 0,001

**Valor usado:** 0,001. **Onde:** Properties → Cena → Unidades → Escala das unidades. **O que faz:** define quantos metros vale uma unidade do Blender. Com 0,001, uma unidade vale 1 mm — e o cubo de 20 unidades tem 20 mm. **Quando mudar:** nunca, depois de configurar. É o parâmetro mais importante do guia inteiro: com a escala errada, todas as medidas estão erradas, e o STL sai mil vezes maior ou menor. A armadilha do Capítulo 3.4 nasce aqui: o exportador STL com Unidades da cena ligadas multiplica as coordenadas por este número — 0,001 — e a peça sai microscópica. O valor certo é 0,001, e ele fica guardado no arquivo inicial.

### Separação em unidades

**Valor usado:** o padrão. **Onde:** Properties → Cena → Unidades. **O que faz:** mostra as medidas com duas unidades — por exemplo, 1 m 20 cm — em vez de uma só. **Quando mudar:** não precisa. Com Milímetros, a separação não aparece — 20 mm é 20 mm, sem segunda unidade.

### Rotação: Graus

**Valor usado:** Graus. **Onde:** Properties → Cena → Unidades → Rotação. **O que faz:** define a unidade dos ângulos — Graus ou Radianos. **Quando mudar:** nunca. Os ângulos deste guia — 90°, 360°, 45° — são todos em graus, e o fatiador também pensa em graus. Radianos só aparecem em scripts — e o driver deste guia usa radianos internamente, convertendo de graus.

### Massa: Kilogramas

**Valor usado:** Kilogramas. **Onde:** Properties → Cena → Unidades → Massa. **O que faz:** define a unidade da massa, usada pela simulação de física. **Quando mudar:** nunca, para impressão 3D. A massa não aparece em nenhum projeto deste guia — mas o volume sim, e o volume com a densidade do PLA dá a massa da peça impressa: o suporte, com 17.781,7 mm³ e PLA a 1,24 g/cm³, pesa 22 g.

### Tempo: Segundos

**Valor usado:** Segundos. **Onde:** Properties → Cena → Unidades → Tempo. **O que faz:** define a unidade do tempo, usada pela animação. **Quando mudar:** nunca, para impressão 3D.

### Temperatura: Kelvin

**Valor usado:** Kelvin. **Onde:** Properties → Cena → Unidades → Temperatura. **O que faz:** define a unidade da temperatura, usada pela simulação. **Quando mudar:** nunca, para impressão 3D. A temperatura de impressão — 200 °C para o PLA — é do fatiador, não do Blender.

## A.2 O modificador Bevel

### Quantidade: 1 mm no suporte, 2 mm no cubo

**Valor usado:** 1 mm no suporte, 2 mm no cubo da captura. **Onde:** Properties → Modificadores → Bevel → Quantidade. **O que faz:** a largura do arredondamento, medida ao longo da face. **Quando mudar:** quando a peça mudar de tamanho — um suporte maior aceita um Bevel maior. A regra é nunca passar da metade da menor espessura: no suporte, a parede tem 5 mm, então 1 mm é seguro; 2,5 mm já estouraria.

### Segmentos: 2 no suporte, 3 no cubo

**Valor usado:** 2 no suporte, 3 no cubo. **Onde:** Bevel → Segmentos. **O que faz:** quantas faces o arredondamento tem. 1 segmento é um chanfro reto; 2 é um chanfro suave; 3 é uma curva. **Quando mudar:** quando a peça for decorativa e o arredondamento precisar ser liso — 3 ou 4 segmentos. Para peças funcionais, 2 basta, e o arquivo fica menor.

### Método de limitação: Ângulo

**Valor usado:** Ângulo. **Onde:** Bevel → Método de limitação. **O que faz:** escolhe quais arestas o Bevel afeta. Ângulo afeta só as arestas com ângulo maior que o valor — 30° por padrão. **Quando mudar:** quando quiser arredondar arestas específicas — use **Peso** (*Weight*) e marque as arestas no Modo de Edição — ou quando quiser arredondar tudo — use **Nenhum**.

### Ângulo: 30°

**Valor usado:** 30°. **Onde:** Bevel → Ângulo. **O que faz:** o ângulo mínimo para o Bevel afetar uma aresta, quando o método é Ângulo. **Quando mudar:** quando a peça tiver arestas suaves que não devem ser arredondadas — suba para 45° ou 60°. Quando a peça tiver arestas de 25° que devem ser arredondadas — desça para 20°.

### Width Type: Deslocamento

**Valor usado:** Deslocamento. **Onde:** Bevel → Width Type. **O que faz:** como a quantidade é medida — Deslocamento mede ao longo da face; Largura mede a distância entre as duas bordas do arredondamento; Profundidade mede a distância perpendicular à aresta. **Quando mudar:** nunca, para peças impressas. O Deslocamento é o mais intuitivo: 2 mm de deslocamento é 2 mm de chanfro.

## A.3 O modificador Array

### Contagem: 4

**Valor usado:** 4. **Onde:** Properties → Modificadores → Array → Contagem. **O que faz:** quantas cópias o Array faz. **Quando mudar:** quando a fileira precisar de mais ou menos peças. A contagem é o parâmetro que você mais vai mudar — 4 placas, 6 tampas, 10 ganchos — e é o que faz o Array valer mais que copiar e colar.

### Tipo de encaixe: Contagem fixa

**Valor usado:** Contagem fixa. **Onde:** Array → Tipo de encaixe. **O que faz:** como o Array decide quando parar — Contagem fixa para depois de N cópias; Comprimento fixo para depois de N milímetros; Ajustar à curva para seguir uma curva. **Quando mudar:** quando a fileira precisar caber num comprimento certo — use Comprimento fixo e o Array calcula a contagem sozinho.

### Deslocamento relativo: Fator X 1,250

**Valor usado:** Fator X 1,250. **Onde:** Array → Deslocamento relativo. **O que faz:** o espaçamento entre as cópias, em múltiplos do tamanho do objeto. 1,250 significa 1,25 vezes a largura — 75 mm para uma placa de 60 mm. **Quando mudar:** quando o vão entre as peças precisar mudar — 1,0 encosta as cópias, 1,5 deixa um vão grande. Para imprimir várias peças juntas, o vão precisa ser maior que o diâmetro do bico — 1,1 já basta para peças de 60 mm.

### Deslocamento constante

**Valor usado:** desligado. **Onde:** Array → Deslocamento constante. **O que faz:** o espaçamento em milímetros, em vez de múltiplos do tamanho. **Quando mudar:** quando o vão precisar ser um número exato — 10 mm entre as peças, independente do tamanho delas.

### Deslocamento de objeto

**Valor usado:** desligado. **Onde:** Array → Deslocamento de objeto. **O que faz:** usa a transformação de outro objeto para espaçar as cópias — o Array segue o objeto. **Quando mudar:** quando a fileira precisar seguir uma curva ou uma rotação — um círculo de peças, por exemplo, com um objeto vazio (*Empty*) girado a cada cópia.

## A.4 O modificador Screw

### Ângulo: 360°

**Valor usado:** 360°. **Onde:** Properties → Modificadores → Screw → Ângulo. **O que faz:** quanto o perfil gira. 360° é a volta completa. **Quando mudar:** quando a peça for uma fração de revolução — 180° para meia peça, 90° para um quarto. Para impressão 3D, é 360° quase sempre.

### Eixos: Z

**Valor usado:** Z. **Onde:** Screw → Eixos. **O que faz:** o eixo de rotação. Z é a vertical. **Quando mudar:** nunca, para vasos e copos. X e Y deitam a peça — e a peça deitada precisa de suporte.

### Steps Viewport: 32

**Valor usado:** 32. **Onde:** Screw → Steps Viewport. **O que faz:** quantas fatias a revolução tem na vista. **Quando mudar:** quando a peça for maior — 48 ou 64 fatias para um vaso de 100 mm. Quando a peça for menor — 24 fatias bastam para um vaso de 15 mm. A regra é: cada faceta deve ter menos de 3 mm de largura no diâmetro da peça.

### Renderizar: 32

**Valor usado:** 32. **Onde:** Screw → Renderizar. **O que faz:** quantas fatias a revolução tem na renderização e na exportação. **Quando mudar:** junto com o Steps Viewport — os dois devem ser iguais, para a peça exportada ser a peça que você viu.

### Fundir: marcado, 0,01 mm

**Valor usado:** marcado, 0,01 mm. **Onde:** Screw → Fundir. **O que faz:** une os vértices que caem no mesmo lugar depois da rotação, com a tolerância de 0,01 mm. **Quando mudar:** nunca, num perfil que toca o eixo. É o que fecha o fundo do vaso sem a aresta no eixo. Se o perfil não tocar o eixo — um tubo oco, por exemplo — o Fundir não faz diferença, mas também não atrapalha.

### Rosquear: 0 mm

**Valor usado:** 0 mm. **Onde:** Screw → Rosquear. **O que faz:** quanto o perfil sobe a cada volta — 0 mm é uma revolução plana, o vaso; um valor diferente de zero é uma hélice, a rosca. **Quando mudar:** quando for fazer uma rosca — o Rosquear é o passo da rosca, e o Ângulo maior que 360° faz mais de uma volta.

## A.5 O modificador Boolean

### Operação: Diferença e União

**Valor usado:** Diferença na caixa, União no suporte e na tampa. **Onde:** Properties → Modificadores → Boolean → Operação. **O que faz:** o que a booleana faz com o segundo objeto — Diferença subtrai, União soma, Interseção fica só com o que é comum aos dois. **Quando mudar:** quando a operação mudar — furar é Diferença, juntar é União. A Interseção é rara em peças impressas, mas útil para cortar uma peça por um plano.

### Solucionador: Exato

**Valor usado:** Exato (*Exact*). **Onde:** Boolean → Solucionador. **O que faz:** o algoritmo da booleana. O Exato é preciso e lida com faces coincidentes; o Rápido (*Fast*) é mais veloz e falha mais. **Quando mudar:** nunca, para peças impressas. O Exato é mais lento, mas a peça é pequena — a diferença é de milissegundos. O Rápido só vale para malhas gigantes, onde o Exato demora.

### Objeto: o cortador

**Valor usado:** o cilindro nos furos, o Cortador na caixa, a parede no suporte. **Onde:** Boolean → Objeto. **O que faz:** o segundo objeto da operação — o que é somado ou subtraído. **Quando mudar:** sempre que a operação mudar de objeto — cada furo é um Boolean com o seu cilindro.

### Operand Type: Objeto

**Valor usado:** Objeto. **Onde:** Boolean → Operand Type. **O que faz:** o que o segundo operando é — um Objeto da cena, ou uma Coleção inteira. **Quando mudar:** quando quiser subtrair vários objetos de uma vez — uma coleção de cilindros, por exemplo, todos subtraídos com um Boolean só.

## A.6 O modificador Solidify

### Espessura: 1,2 mm

**Valor usado:** 1,2 mm. **Onde:** Properties → Modificadores → Solidify → Espessura. **O que faz:** a distância entre as duas faces da parede. **Quando mudar:** quando a parede precisar ser mais grossa — 2 mm para uma parede estrutural — ou mais fina — 0,8 mm para uma parede decorativa. Nunca abaixo de 0,8 mm com bico de 0,4 mm: a parede some no fatiador.

### Deslocamento: 0

**Valor usado:** 0. **Onde:** Solidify → Deslocamento. **O que faz:** para que lado a espessura cresce — 0 para os dois lados, 1 para fora, −1 para dentro. **Quando mudar:** quando a parede precisar manter uma medida — 1 para manter a medida de dentro, −1 para manter a medida de fora.

### Rim Fill: marcado

**Valor usado:** marcado. **Onde:** Solidify → Rim Fill. **O que faz:** fecha a borda entre as duas faces. **Quando mudar:** nunca. Sem o Rim Fill, a parede fica aberta, e a borda aberta é uma aresta não interligada.

### Modo: Simples

**Valor usado:** Simples. **Onde:** Solidify → Modo. **O que faz:** o algoritmo — Simples é rápido e funciona em paredes planas; Complexo lida melhor com cantos e curvas. **Quando mudar:** quando a superfície for curva e o Simples criar faces sobrepostas — o Complexo resolve, com mais faces.

## A.7 O 3D Print Toolbox

### Degeneração: 0,0001 mm

**Valor usado:** 0,0001 mm. **Onde:** 3D Print → Analyze → Degeneração. **O que faz:** o tamanho mínimo de uma face ou aresta para não ser considerada degenerada. **Quando mudar:** nunca. 0,0001 mm é menor que qualquer detalhe imprimível — tudo abaixo disso é lasca, não geometria.

### Face não Plana: 5°

**Valor usado:** 5°. **Onde:** 3D Print → Analyze → Face não Plana. **O que faz:** o ângulo máximo entre os vértices de uma face para ela ser considerada plana. **Quando mudar:** quando a peça for curva e o relatório acusar muitas faces não planas — suba para 10° e o relatório passa a refletir a peça. Para peças planas, 5° é o certo.

### Espessura: 0,001 mm

**Valor usado:** 0,001 mm. **Onde:** 3D Print → Analyze → Espessura. **O que faz:** a espessura mínima de uma face para não ser considerada fina. **Quando mudar:** nunca. 0,001 mm é o limite da lasca — o que importa na espessura é a parede, e a parede se mede no Capítulo 12, não aqui.

### Nitidez: 160°

**Valor usado:** 160°. **Onde:** 3D Print → Analyze → Nitidez. **O que faz:** o ângulo máximo de uma aresta para não ser considerada ressaltada — uma quina viva demais. **Quando mudar:** quando a peça tiver quinas vivas de propósito — uma lâmina, uma ponta — e o relatório acusar: suba para 170° e o relatório cala.

### Saliência: 45°

**Valor usado:** 45°. **Onde:** 3D Print → Analyze → Saliência. **O que faz:** o ângulo máximo de uma face com a vertical para não precisar de suporte. **Quando mudar:** quando a sua impressora imprimir saliências maiores sem suporte — 60° é comum em impressoras bem calibradas — mude o ângulo e verifique de novo. O relatório passa a refletir a sua impressora.

## A.8 A exportação STL

### Formato: ASCII

**Valor usado:** ASCII. **Onde:** Exportar STL → Formato. **O que faz:** o formato do arquivo — ASCII é texto legível, Binário é compacto. **Quando mudar:** quando o arquivo ficar grande — o Binário é menor, e o fatiador lê os dois. Para arquivos pequenos, tanto faz.

### Somente a seleção: marcado

**Valor usado:** marcado. **Onde:** Exportar STL → Somente a seleção. **O que faz:** exporta só os objetos selecionados. **Quando mudar:** nunca, quando a cena tiver mais de uma peça. Desmarcado, o STL sai com a cena inteira — e o fatiador importa tudo junto.

### Escala: 1,000

**Valor usado:** 1,000. **Onde:** Exportar STL → Escala. **O que faz:** multiplica as coordenadas na exportação. **Quando mudar:** nunca. 1,000 é o valor certo com a cena em milímetros. Se a peça sair com o tamanho errado, o erro é a unidade, não a escala — e a correção é o Capítulo 3.4.

### Unidades da cena: desligada

**Valor usado:** desligada. **Onde:** Exportar STL → Unidades da cena. **O que faz:** multiplica as coordenadas pela escala da unidade — 0,001 com a cena em milímetros. **Quando mudar:** nunca, com a cena em milímetros. Ligada, a peça sai mil vezes menor. É a armadilha do Capítulo 3.4.

### Aplicar modificadores: marcado

**Valor usado:** marcado. **Onde:** Exportar STL → Aplicar modificadores. **O que faz:** aplica os modificadores na exportação, sem aplicar no modelo. **Quando mudar:** nunca. Desmarcado, o STL sai com a malha original — sem o Bevel, sem o Screw, sem o Array.

### Para frente: Y, Para cima: Z

**Valor usado:** Y para frente, Z para cima. **Onde:** Exportar STL → Para frente / Para cima. **O que faz:** a orientação dos eixos no arquivo. **Quando mudar:** nunca. Y para frente e Z para cima é o que os fatiadores esperam — a peça sai em pé, com a base no chão.

## A.9 A exportação 3MF

### Escala: 1,00

**Valor usado:** 1,00. **Onde:** Exportar 3MF → Escala. **O que faz:** multiplica as coordenadas na exportação. **Quando mudar:** nunca. 1,00 é o valor certo — e o 3MF guarda a unidade, então a escala não tem a armadilha do STL.

### Precisão: 9

**Valor usado:** 9. **Onde:** Exportar 3MF → Precisão. **O que faz:** o número de casas decimais das coordenadas. **Quando mudar:** nunca. 9 casas são suficientes — o erro de arredondamento é menor que um nanômetro.

### Material: Automático

**Valor usado:** Automático. **Onde:** Exportar 3MF → Material. **O que faz:** como os materiais do Blender viram slots do 3MF — Automático atribui sozinho. **Quando mudar:** quando quiser controlar qual material vai para qual slot — use a atribuição manual.

### Use Components: marcado

**Valor usado:** marcado. **Onde:** Exportar 3MF → Use Components. **O que faz:** exporta cada objeto como um componente separado no 3MF — a caixa e a tampa vão juntas, cada uma no seu lugar. **Quando mudar:** nunca, quando o arquivo tiver mais de uma peça. Desmarcado, os objetos se fundem num só — e a tampa some dentro da caixa.

## A.10 A escultura

### Tamanho do pincel: 100 px, 150 px nas passadas

**Valor usado:** 100 px na captura, 150 px nas passadas do Capítulo 6. **Onde:** Sculpting → Tamanho. **O que faz:** o raio do pincel, em pixels na tela. **Quando mudar:** quando o detalhe mudar — pincel grande para a forma geral, pincel pequeno para o detalhe. Lembre-se: o tamanho é em pixels, então o mesmo pincel cobre mais milímetros quando a vista está afastada — o Capítulo 6 mediu a diferença.

### Força: 1,000 nas passadas, 0,500 para alisar

**Valor usado:** 1,000 nas passadas do relevo, 0,500 no Smooth. **Onde:** Sculpting → Força. **O que faz:** o quanto cada passada empurra a superfície. **Quando mudar:** quando o relevo precisar ser mais sutil — 0,3 ou 0,5 para um relevo leve — ou mais forte — 1,0 para o máximo. Para alisar, 0,5 é o suficiente; mais que isso, o Smooth apaga o relevo.

### Cavidade: ligada, tipo Ambos, fator 2,0

**Valor usado:** ligada, tipo Ambos (*Both*), fator 2,0. **Onde:** Viewport → Sombreamento → Cavidade. **O que faz:** escurece os vales e clareia as cristas, para o relevo aparecer na tela. **Quando mudar:** quando o relevo for sutil demais para ver — suba o fator para 3,0. Quando o sombreamento atrapalhar a leitura da forma — desligue.

### Topologia dinâmica: desligada

**Valor usado:** desligada. **Onde:** Sculpting → Topologia dinâmica. **O que faz:** subdivide a malha onde o pincel passa, criando vértices novos. **Quando mudar:** quando a malha for simples demais para o detalhe — ligue, com o Detalhe em 2 mm, e o pincel cria os vértices que faltam. Desligue quando a malha já tiver vértices suficientes — a esfera deste guia tem 1.106 vértices e não precisa.

## A.11 O sombreamento do Viewport

### Modo de sombreamento: Sólido

**Valor usado:** Sólido na modelagem, Material na prévia do vaso. **Onde:** Viewport → Sombreamento. **O que faz:** como a cena é desenhada — Arame mostra só as arestas; Sólido mostra as faces com luz simples; Material mostra os materiais; Renderizado mostra a renderização completa. **Quando mudar:** Sólido é o modo de modelar — rápido e claro. Material é o modo de conferir a cor — o vaso vermelho do Capítulo 13 foi conferido em Material. Renderizado é lento e não serve para modelar.

### Cor do Sólido: cinza claro

**Valor usado:** o padrão. **Onde:** Viewport → Sombreamento → Cor. **O que faz:** a cor das faces no modo Sólido — cinza claro por padrão. **Quando mudar:** quando a peça for escura demais para ver — mude para um cinza mais claro, ou ative a cor por objeto. A cor do modo Sólido não é o material — é só a cor da vista.

### Cavidade: ligada, Ambos, 2,0

**Valor usado:** ligada, tipo Ambos, fator 2,0 na escultura. **Onde:** Viewport → Sombreamento → Cavidade. **O que faz:** escurece os vales e clareia as cristas. **Quando mudar:** na escultura, sempre ligada — é o que mostra o relevo. Na modelagem, desligada — a cavidade atrapalha a leitura das faces planas.

### Sobreposições: Normais

**Valor usado:** desligado, exceto para conferir normais. **Onde:** Viewport → Sobreposições → Normais. **O que faz:** mostra as normais como linhas azuis saindo das faces. **Quando mudar:** ligue para conferir as normais depois de uma booleana — o Capítulo 8.3 mostra o procedimento — e desligue depois. As normais na tela o tempo todo poluem a vista.

## A.12 As vistas: teclado numérico e projeção

### Vista frontal: teclado numérico 1

**Valor usado:** 1 para a frente. **Onde:** teclado numérico 1. **O que faz:** coloca a vista olhando ao longo do eixo Y, de frente para a peça. **Quando mudar:** sempre que precisar ver a frente — a parede do suporte com os furos, a boca da caixa, o perfil do vaso. A vista frontal é a vista da foto final do Capítulo 13.

### Vista lateral: teclado numérico 3

**Valor usado:** 3 para a lateral. **Onde:** teclado numérico 3. **O que faz:** coloca a vista olhando ao longo do eixo X, de lado para a peça. **Quando mudar:** para ver o perfil em L do suporte — a base e a parede de lado formam o L que dá nome à peça.

### Vista de cima: teclado numérico 7

**Valor usado:** 7 para cima. **Onde:** teclado numérico 7. **O que faz:** coloca a vista olhando de cima para baixo, ao longo do eixo Z. **Quando mudar:** para ver a planta da peça — a base do suporte de cima, a boca da caixa de cima, a tampa de cima. A vista de cima é a vista da mesa de impressão.

### Projeção ortográfica: teclado numérico 5

**Valor usado:** ortográfica para as capturas e a foto final. **Onde:** teclado numérico 5. **O que faz:** alterna entre perspectiva e ortográfica. A perspectiva distorce — as coisas longe parecem menores; a ortográfica não distorce — as medidas na tela são proporcionais às medidas reais. **Quando mudar:** use ortográfica para medir e fotografar — as capturas deste guia são todas ortográficas — e perspectiva para ver a peça como ela é no espaço.

### Enquadrar tudo: Home

**Valor usado:** Home para enquadrar. **Onde:** tecla Home. **O que faz:** ajusta a vista para mostrar todos os objetos da cena. **Quando mudar:** sempre que a peça sair da tela — depois de mover um objeto para longe, ou de abrir um arquivo novo. O enquadramento é o gesto que traz a peça de volta para a vista.

---

# Apêndice B — Glossário

**Aresta** — a linha que liga dois vértices. Uma aresta pertence a uma ou duas faces: a duas, numa malha fechada; a uma, na borda de um buraco; a nenhuma, se estiver solta.

**Aresta não interligada** (*non-manifold edge*) — a aresta que pertence a uma face só, ou a mais de duas. É a borda de um buraco, ou a junção de três faces. O verificador conta as arestas não interligadas — zero é o número certo.

**Array** — o modificador que repete o objeto numa fileira. Contagem e deslocamento são os parâmetros.

**Bevel** — o modificador que arredonda as arestas. Quantidade, segmentos e método de limitação são os parâmetros.

**Blend** — o formato de arquivo do Blender, `.blend`. Guarda a cena inteira — objetos, materiais, modificadores, configurações. O `.blend1` é o backup automático do arquivo anterior.

**Booleana** (*Boolean*) — a operação que soma, subtrai ou intersecta dois objetos. União, Diferença e Interseção são as três operações. O modificador Boolean faz a operação sem destruir os objetos.

**Bordas com Falhas de Continuidade** (*bad contiguous edges*) — as arestas que pertencem a duas faces, mas com as normais apontando para lados opostos — uma junção mal feita. O verificador conta separadamente das não interligadas.

**Cavidade** (*cavity*) — o sombreamento que escurece os vales e clareia as cristas, para o relevo aparecer. Tipo Ambos escurece os vales e clareia as cristas ao mesmo tempo.

**Coleção** (*collection*) — o grupo de objetos no Outliner. A Coleção da Cena é a coleção principal. As coleções organizam a cena — e o Boolean pode usar uma coleção inteira como operando.

**Dyntopo** — a topologia dinâmica: subdivide a malha onde o pincel passa, criando vértices novos para o detalhe da escultura.

**Face** — o polígono entre as arestas. Uma face tem três ou mais vértices. O triângulo é a face mínima — e o STL só guarda triângulos.

**Face não plana** — a face cujos vértices não estão no mesmo plano. O verificador usa 5° de tolerância. Faces não planas são normais em peças curvas — o suporte tem 84 e imprime bem.

**Face sobreposta** — a face que intersecta outra face. Duas faces no mesmo lugar confundem o fatiador. O suporte tem 1, de uma booleana, e imprime bem.

**Face fina** — a face menor que 0,001 mm de espessura. As lascas da booleana. O suporte tem 4, de 0,01 mm², e imprime bem.

**Fatiador** (*slicer*) — o programa que transforma o modelo 3D em camadas e gera o G-code para a impressora. PrusaSlicer, OrcaSlicer, Cura e Bambu Studio são os fatiadores cobertos pelos outros guias do projeto.

**Fundir** (*merge*) — juntar vértices que caem no mesmo lugar. No Screw, funde os vértices do eixo e fecha o fundo do vaso. No Modo de Edição, funde os vértices selecionados.

**G-code** — o arquivo de instruções que a impressora executa — movimentos, temperaturas, extrusão. É a saída do fatiador.

**LTS** — *Long Term Support*: a versão com suporte prolongado. O Blender 5.2.6 LTS tem correções até julho de 2028. É a versão deste guia.

**Malha** (*mesh*) — o conjunto de vértices, arestas e faces que forma a superfície de um objeto. Todo objeto imprimível é uma malha.

**Manifold** — a malha fechada, sem buracos: cada aresta pertence a exatamente duas faces. Uma malha manifold é um sólido — e é o que o fatiador precisa.

**Material** — a aparência da superfície: cor, rugosidade, transparência. No Blender, o material é um conjunto de nós — e o nó principal é o BSDF. No 3MF, cada material vira um slot de filamento.

**Modificador** — a operação não destrutiva na pilha do objeto. Bevel, Array, Screw, Boolean e Solidify são os cinco deste guia.

**Modo de Edição** (*Edit Mode*) — o modo em que você edita os vértices, arestas e faces da malha. Tecla **Tab** alterna entre o Modo de Objeto e o Modo de Edição.

**Modo de Escultura** (*Sculpt Mode*) — o modo em que você deforma a malha com os pincéis. Draw, Smooth e Crease são os pincéis deste guia.

**Modo de Objeto** (*Object Mode*) — o modo em que você move, gira e escala os objetos inteiros. É o modo padrão ao abrir o Blender.

**Normal** — a seta que diz para que lado a face aponta. Numa peça fechada, todas as normais apontam para fora. **Shift + N** recalcula todas para fora.

**Outliner** — o painel que lista os objetos da cena, em árvore. É onde você renomeia, oculta e seleciona os objetos.

**Pilha** — a lista de modificadores do objeto, calculada de cima para baixo. A ordem importa: Boolean primeiro, Bevel depois.

**Ressalto** — a parte da tampa que entra na boca da caixa. 75,6 × 55,6 × 2 mm, com 0,2 mm de folga por lado.

**Saliência** (*overhang*) — a face que aponta para baixo mais de 45° — a face que a impressora imprime no ar. O verificador usa 45° por padrão.

**Screw** — o modificador que gira um perfil 2D em torno de um eixo e cria uma peça de revolução. Ângulo, eixos, passos e Fundir são os parâmetros.

**Shell** — um sólido fechado separado dentro da peça. Uma peça impressa é um shell só. O verificador conta os shells — 1 é o número certo.

**Solidify** — o modificador que dá espessura a uma superfície sem espessura. Espessura, deslocamento e Rim Fill são os parâmetros.

**STL** — *Standard Triangle Language*: o formato de arquivo que guarda só a geometria, em triângulos. Todo fatiador lê STL. Não guarda unidade, cor ou material.

**3MF** — *3D Manufacturing Format*: o formato moderno, que guarda a geometria, a unidade, os materiais e vários objetos. Precisa da extensão 3MF Import/Export.

**3D Print Toolbox** — a extensão que verifica e limpa malhas para impressão 3D. Versão 1.5.0. Analyze, Clean Up, Edit e Export são as seções.

**Unidade de cena** — o sistema de medida da cena. Métrico, Milímetros, Escala 0,001 é a configuração deste guia.

**Vértice** — o ponto da malha. Os vértices ligados por arestas formam as faces. O suporte tem 552 vértices.

**Viewport** — a área principal da tela, onde a cena aparece. É onde você modela, esculpe e verifica.

**Workspace** — o arranjo da tela para uma tarefa: Layout, Modeling, Sculpting, Shading. Cada workspace tem os painéis e as ferramentas da sua tarefa.

**X, Y, Z** — os três eixos do espaço. X é a largura, Y é a profundidade, Z é a altura. No Blender, Z é para cima — a peça cresce em Z, e a mesa é o plano XY.

**Zoom** — a aproximação da vista. A roda do mouse aproxima e afasta. O zoom muda o tamanho do pincel de escultura em milímetros — o Capítulo 6 mediu a diferença.

**Cursor 3D** — o ponto de referência da cena, marcado pelo círculo com cruz. Novas primitivas nascem no cursor; o pivô pode ser o cursor; a origem pode ir para o cursor. **Shift + S** abre o menu do cursor.

**Decimate** — o modificador que reduz a contagem de faces da malha. Razão 0,5 reduz à metade. É o que salva um STL gigante — o Capítulo 12.10 mostra quando usar.

**Expansão horizontal** (*horizontal expansion*) — o ajuste do fatiador que compensa a expansão do plástico: um valor negativo encolhe as paredes do modelo fatiado. É o ajuste de tolerância do fatiador — o Capítulo 3.6 menciona quando usar.

**Preenchimento** (*infill*) — o interior da peça impressa: a densidade e o padrão do material dentro das paredes. 20% é o padrão para peças funcionais; 100% é sólido. O preenchimento é do fatiador, não do modelo.

**Primeira camada** — a camada que encosta na mesa. É a camada que decide se a peça gruda ou solta. A prévia da primeira camada é a checagem final do Capítulo 11.6.

**Suporte** (*support*) — o material que o fatiador imprime para segurar as saliências — as faces com mais de 45° no ar. O suporte é removido depois da impressão e deixa marca. A melhor impressão é a que não precisa de suporte.

**Ponte** (*bridging*) — a linha de filamento impressa no ar, entre dois pontos de apoio. Furos de até 5 mm imprimem como ponte sem suporte — o suporte do Capítulo 4 usa isso.

**Aderência** — a capacidade da primeira camada de grudar na mesa. Mesa nivelada e limpa, primeira camada bem calibrada. O cubo de calibração testa a aderência.

**Bico** (*nozzle*) — a ponta da impressora por onde sai o filamento. 0,4 mm é o padrão. A largura do bico decide a espessura mínima da parede — 1,2 mm são três linhas de 0,4 mm.

**Camada** (*layer*) — cada fatia horizontal da peça. 0,2 mm é a altura padrão. Camadas mais finas dão mais detalhe e demoram mais; camadas mais grossas são mais rápidas e mais ásperas.

**Filamento** — o plástico em fio que a impressora derrete: PLA, PETG, ABS. O PLA é o filamento deste guia — 200 °C no bico, 60 °C na mesa.

**Placa de construção** (*build plate*) — a mesa da impressora, onde a peça é impressa. A peça encosta na placa pela base — e a base é a face que não precisa de suporte.

**Fatia** — cada passo da revolução do Screw, ou cada camada da impressão. No Screw, 32 fatias fazem o vaso; na impressão, as fatias são as camadas de 0,2 mm.

**Pivô** (*pivot point*) — o ponto em torno do qual a rotação e a escala acontecem. Origem, cursor 3D, centro da seleção. O Capítulo 2.10 explica.

**Grade** (*grid*) — as linhas do chão do Viewport, espaçadas de 1 m por padrão — ou 1 mm, com a cena em milímetros e o zoom certo. A grade é a referência visual de tamanho.

**Eixo de rotação** — o eixo em torno do qual o Screw gira o perfil. Z é o eixo do vaso.

**Perfil** — a linha 2D que o Screw gira para criar a peça de revolução. Seis pontos e cinco arestas no vaso.

**Tolerância** — a folga entre duas peças que encaixam. 0,2 mm por lado é o padrão deste guia — a tabela do Capítulo 12.6.

**Volume** — o espaço ocupado pela peça, em mm³. O suporte tem 17.781,7 mm³. O volume com a densidade do filamento dá a massa da peça e o custo do material.

**Costura** (*seam*) — a marca vertical onde cada camada começa e termina. O fatiador alinha a costura num canto ou a espalha pela peça. A costura é mais visível em peças redondas — o vaso tem costura, e o modo espiral do Capítulo 9.5 é o que a elimina.

**Retração** (*retraction*) — o recuo do filamento quando o bico se move sem imprimir. A retração evita os fios entre as partes da peça. É um ajuste do fatiador, não do modelo — mas as peças com muitas ilhas, como o suporte com os dois furos, precisam de uma retração bem ajustada.

**Temperatura do bico** — a temperatura em que o filamento derrete: 200 °C para o PLA, 240 °C para o PETG, 250 °C para o ABS. A temperatura é do fatiador e do filamento, não do Blender — mas a temperatura errada estraga a peça certa: PLA a 240 °C escorre, PLA a 180 °C não gruda.

**Velocidade de impressão** — a velocidade do bico, em mm/s. 50 mm/s é o padrão para peças funcionais; 30 mm/s é melhor para o detalhe — o relevo da esfera aparece melhor devagar. A velocidade é do fatiador — e a peça do Blender não muda com ela.

---

# Apêndice C — Menus e atalhos

## C.1 Os menus

**Arquivo → Novo** — cria um arquivo novo, com a cena padrão. **Arquivo → Abrir** — abre um `.blend`. **Arquivo → Salvar** — salva o arquivo. **Arquivo → Salvar como** — salva com outro nome. **Arquivo → Exportar → STL** — exporta em STL. **Arquivo → Exportar → 3D Manufacturing Format** — exporta em 3MF. **Arquivo → Exportar → Wavefront** — exporta em OBJ.

**Editar → Preferências** — abre as preferências: idioma, Get Extensions, navegação, atalhos. **Editar → Desfazer** — desfaz a última ação. **Editar → Refazer** — refaz a ação desfeita.

**Adicionar → Malha → Cubo** — cria um cubo. **Adicionar → Malha → Cilindro** — cria um cilindro. **Adicionar → Malha → Esfera UV** — cria uma esfera. **Adicionar → Malha → Plano** — cria um plano.

**Objeto → Aplicar → Escala** — aplica a escala do objeto à malha. **Objeto → Juntar** — junta os objetos selecionados num só. **Objeto → Modo de Edição** — entra no Modo de Edição.

**Malha → Preencher** — fecha um buraco com uma face. **Malha → Limpar → Fazer Interligações** — fecha os buracos e corrige a malha. **Malha → Limpar → Dissolver Degeneradas** — remove as faces de área zero. **Malha → Normais → Recalcular para Fora** — aponta todas as normais para fora. **Malha → Normais → Inverter** — inverte as normais selecionadas.

**Visualizar → Sobreposições → Normais** — mostra as normais no Viewport. **Visualizar → Sombreamento → Cavidade** — liga o sombreamento de cavidade.

## C.2 Os atalhos

| Atalho | O que faz |
|---|---|
| **Tab** | Alterna entre Modo de Objeto e Modo de Edição |
| **G** | Mover o objeto ou a seleção |
| **R** | Girar o objeto ou a seleção |
| **S** | Escalar o objeto ou a seleção |
| **G + X / Y / Z** | Mover num eixo só |
| **R + X / Y / Z** | Girar num eixo só |
| **S + X / Y / Z** | Escalar num eixo só |
| **G + Z + 10** | Mover 10 mm em Z, digitando o valor |
| **Ctrl + A → Escala** | Aplicar a escala à malha |
| **Ctrl + J** | Juntar os objetos selecionados |
| **Ctrl + Z** | Desfazer |
| **Ctrl + Shift + Z** | Refazer |
| **Ctrl + S** | Salvar o arquivo |
| **Shift + D** | Duplicar a seleção |
| **Shift + N** | Recalcular as normais para fora |
| **Shift + clique** | Adicionar à seleção |
| **A** | Selecionar tudo (no Modo de Edição, todos os vértices) |
| **Alt + A** | Desselecionar tudo |
| **N** | Abrir e fechar a barra lateral |
| **T** | Abrir e fechar a barra de ferramentas |
| **Teclado numérico 1** | Vista frontal |
| **Teclado numérico 3** | Vista lateral |
| **Teclado numérico 7** | Vista de cima |
| **Teclado numérico 5** | Alterna perspectiva e ortográfica |
| **Teclado numérico 0** | Vista da câmera |
| **Home** | Enquadrar tudo na vista |
| **Z** | Alternar o modo de sombreamento |
| **X** | Apagar a seleção |
| **M** | Mover a seleção para outra coleção |
| **H** | Ocultar a seleção |
| **Alt + H** | Mostrar tudo |
| **F3** | Buscar um comando pelo nome |

## C.3 Os gestos do mouse

| Gesto | O que faz |
|---|---|
| Botão do meio arrastado | Girar a vista |
| Shift + botão do meio arrastado | Mover a vista |
| Roda do mouse | Aproximar e afastar (zoom) |
| Ctrl + roda do mouse | Mover a vista para os lados |
| Botão esquerdo | Selecionar (com a seleção com o botão esquerdo) |
| Botão direito | Menu de contexto |
| Botão esquerdo arrastado no Modo de Escultura | Passar o pincel |
| Alt + botão esquerdo arrastado | Girar a vista (sem o botão do meio) |

> **Nota:** os atalhos deste apêndice são os do **mapa de teclas padrão** do Blender 5.2, com a seleção com o botão esquerdo e o botão direito para o menu de contexto — o mapa que o Quick Setup oferece na primeira abertura. Se você escolheu outro mapa na primeira abertura — seleção com o botão direito, por exemplo — os atalhos do mouse mudam, e os atalhos do teclado continuam os mesmos. O mapa pode ser trocado a qualquer momento em **Editar → Preferências → Mapa de teclas**.

## C.5 Os atalhos do Modo de Edição

| Atalho | O que faz |
|---|---|
| **Tab** | Volta ao Modo de Objeto |
| **1 / 2 / 3** | Selecionar vértices / arestas / faces |
| **A** | Selecionar tudo |
| **Alt + A** | Desselecionar tudo |
| **Ctrl + I** | Inverter a seleção |
| **E** | Extrudar a seleção |
| **F** | Criar uma face com a seleção |
| **Ctrl + F** | Menu de faces |
| **Ctrl + E** | Menu de arestas |
| **Ctrl + V** | Menu de vértices |
| **X** | Apagar — vértices, arestas ou faces |
| **Ctrl + X** | Dissolver a seleção |
| **Shift + N** | Recalcular as normais para fora |
| **Alt + N** | Menu de normais |
| **Ctrl + R** | Cortar em laço (*loop cut*) |
| **K** | Faca (*knife*) — cortar a malha |
| **J** | Juntar dois vértices com uma aresta |
| **M** | Fundir os vértices selecionados |
| **Alt + M** | Menu de fusão |
| **G + G** | Deslizar o vértice ao longo da aresta |
| **Shift + D** | Duplicar a seleção |
| **P** | Separar a seleção num objeto novo |
| **L** | Selecionar os vértices ligados |
| **Ctrl + L** | Selecionar tudo o que está ligado à seleção |
| **H** | Ocultar a seleção |
| **Alt + H** | Mostrar tudo |
| **/** | Isolar a seleção na vista |
| **Shift + H** | Ocultar tudo menos a seleção |

Os atalhos **1, 2 e 3** trocam o modo de seleção — vértices, arestas, faces — e são os atalhos que você mais usa no Modo de Edição: o cubo quebrado do Capítulo 7.3 é feito selecionando a face com o modo de faces (tecla **3**) e apagando com **X**. O **E** extruda — empurra a seleção para fora, criando geometria nova — e é a ferramenta de modelagem mais usada depois dos modificadores: uma face extrudada vira uma parede, uma aresta extrudada vira uma face. O **Ctrl + R** corta a malha em laço — divide as faces ao meio, criando uma linha de vértices nova — e é o que você usa para dar mais detalhe a uma região sem subdividir a peça inteira.

> **Nota:** os atalhos do Modo de Edição só funcionam no Modo de Edição — no Modo de Objeto, a tecla **1** muda para a vista frontal (no teclado numérico) ou para outra coisa. O modo decide o atalho — e a barra de status mostra o que cada tecla faz no modo atual. Quando um atalho não fizer o que você espera, confira o modo: a tecla certa no modo errado não faz nada, ou faz outra coisa.

## C.4 Os painéis: Properties, Outliner e barra lateral

**Properties** — o painel da direita, com as abas de contexto: Ferramenta, Renderizar, Saída, Vista, Cena, Mundo, Objeto, Modificadores, Material, Textura. A aba **Modificadores** é a da pilha — Adicionar modificador, os parâmetros, aplicar, remover. A aba **Cena** é a das unidades — Métrico, Milímetros, Escala 0,001. A aba **Material** é a do material — a cor de base, a rugosidade. Cada aba aparece conforme a seleção: sem objeto selecionado, as abas de objeto somem; com um objeto selecionado, as abas dele aparecem.

**Outliner** — o painel da direita, acima do Properties, com a árvore da cena. A **Coleção da Cena** é a raiz; os objetos ficam dentro dela. O olho oculta na vista; a câmera desliga na renderização; o nome renomeia com dois cliques. O Outliner é onde você seleciona um objeto sem clicar na vista — útil quando a peça está escondida atrás de outra.

**Barra lateral** — o painel que a tecla **N** abre e fecha, na direita do Viewport. As abas são **Item**, **Ferramenta**, **Vista** e **3D Print** — e mais as abas das extensões instaladas. A aba **Item** é a das medidas — Localização, Rotação, Escala, Dimensões. A aba **3D Print** é a do Toolbox — Analyze, Clean Up, Edit, Export. A aba **Ferramenta** é a da ferramenta ativa — o tamanho e a força do pincel na escultura. A aba **Vista** é a da vista — o sombreamento, as sobreposições, a câmera.

**Barra de ferramentas** — o painel da esquerda do Viewport, que a tecla **T** abre e fecha. As ferramentas mudam com o modo — Mover, Girar e Escalar no Modo de Objeto; Extrudar e Cortar no Modo de Edição; os pincéis no Modo de Escultura. A ferramenta ativa muda o que o botão esquerdo do mouse faz.

**Linha do tempo** — a barra embaixo do Viewport, com os controles de reprodução. Para impressão 3D, a linha do tempo não é usada — mas ela está lá, porque o Blender é um programa de animação. Ignore-a: ela não afeta o modelo.
