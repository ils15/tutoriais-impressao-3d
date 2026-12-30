---
title: "CHITUBOX — Guia Completo"
subtitle: "Do primeiro fatiamento em resina ao domínio das configurações"
lang: pt-BR
date: 2026-12-30
---

---

# Sobre este guia

Este guia é gratuito, sob a licença CC BY-NC-SA 4.0.

Você pode baixar, ler, imprimir e compartilhar de graça, desde que dê os créditos e não use para fins comerciais.

Não pode vender este guia, nem incluí-lo em curso, apostila ou material pago, nem remover os créditos e a licença. Pode adaptar, desde que mantenha a mesma licença.

Baixe sempre a versão atualizada no link oficial: github.com/ils15/tutoriais-impressao-3d

Encontrou alguém vendendo? Denuncie abrindo uma issue no repositório: github.com/ils15/tutoriais-impressao-3d/issues

## Versão coberta e impressora de referência

**Versão coberta: CHITUBOX Basic 2.3.1** — o último build para Linux, lançado em janeiro de 2025. Este é o ponto mais importante deste guia, então vale repetir: **tudo o que está aqui foi visto, clicado e fotografado no CHITUBOX Basic 2.3.1 rodando em Linux**. A versão estável atual do CHITUBOX é a **1.4.1**, lançada em 11 de novembro de 2026 — mas ela só existe para Windows e macOS. Não há build Linux nativo do app novo, e o instalador da 1.4.1 exige no mínimo 16 GB de RAM, o que fecha a porta até para rodar via Wine numa máquina modesta. Em outras palavras: se você usa Linux, a 2.3.1 é a versão mais recente que existe para você — e é a versão deste guia.

A numeração confunde, então vale explicar: em setembro de 2025 o CHITUBOX unificou o Basic e o Pro num único aplicativo e recomeçou a numeração do zero (1.0, 1.1… 1.4.1). A 1.4.1 é, portanto, **mais nova** que a Basic 2.3.1, apesar do número menor. O salto entre as duas é de aproximadamente 22 meses, e o app novo mudou bastante coisa: interface reorganizada, multi-plataforma (até 100 plataformas nas edições pagas), suportes reformulados com o Magic Support (pago), reparo avançado de modelo, assistente de IA, biblioteca de modelos ChituHive e a loja ChituNest na tela inicial. Onde a 2.3.1 divergir da 1.4.1 de um jeito que afete o que você está lendo, este guia avisa no próprio texto, numa caixa de nota. Se você usa Windows ou macOS e está na 1.4.1, os conceitos continuam valendo — orientação, suportes, escavação, exposição — mas os nomes de menu, a posição dos botões e alguns valores padrão vão diferir. No Linux, tudo o que está aqui é exatamente o que você vai ver na tela.

Este guia cobre **só a edição gratuita, o CHITUBOX Basic**. O Basic é grátis para sempre e não exige conta para fatiar — o botão de Login existe, mas todo o fluxo deste guia funciona sem entrar. As edições pagas (Advanced, a partir de US$ 9,99 por mês, e Pro) destravam recursos como Magic Support, reparo avançado, multi-plataforma e exportação sem limites — nada disso é necessário para acompanhar este guia: tudo o que está aqui funciona no Basic gratuito. Quando um recurso for pago ou não existir na 2.3.1, o guia avisa.

**Impressora de referência: Elegoo Mars 5 Ultra.** É uma impressora MSLA 9K muito popular, com perfil no assistente de impressoras do CHITUBOX, e é a impressora usada em todas as capturas e em todos os valores deste guia. A resina de referência é a **resina "normal"** — o perfil genérico que o CHITUBOX traz para a Mars 5 Ultra, sem marca específica. **Atenção aos valores:** o padrão do CHITUBOX 2.3.1 para essa combinação é exposição normal de **2,5 s**, base de **32 s**, **2 camadas de base** e **5 de transição**. São os mesmos números da tabela oficial da Elegoo para resina padrão (2,5 a 3 s / 25 a 35 s / 2 camadas de base), com uma diferença de uma camada de transição em relação ao perfil oficial do Lychee para a mesma impressora (que usa 6). O Capítulo 6 explica cada um desses números e o Apêndice A lista todos os parâmetros com os valores exatos do perfil. Se a sua impressora for outra, os valores de exposição mudam (cada resina e cada impressora têm os seus), mas o caminho para encontrá-los é o mesmo — o Capítulo 7 ensina a calibrar.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi pensada para quem está começando em resina. Se você já imprime em FDM e está migrando, os Capítulos 1 e 2 situam você no programa, e o Capítulo 8 (segurança) é leitura obrigatória antes da primeira impressão — resina líquida não é filamento, e os cuidados são outros. O Apêndice A explica os parâmetros do programa um a um, para consulta rápida.

**A ficha de consulta:** ao longo do guia, cada ajuste importante aparece no mesmo formato — *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. A ideia é que você consiga responder, em segundos, "mexo nisso ou deixo quieto?".

> **Atenção:** impressão em resina envolve resina líquida não curada, que irrita a pele e não pode ir para o ralo nem para o lixo comum. Leia o Capítulo 8 antes de abrir o primeiro frasco. Nenhuma peça deste guia vale uma alergia — e a alergia a resina, uma vez desenvolvida, não some.

---

# Capítulo 1 — Começando

## 1.1 O que é o CHITUBOX

O CHITUBOX é um fatiador para impressão 3D em resina, desenvolvido pela Shenzhen CBD Technology (a Chitu Systems). Ele pega um modelo 3D e prepara tudo o que a impressora precisa: orienta a peça na plataforma, cria os suportes, escava o interior (para economizar resina), fura os drenos, calcula o tempo de exposição de cada camada e grava o arquivo final (`.ctb` ou `.goo`, conforme a impressora).

Se você vem do FDM (Bambu Studio, OrcaSlicer, PrusaSlicer, Cura), a lógica é parecida — modelo, fatiamento, arquivo para a impressora — mas o processo físico é outro: em vez de um bico depositando filamento derretido, uma tela LCD projeta a imagem de cada camada em luz UV, curando a resina líquida camada por camada. Isso muda quase tudo nos parâmetros: não há temperatura de bico, retração ou preenchimento; há tempo de exposição, altura de elevação, velocidade de subida e de descida, e suportes que seguram a peça de cabeça para baixo, pendurada na plataforma.

O que o CHITUBOX tem de diferente:

- **É feito para resina, e só para resina.** Os perfis, os suportes, a detecção de ilhas e as ferramentas de escavação nasceram para o fluxo MSLA — não são uma adaptação de um fatiador de filamento.
- **É o fatiador que as fabricantes entregam junto com a impressora.** Elegoo, Anycubic, Phrozen, Creality, Uniformation e muitas outras incluem o CHITUBOX (ou um perfil pronto para ele) na caixa. O assistente de impressoras traz centenas de modelos prontos, com o tamanho da mesa, a resolução da tela e os tempos de exposição de partida já configurados.
- **O Basic é gratuito e completo para o fluxo básico.** Orientação, suportes manuais e automáticos com três presets, escavação, furos de drenagem, detecção de ilhas e de cavidades, prévia de camada e exportação em `.ctb` e `.goo` — tudo sem pagar nada e sem precisar de conta.
- **Roda em Windows, macOS e Linux (na 2.3.1).** A 2.3.1 é a última versão com build Linux, e é a que este guia cobre. A 1.4.1, atual, é só Windows e macOS — veja a seção de versão acima.

> **Dica:** se você já usou o Lychee Slicer ou o Photon Workshop, vai reconhecer o fluxo — importar, orientar, suportar, escavar, fatiar, exportar. Os nomes mudam e os painéis ficam em lugares diferentes, mas a ordem do trabalho é a mesma. Este guia usa os nomes do CHITUBOX Basic 2.3.1.

## 1.2 Resina (MSLA) em poucas palavras

Uma impressora MSLA tem um tanque (o vat) com resina líquida, uma tela LCD embaixo do tanque e uma plataforma (a build plate) que mergulha na resina. A cada camada, a tela mostra a imagem daquela fatia em luz UV, a resina cura onde a luz bate, a plataforma sobe um pouco para descolar a camada do filme do tanque (o FEP) e desce de novo para a próxima camada. No fim, a peça sai pendurada na plataforma, coberta de resina líquida — e ainda precisa ser lavada e curada antes de usar.

Três consequências práticas desse processo, que explicam quase todos os parâmetros do CHITUBOX:

- **A peça imprime de cabeça para baixo, pendurada.** Tudo o que não estiver ligado à plataforma (ou a uma camada anterior) precisa de suporte — é por isso que a orientação e os suportes são o coração do fatiamento em resina. Uma superfície plana paralela à plataforma vira uma "ilha" que não tem onde se apoiar.
- **A primeira camada é a mais crítica.** As camadas de base precisam grudar com força na plataforma e descolar do filme do tanque — por isso a exposição da base é muito maior que a das camadas normais (32 s contra 2,5 s no perfil da Mars 5 Ultra).
- **A resina é líquida e cara.** Peças ocas economizam muito material, mas uma cavidade fechada vira uma armadilha: resina líquida presa dentro da peça, que pode rachar a impressão ou vazar depois. O CHITUBOX tem um detector de cavidades justamente para isso.

## 1.3 Instalar o CHITUBOX Basic 2.3.1 no Linux

O instalador da 2.3.1 para Linux está no site oficial (chitubox.com, seção de downloads — procure por "CHITUBOX Basic" e pela versão Linux). O arquivo é um instalador de aproximadamente 460 MB (`CHITUBOX_Basic_linux_Installer_2.3.1`). Na primeira execução, o instalador pede o diretório de instalação e descompacta o programa — não há repositório nem pacote `.deb` oficial para esta versão.

> **Atenção:** o site oficial hoje promove a versão 1.4.1, que é só Windows e macOS. Se você usa Linux, procure especificamente o instalador da linha 2.3.x (o arquivo traz `2.3.1` no nome). Não baixe o instalador da 1.4.1 esperando que ele rode no Linux — ele não roda.

Na primeira abertura, o programa pode pedir para baixar um pacote de recursos (modelos de exemplo e dados de impressoras) e sugerir um reinício. Aceite o download; o reinício é opcional e o programa funciona sem ele. Também pode aparecer uma janela de "Restoring files" perguntando se você quer restaurar o último projeto salvo automaticamente — é o salvamento automático do programa (veja a seção 2.8). Se for a primeira vez, responda "No".

> **Nota:** na 1.4.1, o instalador exige no mínimo 16 GB de RAM (32 GB recomendados). A 2.3.1 roda com bem menos — este guia foi feito numa máquina virtual com 7 GB — mas fatiar modelos grandes com a prévia aberta ainda pede memória. Feche outros programas pesados antes de fatiar peças grandes.

## 1.4 A primeira impressão em 10 passos

Este é o caminho mínimo, do zero ao arquivo na impressora. Os capítulos seguintes explicam cada passo em detalhe; aqui, só o mapa:

1. **Abra o CHITUBOX e confirme a impressora.** Na barra inferior, a aba deve mostrar a sua impressora (neste guia, "ELEGOO Mars 5 Ultra"). Se não houver impressora, clique no `+` ao lado e siga o assistente (Capítulo 3).
2. **Importe um modelo.** `Ctrl+O` (ou o botão Open) e escolha um `.stl`, `.obj` ou `.3mf`. Comece com algo pequeno e simples, como um cubo de calibração de 20 mm.
3. **Oriente o modelo.** Selecione o modelo e use Rotate (`Ctrl+R`) para incliná-lo — em resina, superfícies planas paralelas à plataforma são um problema. Para um cubo de calibração, a orientação plana serve; para peças reais, incline 30° a 45° (Capítulo 3).
4. **Adicione suportes.** Abra a aba de suportes (o segundo ícone do painel direito) e clique em Auto Support. Para a primeira peça, o preset Middle serve (Capítulo 4).
5. **Escave, se a peça for maciça.** Hollow (`Ctrl`+botão Hollow na barra superior) com parede de 1,2 mm, e depois fure drenos com o Dig Hole (Capítulo 5). Um cubo de 20 mm não precisa — pule este passo na primeira vez.
6. **Confira os parâmetros.** Clique em Slice Settings e confirme a altura de camada (0,05 mm), a exposição (2,5 s) e a base (32 s, 2 camadas) para a sua resina (Capítulo 6).
7. **Fatie.** Clique no botão azul Slice. O programa gera as imagens de cada camada.
8. **Revise a prévia.** Na tela de prévia, percorra as camadas, rode o Detect Islands e corrija o que aparecer (Capítulo 9).
9. **Salve o arquivo.** Na prévia, clique em Save e escolha `.ctb` (o formato da Mars 5 Ultra). Copie para o pendrive.
10. **Imprima, lave e cure.** Fora do programa: coloque o pendrive na impressora, imprima, lave a peça em álcool isopropílico e cure na estação de cura ou ao sol (Capítulo 10).

> **Exemplo — o cubo de 20 mm:** importado o `20x20x20.stl` de exemplo que acompanha o programa, sem girar e sem suportes, o CHITUBOX calcula 400 camadas a 0,05 mm, volume de 8,00 ml, custo de US$ 0,26 e tempo estimado de 0h43m43s. É a sua primeira impressão de teste ideal: se o cubo sair com 20 mm em X, Y e Z, a impressora e a exposição estão no caminho certo.

## 1.5 O que o Basic não faz (e o que fazer no lugar)

Alguns botões do Basic 2.3.1 levam a funções que não estão incluídas ou que precisam de outro programa. É melhor saber agora do que descobrir no meio de um projeto:

- **Standard Parts** (peças padrão na barra superior): abre uma janela que depende de conteúdo web — numa rede com proxy ou sem acesso ao servidor da Chitu, ela fica presa na tela de carregamento. Não é essencial: os modelos de exemplo que acompanham o programa estão em `bin/Resources/ExampleModel/`.
- **Resin Alliance e ChituManager** (ícones no canto superior direito): os dois pedem para baixar e instalar o **ChituManager**, um programa separado de gerenciamento de impressoras. Sem ele instalado, a função não abre — o programa mostra um diálogo "Install ChituManager" com os botões "DownLoad In…" e "Cancel". Você pode fatiar normalmente sem o ChituManager; ele só faz falta se quiser gerenciar a impressora pela rede a partir do CHITUBOX.
- **Login** (canto superior direito): abre a janela de Sign In da conta Chitu. Não é preciso entrar para usar o Basic — todo o fluxo deste guia funciona sem login.
- **Upgrade to CHITUBOX Pro** (o selo no topo): é o caminho para as edições pagas. O Basic não mostra anúncios na exportação, e nada neste guia precisa do Pro.

> **Nota:** na 1.4.1, vários desses recursos mudaram de lugar ou de nome — a loja ChituNest aparece na tela inicial, e o ChituManager foi integrado de outra forma. Na 2.3.1, o comportamento é o descrito acima: Resin Alliance e ChituManager pedem a instalação do ChituManager, e a Standard Parts depende de conteúdo web.

## 1.6 CHITUBOX, Lychee e Photon Workshop: qual usar

Os três grandes fatiadores de resina fazem o mesmo trabalho — importar, orientar, suportar, escavar, fatiar, exportar — e a escolha entre eles é mais de hábito que de capacidade. O que muda:

- **CHITUBOX Basic:** gratuito, sem conta obrigatória, com o maior número de perfis de impressora prontos (é o fatiador que as fabricantes entregam na caixa). A interface é a mais antiga dos três — e a mais estável no Linux, onde é a única opção atual com build nativo na linha 2.3.x. Os suportes automáticos têm três presets e o fluxo é direto. O ponto fraco é o gerenciamento de perfis de resina, que na 2.3.1 é mínimo, e a dependência de conteúdo web em algumas funções.
- **Lychee Slicer:** gratuito na edição Lite (com conta e anúncios na exportação), com a interface mais moderna, detecção de ilhas mais visível e o Final Check de revisão. É o único com build Linux atual (linha 8). O ponto fraco é a conta obrigatória e os anúncios.
- **Photon Workshop:** o fatiador da Anycubic, gratuito, com bom suporte às impressoras da marca e poucos recursos fora dela.

> **Dica:** não existe "o melhor fatiador" — existe o que você domina. Se você já usa o CHITUBOX, este guia tira o máximo dele. Se um dia migrar para o Lychee, o fluxo é o mesmo e os conceitos são os mesmos — só os nomes e os lugares mudam. O que você aprende aqui (orientação, suportes, exposição, segurança) vale em qualquer um dos três.

## 1.7 O fluxo completo, em detalhe

O Capítulo 1, seção 1.4, deu o mapa em 10 passos. Aqui, o mesmo mapa com o que pode dar errado em cada passo — para você reconhecer o problema quando ele aparecer:

1. **Confirmar a impressora.** Se a aba inferior mostrar outra impressora, os parâmetros vão estar errados — e a impressão vai sair com a exposição de outra máquina. Confira sempre antes de fatiar.
2. **Importar o modelo.** Se o modelo chegar minúsculo ou gigante, é a unidade (polegadas vs. milímetros). Se chegar com partes faltando, é o arquivo — repare antes de continuar.
3. **Orientar.** Se você pular a orientação, a peça imprime — e pode sair com marcas de sucção, ilhas sem suporte ou a base grudada no filme. A orientação é o passo que mais evita retrabalho.
4. **Suportar.** Se você pular os suportes, as ilhas caem no tanque. Se exagerar nos suportes, a peça sai cheia de marcas. O equilíbrio vem com a prática — e com a detecção de ilhas da prévia.
5. **Escavar.** Se você escavar e não furar, a peça racha depois. Se furar pouco, a resina fica presa. Dois furos, em pontos opostos, sempre.
6. **Conferir os parâmetros.** Se você fatiar com os parâmetros de outra resina, a peça sai mole ou quebradiça. Confira a exposição antes de cada fatiamento — leva 10 segundos.
7. **Fatiar.** Se o programa travar ao fatiar, feche outros programas e tente de novo — fatiar pede memória.
8. **Revisar a prévia.** Se você pular a prévia, vai descobrir o erro na impressora — com resina e tempo perdidos. Dois minutos na prévia valem uma impressão.
9. **Salvar.** Se você salvar direto no pendrive, o arquivo pode corromper. Salve no computador e copie.
10. **Imprimir, lavar e curar.** Se você pular a lavagem ou a cura, a peça continua liberando monômeros — e não é seguro manusear sem luvas.

> **Regra de ouro:** o fatiamento é uma cadeia — cada passo depende do anterior. Não adianta calibrar a exposição se a orientação está errada, nem caprichar nos suportes se a peça está oca e sem dreno. Quando uma impressão falhar, volte ao começo da cadeia e confira cada elo, em ordem.

## 1.8 O kit mínimo para começar

Antes da primeira impressão, tenha isto em casa:

- **Resina padrão cinza, 1 litro** — a cinza é a mais fácil de calibrar e a mais perdoadora.
- **Álcool isopropílico 99%, 2 litros** — para a lavagem. O de 70% funciona, mas demora mais e deixa mais resíduo.
- **Luvas de nitrilo, uma caixa** — use um par por sessão, no mínimo.
- **Óculos de proteção** — qualquer modelo com proteção lateral serve.
- **Papel absorvente, um rolo** — para limpar respingos e forrar a bancada.
- **Uma bandeja ou assadeira** — para conter vazamentos e para lavar as peças.
- **Um paquímetro** — para medir as peças e calibrar (o cubo de 20 mm pede medição).
- **Uma espátula de plástico** — para tirar a peça da plataforma e limpar o tanque.
- **Um filtro de papel (de café)** — para filtrar a resina do tanque.
- **Uma lanterna UV ou estação de cura** — para a cura final. O sol funciona, mas é irregular.

> **Dica:** compre o kit antes da impressora chegar. A primeira impressão não espera — e faltar álcool isopropílico no meio da primeira lavagem é um jeito ruim de começar.

## 1.9 O vocabulário mínimo

Estes são os dez termos que aparecem o tempo todo neste guia — e em qualquer conversa sobre impressão em resina. O glossário completo está no Apêndice B.

- **Camada:** uma fatia horizontal da peça, de 0,05 mm de espessura. A peça é construída camada por camada.
- **Exposição:** o tempo que a luz UV fica acesa em cada camada. É o parâmetro mais importante.
- **Suporte:** um pilar de resina que segura a parte da peça que ficaria no ar.
- **Raft:** a base larga que os suportes formam na plataforma — a fundação da impressão.
- **Ilha:** uma parte da peça que começa numa camada sem apoio embaixo — e que cai no tanque se não tiver suporte.
- **Fatiar:** o processo de cortar o modelo 3D em camadas e gerar o arquivo para a impressora.
- **Cura:** o banho de luz UV depois da impressão, que endurece a peça por completo.
- **FEP:** o filme transparente no fundo do tanque, que a camada curada descola a cada subida.
- **MSLA:** o tipo de impressão em resina que usa uma tela LCD para projetar a imagem da camada.
- **.ctb:** o arquivo fatiado que a impressora lê.

---

# Capítulo 2 — Interface do CHITUBOX: telas, painéis e atalhos

## 2.1 A janela principal

A janela do CHITUBOX Basic 2.3.1 é escura, com três regiões: a barra superior de ferramentas, a barra esquerda de transformação e o painel direito (File List e suportes). Embaixo, a barra de status mostra o projeto, a impressora, a resina e as estimativas — volume, preço e tempo. No centro fica a plataforma da impressora, com o modelo em azul quando selecionado.

![](imagens/cap-01-01.png)

A primeira coisa a notar é o que **não** há na tela: não há barra de menus tradicional. Tudo passa pelo botão de menu (o "hambúrguer" no canto superior esquerdo), pelos ícones das barras e pelo painel direito. Quem vem de outro fatiador vai estranhar nos primeiros minutos — depois vira hábito.

> **Dica:** o CHITUBOX lembra o tamanho da janela entre sessões. Se a janela abrir pequena, maximize antes de trabalhar: a prévia de fatiamento e os painéis flutuantes precisam de espaço. Numa janela estreita, o painel de Slice Settings pode abrir preto ou vazio — maximize a janela e abra de novo.

## 2.2 O menu principal (o hambúrguer)

O botão de três linhas no canto superior esquerdo abre o menu principal do programa. É por ele que você cria, abre e salva projetos, exporta modelos e chega às configurações e à ajuda.

![](imagens/cap-02-02.png)

Os itens do menu, de cima para baixo:

| Item | Atalho | O que faz |
|---|---|---|
| New Project | Ctrl+N | Começa um projeto vazio (pergunta antes se há alterações não salvas) |
| Open Project | Ctrl+P | Abre um projeto salvo (`.ctp`) |
| Save Project | Ctrl+S | Salva o projeto atual (`.ctp`) |
| Open | Ctrl+O | Importa um modelo (`.stl`, `.obj`, `.3mf`) |
| Export Model | — | Exporta o modelo selecionado como arquivo 3D |
| Recently Opened | — | Lista de projetos e modelos abertos recentemente |
| Account | — | Dados da conta Chitu (só faz sentido com login) |
| Community | — | Links para a comunidade CHITUBOX |
| Feedback | — | Envia comentários aos desenvolvedores |
| Language | — | Troca o idioma da interface |
| Help | — | Submenu de ajuda (veja a seção 2.3) |
| Settings | — | Configurações do programa (veja a seção 2.4) |
| Examples | — | Modelos de exemplo que acompanham o programa |
| Exit | — | Fecha o programa |

> **Atenção:** não confunda "Open Project" com "Open". O primeiro abre um projeto inteiro do CHITUBOX (`.ctp`, com modelos, suportes e parâmetros). O segundo importa um modelo 3D novo para a cena. Se você abrir um `.stl` pelo "Open Project", o programa não vai encontrar nada.

## 2.3 O submenu Help — e a confirmação da versão

O submenu Help concentra tudo o que é "sobre o programa": verificação de atualização, registro de mudanças, restauração de fábrica, exportação e importação de configurações, o manual do usuário, os plugins, os atalhos e — o mais importante para este guia — o **About CHITUBOX**.

![](imagens/cap-02-03.png)

O diálogo About confirma a versão que você está usando. No computador deste guia, ele mostra:

![](imagens/cap-01-02.png)

**CHITUBOX Basic v2.3.1**, com os módulos Machine, Language, Algorithm e Universal todos em V1.0.0. O campo "Decice ID" traz um identificador da instalação, e os campos de Device Info (sistema operacional, processador, placa de vídeo, memória) aparecem em branco numa máquina virtual — é normal. Se a sua versão for diferente desta, confira a seção de versão do prefácio antes de continuar: os nomes de menu e os valores padrão podem diferir.

> **Dica:** antes de pedir ajuda em qualquer lugar, abra o About e anote a versão exata. "Uso o CHITUBOX" não diz nada; "Basic 2.3.1 no Linux" diz tudo — e é a primeira coisa que alguém vai perguntar.

## 2.4 Settings: aparência, sistema e funções

O diálogo Settings tem três abas: **Appearance**, **System** e **Function**. São as preferências do programa — não confundir com o Slice Settings do Capítulo 6, que são os parâmetros de impressão.

**Appearance** controla o tema e a grade: Theme (Dark theme é o padrão), Sectional Area Pattern (o padrão da área seccionada, Hatch mode), UI Display Scale (o tamanho da interface, 100% é o padrão) e Grid Width (a largura da grade da plataforma, 8,000 mm).

![](imagens/cap-02-08.png)

**System** controla o comportamento geral: Graphics Card (Backwards Compatible — marque se a placa de vídeo for antiga ou a renderização falhar), Max Undos (quantos desfazer o programa guarda, 20 por padrão), Graphics Quality (qualidade de renderização, 1 por padrão), Render Engine (OpenGL) e Resources Update (verificar atualizações de recursos na abertura).

![](imagens/cap-02-09.png)

**Function** controla o comportamento do fatiamento: Slicing Model Volume Calculation (calcular o volume ao fatiar), Thumbnail preview of desktop (miniatura na área de trabalho), "In support mode…" (uma opção de exibição do modo de suportes, desligada por padrão), Preview Support (mostrar os suportes na prévia), Display Support Auxiliary Line (mostrar as linhas auxiliares dos suportes), Enhanced automatic support (suporte automático aprimorado) e Enable Support in Shell (permitir suportes dentro da casca de modelos ocos).

![](imagens/cap-02-10.png)

> **Dica:** os padrões do Settings servem para quase todo mundo. Os dois que valem a pena conhecer são o Max Undos (se você experimenta muito, suba para 50) e o Graphics Card em modo Backwards Compatible (se a janela 3D ficar preta ou o programa fechar ao abrir — sintoma comum em máquinas virtuais e placas antigas).

## 2.5 A barra superior: as ferramentas de cena

A barra superior reúne as ações que se aplicam à cena inteira: Open (importar modelo), Save (salvar o projeto), Copy (duplicar o modelo selecionado), Auto Layout (organizar os modelos na plataforma), Hollow (escavar), Dig Hole (furar drenos) e Repair (reparar o modelo). No lado direito ficam Standard Parts, Resin Alliance, ChituManager, o sino de notificações e o botão Login.

- **Open** importa um modelo novo. Aceita `.stl`, `.obj` e `.3mf`.
- **Save** salva o projeto (`.ctp`). Não é o arquivo de impressão — é o projeto, com modelos, suportes e parâmetros, para continuar depois.
- **Copy** abre o painel de cópias (Capítulo 3, seção 3.6).
- **Auto Layout** abre o painel de organização automática (Capítulo 3, seção 3.7).
- **Hollow** abre o painel de escavação (Capítulo 5).
- **Dig Hole** abre o painel de furos de drenagem (Capítulo 5).
- **Repair** tenta corrigir erros de malha no modelo selecionado. Num `.stl` limpo, ele não mostra nada — não há o que reparar. Se o modelo tiver buracos ou faces invertidas, o Repair abre o relatório de problemas.

> **Nota:** o Repair não abre painel nenhum quando o modelo está íntegro — o botão parece não fazer nada. Não é um defeito: significa que o modelo não tem erros para corrigir. O Capítulo 11 explica o que fazer quando o Repair encontra problemas de verdade.

## 2.6 A barra esquerda: Select, Move, Rotate, Scale e Mirror

A barra esquerda tem cinco ferramentas, de cima para baixo: **Select**, **Move**, **Rotate**, **Scale** e **Mirror**. Cada uma abre um painel flutuante no canto superior esquerdo da viewport — e cada painel tem um X para fechar na linha do título. O atalho de teclado de cada uma está no Apêndice C.

**Select** é a ferramenta padrão: clicar num modelo o seleciona (ele fica azul). Sem modelo selecionado, os painéis de Move, Rotate, Scale e Mirror abrem vazios ou não fazem nada — selecione primeiro.

**Move** (`Ctrl+M`) move o modelo em X, Y e Z, em milímetros, com botões de `+` e `−` e dois atalhos: "Put on The Plate" (desce o modelo até tocar a plataforma) e "Centered" (centraliza na plataforma). O gizmo de movimento aparece no modelo, com as setas coloridas de cada eixo.

![](imagens/cap-02-05.png)

**Rotate** (`Ctrl+R`) gira o modelo em X, Y e Z, com botões de passo de −45° e +45° e campos de ângulo livre. Tem ainda "Combination Center" (girar em torno do centro combinado), "Flatten by Face" (apoiar uma face na plataforma) e "Auto Orientation Selected" (orientação automática). Os anéis de rotação aparecem ao redor do modelo.

![](imagens/cap-02-06.png)

**Scale** (`Ctrl+Alt+S`) muda o tamanho do modelo, em milímetros (Size) ou em porcentagem (Ratio), por eixo. "Lock Ratio" mantém a proporção entre os eixos, "Support Diameter Unchanged" evita que a escala altere o diâmetro dos suportes já criados, e "Scale to Fit" ajusta o modelo ao tamanho da plataforma.

![](imagens/cap-02-07.png)

**Mirror** (`Ctrl+I`) espelha o modelo num dos eixos: botões "X mirror", "Y mirror" e "Z mirror". A opção "Keep The Original Model" mantém o original e cria uma cópia espelhada — sem ela, o próprio modelo é espelhado no lugar.

![](imagens/cap-02-12.png)

> **Atenção:** os painéis flutuantes não fecham com Escape. Para fechar, clique no X da linha do título do painel. E atenção ao fechar o Scale: o atalho `Ctrl+Alt+S` nem sempre abre o painel — se ele não responder, clique no ícone da barra esquerda.

## 2.7 O painel direito: File List e suportes

O painel direito tem duas abas. A primeira é a **File List**, a lista de modelos da cena: cada linha traz o nome do arquivo, o ícone de visibilidade (o olho, para esconder ou mostrar o modelo) e, no topo do painel, os botões de duplicar, espelhar e excluir. A segunda aba é a de **suportes** — é por ela que se entra no modo de suportes do Capítulo 4.

Embaixo da lista ficam dois interruptores: **Cavity Detector** e **Collision Detector**, ambos ligados por padrão. O primeiro avisa quando um modelo oco tem uma cavidade fechada (resina presa lá dentro); o segundo marca em vermelho os modelos que se sobrepõem na plataforma. Os dois avisos aparecem como cartões no próprio painel, com o texto do problema e o botão de ação.

Abaixo dos detectores ficam os dois botões que decidem o resto do fluxo: **Slice Settings** (os parâmetros de impressão, Capítulo 6) e **Slice** (o botão azul que gera as camadas, Capítulo 9).

> **Dica:** quando a File List parecer vazia depois de voltar da prévia de fatiamento, não entre em pânico: é um problema de atualização do painel, não de perda do projeto. Clique em outro lugar ou feche e reabra a aba — a lista volta. O modelo continua lá.

## 2.8 Projetos, autosave e a janela "Restoring files"

O CHITUBOX salva o trabalho em dois arquivos diferentes, e confundir os dois é um erro comum:

- **Projeto (`.ctp`)**: o arquivo de trabalho. Guarda os modelos, a orientação, os suportes, a escavação e os parâmetros. É o que você abre com Open Project e salva com Ctrl+S. Não serve para imprimir.
- **Arquivo fatiado (`.ctb` ou `.goo`)**: o arquivo de impressão. Guarda as imagens de cada camada e os tempos de exposição. É o que vai para o pendrive e para a impressora. É gerado na prévia de fatiamento (Capítulo 9).

O programa também faz **autosave**: de tempos em tempos, ele grava uma cópia do projeto em curso na pasta de configuração. Na abertura seguinte — depois de um fechamento inesperado, por exemplo — aparece a janela **"Restoring files"**, perguntando "Whether to restore the last auto-saved project file", com os botões Yes e No. Responda **Yes** para voltar ao projeto como ele estava, ou **No** para começar do zero. O autosave não substitui o Ctrl+S: ele é um paraquedas, não um hábito.

> **Atenção:** o nome do projeto restaurado aparece na barra de título como um número (por exemplo, "17139") — é o nome do arquivo de autosave, não um nome que você escolheu. Salve com Ctrl+S e dê um nome de verdade ao projeto assim que restaurar.

## 2.9 Os ícones do canto superior direito: o que funciona sem instalar nada

Os quatro ícones do canto superior direito — Standard Parts, Resin Alliance, ChituManager e Login — merecem uma seção própria, porque o comportamento deles no Linux surpreende quem vem do Windows.

**Standard Parts** abre uma janela com peças padrão da Chitu. O conteúdo é carregado da web — e, numa rede com proxy ou sem acesso ao servidor, a janela fica presa na tela de carregamento ("Make every creation easier!") sem nunca carregar. Não é um erro da sua instalação: é o conteúdo remoto que não chega.

![](imagens/cap-02-11.png)

**Resin Alliance** e **ChituManager** pedem a instalação do **ChituManager**: ao clicar em qualquer um dos dois, o programa mostra o diálogo "Install ChituManager" — "You need to install ChituManager to use this function. Do you want to download and install it?" — com os botões "DownLoad In…" e "Cancel". O ChituManager é o programa de gerenciamento de impressoras da Chitu, distribuído separadamente. Sem ele, as duas funções não abrem — e o fatiamento funciona normalmente sem elas.

![](imagens/cap-02-13.png)

**Login** abre a janela de Sign In da conta Chitu: e-mail, senha, "Sign Up", "Forget the password?", "Remember Me" e o botão azul "Sign In". Não entre com nenhuma conta para acompanhar este guia — o Basic funciona sem login, e criar conta é um passo que você só precisa dar se for usar os serviços em nuvem da Chitu.

![](imagens/cap-02-14.png)

> **Nota:** na 1.4.1, a tela inicial ganhou a loja ChituNest e a integração com o ChituManager mudou. Na 2.3.1, o comportamento é o que você acabou de ver: Standard Parts depende de conteúdo web, Resin Alliance e ChituManager pedem o ChituManager, e o Login é opcional.

## 2.10 Um tour guiado pela janela: o primeiro contato

Se esta é a sua primeira vez no CHITUBOX, faça este tour de 5 minutos antes de importar qualquer modelo:

1. **Olhe a barra inferior.** A aba mostra a impressora configurada. Se não houver impressora, o `+` abre o assistente (Capítulo 3).
2. **Clique no hambúrguer** e leia o menu (seção 2.2). Não precisa decorar — só saber onde ficam New Project, Open e Settings.
3. **Abra o Settings** e confira as três abas (seção 2.4). Não mude nada — só conheça os nomes.
4. **Passe o mouse sobre a barra esquerda.** Os cinco ícones são Select, Move, Rotate, Scale e Mirror. Clique em cada um com a cena vazia para ver o que acontece (nada, sem modelo — e está certo).
5. **Clique na segunda aba do painel direito.** É a tela de suportes (Capítulo 4). Volte para a File List.
6. **Clique em Slice Settings.** Veja as quatro seções (Machine, Resin, Print, Advance) e feche. Você vai voltar aqui em todo projeto.

Depois do tour, importe o cubo de 20 mm e repita o tour com o modelo na cena: agora os painéis mostram valores, o gizmo aparece no modelo e as estimativas mudam. A interface só faz sentido com um modelo carregado.

## 2.11 A File List em detalhe

A File List é mais que uma lista de nomes — é o centro de controle da cena:

- **O olho** (ícone de visibilidade) esconde ou mostra o modelo na viewport, sem excluí-lo. Útil para trabalhar numa peça de cada vez quando há várias na plataforma.
- **O checkbox** à esquerda do nome seleciona o modelo para as operações de transformação. Clicar no nome seleciona; clicar no checkbox marca para ações em lote.
- **Os botões do topo do painel** duplicam, espelham e excluem o modelo selecionado. A exclusão é imediata — não há confirmação. Se excluir sem querer, Ctrl+Z desfaz.
- **A ordem da lista** é a ordem de importação, não a posição na plataforma. Para achar um modelo numa cena cheia, clique no nome dele na lista — a viewport o destaca em azul.

> **Dica:** numa cena com muitos modelos, renomeie mentalmente pela ordem: o primeiro importado é o original, os seguintes são as cópias (`#1`, `#2`, `#3`). Se você copiar depois de orientar, as cópias herdam a orientação — e a File List é o lugar para conferir que todas herdaram o que deviam.

## 2.12 A câmera: girar, aproximar e voltar

A navegação da viewport usa o mouse e os atalhos de vista:

- **Girar:** arraste com o botão esquerdo (ou use o cubo de orientação no canto superior direito da viewport, com as faces TOP e FRONT).
- **Aproximar / afastar:** a roda do mouse.
- **Mover a vista:** arraste com o botão direito ou com o botão do meio.
- **Voltar à vista padrão:** `Shift+H`. Use sempre que se perder — é o "voltar para casa" da câmera.
- **Vistas ortográficas:** `Shift+F` (frente), `Shift+B` (trás), `Shift+L` (esquerda), `Shift+R` (direita), `Shift+T` (topo), `Shift+G` (baixo). As vistas de cima e de baixo são as melhores para conferir suportes e drenos.
- **Perspectiva / ortográfica:** `Shift+P` alterna para perspectiva, `Shift+O` para ortográfica. A ortográfica é melhor para medir e alinhar; a perspectiva é melhor para ver a peça como ela é.

> **Dica:** para conferir os suportes, olhe a peça de baixo para cima (`Shift+G` e gire a câmera). É a vista que mostra as ilhas e os suportes como a impressora "vê" — camada por camada, de baixo para cima.

## 2.13 Os painéis flutuantes, um a um

Cada ferramenta da barra esquerda abre um painel flutuante no canto superior esquerdo da viewport. Todos têm o mesmo formato: um título, os campos de valores e um botão X para fechar. O Escape não fecha estes painéis — use o X.

- **Move:** campos X, Y e Z em milímetros, e dois botões — "Put on The Plate" (desce o modelo até tocar a plataforma) e "Centered" (centraliza o modelo). O gizmo aparece no modelo: as setas coloridas movem um eixo por vez.
- **Rotate:** campos X, Y e Z em graus, com botões de passo de −45° e +45° ao lado de cada campo, e três opções embaixo — "Combination Center" (gira em torno do centro combinado dos modelos selecionados), "Flatten by Face" (deita o modelo sobre a face selecionada) e "Auto Orientation Selected" (o programa sugere uma orientação). Os anéis de rotação aparecem no modelo.
- **Scale:** campos Size (X, Y, Z em milímetros) e Ratio (X, Y, Z em porcentagem), com "Lock Ratio" (trava a proporção — mudar um eixo muda os outros), "Support Diameter Unchanged" (mantém o diâmetro dos suportes ao escalar) e "Scale to Fit" (redimensiona o modelo para caber na plataforma).
- **Mirror:** a opção "Keep The Original Model" (mantém o original e cria uma cópia espelhada) e os três botões — "X mirror", "Y mirror" e "Z mirror".
- **Copy:** o campo Number (quantas cópias) e os botões Apply e Cancel. As cópias aparecem no mesmo lugar do original — use o Auto Layout depois.
- **Auto Layout:** o menu "Layout All" (o modo de organização), o campo Minimum (a distância mínima entre os modelos, em milímetros) e os botões Center, Near X Side e Near Y Side.
- **Hollow:** o modo "Hollow Out", os campos Wall Thickness (em milímetros) e Precision, o menu Infill Structure (None por padrão) com Infill Density, o checkbox Animation e os botões Start e Cancel.
- **Dig Hole:** os menus Shape (Circular por padrão), os campos Diameter (em milímetros) e Depth, o menu Perpendicular (Model por padrão) e o checkbox Retain Plug.

> **Dica:** os painéis flutuantes ficam abertos até você fechar — e você pode abrir um painel, clicar no modelo para ajustar e fechar depois. Não há pressa: o painel não some sozinho.

## 2.14 A barra superior em detalhe

Da esquerda para a direita, cada ícone da barra superior:

- **O hambúrguer** abre o menu principal (seção 2.2) — New Project, Open, Save, Settings, Exit.
- **Open** (a pasta) abre o diálogo de importação de modelo — o mesmo que `Ctrl+O`.
- **Save** (o disquete) salva o projeto — o mesmo que `Ctrl+S`.
- **Copy** (os dois quadrados) abre o painel de cópias — Number e Apply (Capítulo 3).
- **Auto Layout** (os quadrados organizados) abre o painel de organização automática (Capítulo 3).
- **Hollow** (o cubo oco) abre o painel de escavação (Capítulo 5).
- **Dig Hole** (o círculo com furo) abre o painel de drenos (Capítulo 5).
- **Repair** (a chave inglesa) abre a ferramenta de reparo de malha — clica-se no modelo para reparar. Numa malha limpa, como a do cubo de exemplo, o Repair não mostra painel nem diálogo: não há nada para reparar.

À direita da barra superior ficam os ícones de serviços — Standard Parts, Resin Alliance, ChituManager, o sino de notificações e o Login (seção 2.9). São os ícones que mais confundem quem começa, porque parecem ferramentas do fatiamento — e não são: são serviços externos, e o fatiamento funciona sem nenhum deles.

## 2.15 A barra inferior: a impressora e o Add Printer

A barra inferior é a mais discreta da interface — e uma das mais importantes. Ela mostra:

- **A aba da impressora:** o nome da impressora configurada (por exemplo, "ELEGOO Mars 5 Ultra"). É a confirmação visual de que você está fatiando para a máquina certa. Se a aba mostrar outra impressora, os parâmetros vão estar errados — e a impressão vai sair com a exposição de outra máquina.
- **O botão `+` (Add Printer):** abre o assistente de adição de impressora (Capítulo 3). É o mesmo assistente que você usou para adicionar a Mars 5 Ultra — e o mesmo que você usa para adicionar qualquer outra impressora.
- **As abas de impressoras adicionais:** se você tiver mais de uma impressora configurada, cada uma tem a sua aba — e clicar na aba troca a impressora ativa (e os parâmetros) para aquela máquina.

> **Atenção:** a barra inferior é fácil de ignorar — e é por isso que ela causa erros. Antes de fatiar, olhe para a barra inferior e confirme a impressora. Leva um segundo — e evita uma impressão inteira com os parâmetros errados.

---

# Capítulo 3 — Impressora, perfis e orientação: o que cada perfil controla

## 3.1 Adicionar uma impressora: o assistente Add Printer

Na primeira abertura, o CHITUBOX pode não ter nenhuma impressora configurada. A aba na barra inferior mostra um `+` — clique nele para abrir o assistente **Add Printer**. O assistente lista as marcas em ordem alfabética (AnyCubic, ApexMaker, Carima, CREALITY, ELEGOO e muitas outras) e, dentro de cada marca, os modelos. Para a Mars 5 Ultra, expanda **ELEGOO** e role a grade até encontrar o modelo.

![](imagens/cap-03-04.png)

> **Atenção:** a busca do assistente só casa com **marcas**, não com modelos. Digitar "Mars 5 Ultra" na caixa de busca devolve uma grade vazia — não é que a impressora não exista, é que a busca não procura por ela. Para encontrar a sua impressora, navegue pela marca e role a lista.

![](imagens/cap-03-05.png)

Depois de escolher o modelo, o assistente pede para confirmar e cria o perfil da impressora, com o tamanho da mesa, a resolução da tela e os parâmetros de partida. A impressora passa a aparecer como uma aba na barra inferior — e você pode ter várias impressoras configuradas, uma aba para cada.

> **Dica:** o botão `+` da barra inferior nem sempre responde logo depois de voltar da prévia de fatiamento — é uma peculiaridade da interface. Se ele não responder, feche e reabra o programa, ou use o menu: o assistente também aparece quando não há nenhuma impressora configurada.

## 3.2 O que o perfil da Mars 5 Ultra contém

O perfil da Elegoo Mars 5 Ultra, como o CHITUBOX 2.3.1 o entrega, define a máquina inteira:

| Parâmetro | Valor |
|---|---|
| Nome / Machine Type | ELEGOO Mars 5 Ultra |
| Mirror | `LCD_mirror` |
| Resolução X | 8520 px |
| Resolução Y | 4320 px |
| Tamanho X | 153,360 mm |
| Tamanho Y | 77,760 mm |
| Tamanho Z | 165,000 mm |
| Build Area Offset | desligado |

A resolução de 8520 × 4320 px numa tela de 153,360 × 77,760 mm dá um tamanho de pixel de aproximadamente 18 µm — é o "9K" da Mars 5 Ultra. O tamanho de pixel decide o menor detalhe que a impressora consegue reproduzir no plano XY: um fio de 0,1 mm de largura ocupa cerca de 5 pixels. Na prática, isso significa que detalhes menores que 0,1 mm no plano vão sair borrados ou sumir, e que o antisserrilhamento (Capítulo 6) existe para suavizar justamente essa grade de pixels.

O campo **Mirror** (`LCD_mirror`) indica que a imagem projetada é espelhada em relação ao modelo — é uma característica do hardware da impressora, e o perfil já traz o valor certo. Não mexa nele: se a imagem sair invertida na impressão, o problema é o perfil errado, não o espelhamento.

## 3.3 A resina "normal": o que o perfil genérico significa

O CHITUBOX não traz perfis de resina por marca na 2.3.1 — o perfil da Mars 5 Ultra vem com uma resina genérica chamada **"normal"**, com os seguintes valores:

| Parâmetro | Valor |
|---|---|
| Resin Type | normal |
| Resin Name | normal |
| Resin Density | 1,100 g/ml |
| Resin Cost | 30,000 $/Kg |

A densidade e o custo alimentam as estimativas do programa: o volume em ml multiplicado pela densidade dá o peso em gramas, e o peso multiplicado pelo custo dá o preço estimado que aparece na barra de status. Se você usa uma resina de outra marca ou outro preço, ajuste o custo no Slice Settings (Capítulo 6) para as estimativas fazerem sentido — o preço não afeta a impressão, só o número que o programa mostra.

> **Dica:** o perfil genérico "normal" é um ponto de partida, não uma recomendação da fabricante da resina. Cada resina tem a sua exposição ideal, e a tabela oficial da fabricante da sua resina vale mais que o padrão do programa. O Capítulo 7 ensina a calibrar a exposição para a sua resina específica.

## 3.4 Importar o modelo: formatos e o que verificar na chegada

O CHITUBOX importa `.stl`, `.obj` e `.3mf` pelo Open (`Ctrl+O`) ou arrastando o arquivo para a janela. Os modelos de exemplo que acompanham o programa ficam em `bin/Resources/ExampleModel/` — entre eles o cubo de 20 mm (`20x20x20.stl`), a esfera (`Sphere.stl`) e o cilindro (`Cylinder.stl`).

Ao importar, o modelo aparece no centro da plataforma, em azul (selecionado), e entra na File List. A barra de status passa a mostrar as estimativas: altura de camada e número de camadas, volume (modelo/suporte), preço e tempo estimado.

![](imagens/cap-03-01.png)

Três verificações na chegada do modelo:

1. **O tamanho está certo?** Um modelo em polegadas importado como milímetros sai 25,4 vezes menor. Se o cubo de 20 mm aparecer minúsculo na plataforma, é problema de unidade — use o Scale (Capítulo 2, seção 2.6) para corrigir.
2. **O modelo está íntegro?** Clique em Repair na barra superior. Se nada acontecer, o modelo está limpo. Se abrir um relatório, veja o Capítulo 11 antes de continuar.
3. **O modelo está na posição certa?** Modelos de sites de miniaturas às vezes chegam deitados ou flutuando. Use o Move e o "Put on The Plate" para assentar o modelo antes de orientar.

> **Exemplo — o cubo de 20 mm:** importado sem tocar em nada, o cubo aparece pequeno no centro da plataforma, com 400 camadas a 0,05 mm, volume de 8,00 ml, preço de US$ 0,26 e tempo de 0h43m43s. Se os seus números forem muito diferentes, confira a altura de camada no Slice Settings — uma camada de 0,1 mm daria 200 camadas e metade do tempo, com metade da resolução vertical.

## 3.5 Orientar: por que inclinar, e quanto

Em resina, a orientação é a decisão que mais afeta o sucesso da impressão — mais que os suportes e mais que a exposição. A regra é simples: **evite superfícies planas paralelas à plataforma**. Uma face plana paralela à mesa vira, na primeira camada em que aparece, uma área grande de resina curando de uma vez — que gruda com força no filme do tanque, descola com dificuldade e deixa marcas. Inclinada, a mesma face é construída aos poucos, camada por camada, com uma área de contato pequena em cada camada.

O ângulo de partida é **30° a 45° no eixo X** (ou em X e Y, para peças com detalhes nos dois lados). Um cubo girado 35° no eixo X, por exemplo, passa de 400 para 557 camadas e o tempo estimado vai de 0h43m43s para 0h57m06s — o preço da inclinação é mais tempo e mais resina nos suportes, e o prêmio é uma impressão que descola do filme camada a camada sem forçar a peça.

![](imagens/cap-03-03.png)

Como girar:

- **Rotate (`Ctrl+R`)** e digite o ângulo no campo do eixo — 35 no X, por exemplo — ou use os botões de −45° e +45° para girar em passos.
- **Auto Orientation Selected** (no painel Rotate) tenta uma orientação automática. É um ponto de partida, não um veredito: confira o resultado e ajuste à mão.
- **Flatten by Face** apoia uma face do modelo na plataforma — útil quando você quer uma base plana e sabe o que está fazendo, e perigoso quando a face é grande (ela vira uma ventosa no filme).

> **Atenção:** girar o modelo muda o número de camadas, o volume de suportes e o tempo — e pode criar ilhas (partes que começam no ar, sem nada embaixo). Depois de girar, sempre rode a detecção de ilhas na prévia (Capítulo 9) antes de exportar. Um modelo bem orientado tem poucas ilhas, e todas com suporte.

**O que priorizar na orientação:**

- **Detalhes para cima.** A face voltada para a plataforma fica marcada pelos suportes; a face voltada para cima sai limpa. Gire a peça de modo que a face mais visível fique para cima.
- **Ocos para baixo.** Se a peça tem uma abertura (um copo, um elmo, uma caixa), deixe a abertura voltada para baixo, para a resina escorrer — e nunca imprima uma cavidade fechada voltada para baixo (Capítulo 5).
- **Menos área por camada.** A orientação ideal é a que minimiza a maior área de seção transversal. Um disco fino deitado é o pior caso; o mesmo disco em pé, inclinado, é o melhor.

## 3.6 Copy: duplicar o modelo na plataforma

O botão **Copy** da barra superior abre o painel de cópias: escolha o número de cópias (Number) e clique em Apply. As cópias nascem sobrepostas ao original, no mesmo lugar — é normal, e é por isso que o passo seguinte é o Auto Layout.

![](imagens/cap-03-06.png)

Com 3 cópias de um cubo, a File List mostra o original mais `#1`, `#2` e `#3`, e a barra de status atualiza as estimativas para o conjunto. As cópias sobrepostas disparam o Collision Detector: o modelo da frente fica marcado em vermelho, avisando que há sobreposição.

![](imagens/cap-03-07.png)

> **Dica:** as cópias herdam tudo do original — orientação, suportes e escavação. Por isso, a ordem certa é: oriente, suporte e escave **primeiro**, e só depois copie. Copiar antes de orientar significa orientar quatro vezes.

## 3.7 Auto Layout: organizar a plataforma

O botão **Auto Layout** abre o painel de organização: o menu Layout All (o que organizar), o Minimum (a distância mínima entre os modelos, 5,00 mm por padrão) e os botões Center (centralizar o conjunto), Near X Side e Near Y Side (encostar o conjunto num dos lados).

![](imagens/cap-03-08.png)

Com "Center" aplicado, as cópias se espalham numa fileira organizada no centro da plataforma, a colisão some e o detector desliga o alerta. A captura abaixo foi feita durante a animação — os modelos a caminho do lugar final, com o retângulo azul de seleção ao redor do conjunto.

![](imagens/cap-03-09.png)

E o resultado final, com os quatro cubos em fileira:

![](imagens/cap-03-10.png)

> **Atenção:** o Auto Layout organiza, mas não pensa. Ele não sabe qual face da peça é a visível, nem onde os suportes ficam — e pode colocar um modelo de modo que os suportes de um encostem no outro. Depois do Auto Layout, confira a cena girando a câmera: se dois modelos estiverem perto demais, afaste à mão com o Move.

## 3.8 A física da sucção: por que a orientação importa tanto

A cada camada, a plataforma sobe para descolar a resina curada do filme do tanque. Nesse instante, a peça funciona como uma ventosa: a área da camada que acabou de curar "puxa" o filme para cima, e o filme resiste. A força dessa sucção é proporcional à **área da camada** — quanto maior a área curando de uma vez, maior a força.

É por isso que a orientação importa: uma face plana paralela à plataforma tem a área máxima numa única camada — a sucção é máxima, e a camada pode descolar da peça (delaminação) ou a peça pode descolar da plataforma. Inclinada a 30°–45°, a mesma face é construída em dezenas de camadas, cada uma com uma área pequena — a sucção por camada cai drasticamente.

Três consequências práticas:

- **Peças grandes e planas são as mais difíceis.** Uma tampa de 100 mm de diâmetro, impressa plana, tem uma área de sucção enorme. Inclinada, a mesma tampa imprime sem esforço.
- **A velocidade de subida importa.** Subir rápido demais aumenta o pico de sucção. Se a sua impressora permite ajustar a velocidade de elevação no firmware, suba devagar nas primeiras camadas.
- **O filme do tanque envelhece.** Um FEP novo descola fácil; um FEP velho e opaco segura mais. Se as impressões começarem a falhar sem motivo aparente, o filme é o suspeito — troque-o.

> **Exemplo — a ventosa:** imprima um copo deitado, com a boca para o lado, e o mesmo copo em pé, com a boca para baixo. O copo deitado tem uma área grande por camada e tende a falhar; o copo em pé, com a boca para baixo, tem área pequena por camada e a resina escoa pela boca. A diferença é só orientação — e o resultado é uma impressão que funciona e uma que não funciona.

## 3.9 Modelos: onde conseguir e como preparar

Os modelos 3D para impressão em resina vêm de três fontes:

- **Repositórios gratuitos** (Printables, Thingiverse, MyMiniFactory, Cults3D): milhares de modelos, com licenças variadas. Confira a licença antes de imprimir para vender — muitos modelos são só para uso pessoal.
- **Lojas de miniaturas** (Patreon, MyMiniFactory Tribes): modelos pagos, geralmente com suporte pré-orientado e testado. São a melhor fonte para quem imprime miniaturas com frequência.
- **Modelagem própria** (Blender, Fusion 360, Tinkercad): para peças funcionais e reposições. Exporte em `.stl` com a malha fechada (manifold) — o CHITUBOX aceita `.stl`, `.obj` e `.3mf`.

**Antes de importar, confira o modelo:**

1. **A malha está fechada?** Um modelo com buracos (non-manifold) confunde o fatiador. Use o Repair do CHITUBOX ou um reparador externo (o Meshmixer, por exemplo) antes de importar.
2. **A escala está certa?** Modelos de jogos e de escaneamento às vezes chegam em unidades estranhas. Importe, meça com o Scale e corrija.
3. **O modelo tem partes soltas?** Um modelo com partes flutuando (um botão separado do corpo, por exemplo) vira ilhas na impressão. Una as partes no programa de modelagem ou coloque suportes em cada uma.
4. **O modelo é oco ou maciço?** Modelos de escaneamento 3D geralmente são ocos por dentro, com paredes finas — e podem precisar de tratamento diferente (Capítulo 5).

> **Dica:** baixe o modelo, importe no CHITUBOX e olhe a prévia antes de imprimir. Cinco minutos de revisão evitam uma impressão perdida — e o modelo que parecia perfeito na foto do repositório pode ter uma base que não existe ou uma parede de 0,2 mm que não imprime.

## 3.10 Outras impressoras no CHITUBOX

O CHITUBOX traz perfis de centenas de impressoras — Elegoo, Anycubic, Phrozen, Creality, Voxelab, entre outras. O assistente Add Printer organiza por marca, e cada marca tem a sua lista de modelos. Os parâmetros de cada perfil vêm da fabricante (ou da comunidade) e são um ponto de partida — não uma garantia.

**Para adicionar outra impressora:**

1. Clique no `+` da barra inferior.
2. Escolha a marca na coluna da esquerda.
3. Role a grade e clique no modelo.
4. Clique em Next e confirme.

**O que muda de impressora para impressora:**

- **A resolução e o tamanho da área** — que definem o tamanho do voxel e o tamanho máximo da peça.
- **A exposição padrão** — cada tela tem uma intensidade de luz diferente. Uma exposição de 2,5 s numa Mars 5 Ultra pode ser 3,5 s numa impressora com tela mais fraca.
- **O formato de exportação** — a maioria usa `.ctb`, mas algumas pedem `.goo`, `.pwmx` ou outro formato. O CHITUBOX escolhe o formato conforme o perfil.

> **Atenção:** se a sua impressora não estiver na lista, não invente um perfil copiando o de outra máquina. O perfil errado exporta um arquivo que a impressora não lê — ou, pior, lê errado. Procure o perfil oficial no site da fabricante ou na comunidade antes de imprimir.

## 3.11 O que o assistente Add Printer não faz

O assistente adiciona a impressora — e só isso. Ele não:

- **Calibra a exposição.** O perfil vem com valores padrão da fabricante, que são um ponto de partida. A calibração é sua (Capítulo 7).
- **Nivela a plataforma.** O nivelamento é físico, na impressora (seção 10.7).
- **Testa o tanque.** O primeiro teste é uma impressão real — o cubo de calibração (Projeto 1).
- **Atualiza o firmware.** O firmware é da impressora, não do CHITUBOX — e se atualiza pelo site da fabricante.

> **Dica:** depois de adicionar a impressora, imprima o cubo de 20 mm antes de qualquer peça séria. É o teste que diz se o perfil está certo — e leva 43 minutos.

## 3.14 O primeiro projeto: o "untitled"

Quando o CHITUBOX abre, ele cria um projeto vazio chamado "untitled" — e é nele que você trabalha até salvar com um nome. O projeto vazio não é um problema: é o estado inicial.

**O que o projeto guarda:**

- Os modelos importados e a posição de cada um na plataforma.
- A orientação, a escala e os suportes de cada modelo.
- Os parâmetros de Slice Settings (exposição, altura de camada, resina).
- O histórico de desfazer (até 20 passos, conforme o Settings).

**O que o projeto não guarda:**

- O arquivo `.ctb` — o fatiamento é gerado na hora, e o `.ctb` é salvo separadamente.
- A resina do tanque — o projeto não sabe quanta resina há na impressora.
- O estado da impressora — o nivelamento, o FEP e a tela são da máquina, não do projeto.

> **Dica:** salve o projeto com `Ctrl+S` assim que importar o primeiro modelo — e dê um nome que diga o que é. O projeto "untitled" é fácil de perder: se o programa fechar sem salvar, o autosave recupera — mas o save manual é a garantia.

## 3.12 A escala e a unidade: o erro mais comum

O erro mais comum de quem começa é importar um modelo e descobrir que ele tem 2 mm ou 2 metros. A causa é a unidade: o `.stl` não guarda a unidade — ele guarda só números. Um modelo desenhado em polegadas, importado como milímetros, chega 25,4 vezes menor. Um modelo desenhado em metros, importado como milímetros, chega 1000 vezes maior.

**Como corrigir:**

1. **Selecione o modelo** e abra o Scale (`Ctrl+Alt+S` ou o ícone da barra esquerda).
2. **Olhe o campo Size:** se o modelo deveria ter 50 mm e mostra 2 mm, a unidade está errada.
3. **Corrija com o Ratio:** digite a porcentagem que falta — um modelo 25,4 vezes menor precisa de 2540% para chegar ao tamanho certo.
4. **Confira na barra de status:** o volume e o tempo estimado mudam junto com a escala — e devem fazer sentido.

> **Atenção:** corrija a escala antes de orientar e suportar. Se você orientar um modelo minúsculo e depois corrigir a escala, os suportes não acompanham — e você refaz tudo.

## 3.13 O que o perfil controla, campo a campo

O perfil da impressora é um conjunto de valores que o CHITUBOX lê quando você fatia. Estes são os campos da seção Machine, e o que cada um significa na prática:

- **Name / Machine Type:** o nome que aparece na aba inferior e no título do Slice Settings. É só identificação — mudar o nome não muda nada na impressão.
- **Mirror (`LCD_mirror`):** o espelhamento da imagem na tela. Se a sua peça sair espelhada (o texto ao contrário), este é o campo — mas não mexa sem necessidade: o valor vem do perfil da fabricante e está certo para a Mars 5 Ultra.
- **Resolution X / Y (8520 × 4320 px):** o número de pixels da tela. É o que define o tamanho do pixel (18 µm na Mars 5 Ultra) — e, portanto, o detalhe mínimo que a impressora resolve. Não é editável na prática: é a tela que você tem.
- **Size X / Y / Z (153,360 × 77,760 × 165,000 mm):** o tamanho da área de construção. O CHITUBOX usa estes valores para desenhar a plataforma e para limitar o tamanho da peça. Se você importar um modelo maior que a área, o programa avisa.
- **Build Area Offset:** o deslocamento da origem (Apêndice A). Deixe desligado.

A seção Resin guarda o que o programa usa para calcular volume, peso e preço:

- **Resin Type / Resin Name (`normal`):** o nome do tipo de resina. É só um rótulo — o que importa é a densidade e o custo.
- **Resin Color:** a cor exibida na interface. Não afeta a impressão — é só para você identificar a resina na tela.
- **Resin Density (1,100 g/ml):** o peso de cada mililitro. É o que o programa usa para calcular o peso da peça (volume × densidade) — e o peso é o que você sente na mão.
- **Resin Cost (30,000 $/Kg):** o preço por quilo. É o que o programa usa para calcular o preço da peça — e o preço é o que você cobra, se vender.

> **Dica:** atualize a densidade e o custo quando trocar de resina. A densidade varia pouco entre as resinas padrão (1,05 a 1,15 g/ml), mas o custo varia muito — e o preço estimado da peça só está certo se o custo estiver certo.

---

# Capítulo 4 — Suportes: o que segura a peça no ar

## 4.1 Por que resina precisa de suportes

Na impressão em resina, a peça cresce pendurada na plataforma, de cabeça para baixo. Cada camada nova precisa estar ligada a alguma coisa: ou à plataforma, ou à camada anterior, ou a um suporte. Qualquer parte do modelo que comece "no ar" — uma ilha — não tem onde se apoiar: ela cura flutuando na resina, gruda no filme do tanque e vira um defeito (ou derruba a impressão inteira).

Os suportes são pilares finos de resina que ligam essas partes à plataforma. Eles são sacrificiais: depois da impressão, você os remove e lixa as marcas. Um bom suporte é forte o bastante para segurar a peça durante os movimentos de subida e descida, e fino o bastante para sair sem deixar cicatriz grande.

> **Dica:** a regra de bolso é esta — se uma parte do modelo começa numa camada e não toca em nada da camada anterior, ela precisa de suporte. A prévia de fatiamento mostra isso visualmente (Capítulo 9): rode o Detect Islands e veja quantas ilhas existem antes de exportar.

## 4.2 Entrar no modo de suportes

O modo de suportes não fica na barra esquerda — ele fica no **painel direito**, na segunda aba (o ícone de plataforma, ao lado da File List). Clicar nele troca o painel direito para a tela de suportes: o diagrama de Advance Settings, as abas Top, Middle, Bottom e Raft, os três presets (Light, Middle, Heavy), o Basic Settings e o botão Auto Support, com o modo Auto Support Mode (+All ou +Platform).

![](imagens/cap-04-01.png)

O diagrama no topo da tela mostra a anatomia de um suporte: a ponta que toca o modelo (o "top"), o corpo (o "middle") e a base (o "bottom"), que se apoia na plataforma ou numa jangada (o "raft"). Cada parte tem os seus parâmetros — o Apêndice A explica todos, um a um.

> **Nota:** a documentação oficial do CHITUBOX diz: "Click the support icon on the upper right corner of the main window to enter the support configuration window." Na 2.3.1, esse ícone é a segunda aba do painel direito. Na 1.4.1, a entrada dos suportes mudou de lugar — se você estiver na versão nova, procure o painel de suportes na barra de ferramentas global.

## 4.3 Os três presets: Light, Middle e Heavy

O CHITUBOX traz três presets de suporte — Light, Middle e Heavy — que definem o diâmetro da ponta, a profundidade do contato e o tamanho da base. Os valores exatos de cada um estão no perfil da impressora (e no Apêndice A); o resumo é:

| Preset | Ponta | Contato | Para quê |
|---|---|---|---|
| Light | Ø 0,5 mm | raso (0,3 mm) | Peças pequenas e leves, miniaturas delicadas |
| Middle | Ø 1,0 mm | médio (0,6 mm) | O padrão — a maioria das peças |
| Heavy | Ø 0,8 mm | médio (0,4 mm) | Peças grandes e pesadas (a base é maior) |

> **Atenção:** na captura de referência deste guia, o preset **Heavy** aparece destacado na tela, mas os valores mostrados no painel (diâmetro de contato 1,00 mm, profundidade 0,60 mm, comprimento de conexão 3,00 mm) correspondem ao **Middle** do arquivo de perfil — há uma divergência entre o destaque visual e os valores, que não foi possível resolver nesta versão. Na dúvida, confira os valores numéricos no painel, não o nome destacado: são os números que vão para a impressão.

**Qual preset escolher:**

- **Light** para miniaturas de até 30 mm, peças leves e detalhadas — as marcas dos suportes são mínimas, mas a sustentação também é.
- **Middle** para quase tudo. Se você não sabe qual usar, use o Middle.
- **Heavy** para peças grandes, pesadas ou com muita área de sucção — a base maior (raft Skate) ancora melhor na plataforma.

> **Exemplo — o cubo inclinado:** com o preset Middle e o Auto Support em modo +All, o CHITUBOX coloca os suportes sob o cubo girado a 35°, com uma jangada (raft) embaixo. O volume passa de 8,00 ml para 10,13 ml (2,13 ml de suportes), o preço vai de US$ 0,26 para US$ 0,33 e o tempo estimado de 0h57m06s para 1h0m09s. É o custo real dos suportes, em números.

## 4.4 Auto Support: os modos +All e +Platform

O botão **Auto Support** gera os suportes automaticamente, segundo o modo escolhido:

- **+All**: coloca suportes em todas as ilhas e em todas as áreas que precisam — inclusive nas partes que se apoiam sobre o próprio modelo (suportes sobre a peça). É o modo mais seguro para a primeira impressão: nada fica sem apoio.
- **+Platform**: coloca suportes só onde a peça toca a plataforma — as partes que se apoiam sobre o próprio modelo ficam sem suporte. É mais limpo (menos marcas na peça), mas exige que você confira as ilhas à mão.

Depois de gerar, o programa mostra os suportes na viewport e atualiza as estimativas. A captura abaixo mostra o resultado do Auto Support no cubo inclinado: os pilares sob o cubo e a jangada Skate embaixo deles.

![](imagens/cap-04-02.png)

> **Dica:** o Auto Support é um ponto de partida, não um veredito. Depois de gerar, gire a câmera e procure por: suportes que atravessam a peça (eles deixam marca dentro de um detalhe), suportes que nascem no ar (sem tocar em nada) e ilhas sem suporte (o detector de ilhas da prévia mostra). O suporte manual (seção 4.5) corrige os três casos.

## 4.5 Suporte manual: adicionar, remover e editar

No modo de suportes, o teclado vira a ferramenta principal:

| Tecla | Ação |
|---|---|
| A | Adicionar suporte (clique no modelo para colocar a ponta) |
| D | Remover suporte (clique no suporte) |
| E | Editar suporte (clique no suporte para mudar o tipo) |
| Tab | Trocar de preset (Light / Middle / Heavy) |
| Ctrl+1 / Ctrl+2 / Ctrl+3 | Trocar direto para o preset 0 / 1 / 2 |
| Ctrl+arrastar | Selecionar vários suportes com um retângulo |
| Setas esquerda / direita | Ir para a área pendurada anterior / seguinte |
| Alt+S | Trocar o modo de exibição dos suportes |

Clicar duas vezes num nó de suporte no modo de edição gera um **suporte em árvore** (um pilar que se ramifica em vários pontos de contato) — disponível a partir da versão 1.7.0. O suporte em árvore usa menos resina que vários pilares separados e é a melhor escolha quando vários pontos próximos precisam de apoio.

**Onde colocar suportes à mão:**

- **Em toda ilha.** A detecção de ilhas (Capítulo 9) lista as ilhas; cada uma precisa de pelo menos um suporte.
- **Nas bordas de superfícies inclinadas.** A borda inferior de uma superfície inclinada é onde a peça começa a "pendurar" — um suporte ali evita que a borda deforme.
- **Nunca dentro de um detalhe.** Um suporte que nasce dentro de uma cavidade ou de um relevo fino vai deixar marca onde você não consegue lixar. Se o suporte automático colocou um ali, remova e coloque outro num lugar acessível.

> **Atenção:** suporte demais também é problema. Cada suporte deixa uma marca, consome resina e aumenta o tempo. O objetivo não é "cobrir a peça de suportes" — é segurar cada ilha com o mínimo necessário. Um cubo de 20 mm inclinado precisa de uma dezena de suportes, não de cinquenta.

## 4.6 A base (raft): Skate e as abas Bottom e Raft

A base do suporte — a parte que toca a plataforma — é a **raft** (a jangada). O CHITUBOX oferece o formato **Skate**: uma base larga e fina, com área maior que a soma dos pilares, que ancora o conjunto na plataforma. Os parâmetros da raft ficam nas abas **Bottom** e **Raft** do painel de suportes: a forma (Skate é a padrão), a área (110% do padrão), a espessura (1,0 mm) e a altura (1,8 mm).

A raft existe por um motivo: a primeira camada de resina precisa grudar na plataforma com força, e uma área grande e contínua gruda melhor que vários pontos pequenos. Sem raft, cada pilar começa sozinho na plataforma — e um pilar que descola no meio da impressão derruba tudo o que ele segurava.

> **Dica:** se a impressão descolar da plataforma, o primeiro suspeito é a exposição da base (Capítulo 6), e o segundo é a raft. Aumente a espessura da raft para 1,2 mm e a área para 130% antes de mexer em qualquer outra coisa — é o ajuste mais barato que existe.

## 4.7 Suportes e orientação: a dupla que decide a impressão

Suportes e orientação são o mesmo problema visto de dois lados: a orientação decide **onde** os suportes vão ficar, e os suportes decidem **se** a orientação funciona. Três combinações que valem a pena memorizar:

- **Peça inclinada + suportes leves nas bordas**: o padrão para miniaturas. A inclinação reduz a sucção, os suportes leves seguram as bordas, as marcas ficam pequenas.
- **Peça em pé + suportes pesados na base**: o padrão para peças altas e estreitas. A base precisa de ancoragem forte, e a raft Skate faz esse trabalho.
- **Peça oca + suportes dentro da cavidade**: o padrão a evitar. Suportes dentro de uma peça oca não podem ser removidos depois da impressão — eles ficam lá dentro para sempre. Se a peça é oca, os suportes vão fora (e a escavação do Capítulo 5 decide onde).

> **Regra de ouro:** antes de exportar, olhe a cena de baixo para cima (gire a câmera para ver a plataforma por baixo). Se você vir uma ilha sem suporte, a impressão vai falhar naquele ponto — e a prévia de fatiamento vai confirmar (Capítulo 9).

## 4.8 Suporte em árvore: quando usar

O suporte em árvore (tree support) é um pilar que se ramifica em vários pontos de contato — como uma árvore de cabeça para baixo, com o tronco na plataforma e os galhos tocando a peça. No CHITUBOX 2.3.1, ele é gerado com um duplo clique num nó de suporte no modo de edição.

**Quando usar:**

- **Vários pontos próximos precisam de apoio.** Em vez de cinco pilares separados, uma árvore com cinco galhos usa menos resina e deixa menos marcas na plataforma.
- **A peça tem detalhes delicados próximos.** Os galhos finos tocam a peça com pontas pequenas, e o tronco grosso fica longe dos detalhes.
- **A base da peça é irregular.** A árvore se adapta ao relevo melhor que pilares retos.

**Quando não usar:**

- **Peças pesadas.** O tronco da árvore é um único ponto de ancoragem — se ele falhar, todos os galhos caem juntos. Para peças pesadas, pilares separados com raft própria são mais seguros.
- **Peças com suportes muito espaçados.** A árvore só vale a pena quando os pontos estão próximos — se os galhos ficarem longos demais, eles balançam.

> **Dica:** gere os suportes automáticos primeiro e converta em árvore só os grupos de pilares próximos. Não converta tudo — uma floresta de árvores é mais frágil que uma mistura de pilares e árvores.

## 4.9 Remover os suportes: antes ou depois da cura

Os suportes saem em dois momentos possíveis, e cada um tem prós e contras:

**Antes da cura (recomendado para a maioria):**

- A resina ainda está mole — os suportes soltam com um puxão leve ou com um alicate de corte.
- As marcas ficam menores, porque a ponta ainda não endureceu totalmente.
- O risco é deformar a peça mole ao puxar — segure a peça pela parte mais grossa.

**Depois da cura:**

- A peça está rígida — não deforma ao puxar.
- Os suportes estão duros e quebram com mais facilidade — mas deixam marcas maiores.
- Use alicate de corte rente à peça, e lixe depois.

**A técnica:**

1. Corte os suportes com alicate de corte rente, um por um — não puxe o conjunto inteiro de uma vez.
2. Não arranque: puxar pode arrancar um pedaço da peça junto, principalmente em detalhes finos.
3. Lixe as marcas com lixa d'água 400 (para tirar o relevo) e depois 1000 (para o acabamento).
4. Uma demão de primer esconde as marcas restantes — e mostra as que faltam lixar.

> **Atenção:** remova os suportes com luvas e óculos — um suporte quebrado pode saltar e atingir o olho. E nunca remova os suportes sobre a pia: os pedacinhos de resina vão para o ralo. Remova sobre uma bandeja e descarte os resíduos como resíduo químico (Capítulo 8).

## 4.10 Suportes em peças com texto e relevos

Texto em relevo e detalhes finos são os primeiros a sofrer com os suportes — uma ponta de suporte num relevo de 0,5 mm pode apagar o detalhe inteiro. A regra é simples: **nunca apoie um suporte num detalhe**.

**A técnica:**

1. **Oriente para os suportes ficarem longe dos detalhes.** Se a peça tem texto numa face, essa face fica para cima — os suportes vão para a face oposta.
2. **Use o preset Light nos detalhes.** As pontas finas (0,5 mm) marcam menos — e, num relevo, a diferença entre 0,5 mm e 1,0 mm é a diferença entre um detalhe legível e um apagado.
3. **Remova os suportes da área de detalhe à mão.** Depois do Auto Support, confira a cena: se algum suporte tocou um relevo ou um texto, remova-o com a tecla D e coloque outro num lugar plano (tecla A).
4. **Se não houver lugar plano, mude a orientação.** Uma peça com detalhes em todas as faces precisa de uma orientação que deixe pelo menos uma face livre — e os suportes vão para as faces menos importantes.

> **Exemplo — a plaquinha com texto:** uma placa com o texto em relevo numa face imprime deitada, com o texto para cima e sem inclinação. Os suportes ficam na face de baixo (a que ninguém vê). O texto sai limpo, sem nenhuma marca — porque nenhum suporte o tocou.

## 4.11 A densidade de suportes: quanto é demais

O Auto Support tem um parâmetro que não aparece como campo na tela de suportes, mas está no perfil: a densidade de 50% (e a distância de 8,0 mm entre os suportes do meio). A pergunta é: quantos suportes são suficientes?

**Poucos suportes demais:**

- A peça afunda entre os suportes — a superfície fica ondulada.
- As ilhas ficam sem apoio — e caem no tanque.
- A peça balança durante o peeling — e as camadas desalinham.

**Suportes demais:**

- A peça sai coberta de marcas — e o acabamento leva horas.
- A resina dos suportes custa mais que a da peça.
- Os suportes se fundem uns nos outros — e viram uma massa difícil de remover.

**O equilíbrio:**

- Comece com o Auto Support no preset Middle e a densidade padrão (50%).
- Olhe a prévia: se houver uma área grande sem suporte no meio, adicione um suporte à mão (tecla A).
- Se houver suportes muito juntos (menos de 3 mm entre eles), remova um (tecla D).
- A regra prática: um suporte a cada 5 a 10 mm de superfície suspensa — menos que isso é pouco, mais que isso é exagero.

> **Dica:** a densidade certa se aprende com a peça na mão. Imprima a mesma peça duas vezes — uma com o Auto Support padrão e outra com metade dos suportes removidos à mão. Compare: se a segunda sair igual à primeira, você estava colocando suportes demais. Se sair pior, você estava no ponto certo.

## 4.12 Os suportes manuais: a técnica do ponto certo

O Auto Support faz o grosso do trabalho — mas os suportes manuais são o que separa uma peça boa de uma peça ótima. A técnica:

1. **Depois do Auto Support, gire a câmera** e olhe a peça de baixo para cima. Procure as áreas sem suporte: cantos, bordas e relevos que o automático deixou passar.
2. **Adicione com a tecla A.** Clique no ponto exato onde o suporte deve tocar a peça. O programa cria o suporte com o preset atual — confira o preset antes de clicar.
3. **Posicione o suporte na vertical.** Um suporte inclinado empurra a peça para o lado durante o peeling. Se o ponto de contato está longe da vertical da base, mova a base — ou aceite um suporte inclinado e reforce com outro do lado oposto.
4. **Remova os suportes inúteis com a tecla D.** Um suporte que toca uma área que já tem outro suporte perto é redundância — e cada redundância é uma marca a mais.
5. **Edite com a tecla E.** O modo de edição permite arrastar o suporte, mudar a sua altura e converter em árvore (duplo clique no nó).

> **Dica:** o suporte manual é lento — e é por isso que ele é bom. Cada suporte colocado à mão é um suporte pensado: você sabe por que ele está ali. O Auto Support coloca cem suportes em um segundo; você coloca dez em um minuto — e os seus dez seguram mais que os cem dele.

---

# Capítulo 5 — Escavação e drenos: economizar resina sem rachar a peça

## 5.1 Por que escavar

Uma peça maciça de resina consome muito material, pesa muito e — o pior — cura de forma desigual: a resina do interior cura depois da casca, encolhe e pode rachar a peça dias depois da impressão. Escavar (o **Hollow**) transforma a peça maciça numa casca oca, com uma espessura de parede definida por você. O resultado é menos resina, menos peso, menos tempo e menos risco de trinca.

Os números do cubo de 20 mm mostram o efeito: maciço, ele tem 8,00 ml e custa US$ 0,26; oco com parede de 1,20 mm, o volume cai para 4,69 ml e o preço para US$ 0,15 — quase metade. Numa peça grande, a economia passa de 50% com facilidade.

> **Atenção:** escavar cria uma cavidade — e uma cavidade fechada é uma armadilha. A resina líquida fica presa lá dentro, e a peça pode rachar ou vazar depois de pronta. Toda peça escavada precisa de **furos de drenagem** (seção 5.3). O CHITUBOX avisa: o Cavity Detector detecta a cavidade fechada e mostra o alerta.

## 5.2 Hollow: o painel de escavação

O botão **Hollow** da barra superior abre o painel de escavação: o modo (Hollow Out), a espessura da parede (**Wall Thickness**, 1,20 mm por padrão), a precisão (**Precision**, 0,2), a estrutura de preenchimento (**Infill Structure**, None por padrão) e a densidade do preenchimento (**Infill Density**, 30%). Há ainda uma caixa de animação e os botões Start e Cancel.

![](imagens/cap-05-01.png)

- **Wall Thickness (1,20 mm):** a espessura da casca. É o parâmetro mais importante: fina demais, a peça quebra na lavagem; grossa demais, a economia some. Para peças decorativas, 1,2 mm a 1,5 mm serve; para peças que vão sofrer esforço, 2,0 mm a 3,0 mm.
- **Precision (0,2):** a precisão do cálculo da cavidade. Valores menores são mais precisos e mais lentos; 0,2 é o equilíbrio.
- **Infill Structure (None):** a estrutura interna de reforço. "None" deixa a cavidade vazia — o padrão. As outras opções criam uma treliça interna, que reforça a peça ao custo de mais resina.
- **Infill Density (30%):** a densidade da treliça, quando há uma.

Depois de clicar em Start, o programa calcula a cavidade e a mostra na viewport: a peça fica translúcida, com a cavidade em verde-amarelado visível no interior.

![](imagens/cap-05-02.png)

No exemplo, o volume caiu de 8,00 ml para 4,69 ml — e o Cavity Detector disparou o alerta: "Detected that the current mod… Sealing the inner cavity can lead to internal fluid accumulation, increasing the risk of failure. Please punch or fill in the closed structure." A tradução: a cavidade fechada pode acumular líquido no interior e aumentar o risco de falha; faça um furo ou preencha a estrutura fechada. É o passo seguinte.

> **Dica:** escave **antes** de colocar os suportes. Os suportes são calculados sobre a geometria da peça — se você escavar depois, os suportes podem ficar com a ponta dentro da cavidade, onde não podem ser removidos. A ordem certa é: orientar, escavar, furar os drenos e só então suportar.

## 5.3 Dig Hole: os furos de drenagem

O botão **Dig Hole** abre o painel de furos: a forma (**Shape**, Circular), o diâmetro (**Diameter**, 3,00 mm), a profundidade (**Depth**, 8,0 mm), a direção (**Perpendicular: Model**) e a opção **Retain Plug** (manter o tampão — o disco de resina retirado pelo furo, para fechar depois).

![](imagens/cap-05-03.png)

Para furar, clique na superfície da peça, no lugar onde o furo deve abrir. O furo atravessa a parede e liga a cavidade ao exterior — é por ele que a resina líquida escoa durante a impressão e a lavagem.

**Onde furar:**

- **Pelo menos dois furos, em pontos opostos.** Um furo deixa a resina sair; dois deixam o ar entrar enquanto a resina sai — sem o segundo, forma-se um vácuo e a resina fica presa.
- **No ponto mais baixo da cavidade** (na orientação de impressão), para a resina escoar por gravidade, e **no ponto mais alto**, para o ar entrar.
- **Num lugar discreto.** A base da peça, uma face que fica escondida, a parte de trás — nunca no meio da face mais visível.
- **Com diâmetro suficiente.** 3,00 mm é o padrão e funciona para a maioria das peças. Para resinas muito viscosas, suba para 4 mm ou 5 mm — um furo pequeno entope com resina semi-curada.

> **Atenção:** o furo precisa atravessar a parede inteira e chegar à cavidade. Se a profundidade (8,0 mm no padrão) for menor que a espessura da parede naquele ponto, o furo não abre — e a cavidade continua fechada. Confira na prévia que o furo aparece como um círculo escuro na superfície, e que a cavidade está ligada ao exterior.

> **Nota:** na 1.4.1, o CHITUBOX ganhou o preenchimento de cavidade (cavity filling) — a opção de preencher a cavidade com resina em vez de furar. Na 2.3.1, as opções são furar ou deixar fechado (e o detector vai reclamar). Se você está na 2.3.1, fure.

## 5.4 Quando NÃO escavar

Nem toda peça deve ser oca:

- **Peças pequenas** (menos de 20 mm): a economia é mínima e a parede fica frágil. Um cubo de 20 mm escavado economiza US$ 0,11 — não vale o risco.
- **Peças com paredes finas já no modelo**: se o modelo já tem paredes de 1 mm, escavar com parede de 1,2 mm não faz sentido — a "casca" seria mais grossa que a parede original.
- **Peças que vão sofrer esforço** (engrenagens, conectores, suportes funcionais): a casca oca é mais fraca que a peça maciça. Para essas, use preenchimento interno ou não escave.
- **Peças com detalhes internos** (roscas, encaixes): a escavação pode comer o detalhe por dentro. Confira o interior na prévia antes de exportar.

> **Exemplo — o cubo de 20 mm:** o cubo escavado neste capítulo é um exercício, não uma recomendação. Na prática, um cubo de 20 mm imprime maciço: a economia é pequena, a peça fica frágil e o furo de drenagem seria maior que a própria peça. Escave peças a partir de 40 mm — é nelas que a economia aparece.

## 5.5 A lavagem de peças ocas: tirar a resina de dentro

Uma peça oca com drenos ainda guarda resina líquida dentro da cavidade — e a lavagem normal (mergulhar e agitar) não tira tudo. O procedimento para peças ocas:

1. **Incline a peça** para a resina escorrer pelos furos, antes de mergulhar no álcool.
2. **Injete álcool na cavidade** com uma seringa sem agulha, pelo furo de drenagem. Encha, agite e deixe escorrer. Repita até o álcool sair limpo.
3. **Seque por dentro:** deixe a peça com os furos para baixo, escorrendo, por 10 a 30 minutos. Ar comprimido (de leve) ajuda a tirar o álcool dos cantos.
4. **Cure por dentro também:** a luz UV precisa chegar à cavidade — gire a peça durante a cura e, se possível, use uma fonte de luz que entre pelos furos. Uma cavidade mal curada continua liberando monômeros.

> **Atenção:** se a peça sair da lavagem e continuar pingando resina por um furo depois de seca, há resina presa na cavidade — volte para o passo 2. Uma peça que "sangra" resina depois de pronta está mal lavada por dentro, e vai rachar ou vazar mais tarde.

## 5.6 A espessura da parede, por tipo de peça

| Tipo de peça | Parede recomendada | Por quê |
|---|---|---|
| Miniatura decorativa (até 50 mm) | 1,2 mm a 1,5 mm | Leve e resistente o bastante para manusear |
| Peça decorativa grande (50–150 mm) | 1,5 mm a 2,0 mm | Mais rígida, sem pesar demais |
| Peça funcional leve | 2,0 mm a 3,0 mm | Aguenta esforço moderado |
| Peça com rosca ou encaixe | Não escave (maciça) | A parede escavada não segura a rosca |
| Peça muito pequena (menos de 20 mm) | Não escave (maciça) | A economia não vale a fragilidade |

## 5.7 O infill: quando a cavidade precisa de estrutura

O painel Hollow tem um menu chamado Infill Structure — por padrão em "None", com a densidade (Infill Density) em 30%. O infill é uma estrutura interna que o programa cria dentro da cavidade, para dar rigidez a peças grandes e ocas.

**Quando usar:**

- **Peças grandes e ocas (mais de 100 mm):** uma cavidade vazia de 100 mm pode deformar durante a impressão — o infill segura as paredes por dentro.
- **Peças com paredes finas e área grande:** uma parede de 1,5 mm numa peça de 150 mm flexiona — o infill distribui a carga.

**Quando não usar:**

- **Peças pequenas:** o infill numa cavidade de 30 mm é desperdício — a parede sozinha segura.
- **Peças que precisam ser leves:** o infill adiciona resina — e peso. Se o objetivo da escavação é economizar, o infill anula parte da economia.
- **Peças com drenos pequenos:** o infill pode bloquear os drenos por dentro — e a resina fica presa atrás da estrutura.

> **Dica:** comece com o infill em "None" e a densidade em 30%. Se uma peça grande sair deformada, ative o infill e imprima de novo — a diferença é visível. Se a peça sair boa sem infill, deixe desligado: é resina e tempo economizados.

---

# Capítulo 6 — Parâmetros de exposição e movimento, um a um

## 6.1 Slice Settings: onde ficam os parâmetros

O botão **Slice Settings**, no painel direito, abre a tela de configuração de fatiamento — a tela mais importante do programa. Ela tem quatro seções: **Machine** (a impressora), **Resin** (a resina), **Print** (a exposição e as camadas) e **Advance** (os ajustes finos). À esquerda fica a lista de perfis (Profile), que nesta versão aparece vazia — é uma peculiaridade da 2.3.1: os perfis de resina não são listados ali, e os valores são editados diretamente nos campos.

![](imagens/cap-06-01.png)

A tela de Slice Settings tem dois modos: o modo painel (o botão "Slice Settings" abre um painel lateral) e o modo de configuração em tela cheia (o botão X do painel troca para a visão completa, com as quatro seções). As capturas deste capítulo usam a visão completa, que é a mais legível.

> **Atenção:** quando a janela do programa está estreita, o painel de Slice Settings pode abrir preto ou vazio. Maximize a janela e abra de novo — o conteúdo aparece. É um problema de renderização da interface, não dos seus parâmetros.

## 6.2 Machine: a impressora

A seção Machine descreve o hardware. Os valores da Mars 5 Ultra, como o programa os entrega:

| Parâmetro | Valor |
|---|---|
| Name / Machine Type | ELEGOO Mars 5 Ultra |
| Mirror | `LCD_mirror` |
| Resolution X / Y | 8520 px / 4320 px |
| Size X / Y / Z | 153,360 / 77,760 / 165,000 mm |
| Build Area Offset | desligado |

Você não precisa mexer em nada aqui — esses valores vêm do perfil da impressora e só mudam se você trocar de impressora. O único campo que vale a pena conhecer é o **Mirror**: se as suas impressões saírem espelhadas (texto ao contrário, por exemplo), o perfil está com o espelhamento errado — e a correção é trocar o perfil, não o campo.

## 6.3 Resin: a resina

A seção Resin descreve o material:

| Parâmetro | Valor |
|---|---|
| Resin Type | normal |
| Resin Name | normal |
| Resin Color | preto (a cor do swatch) |
| Resin Density | 1,100 g/ml |
| Resin Cost | 30,000 $/Kg |

A densidade e o custo alimentam as estimativas de peso e preço. A cor é só uma referência visual. O tipo e o nome identificam o perfil — e, como o perfil é genérico ("normal"), vale a pena renomear quando você criar o seu perfil próprio para uma resina específica (veja a seção 6.6).

## 6.4 Print: a exposição e as camadas

A seção Print é o coração do fatiamento. Os valores padrão da Mars 5 Ultra com resina "normal":

![](imagens/cap-06-02.png)

| Parâmetro | Valor | O que é |
|---|---|---|
| Layer Height | 0,050 mm | A altura de cada camada |
| Bottom Layer Count | 2 | Quantas camadas de base |
| Exposure Time | 2,500 s | A exposição das camadas normais |
| Bottom Exposure Time | 32,000 s | A exposição das camadas de base |
| Transition Layer Count | 5 | Camadas de transição entre base e normal |
| Transition Type | Linear | Como a exposição cai na transição |
| Transition Layer Interval Time Difference | 4,92 s | O passo da queda de exposição |
| Waiting Mode During Printing | Resting time | O modo de espera entre movimentos |
| Rest Time Before Release | 0,000 s | A pausa antes de descolar |
| Rest Time After Release | 0,000 s | A pausa depois de descolar |
| Rest Time After Retract | 0,500 s | A pausa depois de descer |

**Layer Height (0,05 mm):** a resolução vertical. Camadas mais finas dão superfícies mais lisas e mais tempo de impressão; camadas mais grossas são mais rápidas e mais visíveis. 0,05 mm é o padrão para miniaturas e peças detalhadas; 0,1 mm serve para peças grandes e funcionais. Cada camada a mais é tempo a mais — um cubo de 20 mm tem 400 camadas a 0,05 mm e 200 a 0,1 mm.

**Bottom Layer Count (2):** quantas camadas formam a base — as primeiras camadas, que grudam na plataforma. Duas é o padrão da Elegoo para a Mars 5 Ultra. Se a peça descolar da plataforma, suba para 3 ou 4 antes de mexer na exposição.

**Exposure Time (2,5 s):** o tempo que cada camada normal fica exposta à luz UV. É o parâmetro que mais afeta a qualidade: pouco tempo e a resina não cura direito (a peça sai mole e os detalhes somem); tempo demais e a resina cura além do desenho (os detalhes engrossam e os furos fecham). 2,5 s é o ponto de partida da tabela da Elegoo para resina padrão — calibre para a sua resina (Capítulo 7).

**Bottom Exposure Time (32 s):** a exposição das camadas de base — mais de dez vezes a exposição normal. A base precisa grudar com força na plataforma e resistir a todos os movimentos de descolagem da impressão inteira. Se a base estiver fraca, a peça descola; se estiver forte demais, a base fica difícil de remover da plataforma depois.

**Transition Layer Count (5) e Transition Type (Linear):** as camadas de transição suavizam a queda da exposição de 32 s para 2,5 s. Sem transição, a mudança brusca cria uma linha visível na peça (a "linha da base"). Com transição linear, a exposição cai aos poucos — 4,92 s por camada, no padrão — e a linha some.

**Rest Time After Retract (0,5 s):** a pausa depois que a plataforma desce para a próxima camada. É o tempo que a resina leva para se assentar e as bolhas subirem. Em resinas viscosas, suba para 1,0 s; em resinas fluidas, 0,5 s basta.

> **Exemplo — o cubo de 20 mm:** com 0,05 mm, 2,5 s e 2 camadas de base, o cubo leva 0h43m43s. Se você subir a exposição para 3,0 s, o tempo vai para cerca de 0h47m; se descer para 2,0 s, para cerca de 0h40m. A exposição muda o tempo, mas o que ela muda mesmo é a qualidade — calibre pela peça, não pelo relógio.

## 6.5 Advance: os ajustes finos

A seção Advance reúne os ajustes que quase ninguém precisa mexer — e os que, quando precisam, resolvem problemas específicos:

![](imagens/cap-06-03.png)

| Parâmetro | Valor | O que é |
|---|---|---|
| Bottom Light PWM | 255 | A potência da luz na base (255 = máxima) |
| Light PWM | 255 | A potência da luz nas camadas normais |
| Picture Grayscale | 255 | O nível de cinza da imagem projetada |
| Anti-aliasing | None | A suavização das bordas |
| Shrinkage Compensation | desligado | Compensar o encolhimento da resina |
| Tolerance Compensation | desligado | Compensar a tolerância dimensional |
| Bottom Tolerance Compensation | desligado | Compensação de tolerância na base |
| Print Time Compensation | desligado | Compensar o tempo de impressão |
| Mask | desligado | Máscara de exposição |

**Light PWM (255):** a potência do LED UV. 255 é o máximo — e é o certo para a Mars 5 Ultra. Só reduza se a sua resina for muito sensível (algumas resinas de fundição curam rápido demais e entopem os detalhes).

**Anti-aliasing (None):** a suavização das bordas dos pixels. Com "None", cada pixel é preto ou branco — as bordas curvas saem serrilhadas. Com antisserrilhamento, os pixels da borda ficam em tons de cinza, e a borda sai mais lisa. O custo é uma leve perda de nitidez nos detalhes finos. Para miniaturas com curvas, experimente ligar; para peças com texto pequeno, deixe desligado.

**Shrinkage Compensation:** a resina encolhe ao curar — tipicamente 0,5% a 1%. Se as suas peças saem sistematicamente menores que o modelo, ligue a compensação e informe o percentual (100% significa sem compensação; 101% aumenta o modelo em 1%). Meça uma peça de calibração antes de mexer aqui.

**Mask:** a máscara de exposição, para impressoras que precisam de uma imagem de máscara. Desligado na Mars 5 Ultra — não ligue sem saber o que está fazendo.

> **Atenção:** o arquivo de perfil da impressora (o `.cfgx`) guarda mais valores do que a interface mostra — entre eles as distâncias e velocidades de elevação (Bottom Lift Distance, Lift Speed, Retract Speed), que aparecem no arquivo como 0,05 mm e 0,05 mm/min. Esses números são marcadores internos do perfil, não valores de movimento — **não há campos de elevação e velocidade na tela de Print da Mars 5 Ultra na 2.3.1**. Não confunda os valores do arquivo com os da interface: o que vale para a impressão é o que está na tela. Se a sua impressora precisar de ajustes de elevação, eles são controlados pelo firmware dela, não pelo fatiador, neste perfil.

## 6.6 Criar o seu perfil: quando e como

O perfil genérico "normal" serve para começar — mas, assim que você encontrar a exposição certa para a sua resina (Capítulo 7), crie um perfil próprio com o nome da resina. O caminho, na 2.3.1, é editar os valores no Slice Settings e salvá-los: o programa guarda os parâmetros com o projeto, e você pode reutilizar o projeto como modelo para as próximas peças.

> **Dica:** o jeito mais simples de "criar um perfil" na 2.3.1 é manter um projeto-modelo: um arquivo `.ctp` com a sua impressora, a sua resina e os seus parâmetros, sem nenhum modelo. Para uma peça nova, abra o projeto-modelo, importe o modelo e salve como outro nome. É um improviso — mas funciona, e é melhor que reconfigurar tudo a cada peça.

> **Nota:** na 1.4.1, o sistema de perfis foi reformulado, com biblioteca de resinas e perfis por marca. Na 2.3.1, o gerenciamento de perfis é o que você viu aqui: a lista de Profile vazia e os valores editados direto nos campos. Se você migrar para a 1.4.1 no Windows ou macOS, vai encontrar um sistema diferente — e melhor.

## 6.7 Ajustes por sintoma: o que mexer quando algo sai errado

Em vez de decorar os parâmetros, memorize esta tabela — ela diz o que mexer para cada sintoma:

| Sintoma | Mexa em | Direção |
|---|---|---|
| Peça descola da plataforma | Bottom Exposure Time, Bottom Layer Count | Suba |
| Base gruda demais na plataforma | Bottom Exposure Time | Desça |
| Detalhes somem | Exposure Time | Suba |
| Furos fecham | Exposure Time | Desça |
| Linha na altura da base | Transition Layer Count | Suba |
| Camadas separam | Exposure Time, Rest Time After Retract | Suba |
| Bordas serrilhadas | Anti-aliasing | Ligue |
| Peça sai menor que o modelo | Shrinkage Compensation | Ligue, 101% |
| Bolhas nas camadas | Rest Time After Retract | Suba para 1,0 s |
| Suportes não seguram | Preset (Light → Middle → Heavy) | Suba |

> **Dica:** mexa em **um parâmetro por vez** e imprima de novo. Mexer em três coisas ao mesmo tempo e ver a peça melhorar não diz qual das três resolveu — e, na próxima peça, você não sabe o que repetir.

## 6.9 Quando a tabela da fabricante discorda do perfil

A Elegoo publica uma tabela de exposição por resina e por impressora — e os valores da tabela nem sempre são os do perfil do CHITUBOX. Para a Mars 5 Ultra com resina padrão, a tabela diz 2,5 s / 32 s / 2 bases / 6 transições; o perfil do CHITUBOX 2.3.1 diz 2,5 s / 32 s / 2 bases / **5 transições**. A exposição e a base são iguais; a transição difere em uma camada.

**Em quem confiar?**

- **Na tabela da fabricante**, para a exposição: ela é medida pela fabricante, com a resina dela, na impressora dela. É a referência mais confiável que existe.
- **No perfil**, para o resto: a resolução, o tamanho da área e o formato de exportação vêm do perfil — e estão certos.
- **Na sua calibração**, para o desempate: se a tabela e o perfil discordarem, imprima o teste de exposição (Capítulo 7) e veja qual valor funciona melhor na **sua** impressora, com a **sua** resina, na **sua** temperatura ambiente.

A diferença de uma camada de transição é pequena — e, na prática, tanto 5 quanto 6 funcionam. Mas a discrepância ensina a lição mais importante deste capítulo: **o perfil é um ponto de partida, não uma verdade**. A calibração é o que decide.

## 6.10 A exposição e a cor da resina

A cor da resina muda a exposição — e muito. A luz UV precisa atravessar a resina para curar a camada inteira, e os pigmentos bloqueiam parte da luz:

| Cor | Exposição típica (Mars 5 Ultra, 0,05 mm) | Por quê |
|---|---|---|
| Cinza (padrão) | 2,5 s | O pigmento cinza bloqueia pouco |
| Branca | 2,0 s a 2,5 s | O branco reflete a luz para dentro da camada |
| Preta | 3,0 s a 4,0 s | O preto absorve a luz — precisa de mais tempo |
| Transparente | 2,0 s a 3,0 s | A luz atravessa, mas dispersa — calibre |
| Vermelha / azul / verde | 2,5 s a 3,5 s | Depende do pigmento — calibre sempre |

> **Atenção:** trocar a cor da resina sem recalibrar é a causa mais comum de "a peça que sempre saía boa começou a sair ruim". A resina cinza e a resina preta da mesma marca não têm a mesma exposição — e a diferença pode ser de 1 segundo inteiro. Calibre para cada cor que você usar.

## 6.11 Os parâmetros que não aparecem na tela

Alguns valores do perfil da Mars 5 Ultra existem no arquivo de configuração (`.cfgx`), mas não têm campo na interface do Slice Settings. Eles valem como registro — e como aviso de que nem tudo que o perfil faz é editável na tela:

- **Lift Distance (0,05 mm) e Lift Speed (0,05 mm/min):** os valores no arquivo são claramente placeholders — uma elevação de 0,05 mm não descolaria nada. A elevação real é controlada pelo firmware da impressora, não pelo perfil. Não tente "corrigir" estes valores no arquivo: eles não fazem o que parecem fazer.
- **Light-off Delay (0,0 s) e Bottom Light-off Delay (0,0 s):** o tempo que a luz fica apagada entre as camadas. A zero, não há pausa extra — e é assim que o perfil vem.
- **Edge Width (0,0 mm) e Edge Exposure (4,0 s):** parâmetros de borda da imagem da camada. A zero de largura, a exposição de borda não se aplica.
- **Anti-aliasing no arquivo (True) vs. na tela (None):** o arquivo marca o antisserrilhamento como ativo, mas a interface mostra "None". É uma divergência entre o que o perfil guarda e o que a interface exibe — e a interface é o que vale: com "None", não há antisserrilhamento aplicado.

> **Nota:** se você abrir o arquivo `.cfgx` do perfil e encontrar valores estranhos, lembre-se: o arquivo é a memória do perfil, não a sua interface. O que você edita na tela é o que a impressora usa. O resto é registro interno — e, em alguns casos, resíduo de versões anteriores do programa.

## 6.12 O tempo por camada, passo a passo

Cada camada da impressão passa por quatro fases — e o tempo total da impressão é a soma das quatro, multiplicada pelo número de camadas:

1. **Exposição:** a luz UV acende pelo tempo de exposição (2,5 s para as camadas normais, 32 s para as de base). É a fase que cura a resina.
2. **Pausa (Rest Time):** a luz apaga e a resina descansa — 0,5 s depois da retração, no perfil da Mars 5 Ultra. É a fase que deixa a resina se assentar antes da próxima camada.
3. **Elevação (lift):** a plataforma sobe para descolar a camada do filme. O tempo depende da altura de elevação e da velocidade — controlados pelo firmware.
4. **Retração (retract):** a plataforma desce para a posição da próxima camada. Também controlada pelo firmware.

Para o cubo de 20 mm a 0,05 mm (400 camadas, 43m43s no total), a conta é: 43m43s ÷ 400 camadas ≈ 6,6 segundos por camada. Desses, 2,5 s são exposição — e 4,1 s são movimentos e pausas. Ou seja: mais da metade do tempo de impressão não é cura — é movimento. É por isso que a altura da camada (que define o número de camadas) pesa tanto no tempo total: cada camada a mais custa 6,6 segundos, não 2,5.

> **Dica:** se você quiser acelerar uma impressão, a alavanca é a altura da camada — não a exposição. Baixar a exposição de 2,5 s para 2,0 s economiza 0,5 s por camada (200 s num cubo de 400 camadas) — e arrisca a qualidade. Subir a camada de 0,05 mm para 0,1 mm corta o tempo pela metade — e só perde detalhe.

## 6.13 A exposição de base: por que 32 segundos

A exposição de base (32 s) é mais de doze vezes maior que a exposição normal (2,5 s) — e há um motivo. A base precisa grudar na plataforma com força suficiente para segurar a peça inteira durante o peeling — e a única maneira de garantir isso é curar as primeiras camadas com muita luz.

**O que acontece com a base:**

- **Exposição curta demais:** a base não gruda — a peça descola nas primeiras camadas e cai no tanque. É a falha mais comum de quem começa.
- **Exposição certa (32 s):** a base gruda firme e solta com a espátula, sem quebrar a peça.
- **Exposição longa demais:** a base gruda demais — e soltar a peça da plataforma vira uma luta, com risco de quebrar a peça ou a plataforma.

**O número de camadas de base (2):**

Duas camadas de base são o suficiente para a maioria das peças — a primeira gruda na plataforma, a segunda gruda na primeira. Peças muito pesadas ou com área grande podem pedir 3 ou 4 camadas de base. Peças leves podem funcionar com 2 — e é o padrão do perfil por um motivo: funciona.

> **Dica:** se a sua peça descolar da plataforma, suba a exposição de base em 5 segundos por vez (32 → 37 → 42) antes de mexer em qualquer outra coisa. A base é o alicerce — e um alicerce fraco derruba a casa inteira.

## 6.8 A altura de camada e o tempo: a conta

A altura de camada decide o tempo de impressão quase sozinha: o número de camadas é a altura da peça dividida pela altura da camada, e o tempo é o número de camadas multiplicado pelo tempo por camada (exposição + movimentos + pausas).

| Altura da peça | 0,025 mm | 0,05 mm | 0,1 mm |
|---|---|---|---|
| 20 mm | 800 camadas | 400 camadas | 200 camadas |
| 50 mm | 2000 camadas | 1000 camadas | 500 camadas |
| 100 mm | 4000 camadas | 2000 camadas | 1000 camadas |

A 0,025 mm, a peça fica com a superfície quase lisa — e leva o dobro do tempo da 0,05 mm. A 0,1 mm, a peça fica com as camadas visíveis — e leva metade do tempo. Para miniaturas, 0,05 mm é o equilíbrio; para peças grandes e funcionais, 0,1 mm economiza horas; para peças de exposição (que vão ser fotografadas de perto), 0,025 mm vale o tempo.

---

# Capítulo 7 — Resinas e calibração: encontrar a exposição certa

## 7.1 Cada resina tem a sua exposição

A exposição certa depende de três coisas: a resina, a impressora e a temperatura ambiente. A tabela da fabricante da resina dá o ponto de partida — para a resina padrão da Elegoo na Mars 5 Ultra, 2,5 a 3 s de exposição normal e 25 a 35 s de base. O perfil do CHITUBOX usa 2,5 s e 32 s, dentro da faixa. Mas "dentro da faixa" não é "certo": a sua garrafa, a sua impressora e a sua temperatura podem pedir 2,2 s ou 2,8 s. A calibração existe para descobrir o número certo **para você**.

> **Atenção:** a temperatura ambiente afeta a exposição. Resina fria (abaixo de 20 °C) cura mais devagar e pode pedir mais exposição; resina quente (acima de 28 °C) cura mais rápido. Se a sua primeira impressão do dia falhar e as seguintes funcionarem, a temperatura é a suspeita — aqueça a resina em banho-maria morno (nunca no micro-ondas) antes de imprimir.

## 7.2 O teste de exposição: como calibrar em uma tarde

O método padrão é imprimir uma **peça de calibração** — um modelo pequeno, com detalhes de vários tamanhos, que mostra se a exposição está curta, certa ou longa. O mais conhecido é o "AmeraLabs Town" e o "Siraya Tech Test", mas qualquer modelo com os seguintes elementos serve:

- **Furos de vários diâmetros** (0,5 mm a 3 mm): com exposição longa demais, os furos pequenos fecham; com exposição curta, os furos grandes ficam maiores que o modelo.
- **Pinos e paredes finas** (0,2 mm a 1 mm): com exposição curta, os detalhes finos não formam ou quebram na lavagem; com exposição longa, eles engrossam.
- **Texto em relevo pequeno**: o texto é o primeiro a sumir com exposição curta e o primeiro a borrar com exposição longa.

**O procedimento:**

1. Fatie a peça de calibração com a exposição do perfil (2,5 s).
2. Imprima, lave e cure.
3. Compare com o modelo: meça os furos e os pinos com um paquímetro.
4. Se os furos estiverem menores que o modelo e os pinos maiores — exposição longa: desça 0,2 s e repita.
5. Se os furos estiverem maiores e os pinos menores ou quebrados — exposição curta: suba 0,2 s e repita.
6. Quando os furos e os pinos medirem o mais próximo do modelo, você encontrou a exposição.

> **Dica:** imprima a peça de calibração sempre nas mesmas condições — mesma resina, mesma temperatura, mesma altura de camada. Mudar duas coisas ao mesmo tempo invalida o teste. E anote o resultado: a exposição calibrada vale ouro, e você vai esquecer o número se não anotar.

## 7.3 Os sinais de exposição errada

| Sinal | Causa provável | Faça |
|---|---|---|
| Peça mole, detalhes sumindo | Exposição curta | Suba 0,2 s a 0,5 s |
| Furos fechando, detalhes engrossando | Exposição longa | Desça 0,2 s a 0,5 s |
| Peça descolando da plataforma | Base fraca | Suba a exposição da base ou o número de camadas de base |
| Linha visível na altura da base | Transição brusca | Aumente as camadas de transição |
| Camadas separando (delaminação) | Exposição curta ou resina fria | Suba a exposição e aqueça a resina |
| Peça rachando dias depois | Resina presa dentro ou cura incompleta | Escave e fure (Capítulo 5); cure por mais tempo |

## 7.4 Resinas especiais: flexível, fundição e dental

Nem toda resina se comporta como a padrão:

- **Resina flexível (Flexible):** precisa de mais exposição (3 s a 5 s) e de suportes mais grossos — a peça flexível puxa os suportes durante a impressão. Use o preset Heavy.
- **Resina de fundição (Castable):** queima sem deixar cinzas, para fundição em joalheria. É mais sensível à luz — exposição mais curta, e cuidado com a luz ambiente na hora de manusear.
- **Resina dental e de engenharia:** seguem a tabela do fabricante à risca — são resinas certificadas, e a exposição faz parte da certificação.
- **Resina transparente (Clear):** cura mais fundo que a padrão — a luz penetra mais. Exposição mais curta, e atenção aos furos, que fecham com facilidade.

> **Atenção:** nunca misture resinas de marcas ou tipos diferentes no mesmo tanque, esperando "aproveitar o resto". A mistura tem uma exposição que não é a de nenhuma das duas — e o resultado é imprevisível. Se sobrou resina, guarde na garrafa original, ao abrigo da luz.

## 7.5 A temperatura e a umidade: os fatores invisíveis

Dois fatores que não aparecem em nenhum parâmetro do CHITUBOX afetam a impressão tanto quanto a exposição:

**Temperatura.** A resina cura mais devagar no frio e mais rápido no calor. A faixa ideal é 20 °C a 28 °C. Abaixo de 20 °C, a resina fica viscosa — escoa mal, forma bolhas e pode pedir 0,5 s a mais de exposição. Acima de 30 °C, a resina fica fluida demais e cura rápido — pode pedir menos exposição, e o cheiro fica mais forte. No inverno, aqueça a garrafa em banho-maria morno (40 °C, por 10 minutos) antes de encher o tanque; no verão, imprima de manhã ou à noite, quando está mais fresco.

**Umidade.** A umidade alta não afeta a resina líquida diretamente, mas afeta a peça depois de lavada: o álcool absorve água do ar, e a água na peça cura como uma mancha branca. Se as suas peças saem com manchas brancas depois da cura, a causa pode ser a umidade — seque a peça por mais tempo antes de curar, e guarde o álcool bem fechado.

> **Dica:** anote a temperatura ambiente junto com a exposição calibrada. "2,5 s a 24 °C" é uma informação completa; "2,5 s" sozinho não é — no inverno, a mesma resina pode pedir 2,8 s.

## 7.7 O teste de exposição em 15 minutos

Você não precisa de um modelo de teste comprado para calibrar — um cubo de 20 mm e um furo fazem o trabalho. O teste é simples e leva 15 minutos de impressão:

1. **Imprima o cubo de 20 mm** com a exposição do perfil (2,5 s).
2. **Meça as três dimensões** com um paquímetro. Anote: X, Y e Z.
3. **Imprima de novo com 2,0 s.** Meça outra vez.
4. **Imprima de novo com 3,0 s.** Meça outra vez.

Compare os três cubos:

- O cubo de **2,0 s** deve medir um pouco menos (ou sair frágil) — é a subexposição.
- O cubo de **2,5 s** deve medir 20,00 mm — é o ponto certo.
- O cubo de **3,0 s** deve medir um pouco mais (ou ter as arestas inchadas) — é a superexposição.

A exposição certa é a que mede 20,00 mm com as arestas vivas e a peça rígida. Se nenhum dos três medir 20,00 mm, o problema não é a exposição — é a escala (Capítulo 3) ou o encolhimento (Capítulo 6).

> **Dica:** guarde os três cubos lado a lado numa caixinha, com a exposição escrita em cada um. É a sua referência física: daqui a três meses, quando trocar de resina, você compara o cubo novo com os cubos guardados — e sabe na hora se a exposição está certa.

## 7.8 A resina certa para cada peça

Nem toda resina serve para toda peça. Os tipos mais comuns:

| Tipo | Para que serve | Cuidado |
|---|---|---|
| Padrão (standard) | Miniaturas, peças decorativas, protótipos | Quebradiça — não use em peças que sofrem esforço |
| Tough / tenaz | Peças funcionais, engrenagens, encaixes | Mais cara; calibre — a exposição é diferente |
| Flexível | Peças que precisam dobrar (juntas, vedantes) | Difícil de imprimir — calibre com paciência |
| Castável (para fundição) | Joalheria e odontologia (queima sem resíduo) | Cara; exige forno de fundição |
| Alta temperatura | Peças que vão esquentar (moldes, suportes) | Rígida e quebradiça — não use em peças finas |
| Transparente | Peças óticas, janelas, efeitos | Amarela com o tempo; calibre — a luz dispersa |
| Lavável em água | Quem não quer lidar com álcool | Menos resistente à água depois de curada |

> **Dica:** comece com a resina padrão cinza. Ela é a mais documentada, a mais perdoadora e a mais barata — e tudo que você aprender com ela vale para as outras. Troque de tipo só quando tiver uma peça que a resina padrão não resolve.

## 7.9 A calibração por marca de resina

Cada marca de resina tem a sua exposição — e a diferença entre marcas pode ser maior que a diferença entre cores. Estes são os pontos de partida mais comuns para a Mars 5 Ultra, a 0,05 mm, com resina padrão cinza:

| Marca (resina padrão) | Exposição de partida | Base |
|---|---|---|
| Elegoo Standard | 2,5 s | 30–35 s |
| Anycubic Standard | 2,5 s a 3,0 s | 30–35 s |
| Siraya Tech Fast | 2,0 s a 2,5 s | 25–30 s |
| Phrozen Aqua | 2,0 s a 2,5 s | 25–30 s |
| Sunlu Standard | 2,5 s a 3,0 s | 30–35 s |

> **Atenção:** estes valores são pontos de partida, não verdades — e vêm das tabelas das fabricantes e da experiência da comunidade, não de medição neste guia. A exposição certa para a sua resina, na sua impressora, na sua temperatura, é a que o teste da seção 7.7 confirmar. Use a tabela para começar perto do ponto certo — e calibre para chegar nele.

## 7.10 O teste da resina nova: o protocolo

Toda vez que você abrir uma garrafa nova — de outra marca, de outra cor ou de outro tipo — siga este protocolo antes de imprimir uma peça séria:

1. **Leia o rótulo.** A fabricante informa a exposição recomendada para a impressora mais comum — e, às vezes, para a sua.
2. **Imprima o cubo de 20 mm** com a exposição recomendada (ou com a da tabela da seção 7.9, se o rótulo não disser).
3. **Meça o cubo.** Se medir 20,00 mm, a exposição está certa. Se medir menos, suba 0,2 s; se medir mais, desça 0,2 s.
4. **Imprima o cubo de novo** com a exposição ajustada e meça outra vez.
5. **Anote o resultado** — marca, cor, tipo, temperatura e exposição final — e guarde junto com os cubos de referência (seção 7.7).

O protocolo leva duas impressões e uma hora — e evita uma semana de peças falhadas com a resina nova. É o investimento mais barato da impressão em resina.

## 7.6 Guardar a resina: validade e armazenamento

- **Na garrafa:** em lugar fresco e escuro, bem fechada, na posição vertical. A validade típica é de 12 meses fechada e 6 meses depois de aberta — confira o rótulo.
- **No tanque:** a resina pode ficar no tanque por dias, se a tampa UV estiver fechada e o ambiente escuro. Mexa antes de imprimir de novo — os pigmentos decantam.
- **Nunca devolva resina contaminada para a garrafa.** Se a resina do tanque tem pedaços curados ou poeira, filtre antes de guardar — ou descarte. Um pedaço curado na garrafa contamina o resto.
- **Resina vencida:** não jogue fora sem testar — uma resina pouco vencida ainda imprime, com mais exposição. Mas não use resina vencida numa peça importante: o risco de falha é maior que a economia.

---

# Capítulo 8 — Segurança com resina: leitura obrigatória

## 8.1 A resina não é filamento

A resina líquida não curada é um sensibilizante: o contato repetido com a pele pode desenvolver alergia — e, uma vez desenvolvida, a alergia não some. Não é um risco teórico: é o motivo número um de abandono da impressão em resina. Tudo neste capítulo existe para que você imprima por anos, não por meses.

**As regras que não se negociam:**

- **Luvas sempre.** Luvas de nitrilo, não de látex (a resina atravessa o látex). Troque as luvas se rasgarem ou se molharem por dentro.
- **Óculos de proteção** ao manusear resina líquida, lavar peças e limpar o tanque. Um respingo no olho é uma ida ao pronto-socorro.
- **Máscara com filtro para vapores orgânicos** (P100 com cartucho de vapor orgânico) ao trabalhar com a resina aberta por muito tempo, e **sempre** ao lixar peças curadas — o pó de resina curada também irrita.
- **Ventilação.** Imprima num ambiente ventilado, de preferência com exaustão para fora. Não imprima no quarto onde você dorme.
- **Nunca toque na resina com a pele nua.** Nem "só um pouquinho", nem "só para ajeitar a peça".

## 8.2 O que fazer com a resina: lavar, curar e descartar

- **Lavar:** lave a peça em álcool isopropílico (IPA) ou no solvente recomendado pela fabricante da resina. Dois banhos: um sujo (para tirar o grosso) e um limpo (para o acabamento). Não lave na pia — o álcool com resina não vai para o ralo.
- **Curar:** depois de lavada e seca, a peça precisa de luz UV para terminar de curar — numa estação de cura, numa caixa com LEDs UV ou ao sol. Uma peça mal curada continua liberando monômeros e fica frágil.
- **Descartar:** resina líquida, álcool sujo, papel e luvas contaminadas são **resíduo químico** — não vão para o lixo comum nem para o ralo. Cure o resíduo antes de descartar: deixe o álcool sujo ao sol num recipiente aberto até a resina curar e decantar, e descarte o sólido curado conforme as regras do seu município. O álcool limpo pode ser reutilizado.

> **Atenção:** nunca despeje resina ou álcool com resina no ralo, no vaso sanitário ou no quintal. A resina cura na tubulação, entope o encanamento e contamina a água. O custo de descartar certo é uma ida ao ponto de coleta; o custo de descartar errado é uma conta de encanador e um problema ambiental.

## 8.3 A impressora e o ambiente

- **A tampa UV fica fechada durante a impressão.** A luz UV da impressora é forte e não deve atingir os seus olhos nem a sua pele.
- **Não olhe direto para a tela LCD com a tampa aberta.** Se precisar olhar, use os óculos de proteção.
- **Mantenha a resina longe da luz do sol.** O frasco é opaco por um motivo — a luz ambiente cura a resina dentro da garrafa. Guarde em lugar fresco, escuro e fora do alcance de crianças e animais.
- **Limpe os respingos na hora.** Resina curada no chão ou na mesa sai com espátula; resina líquida sai com papel e álcool. Respingo esquecido vira mancha permanente.

## 8.4 Se algo der errado

- **Resina na pele:** lave imediatamente com água e sabão, várias vezes. Não use álcool na pele — o álcool ajuda a resina a penetrar. Se aparecer vermelhidão, coceira ou bolhas, procure um médico e diga que foi contato com resina fotopolimerizável.
- **Resina no olho:** lave com água corrente por 15 minutos e procure atendimento médico imediatamente.
- **Resina ingerida:** não provoque vômito; procure atendimento médico imediatamente e leve o rótulo da resina.
- **Alergia desenvolvida:** se você desenvolver alergia (coceira, vermelhidão e inchaço sempre que toca em resina, mesmo de luva), pare de imprimir em resina. A alergia não regride — e continuar só piora.

> **Regra de ouro:** o equipamento de proteção é mais barato que o tratamento. Um par de luvas de nitrilo custa centavos; uma consulta de emergência, não. Não economize no lugar errado.

## 8.5 Montar o espaço de trabalho

Um canto de impressão em resina precisa de cinco coisas:

1. **Uma bancada firme e nivelada**, com espaço para a impressora, a estação de lavagem e a de cura. A impressora vibra durante a impressão — uma bancada bamba transfere a vibração para a peça.
2. **Ventilação.** Uma janela aberta ou um exaustor para fora. Se o cheiro de resina ficar forte no ambiente, a ventilação é insuficiente.
3. **Luz controlada.** Nada de sol direto na bancada — a luz do sol cura a resina no tanque e na garrafa. Uma cortina resolve.
4. **Uma bandeja de contenção** embaixo da impressora (uma assadeira grande serve): se o tanque vazar, a resina fica na bandeja, não na bancada.
5. **O kit de proteção ao alcance:** luvas de nitrilo, óculos, máscara, papel absorvente e álcool isopropílico — tudo à mão, para você não precisar atravessar a casa de luvas sujas de resina.

> **Dica:** deixe uma garrafa de álcool isopropílico e um rolo de papel absorvente **na** bancada, não guardados. Limpar um respingo na hora leva 10 segundos; limpar depois que curou leva 10 minutos — e às vezes não sai.

## 8.7 O que fazer com os resíduos

Tudo que tocou resina líquida é resíduo químico — e não vai para o lixo comum nem para a pia:

- **Papel e luvas sujos:** deixe ao sol (ou sob a luz UV) até a resina curar, e só então descarte no lixo comum. A resina curada é plástico comum.
- **Álcool sujo de lavagem:** deixe o frasco aberto ao sol por algumas horas — a resina em suspensão cura e decanta. Filtre o álcool limpo para reutilizar e descarte o resíduo curado.
- **Resina líquida vencida ou contaminada:** cure ao sol num recipiente aberto (uma camada fina cura em minutos) e descarte o sólido no lixo comum. Nunca despeje resina líquida na pia ou no vaso sanitário.
- **Peças falhadas:** cure ao sol e descarte como plástico comum.

> **Atenção:** "curar e descartar" é o procedimento para pequenas quantidades domésticas. Se você imprime em volume (dezenas de litros por mês), procure o ponto de coleta de resíduos químicos da sua cidade — a escala muda o procedimento.

## 8.8 A cura: quanto tempo e como saber que terminou

A cura é o banho de luz UV depois da impressão — e é ela que transforma a peça "verde" (mole, com monômero livre) na peça final (rígida, segura). O tempo de cura depende do tamanho da peça e da potência da fonte:

| Peça | Tempo de cura (estação UV) | Tempo de cura (sol) |
|---|---|---|
| Miniatura (até 30 mm) | 2 a 5 minutos | 10 a 20 minutos |
| Peça média (30–80 mm) | 5 a 10 minutos | 20 a 40 minutos |
| Peça grande (mais de 80 mm) | 10 a 20 minutos | 40 a 60 minutos |
| Peça oca | O dobro — gire a peça no meio | O dobro — gire a peça no meio |

**Como saber que terminou:**

- **A superfície não está mais grudenta.** Passe o dedo (com luva) — se grudar, cure mais.
- **A peça está rígida.** Uma peça subcurada flexiona com facilidade; uma curada é rígida.
- **A cor estabilizou.** Algumas resinas mudam levemente de cor ao curar — quando a cor para de mudar, a cura terminou.

**Os erros:**

- **Subcura:** a peça fica mole, grudenta e continua liberando monômero — não é segura de manusear sem luvas. Cure mais.
- **Supercura:** a peça fica quebradiça e amarelada. Não há volta — a supercura é permanente. Cure pelo tempo da tabela, não o dobro.

> **Dica:** cure em duas etapas — metade do tempo de um lado, vire a peça, metade do tempo do outro. A luz UV não atravessa a peça: o lado que ficou para baixo não curou. Girar é o que garante a cura uniforme.

## 8.6 Derramou resina: o que fazer

- **Na bancada ou no chão:** absorva com papel, limpe com álcool e descarte o papel como resíduo químico. Não use água — a água espalha a resina sem dissolver.
- **Na roupa:** tire a roupa, limpe a pele com água e sabão e lave a roupa separadamente. A resina curada na roupa não sai — considere a peça perdida.
- **No tanque (fora do filme):** limpe com papel e álcool, com luvas. Se a resina escorreu para dentro da impressora (embaixo do tanque), desligue, limpe com cuidado e não ligue até secar.
- **No olho ou na boca:** siga a seção 8.4 — água corrente e atendimento médico. Não espere para ver se melhora.

---

# Capítulo 9 — Fatiar, revisar e exportar: a prévia de camadas

## 9.1 O botão Slice e a tela de prévia

Depois de orientar, suportar, escavar e conferir os parâmetros, chega a hora de fatiar: clique no botão azul **Slice**, no painel direito. O programa calcula as imagens de cada camada — o processo leva de segundos (para um cubo) a minutos (para uma cena cheia) — e abre a **tela de prévia**.

A prévia tem duas vistas lado a lado: à esquerda, a vista 3D da peça com o plano de corte na camada atual; à direita, a imagem 2D daquela camada, como a impressora vai projetá-la. Em cima ficam os botões Save, Detect Islands e Delete All Islands; embaixo, os dados da impressão e o controle de camadas.

![](imagens/cap-09-01.png)

Os dados que a prévia mostra para o cubo escavado com suportes: Machine (ELEGOO Mars 5 Ultra), Resin (normal), Volume 4,33081 ml, Weight 4,7639 g, Price 0,142917 $ e Time 1h6m59s — e, ao lado, o campo de Print Settings com a exposição (2,500 s), a base (32,000 s), a altura de elevação (Lift Distance, 0,050 mm) e a altura de camada (0,050 mm).

> **Nota:** o campo Lift Distance que aparece na prévia (0,050 mm) é o mesmo valor marcador do arquivo de perfil, não uma medida de movimento real da impressora. Não use esse número para calcular nada — ele não corresponde à elevação física da plataforma. Veja a seção 6.5 para o contexto completo.

## 9.2 Percorrer as camadas: o que procurar

A prévia existe para um único motivo: **ver a peça antes de imprimir**. Use o controle de camadas (o slider vertical à direita, ou as setas) para percorrer as camadas do começo ao fim, e procure por:

- **A primeira camada.** Ela deve mostrar a base completa — a raft e os pés dos suportes. Se a primeira camada estiver vazia ou parcial, a impressão não tem onde começar.
- **As ilhas.** Cada parte que aparece sozinha numa camada, sem ligação com a camada anterior, é uma ilha. A seção 9.3 explica como detectá-las.
- **Os furos de drenagem.** Na camada em que o furo atravessa a parede, ele aparece como um círculo escuro. Se o furo não aparecer, ele não abriu (Capítulo 5).
- **A cavidade.** Numa camada do meio, a peça oca aparece como um anel — a parede em branco e o interior vazio. A captura abaixo mostra a camada do meio do cubo oco: o anel quadrado da parede, com o interior vazio, e a vista 3D cortada na mesma altura.

![](imagens/cap-09-02.png)

> **Dica:** percorra as camadas em saltos grandes primeiro (de 50 em 50, por exemplo) para ter uma visão geral, e depois volte com calma nas regiões suspeitas — o começo (a base e os suportes), o meio (as transições) e o fim (o topo da peça). Uma olhada de 2 minutos na prévia economiza horas de impressão perdida.

## 9.3 Detect Islands: a detecção de ilhas

O botão **Detect Islands** (ou "Start Detect") procura as ilhas da cena: as partes que começam numa camada sem apoio. O programa lista as ilhas encontradas — no exemplo deste guia, a detecção encontrou **11 ilhas** ("Detected islands in the current…", "Island 0/11") — e mostra cada uma em destaque, com o painel em vermelho.

O que fazer com as ilhas:

- **Ilha com suporte por perto:** ajuste o suporte para cobrir a ilha, ou adicione um suporte manual (Capítulo 4).
- **Ilha pequena num detalhe:** às vezes a ilha é um detalhe que vai se ligar à peça poucas camadas depois — nesse caso, um suporte leve resolve.
- **Ilha que não deveria existir:** se a ilha é um erro do modelo (uma parte solta, por exemplo), volte ao modelo e corrija — ou remova a parte.

O botão **Delete All Islands** remove todas as ilhas detectadas da cena. Use com cuidado: ele apaga as partes da peça, não os suportes — e apagar uma parte do modelo sem perceber é um erro difícil de desfazer.

> **Atenção:** "0 ilhas" não significa "impressão garantida" — significa que não há partes flutuando. A peça ainda pode falhar por sucção, por suporte fraco ou por exposição errada. A detecção de ilhas é uma das verificações, não a única.

## 9.4 Salvar o arquivo fatiado: .ctb e .goo

Na prévia, o botão **Save** abre o diálogo de salvamento. O programa sugere um nome no formato `<modelo> (hollowed out)_<camada>_<exposição>_<data>_<hora>.ctb` — por exemplo, `20x20x20.stl (hollowed out)_0.05_2.5_2026_12_30_22_16_00.ctb` — e oferece os formatos **CHITUBOX slicer (`*.ctb`)** e **`.goo`**.

![](imagens/cap-09-03.png)

- **`.ctb`**: o formato padrão do CHITUBOX, aceito pela maioria das impressoras MSLA — incluindo a Mars 5 Ultra. É o formato que este guia usa.
- **`.goo`**: o formato alternativo, usado por algumas impressoras (principalmente as da Elegoo mais recentes e as da Uniformation). Se a sua impressora pede `.goo`, escolha-o no diálogo.

O nome sugerido é informativo: ele diz o modelo, se foi escavado ("hollowed out"), a altura de camada (0,05), a exposição (2,5) e a data e hora do fatiamento. Mantenha esse padrão — daqui a um mês, você vai agradecer por saber qual arquivo é qual sem precisar abrir.

Depois de salvar, o programa mostra o diálogo "Write successfully, open the folder?" — responda Yes para abrir a pasta com o arquivo, ou No para continuar. O arquivo `.ctb` do cubo escavado com suportes tem cerca de 7,8 MB — o tamanho cresce com o número de camadas e a complexidade da peça.

> **Atenção:** a documentação oficial recomenda não salvar o arquivo fatiado **direto no pendrive** — salve no computador e copie depois. Salvar direto no pendrive pode gerar erros de escrita no arquivo, e um arquivo corrompido só aparece na hora da impressão.

> **Dica:** antes de imprimir uma peça grande, carregue o `.ctb` de volta no CHITUBOX e olhe a prévia mais uma vez. A documentação oficial recomenda essa revisão — é a última chance de pegar um erro antes de gastar resina e tempo.

## 9.5 Voltar para a cena: o que acontece ao sair da prévia

O botão de voltar (a seta no canto superior esquerdo da prévia) devolve você à janela principal — e aqui há duas peculiaridades da 2.3.1 para conhecer:

- **A File List pode aparecer vazia**, com as estatísticas zeradas, mesmo com o modelo ainda na cena. É um problema de atualização do painel: o modelo continua lá, e a lista se repopula sozinha depois de alguns segundos ou ao clicar em outro lugar.
- **O controle de camadas da prévia pode ficar visível na janela principal**, como um resíduo da tela anterior. Ele não afeta nada — some ao interagir com a cena ou ao reabrir a prévia.

Nenhum dos dois é perda de trabalho: o projeto continua intacto, com modelos, suportes e parâmetros. Mas os dois são bons motivos para salvar o projeto (Ctrl+S) antes de entrar na prévia — por precaução, não por necessidade.

## 9.6 Checklist de exportação: antes de clicar em Save

Passe esta lista antes de salvar o `.ctb` — ela leva 2 minutos e evita a maioria das impressões perdidas:

- [ ] A impressora certa está selecionada na barra inferior?
- [ ] A altura de camada é a que você quer (0,05 mm)?
- [ ] A exposição é a calibrada para esta resina?
- [ ] O Detect Islands rodou e o resultado é 0 ilhas (ou todas as ilhas têm suporte)?
- [ ] Os furos de drenagem aparecem na prévia?
- [ ] A primeira camada mostra a raft completa?
- [ ] A última camada mostra o topo da peça?
- [ ] O volume e o tempo fazem sentido (compare com uma impressão anterior parecida)?
- [ ] O projeto foi salvo (Ctrl+S) antes de exportar?

> **Dica:** imprima este checklist e deixe ao lado da impressora. Depois de dez impressões, ele vira hábito — e as impressões perdidas por "esqueci de conferir" somem.

## 9.7 Ler a imagem 2D da camada

A imagem 2D do lado direito da prévia é a camada como a impressora a "vê" — branco onde a luz acende, preto onde não acende. Aprender a lê-la é aprender a prever a impressão:

- **A primeira camada** deve mostrar a raft completa e os pés dos suportes. Se a raft estiver incompleta, a peça não tem base.
- **As camadas do meio** devem mostrar a seção da peça: um anel para uma peça oca, um disco cheio para uma peça maciça, vários pontos separados para os suportes.
- **As camadas do topo** devem mostrar a peça se fechando — a última camada é o topo da peça, e deve aparecer completa.
- **Pontos soltos** no meio da imagem são ilhas ou suportes — se um ponto solto não tiver suporte embaixo, é uma ilha (Capítulo 9.4).
- **A escala da imagem** é a da plataforma: a imagem mostra a plataforma inteira, vista de cima. A peça aparece no mesmo lugar onde está na viewport.

> **Dica:** passe o slider devagar pelas primeiras 50 camadas. É ali que as ilhas aparecem — e é ali que a maioria das falhas começa. Se as primeiras 50 camadas estiverem certas, o resto da impressão tem muito mais chance de dar certo.

## 9.8 Salvar o projeto: quando e por quê

O arquivo `.ctb` é o que a impressora lê — mas o projeto (`.ctp`) é o que você edita. Salve o projeto sempre que:

- **Terminar de orientar e suportar** — antes de fatiar. Se a prévia mostrar um problema, você volta ao projeto e corrige sem refazer os suportes.
- **Antes de fechar o programa** — o autosave recupera o trabalho, mas o save manual é a garantia.
- **Antes de experimentar** — se você quer testar uma orientação diferente, salve o projeto atual primeiro. Assim, se a experiência piorar, você volta.

> **Dica:** salve o projeto com um nome que diga o que é: `busto-30mm-suportes-light.ctp` é melhor que `untitled.ctp`. Daqui a um mês, você vai abrir a pasta e saber o que é cada arquivo — sem abrir um por um.

## 9.9 O que fazer quando o fatiamento trava

O fatiamento é a operação mais pesada do CHITUBOX — ele gera uma imagem por camada, e uma peça de 100 mm a 0,05 mm tem 2000 camadas. Se o programa travar ao fatiar:

1. **Espere.** Um fatiamento grande pode levar minutos — e a interface pode parecer travada enquanto o programa trabalha. Não clique em nada e não force o fechamento.
2. **Feche outros programas.** O fatiamento pede memória — e um navegador com dez abas abertas compete por ela.
3. **Reduza a altura da camada.** Se a peça é grande e a camada é 0,025 mm, o número de camadas dobra — e o tempo de fatiamento também. Use 0,05 mm.
4. **Divida a cena.** Se há muitos modelos na plataforma, fatie em dois projetos separados. O fatiamento de um modelo por vez é mais rápido que o de dez juntos.
5. **Se travar de verdade**, feche o programa, reabra e tente de novo — o autosave recupera o projeto (seção 2.8).

> **Atenção:** se o fatiamento travar sempre no mesmo ponto, o problema pode ser o modelo — uma malha corrompida trava o fatiador. Repare o modelo (Capítulo 3.9) e tente de novo.

## 9.10 Os arquivos de saída: .ctb e .goo

O CHITUBOX 2.3.1 exporta em dois formatos — e o diálogo de salvar oferece os dois:

- **`.ctb`:** o formato do CHITUBOX, usado pela maioria das impressoras MSLA — incluindo a Mars 5 Ultra. É o padrão: se a sua impressora aceita `.ctb`, use-o.
- **`.goo`:** o formato alternativo, usado por algumas impressoras (principalmente da Elegoo em firmwares mais antigos e de outras marcas). Se a sua impressora não lê o `.ctb`, tente o `.goo`.

**O que o arquivo contém:**

- As imagens de cada camada (uma por camada, em preto e branco).
- Os tempos de exposição por camada (base e normal).
- Os parâmetros de movimento (altura de elevação, velocidade).
- O nome da impressora e da resina.

**O nome do arquivo:**

O CHITUBOX sugere um nome com o modelo, os parâmetros e a data — por exemplo, `20x20x20.stl (hollowed out)_0.05_2.5_2026_12_30_22_16_00.ctb`. O nome é longo, mas útil: ele diz o modelo, a altura da camada (0,05), a exposição (2,5) e a data. Guarde o nome sugerido — daqui a um mês, você sabe o que é cada arquivo sem abrir.

> **Dica:** não renomeie o `.ctb` para um nome curto e genérico (`peca.ctb`) — você vai ter dez arquivos com o mesmo nome e não vai saber qual é qual. O nome longo é feio, mas é informativo.

## 9.11 A prévia em 3D: o que olhar

A prévia tem dois painéis — o 3D à esquerda e o 2D à direita (seção 9.7). O painel 3D mostra a peça fatiada, camada por camada, e serve para três verificações:

1. **A peça está completa?** Arraste o slider até a última camada e confira: o topo da peça aparece inteiro? Se o topo estiver cortado, a peça é maior que a área de impressão — ou a escala está errada.
2. **Os suportes estão onde deviam?** Na camada do meio, os suportes aparecem como pontos ou linhas ao redor da peça. Se um suporte sumiu, ele não foi gerado — volte e coloque à mão.
3. **A peça está oca onde devia estar?** Na camada do meio de uma peça escavada, a imagem 3D mostra a parede e a cavidade. Se a cavidade não aparecer, a escavação não foi aplicada — ou a peça é maciça.

> **Dica:** a prévia 3D é a última chance de pegar um erro antes da impressora. Use-a sempre — dois minutos aqui valem uma impressão inteira.

---

# Capítulo 10 — Imprimir, lavar e curar: fora do programa

## 10.1 Preparar a impressora

O trabalho do CHITUBOX termina no arquivo `.ctb`. Daqui para frente, é a impressora:

1. **Copie o `.ctb` para o pendrive** (formatado em FAT32, que é o que a maioria das impressoras lê).
2. **Prepare o tanque:** resina homogeneizada (mexa com a espátula de plástico, sem raspar o filme), nível entre o mínimo e o máximo, sem bolhas grandes na superfície.
3. **Prepare a plataforma:** limpa, nivelada e sem resina curada grudada. Uma plataforma mal nivelada é a causa mais comum de descolamento.
4. **Coloque o pendrive, escolha o arquivo e imprima.** A primeira camada demora — é normal: a base tem 32 s de exposição por camada.

> **Atenção:** nunca use espátula de metal no tanque — ela risca o filme FEP, e um filme riscado vaza luz e estraga as impressões. Use sempre a espátula de plástico que acompanha a impressora.

## 10.2 Acompanhar a impressão

Nas primeiras impressões, fique por perto nos primeiros 10 minutos: é quando os problemas aparecem. O que observar:

- **A plataforma desce e sobe ritmadamente**, com o som do descolamento a cada camada (um "tec" suave). Silêncio total pode significar que nada está grudando.
- **A base aparece na plataforma.** Depois das primeiras camadas, você deve ver a raft se formando na plataforma. Se a plataforma subir limpa, pare a impressão — a base não grudou (Capítulo 11).
- **Não abra a tampa durante a impressão.** A luz UV escapa e a resina do tanque começa a curar com a luz ambiente.

## 10.3 Lavar: tirar a resina líquida

Quando a impressão termina, a peça sai coberta de resina líquida. A lavagem:

1. **Retire a peça da plataforma** com a espátula, com luvas.
2. **Primeiro banho:** mergulhe a peça em álcool isopropílico (IPA) e agite — ou use a estação de lavagem. O objetivo é tirar o grosso da resina.
3. **Segundo banho:** álcool limpo, para o acabamento. A peça deve sair sem brilho pegajoso.
4. **Remova os suportes** antes ou depois da lavagem — antes é mais fácil (a resina ainda está mole), depois é mais limpo (menos resina espalhada). Experimente os dois e escolha.
5. **Seque a peça** antes de curar: álcool preso em cavidades vira mancha branca depois da cura.

> **Dica:** os furos de drenagem do Capítulo 5 mostram o valor aqui: incline a peça para a resina escorrer pelos furos durante a lavagem. Se a peça sair da lavagem pingando resina por um furo, o furo funcionou.

## 10.4 Curar: terminar o trabalho

A peça lavada ainda não está totalmente curada — a superfície está mole e liberando monômeros. A cura final:

- **Estação de cura:** o ideal. Luz UV por todos os lados, tempo conforme a fabricante da resina (tipicamente 2 a 5 minutos para peças pequenas).
- **Sol:** funciona, mas é irregular — gire a peça para curar todos os lados, e proteja os olhos.
- **Caixa com LEDs UV:** o improviso que funciona bem, se a luz for uniforme.

Depois de curada, a peça pode ser lixada (lixa d'água 400 a 1000, sempre com máscara), furada, colada e pintada. As marcas dos suportes somem com lixa fina e uma demão de primer.

> **Atenção:** uma peça mal curada continua liberando monômeros — não é seguro manusear sem luvas, e não deve entrar em contato com a pele por muito tempo (nem virar brinquedo de criança, nem utensílio de cozinha). Cure até a superfície ficar seca e dura, sem brilho pegajoso.

## 10.5 O pós-processamento em números

| Etapa | Tempo típico (peça pequena) |
|---|---|
| Impressão (cubo 20 mm) | 0h43m |
| Lavagem (2 banhos) | 5 a 10 min |
| Secagem | 10 a 30 min |
| Cura UV | 2 a 5 min |
| Remoção de suportes e lixa | 5 a 15 min |

O tempo de impressão é o menor da conta: o pós-processamento leva quase tanto quanto a impressão. Leve isso em conta ao planejar — uma "impressão de 40 minutos" é, na prática, uma peça pronta em 1h30.

## 10.6 Manutenção do tanque e do FEP

O tanque e o filme FEP são consumíveis — e o estado deles decide a qualidade da impressão:

**O tanque:**

- **Limpe depois de cada impressão:** retire a resina restante (filtre e guarde), limpe o tanque com papel e álcool, e confira se não há pedaços curados no fundo.
- **Nunca raspe o filme com metal.** Use a espátula de plástico e papel macio.
- **Guarde o tanque com a tampa** (ou coberto), ao abrigo da luz. Resina parada no tanque por semanas, exposta à luz, cura parcialmente e contamina a próxima impressão.

**O FEP (o filme):**

- **Quando trocar:** quando estiver opaco, riscado, com marcas de sucção permanentes ou com a tensão frouxa (o filme deve estar esticado como um tambor — se afundar no meio, está frouxo).
- **Como trocar:** siga o manual da impressora — o FEP é preso por um anel com parafusos. Aperte em cruz, aos poucos, para a tensão ficar uniforme. Um FEP mal tensionado descola de um lado e gruda do outro.
- **Quanto dura:** de 20 a 50 impressões, dependendo da resina e do cuidado. Resinas com pigmento pesado desgastam o filme mais rápido.

> **Dica:** tenha um FEP reserva em casa. O filme rasga quando você menos espera — geralmente no meio de uma impressão importante, num domingo à noite. O reserva custa pouco e salva a semana.

## 10.7 Nivelar a plataforma: o procedimento

O nivelamento é o ajuste físico mais importante da impressora — e o mais esquecido:

1. **Solte os parafusos da plataforma** (conforme o manual da sua impressora).
2. **Coloque o papel de nivelamento** (ou uma folha de papel sulfite) sobre a tela LCD.
3. **Desça a plataforma** até encostar no papel, com o comando de nivelamento da impressora.
4. **Aperte os parafusos** em cruz, aos poucos.
5. **Puxe o papel:** ele deve sair com resistência, mas sair. Se sair solto, a plataforma está longe demais; se não sair, está perto demais.
6. **Defina o zero (Z=0)** conforme o manual e suba a plataforma.

> **Atenção:** nivele sempre que trocar o FEP, trocar a plataforma ou depois de uma impressão que descolou. Um nivelamento feito uma vez não dura para sempre — a plataforma se move com o uso e com as batidas.

## 10.8 Pintar peças de resina

A resina curada aceita tinta — mas precisa de preparo:

1. **Lave bem.** Qualquer resina residual na superfície impede a tinta de aderir.
2. **Lixe as marcas dos suportes** (lixa d'água 400 e depois 1000) e limpe o pó.
3. **Aplique primer.** Uma demão de primer acrílico (em spray) uniformiza a superfície e mostra os defeitos que faltam lixar. Lixe o primer com lixa 1000 se ficar áspero.
4. **Pinte com tinta acrílica** (a de modelismo é a melhor — Vallejo, Citadel, Acrilex). A tinta acrílica adere bem à resina e seca rápido.
5. **Sele com verniz.** Um verniz fosco protege a pintura e tira o brilho do plástico; um verniz brilhante realça as cores.

> **Dica:** pinte sempre depois de lixar e antes de manusear muito — a gordura dos dedos impede a tinta de aderir. E deixe a peça secar completamente entre as demãos: a pressa borra a pintura.

## 10.9 A primeira semana com a impressora

Um plano para os primeiros sete dias, sem pressa:

- **Dia 1:** monte a impressora, nivele a plataforma e imprima o cubo de 20 mm (Projeto 1). Meça e anote.
- **Dia 2:** imprima o cubo inclinado (Projeto 2) e aprenda a remover os suportes.
- **Dia 3:** imprima a esfera (Projeto 3) e treine a orientação de superfícies curvas.
- **Dia 4:** imprima o cilindro oco (Projeto 4) e aprenda a escavar e a furar drenos.
- **Dia 5:** calibre a exposição com o teste da seção 7.7 — três cubos, três exposições.
- **Dia 6:** imprima quatro peças de uma vez (Projeto 7) e treine o lote.
- **Dia 7:** escolha a sua peça (Projeto 11) e imprima. Se sair boa, você já sabe o essencial.

> **Dica:** uma peça por dia é o ritmo certo para aprender — e cada peça ensina uma coisa. Quem imprime dez peças no primeiro dia aprende menos que quem imprime uma por dia durante dez dias.

## 10.10 O pós-processamento completo, passo a passo

O pós-processamento é a metade da impressão em resina — e é aqui que a peça sai da impressora e vira uma peça acabada. O procedimento completo, do fim da impressão à peça pronta:

1. **Tire a plataforma** da impressora com luvas e deixe escorrer por 2 a 5 minutos, inclinada sobre o tanque — a resina que escorre volta para o tanque.
2. **Solte a peça** da plataforma com a espátula de plástico. Se a peça estiver muito grudada, use a espátula de metal com cuidado — e nunca force: uma peça forçada quebra.
3. **Lave.** Mergulhe a peça no álcool isopropílico e agite por 2 a 3 minutos. Troque o álcool se ele estiver muito sujo — a segunda lavagem, com álcool limpo, tira o que a primeira deixou.
4. **Seque.** Deixe a peça escorrer por 10 a 30 minutos, com os furos de drenagem para baixo. O álcool evapora — e a peça precisa estar seca antes de curar.
5. **Remova os suportes** (seção 4.9) — antes da cura, para as marcas ficarem menores.
6. **Cure** (seção 8.8) — girando a peça no meio do tempo.
7. **Lixe as marcas** dos suportes com lixa d'água 400 e depois 1000.
8. **Confira a peça:** meça, teste o encaixe, olhe contra a luz. Se estiver boa, está pronta. Se não estiver, volte ao Capítulo 11.

> **Dica:** o pós-processamento leva de 30 minutos a 1 hora por peça — e não dá para apressar. A lavagem apressada deixa resina na peça; a secagem apressada deixa manchas brancas; a cura apressada deixa a peça mole. O tempo do pós-processamento é parte do tempo da impressão.

## 10.11 A lavagem: álcool, água e ultrassom

A lavagem tira a resina líquida da superfície da peça — e há três maneiras de fazer:

**Álcool isopropílico 99% (o padrão):**

- O mais eficaz: dissolve a resina rápido e evapora rápido.
- O procedimento: mergulhe a peça e agite por 2 a 3 minutos. Troque o álcool quando ele ficar turvo — o álcool sujo deixa resíduo na peça.
- O custo: o álcool é consumível — e o álcool sujo precisa ser tratado (seção 8.7).

**Álcool isopropílico 70%:**

- Funciona, mas demora mais — e deixa mais água na peça, o que pode causar manchas brancas na cura.
- Use só se não encontrar o de 99%.

**Resina lavável em água:**

- Algumas resinas são laváveis em água — e dispensam o álcool. A lavagem é com água corrente e uma escova macia.
- A desvantagem: a água não evapora tão rápido quanto o álcool — e a peça precisa secar por mais tempo antes de curar.

**Lavadora ultrassônica:**

- Um banho ultrassônico com álcool limpa melhor e mais rápido que a agitação manual — principalmente os detalhes e as cavidades.
- O cuidado: o ultrassom aquece o álcool — e o álcool quente é mais inflamável. Não deixe a lavadora ligada sem supervisão.

> **Dica:** faça a lavagem em dois banhos — o primeiro com álcool usado (para tirar o grosso) e o segundo com álcool limpo (para o acabamento). O álcool do segundo banho dura muito mais — e a peça sai mais limpa.

---

# Capítulo 11 — 20 problemas comuns, com causa e solução

## 11.1 A peça descolou da plataforma no meio da impressão

**Você vê:** a plataforma sobe limpa, ou a peça cai no tanque no meio da impressão. No tanque, uma "panqueca" de resina curada no filme.

**Causa provável:** base fraca — exposição da base curta, poucas camadas de base, plataforma mal nivelada ou suja, ou resina fria.

**Faça:** suba a exposição da base para 35 s a 40 s, suba as camadas de base para 3 ou 4, nivele a plataforma de novo, limpe a plataforma com álcool e aqueça a resina. Se a raft for pequena, aumente a área para 130%.

## 11.2 A impressão grudou no filme do tanque (FEP) e não na plataforma

**Você vê:** a primeira camada está no filme, não na plataforma. A plataforma sobe vazia desde o começo.

**Causa provável:** plataforma mal nivelada (longe demais do filme na primeira camada), exposição da base curta, ou filme velho e opaco.

**Faça:** nivele a plataforma seguindo o manual da impressora (o papel de nivelamento deve sair com resistência, não solto). Suba a exposição da base. Se o filme estiver opaco ou marcado, troque o FEP — um filme velho segura a resina com mais força que a plataforma.

## 11.3 Camadas separando (delaminação)

**Você vê:** a peça se divide em folhas, como um folhado. As camadas se separam com a unha.

**Causa provável:** exposição curta demais, resina fria, ou a plataforma subindo rápido demais para a resina acompanhar.

**Faça:** suba a exposição em 0,2 s a 0,5 s, aqueça a resina para acima de 20 °C e aumente o tempo de descanso após a descida (Rest Time After Retract) para 1,0 s.

## 11.4 Detalhes finos sumindo ou quebrando na lavagem

**Você vê:** pinos, textos e relevos finos não formam, ou quebram ao tirar os suportes.

**Causa provável:** exposição curta — a resina dos detalhes não curou o bastante para ter resistência.

**Faça:** suba a exposição em 0,2 s. Se os detalhes forem muito finos (menos de 0,3 mm), eles podem estar abaixo do limite da impressora — engrosse o detalhe no modelo.

## 11.5 Furos fechando e detalhes engrossando

**Você vê:** os furos do modelo saem menores que o desenho, ou fechados; os relevos saem mais grossos.

**Causa provável:** exposição longa demais — a luz cura além do pixel, "vazando" para os lados.

**Faça:** desça a exposição em 0,2 s e repita o teste de calibração (Capítulo 7). Se o problema persistir só nos furos pequenos, ligue o antisserrilhamento (Capítulo 6).

## 11.6 Linha visível na altura da base

**Você vê:** uma linha horizontal na peça, na altura onde terminam as camadas de base.

**Causa provável:** a transição brusca entre a exposição da base (32 s) e a normal (2,5 s).

**Faça:** aumente as camadas de transição (Transition Layer Count) de 5 para 8 ou 10. A linha some quando a queda de exposição é gradual.

## 11.7 A peça rachou dias depois de pronta

**Você vê:** trincas aparecendo na peça pronta, dias depois da impressão — às vezes com resina líquida vazando.

**Causa provável:** cavidade fechada com resina líquida presa dentro (Capítulo 5), ou cura incompleta.

**Faça:** para a peça atual, não há conserto — descarte com cuidado (é resíduo químico). Para as próximas: escave com furos de drenagem em pontos opostos, lave bem por dentro (injete álcool pelos furos) e cure por mais tempo.

## 11.8 Marcas grandes dos suportes na peça

**Você vê:** crateras ou calombos onde os suportes tocavam a peça.

**Causa provável:** ponta de suporte grossa demais (preset Heavy onde bastava o Light) ou contato profundo demais.

**Faça:** use o preset Light para peças pequenas, reduza a profundidade do contato (Contact Depth) e remova os suportes antes da cura final — a resina mole solta mais fácil. Lixe as marcas com lixa d'água 400 e depois 1000.

## 11.9 Suportes que não seguram: a peça cai no meio da impressão

**Você vê:** a peça (ou parte dela) se solta dos suportes e cai no tanque, enquanto os suportes continuam na plataforma.

**Causa provável:** suportes fracos demais para o peso — preset Light numa peça pesada, poucos suportes, ou ponta de contato rasa.

**Faça:** suba para o preset Middle ou Heavy, adicione suportes manuais nas ilhas e nas bordas, e aumente a profundidade do contato. Se a peça for grande, divida a impressão em partes menores.

## 11.10 A peça sai torta ou deformada

**Você vê:** a peça sai inclinada, com uma lateral mais alta que a outra, ou com uma curvatura que não existe no modelo.

**Causa provável:** sucção — uma área grande de resina curando de uma vez puxa a peça para um lado — ou a plataforma mal nivelada.

**Faça:** incline mais o modelo (Capítulo 3), para reduzir a área por camada. Nivele a plataforma. Se a deformação for sempre no mesmo lugar, o problema pode ser o filme do tanque tensionado de forma desigual — troque o FEP.

## 11.11 O arquivo .ctb não aparece na impressora

**Você vê:** o pendrive está na impressora, mas o arquivo não aparece na lista.

**Causa provável:** formato errado (a impressora espera `.ctb` e o arquivo é `.goo`, ou vice-versa), pendrive em formato errado (NTFS em vez de FAT32), ou nome de arquivo muito longo.

**Faça:** confirme o formato que a sua impressora lê (Mars 5 Ultra: `.ctb`), formate o pendrive em FAT32 e use nomes curtos, sem acentos nem caracteres especiais.

## 11.12 O CHITUBOX fecha sozinho ao abrir ou ao fatiar

**Você vê:** o programa fecha sem mensagem de erro, ou congela na abertura.

**Causa provável:** problema de renderização (placa de vídeo ou driver) ou falta de memória.

**Faça:** no Settings, marque Graphics Card em modo Backwards Compatible e baixe o Graphics Quality para 1. Feche outros programas antes de fatiar. No Linux, rode com renderização por software se a placa não tiver driver adequado.

## 11.13 O painel de Slice Settings abre preto ou vazio

**Você vê:** ao clicar em Slice Settings, o painel abre escuro, sem os campos.

**Causa provável:** a janela do programa está estreita demais para o painel renderizar.

**Faça:** maximize a janela do programa e abra o Slice Settings de novo. Se persistir, feche o painel pelo X e reabra — o conteúdo aparece na segunda tentativa.

## 11.14 A File List aparece vazia depois da prévia

**Você vê:** ao voltar da prévia de fatiamento, a File List está vazia e as estatísticas zeradas.

**Causa provável:** o painel não se atualizou ao voltar da prévia — é um problema de interface, não de perda de dados.

**Faça:** clique em outro lugar da janela ou troque de aba no painel direito e volte. A lista se repopula sozinha. O modelo continua na cena — não reimporte nada.

## 11.15 A busca do Add Printer não encontra a impressora

**Você vê:** você digita o modelo da impressora na busca e a grade fica vazia.

**Causa provável:** a busca só casa com marcas, não com modelos.

**Faça:** apague a busca, expanda a marca (por exemplo, ELEGOO) e role a grade até encontrar o modelo. É assim que o assistente funciona na 2.3.1.

## 11.16 Resin Alliance e ChituManager pedem para instalar outro programa

**Você vê:** ao clicar em Resin Alliance ou ChituManager, aparece o diálogo "Install ChituManager".

**Causa provável:** as duas funções dependem do ChituManager, um programa separado que não vem instalado com o CHITUBOX.

**Faça:** clique em Cancel e continue fatiando normalmente — o ChituManager não é necessário para o fluxo deste guia. Se quiser gerenciar a impressora pela rede, baixe o ChituManager no site da Chitu e instale separadamente.

## 11.17 Standard Parts fica presa na tela de carregamento

**Você vê:** a janela de Standard Parts mostra "Make every creation easier!" e nunca carrega.

**Causa provável:** o conteúdo é carregado da web, e a rede (proxy, firewall ou servidor fora do ar) não entrega.

**Faça:** ignore — a Standard Parts não é necessária. Os modelos de exemplo do programa estão na pasta `bin/Resources/ExampleModel/` da instalação.

## 11.18 A resina não cura direito mesmo com a exposição certa

**Você vê:** a peça sai mole e pegajosa mesmo depois da cura UV, ou a impressão falha sempre no mesmo ponto.

**Causa provável:** resina vencida, contaminada ou mal homogeneizada; ou a garrafa ficou exposta à luz.

**Faça:** agite a garrafa antes de usar, confira a validade, e não misture resina velha com nova. Se a resina ficou exposta à luz (garrafa aberta ao sol, por exemplo), descarte — ela já começou a curar dentro da garrafa.

## 11.19 A peça gruda na plataforma e não sai

**Você vê:** depois da impressão, a base não descola da plataforma nem com a espátula.

**Causa provável:** exposição da base longa demais, ou muitas camadas de base.

**Faça:** desça a exposição da base para 28 s a 30 s, ou reduza as camadas de base para 2. Para soltar a peça atual, use a espátula de plástico com cuidado — nunca force com ferramenta de metal, que risca a plataforma.

## 11.20 O tempo estimado não bate com o tempo real

**Você vê:** o programa estima 1 hora e a impressão leva 1h30, ou vice-versa.

**Causa provável:** a estimativa do programa não conta os movimentos da plataforma (subida, descida e pausas) com precisão — só as exposições.

**Faça:** some 20% a 30% ao tempo estimado para planejar. A diferença é maior em impressões com muitas camadas (a pausa de cada camada acumula) e menor em impressões com poucas camadas.

---

## 11.21 O diagnóstico em 5 perguntas

Quando uma impressão falhar, não chute — responda estas cinco perguntas, em ordem:

1. **A peça descolou da plataforma ou ficou no tanque?** Se ficou no tanque, o problema é a base (exposição de base, nivelamento ou sucção). Se descolou no meio, o problema é a exposição ou os suportes.
2. **A falha é sempre no mesmo lugar?** Se sim, o problema é local (um suporte fraco, uma ilha). Se a falha muda de lugar, o problema é global (exposição, temperatura, resina).
3. **A primeira camada saiu certa?** Olhe a prévia: se a primeira camada está certa, o problema não é o modelo — é o processo.
4. **O que mudou desde a última impressão boa?** Resina nova? Temperatura diferente? FEP novo? A resposta está na mudança.
5. **A prévia mostrava o problema?** Se sim, a falha era previsível — e a lição é revisar a prévia. Se não, o problema está fora do programa (impressora, resina, ambiente).

## 11.22 Cinco problemas que parecem outros

**A peça sai com a superfície "grudenta" depois de curada.** Parece subcura — e é, mas por fora: a lavagem não tirou a resina da superfície. Lave de novo, com álcool limpo, e cure de novo. Se continuar grudenta, a resina é de baixa qualidade ou a cura é insuficiente.

**A peça sai com manchas brancas.** Parece mofo — e é resíduo de álcool com água. Seque a peça por mais tempo antes de curar (seção 7.5).

**A peça sai com a cor diferente da garrafa.** Parece erro de impressão — e é a exposição: a resina subexposta fica mais clara, a superexposta fica mais escura. Calibre (Capítulo 7).

**A impressão para no meio, sem erro.** Parece travamento do programa — e pode ser o pendrive: um pendrive com erro de escrita interrompe a leitura. Troque o pendrive e teste.

**A peça sai boa, mas a próxima, igual, sai ruim.** Parece sorte — e é a temperatura: a primeira impressão foi de manhã (frio) e a segunda, à tarde (calor) — ou o contrário. Anote a temperatura (seção 7.5) e calibre para a faixa em que você imprime.

## 11.23 A peça sai com a base torta

**Sintoma:** a base da peça (a raft ou a primeira camada) sai torta, inclinada ou com um lado mais grosso que o outro.

**Causa:** o nivelamento da plataforma está errado — um lado está mais perto da tela que o outro.

**Solução:** nivele a plataforma de novo (seção 10.7), apertando os parafusos em cruz, aos poucos. Se o problema persistir, confira se a plataforma está empenada — uma plataforma torta não nivela.

## 11.24 A impressão falha sempre na mesma altura

**Sintoma:** a peça imprime bem até uma certa altura e depois falha — sempre na mesma camada, em peças diferentes.

**Causa:** há um problema mecânico naquela altura: o eixo Z tem uma sujeira, uma folga ou um ponto de resistência — ou o filme do tanque tem uma marca naquela região.

**Solução:** limpe o eixo Z e confira o filme do tanque na altura correspondente. Se o filme tiver uma marca ou um furo, troque-o. Se o eixo tiver uma folga, ajuste conforme o manual da impressora.

## 11.25 A resina não cura no tanque

**Sintoma:** a resina no tanque continua líquida depois da impressão — nenhuma camada curou.

**Causa:** a tela LCD não está acendendo (tela queimada, cabo solto ou filme protetor ainda na tela) ou o arquivo `.ctb` está corrompido.

**Solução:** faça o teste de exposição da tela (o teste de LCD da impressora, no menu de configurações) — se a tela não acender, o problema é a tela. Se a tela acender, o problema é o arquivo: fatie de novo e salve com outro nome.

## 11.26 A peça sai com cheiro forte depois de curada

**Sintoma:** a peça, depois de lavada e curada, continua com cheiro forte de resina.

**Causa:** a peça não foi bem lavada por dentro (peça oca com resina presa) ou a cura foi insuficiente.

**Solução:** lave de novo, injetando álcool na cavidade (seção 5.5), seque e cure de novo. Se o cheiro persistir, a peça tem uma cavidade fechada com resina dentro — fure um dreno (se possível) ou descarte a peça.

## 11.27 A impressora faz barulho estranho durante a impressão

**Sintoma:** um estalo, um rangido ou um barulho de atrito durante a subida ou a descida da plataforma.

**Causa:** o eixo Z precisa de lubrificação, ou há resina curada no eixo — ou a plataforma está batendo no tanque.

**Solução:** pare a impressão, limpe o eixo Z e lubrifique conforme o manual da impressora. Se o barulho persistir, confira se a plataforma está batendo no tanque — o nivelamento pode estar errado (a plataforma desce demais).

## 11.28 A peça sai com a cor errada

**Sintoma:** a peça curada tem uma cor diferente da resina da garrafa — mais clara, mais escura ou amarelada.

**Causa:** a exposição (seção 6.10) ou a cura (seção 8.8). A subexposição deixa a peça mais clara; a superexposição, mais escura; a supercura amarela a peça.

**Solução:** calibre a exposição (Capítulo 7) e cure pelo tempo da tabela (seção 8.8) — não o dobro. Se a cor continuar errada, a resina pode estar vencida ou contaminada: teste com uma garrafa nova.

## 11.29 O suporte quebra durante a impressão

**Sintoma:** um suporte quebra no meio da impressão — e a parte da peça que ele segurava cai no tanque.

**Causa:** o suporte é fino demais para o peso que segura, ou o preset é leve demais para a peça, ou o suporte está muito longe do ponto que deveria segurar.

**Solução:** suba o preset (Light → Middle → Heavy) ou engrosse o suporte à mão (tecla E, no modo de edição). Se o suporte quebrou na base, o problema é o boss ou a raft — confira se a raft está completa na prévia. Se o suporte quebrou no meio, o problema é o diâmetro do meio — suba o preset ou coloque um segundo suporte ao lado.

## 12.1 Onde a resina vai parar

Numa impressão típica, a resina vai para quatro lugares: a peça, os suportes, a raft e o desperdício (a resina que fica na peça e no tanque depois da impressão). Os suportes e a raft costumam representar 20% a 40% do total — é ali que a economia mora.

> **Exemplo — o cubo com suportes:** o cubo maciço tem 8,00 ml; com suportes, 10,13 ml — 2,13 ml (21%) são suportes. Escavado, o cubo tem 4,69 ml de peça e 2,13 ml de suportes — os suportes passam a ser 31% do total. Escavar sem otimizar os suportes é encher um balde furado.

## 12.2 As cinco economias que funcionam

1. **Escave peças grandes** (Capítulo 5). É a maior economia isolada — 40% a 60% numa peça grande. Com furos de drenagem, sempre.
2. **Use suportes leves onde bastam.** O preset Light usa menos resina que o Middle, e o Middle menos que o Heavy. Não use Heavy por precaução — use quando a peça pedir.
3. **Oriente para minimizar suportes.** Uma peça bem orientada precisa de menos suportes — e menos suportes é menos resina e menos marcas. Gire a peça até as ilhas serem poucas e pequenas.
4. **Aproveite a plataforma.** Imprimir quatro peças de uma vez gasta menos resina por peça que imprimir uma de cada vez — a raft e os tempos de base se diluem. Mas não lote peças diferentes sem pensar: se uma falhar, todas falham.
5. **Reaproveite a resina do tanque.** A resina que sobra no tanque pode voltar para a garrafa (filtrada, com um filtro de papel ou de malha fina) ou ficar no tanque para a próxima impressão — desde que não fique exposta à luz por dias. Filtre sempre: um pedaço de suporte curado no tanque vira um defeito na próxima impressão.

## 12.3 As economias que não funcionam

- **Diminuir a exposição para gastar menos resina.** A exposição não muda o volume — só a qualidade. Peça subexposta é peça perdida, e peça perdida é resina jogada fora.
- **Escavar com parede fina demais.** Uma parede de 0,8 mm economiza mais que uma de 1,2 mm — e quebra na lavagem. A economia vira prejuízo.
- **Tirar suportes para economizar.** Suporte que falta é peça que cai no tanque — e a resina da peça perdida é muito maior que a dos suportes economizados.
- **Reutilizar o álcool de lavagem para sempre.** O álcool saturado de resina deixa de limpar — e a peça sai pegajosa. Troque o álcool do segundo banho com frequência; o do primeiro banho dura mais.

> **Regra de ouro:** a economia de resina se mede por peça boa, não por mililitro. Uma peça que falha custa a resina inteira — e o tempo. O barato, em resina, é o que funciona na primeira vez.

## 12.4 O custo real de uma impressão falhada

Uma impressão que falha não custa só a resina da peça — custa a resina dos suportes e da raft, o álcool da lavagem, o tempo da impressão e o tempo do pós-processamento que não aconteceu. A conta, para uma peça de 50 ml:

| Item | Custo |
|---|---|
| Resina da peça (50 ml) | ~US$ 1,50 |
| Resina dos suportes e raft (15 ml) | ~US$ 0,45 |
| Álcool da lavagem (proporcional) | ~US$ 0,20 |
| Tempo de impressão (3 h) | 3 h perdidas |
| Tempo de preparo e limpeza | ~30 min |

Uma falha custa cerca de US$ 2,15 em material — e 3h30 de tempo. Dez falhas num mês são US$ 21,50 e 35 horas. É por isso que 2 minutos na prévia (Capítulo 9) e 10 minutos de calibração (Capítulo 7) são os investimentos mais rentáveis da impressão em resina: cada falha evitada paga dezenas de revisões.

## 12.5 Filtrar e reaproveitar a resina do tanque

A resina que sobra no tanque depois da impressão pode ser reutilizada — com um cuidado: ela pode conter pedaços de resina curada (de suportes quebrados, por exemplo), que viram defeitos na próxima impressão.

**O procedimento:**

1. **Retire a resina do tanque** com uma espátula de plástico ou despejando com cuidado num recipiente.
2. **Filtre** com um filtro de papel (filtro de café serve) ou uma malha fina (100 µm ou menos), direto para a garrafa ou para um recipiente limpo.
3. **Guarde** ao abrigo da luz, bem fechada. A resina filtrada dura tanto quanto a da garrafa — desde que não tenha sido contaminada.
4. **Não misture** resina filtrada de cores diferentes na mesma garrafa, a menos que a cor não importe para você — a mistura muda a cor e pode mudar a exposição.

> **Dica:** filtre a resina do tanque **sempre** depois de uma falha — é quando há mais pedaços curados soltos. Depois de uma impressão boa, uma filtragem rápida a cada 3 ou 4 impressões basta.

## 12.6 O que não vale a pena economizar

Algumas economias custam mais do que economizam:

- **Escavar demais.** Uma parede de 0,8 mm economiza 5 ml — e racha a peça. A economia some quando a peça quebra.
- **Suportes de menos.** Um suporte a menos economiza 0,2 ml — e uma ilha sem suporte perde a impressão inteira.
- **Resina barata sem calibrar.** Uma resina 20% mais barata que precisa de 20% mais exposição e falha duas vezes mais não é mais barata — é mais cara.
- **Pular a lavagem.** Lavar rápido economiza 2 minutos de álcool — e deixa resina na peça, que racha depois.
- **Não trocar o FEP.** Um FEP velho economiza o preço do filme — e perde impressões inteiras por descolamento.

> **Regra de ouro:** economize no que não afeta a qualidade — na orientação, na escavação bem feita, na reutilização do álcool. Nunca economize no que segura a peça: suportes, exposição de base e FEP.

## 12.7 A conta do litro: quanto custa imprimir

Para planejar, use esta conta: uma garrafa de 1 litro de resina padrão custa cerca de US$ 30 — ou seja, US$ 0,03 por mililitro. Uma miniatura de 10 ml custa US$ 0,30 de resina; uma peça de 50 ml, US$ 1,50; uma peça de 200 ml, US$ 6,00.

Some a resina dos suportes (10% a 30% do volume da peça) e a raft (cerca de 5 ml por impressão) — e você tem o custo real de material. O resto do custo é tempo e energia: a impressora consome pouco (menos que uma lâmpada), e o tempo é o seu.

> **Dica:** anote o custo de material de cada peça que você imprime. Depois de um mês, você sabe quanto custa o seu hobby — e, se vender peças, quanto cobrar.

## 12.8 O planejamento de um lote

Imprimir várias peças de uma vez é mais eficiente que imprimir uma por vez — mas o lote precisa de planejamento:

1. **Agrupe peças parecidas.** Peças com a mesma altura de camada e a mesma exposição podem ir juntas. Peças com exposições diferentes não — o lote usa uma exposição só.
2. **Coloque as peças altas no meio e as baixas nas bordas.** A plataforma sobe e desce por igual — mas as peças altas terminam depois, e as baixas ficam esperando. É normal: o lote termina quando a peça mais alta termina.
3. **Deixe espaço entre as peças.** O mínimo do Auto Layout é 5 mm — e é o mínimo por um motivo: as peças balançam durante o peeling, e duas peças próximas podem se tocar.
4. **Confira o volume total.** O tanque precisa ter resina suficiente para o lote inteiro — e mais uma margem. Um lote de 200 ml com 150 ml no tanque vai falhar no meio.
5. **Imprima o lote de teste primeiro.** Se o lote tem uma peça nova, imprima a peça nova sozinha antes de colocá-la no lote. Uma peça que falha no meio do lote pode arrastar as outras.

> **Dica:** o lote ideal tem de 3 a 6 peças, todas com a mesma altura aproximada. Mais que isso, o risco de uma falha arrastar as outras cresce — e o tempo de preparo (orientar e suportar cada uma) cresce junto.

## 12.9 A resina do tanque: quanto deixar

O tanque precisa ter resina suficiente para a impressão inteira — e a conta é simples: o volume da peça + o volume dos suportes e da raft + uma margem de segurança.

**A regra prática:**

- **Peça de até 50 ml:** deixe pelo menos 100 ml no tanque.
- **Peça de 50 a 150 ml:** deixe pelo menos o volume da peça + 50 ml.
- **Peça de mais de 150 ml:** encha o tanque até a marca máxima — e confira no meio da impressão.

**O erro comum:** deixar pouca resina no tanque e a impressão falhar no meio, quando a resina acaba. A peça para de crescer — e o resto das camadas cura no ar. A impressão está perdida.

> **Dica:** confira o nível do tanque antes de cada impressão — e, numa impressão longa (mais de 4 horas), confira no meio. Cinco segundos de verificação evitam uma impressão perdida por falta de resina.

---

# Capítulo 13 — Projetos: 11 peças para imprimir e aprender

## 13.1 Como usar este capítulo

Cada projeto é um exercício completo: importar, orientar, suportar, escavar (quando fizer sentido), fatiar e imprimir. Faça na ordem — cada um ensina uma habilidade que o seguinte usa. Os modelos citados são os de exemplo que acompanham o programa e modelos comuns de calibração, disponíveis em repositórios de modelos 3D gratuitos.

## 13.2 Projeto 1 — O cubo de calibração (20 mm)

O primeiro. Importe o `20x20x20.stl`, não gire, não escave, não coloque suportes. Fatie com o perfil padrão e imprima. Meça o cubo com um paquímetro: 20,00 mm em X, Y e Z significa que a impressora, a exposição e a escala estão certas. Se medir 19,8 mm, a resina encolheu — anote e compense (Capítulo 6). Se medir 20,3 mm, a exposição está longa.

**Passo a passo:**

1. `Ctrl+O` e escolha o `20x20x20.stl` de exemplo.
2. Confira na barra de status: 400 camadas, 8,00 ml, 0h43m43s.
3. Clique em Slice Settings e confirme: 0,05 mm, 2,5 s, 32 s, 2 camadas de base.
4. Clique em Slice, revise a prévia (a primeira camada deve mostrar o quadrado cheio da base do cubo) e salve o `.ctb`.
5. Imprima, lave, cure e meça.

**O que aprender:** o fluxo completo, sem nenhuma variável — se o cubo sair errado, o problema é a impressora ou a exposição, não a orientação nem os suportes.

## 13.3 Projeto 2 — O cubo inclinado

O mesmo cubo, girado 35° no eixo X. Coloque suportes com o Auto Support (Middle, +All) e imprima. Compare com o Projeto 1: a face que ficou para cima deve sair lisa; a face que ficou para baixo, marcada pelos suportes. É a sua primeira lição de orientação.

**Passo a passo:**

1. Importe o cubo e selecione-o.
2. `Ctrl+R`, digite 35 no campo X e confirme — o cubo fica em pé sobre um canto, como um diamante.
3. Confira: 557 camadas, 0h57m06s.
4. Abra a aba de suportes, escolha o preset Middle e clique em Auto Support (+All).
5. Confira: 10,13 ml, 1h0m09s. Gire a câmera e veja os suportes sob o cubo e a raft Skate.
6. Fatie, rode o Detect Islands (deve dar 0 ilhas com suporte) e salve.

**O que aprender:** a inclinação custa tempo e resina — e paga em qualidade e em segurança. A face de cima sai lisa porque não tem suportes; a de baixo sai marcada porque tem.

## 13.4 Projeto 3 — A esfera (30 mm)

Importe a `Sphere.stl` de exemplo. Uma esfera não tem face plana para apoiar — ela precisa de suportes embaixo e de uma orientação que minimize a área de contato. Gire levemente (15° em X) e use o Auto Support. O desafio é tirar os suportes sem deixar marcas visíveis na curva.

**Passo a passo:**

1. Importe a esfera e gire 15° em X.
2. Auto Support (Middle, +All) — os suportes vão se concentrar na parte de baixo da esfera.
3. Fatie e confira a prévia: a primeira camada deve mostrar só os pés dos suportes, e a esfera deve "nascer" aos poucos, camada por camada.
4. Imprima, lave e remova os suportes antes da cura (a curva marca fácil depois de dura).
5. Lixe as marcas com lixa d'água 1000 e uma demão de primer.

**O que aprender:** superfícies curvas mostram as marcas dos suportes mais que superfícies planas — e a orientação decide onde as marcas ficam. Numa esfera, não há lugar para esconder: o objetivo é minimizar, não eliminar.

## 13.5 Projeto 4 — O cilindro oco

Importe o `Cylinder.stl` e escave com parede de 1,5 mm. Fure dois drenos: um na base e um no topo. Imprima em pé. Depois da lavagem, verifique se saiu resina pelos furos — se não saiu, os furos não abriram.

**Passo a passo:**

1. Importe o cilindro e escave (Hollow, parede 1,5 mm, Start).
2. Dig Hole: diâmetro 3 mm, profundidade 8 mm. Fure um dreno na base (a face que fica na plataforma) e outro no topo.
3. Suportes: Auto Support (Middle) — o cilindro em pé precisa de poucos suportes, só na borda inferior.
4. Fatie e confira a prévia: na camada do meio, o cilindro deve aparecer como um anel (a parede), com os dois furos visíveis como círculos escuros.
5. Imprima, lave injetando álcool pelos furos (seção 5.5) e cure.

**O que aprender:** a escavação e os drenos funcionam juntos — um sem o outro é pior que nenhum dos dois. E a prévia mostra se os furos abriram de verdade.

## 13.6 Projeto 5 — A miniatura (um busto)

Baixe um busto de miniatura (30 mm a 50 mm de altura). Oriente com a face para cima e inclinado 30° para trás, para os suportes ficarem nas costas. Use o preset Light. Este projeto ensina a orientar pensando em onde as marcas vão ficar.

**Passo a passo:**

1. Importe o busto e gire 30° para trás (em X), com a face voltada para cima.
2. Auto Support (Light, +All) — os suportes vão para as costas, o queixo e a base do busto.
3. Confira a prévia: nenhuma ilha na face. Se houver um suporte na testa ou no nariz, remova à mão (tecla D) e coloque outro num lugar escondido (tecla A).
4. Imprima, remova os suportes antes da cura e lixe com cuidado — o rosto é a parte mais visível.

**O que aprender:** a orientação é uma decisão estética, não só técnica. A mesma peça, orientada de dois jeitos, tem as marcas em lugares diferentes — e a diferença entre uma miniatura boa e uma ruim é onde as marcas ficaram.

## 13.7 Projeto 6 — A peça com furo passante

Uma peça com um furo horizontal (um suporte de cabo, por exemplo). O desafio é o furo: com exposição longa, ele fecha; com exposição curta, ele fica oval. Calibre a exposição (Capítulo 7) até o furo medir o diâmetro do modelo.

**Passo a passo:**

1. Importe a peça e imprima com a exposição do perfil (2,5 s).
2. Meça o furo com um paquímetro (ou teste com o cabo que vai passar por ele).
3. Se o furo estiver menor que o modelo, desça a exposição em 0,2 s e imprima de novo.
4. Repita até o furo medir o diâmetro certo — essa é a sua exposição calibrada para esta resina.

**O que aprender:** o furo é o melhor medidor de exposição que existe — melhor que qualquer peça de calibração comprada. Um furo que mede certo significa que a exposição está certa.

## 13.8 Projeto 7 — Quatro peças de uma vez

Copie o cubo (ou outra peça pequena) três vezes com o Copy e organize com o Auto Layout. Imprima as quatro juntas. O desafio é a consistência: as quatro devem sair iguais. Se uma falhar e as outras não, o problema é local — um suporte fraco ou uma ilha sem apoio.

**Passo a passo:**

1. Importe o cubo, oriente (35° em X) e coloque os suportes.
2. Copy: Number 3, Apply. Auto Layout: Center.
3. Confira a cena: quatro cubos em fileira, sem colisão (o Collision Detector desligado).
4. Fatie e imprima. Meça os quatro cubos depois de curados.

**O que aprender:** a impressão em lote dilui o tempo de base e de raft por peça — e testa a consistência da impressora. Se os quatro saírem iguais, a impressora está calibrada; se um sair diferente, o problema é local.

## 13.9 Projeto 8 — A peça grande e oca

Uma peça de mais de 60 mm (um vaso, um elmo, uma caixa). Escave com parede de 2,0 mm, fure drenos em pontos opostos e use o preset Heavy nos suportes. Este projeto ensina a economia de resina (Capítulo 12) na prática: compare o volume antes e depois de escavar.

**Passo a passo:**

1. Importe a peça e anote o volume maciço (por exemplo, 120 ml).
2. Escave (parede 2,0 mm) e anote o volume oco (por exemplo, 55 ml) — a economia é de 54%.
3. Fure dois drenos de 4 mm em pontos opostos.
4. Suportes Heavy, Auto Support (+All).
5. Fatie, imprima, lave injetando álcool e cure girando a peça.

**O que aprender:** numa peça grande, a escavação é a diferença entre uma impressão viável e uma inviável — 120 ml de resina é o dobro do custo e o dobro do peso. E o preset Heavy existe para isso: peças grandes precisam de ancoragem forte.

## 13.10 Projeto 9 — A peça com texto em relevo

Uma plaquinha com texto em relevo de 1 mm de altura. O desafio é a legibilidade: com exposição longa, o texto borra; com exposição curta, o texto some. Use o antisserrilhamento desligado e calibre a exposição até o texto ficar nítido.

**Passo a passo:**

1. Importe a plaquinha e imprima deitada (o texto para cima), sem inclinar — o texto precisa de uma superfície plana.
2. Imprima com a exposição do perfil e leia o texto depois de curado.
3. Se o texto estiver borrado, desça a exposição em 0,2 s; se estiver falhado, suba em 0,2 s.
4. Repita até o texto ficar legível a olho nu.

**O que aprender:** o texto é o detalhe mais sensível à exposição — ele é o primeiro a sumir e o primeiro a borrar. Uma plaquinha com texto é um teste de calibração melhor que muitos modelos de teste vendidos por aí.

## 13.11 Projeto 10 — A peça funcional (engrenagem)

Uma engrenagem de 30 mm de diâmetro. Não escave (peças funcionais são maciças), use o preset Middle e imprima com a face dos dentes para cima. Depois de curada, teste o encaixe: se a engrenagem não girar, meça e compense o encolhimento (Capítulo 6).

**Passo a passo:**

1. Importe a engrenagem e imprima maciça, com os dentes para cima.
2. Depois de curada, meça o diâmetro externo e o diâmetro do furo central.
3. Teste o encaixe com a peça correspondente. Se estiver apertado, meça o erro e ligue o Shrinkage Compensation com o percentual correspondente.
4. Imprima de novo e teste outra vez.

**O que aprender:** peças funcionais têm tolerância — e a tolerância se mede, não se adivinha. A engrenagem que não gira é um problema de medida, não de sorte.

## 13.12 Projeto 11 — A sua peça

Escolha uma peça que você quer de verdade — um suporte para o seu equipamento, uma miniatura do seu jogo, uma reposição para alguma coisa quebrada. Aplique tudo: orientação pensando nas marcas, suportes no mínimo necessário, escavação se for grande, calibração da exposição. Se ela sair boa na primeira vez, você aprendeu. Se não sair, volte ao Capítulo 11, descubra o que falhou e tente de novo — é assim que se aprende impressão em resina.

**Passo a passo:**

1. Escolha a peça e defina o que é "boa" antes de imprimir: as medidas, as faces visíveis, o encaixe.
2. Faça o fluxo completo — orientar, escavar (se for grande), suportar, fatiar, revisar a prévia, salvar.
3. Imprima, lave, cure e avalie contra o que você definiu no passo 1.
4. Se algo falhou, volte ao Capítulo 11 e identifique o problema pelo sintoma. Corrija uma coisa por vez e imprima de novo.

**O que aprender:** tudo — e, principalmente, que a impressão em resina é um processo, não um botão. Quem domina o processo imprime qualquer peça; quem só aperta o botão imprime só as fáceis.

## 13.13 O que imprimir depois

Depois dos 11 projetos, o caminho continua — e estas são as próximas fronteiras, em ordem de dificuldade:

1. **Peças com encaixes móveis** (dobradiças, engrenagens que giram): pedem tolerância medida e calibração fina.
2. **Peças grandes em partes** (um elmo em quatro partes): pedem planejamento de encaixe e de orientação por parte.
3. **Moldes para fundição** (resina castável): pedem outro tipo de resina e outro processo — mas o fatiamento é o mesmo.
4. **Peças transparentes** (lentes, janelas): pedem resina transparente, calibração cuidadosa e polimento.
5. **Suas próprias modelagens** (Blender, Fusion 360): o passo final — desenhar o que você quer, em vez de baixar o que existe.

> **Dica:** o aprendizado não termina neste guia — ele começa. Cada peça nova ensina uma coisa, e cada falha ensina duas. Guarde as peças que falharam: elas são o seu arquivo de lições.

---

# Apêndice A — Os parâmetros do CHITUBOX explicados um a um

Os valores abaixo são os do perfil da Elegoo Mars 5 Ultra com resina "normal" no CHITUBOX Basic 2.3.1, lidos na tela do Slice Settings e no arquivo de perfil da impressora. Os parâmetros que aparecem na tela estão marcados como "na tela"; os que só existem no arquivo de perfil estão marcados como "no perfil" — e, onde a tela e o arquivo divergem, o texto avisa.

## A.1 Máquina e resina

### Machine Type

**O que é:** o modelo da impressora. **Quando mexer:** nunca — troque de impressora no assistente Add Printer. **Valor inicial:** ELEGOO Mars 5 Ultra. **Exemplo:** se você trocar para uma Saturn, o perfil inteiro muda — resolução, tamanho e exposição.

### Resolution (X / Y)

**O que é:** a resolução da tela LCD, em pixels. **Quando mexer:** nunca — é o hardware da impressora. **Valor inicial:** 8520 px / 4320 px. **Exemplo:** 8520 px em 153,360 mm dá um pixel de ~18 µm.

### Size (X / Y / Z)

**O que é:** o volume de impressão, em milímetros. **Quando mexer:** nunca — é o hardware. **Valor inicial:** 153,360 / 77,760 / 165,000 mm. **Exemplo:** uma peça com mais de 165 mm de altura não cabe na Mars 5 Ultra.

### Mirror

**O que é:** o espelhamento da imagem projetada. **Quando mexer:** nunca — vem do perfil. **Valor inicial:** `LCD_mirror`. **Exemplo:** se a impressão sair espelhada, o perfil está errado — troque o perfil, não o campo.

### Resin Density

**O que é:** a densidade da resina, em g/ml. **Quando mexer:** quando trocar de resina — cada resina tem a sua densidade. **Valor inicial:** 1,100 g/ml (na tela). **Exemplo:** uma resina com densidade 1,05 g/ml pesa menos por ml — as estimativas de peso mudam.

### Resin Cost

**O que é:** o custo da resina, em $/Kg. **Quando mexer:** quando o preço da sua resina mudar — só afeta a estimativa de preço. **Valor inicial:** 30,000 $/Kg (na tela). **Exemplo:** se o quilo da sua resina custa R$ 200, converta para dólares e informe — a estimativa passa a fazer sentido.

## A.2 Impressão (Print)

### Layer Height

**O que é:** a altura de cada camada, em mm. **Quando mexer:** para trocar resolução por velocidade. **Valor inicial:** 0,050 mm (na tela). **Exemplo:** um cubo de 20 mm tem 400 camadas a 0,05 mm e 200 a 0,1 mm — metade do tempo, metade da resolução vertical.

### Bottom Layer Count

**O que é:** quantas camadas formam a base. **Quando mexer:** se a peça descolar da plataforma. **Valor inicial:** 2 (na tela). **Exemplo:** suba para 3 ou 4 antes de aumentar a exposição da base.

### Exposure Time

**O que é:** o tempo de exposição das camadas normais, em segundos. **Quando mexer:** sempre que trocar de resina — calibre (Capítulo 7). **Valor inicial:** 2,500 s (na tela). **Exemplo:** 2,5 s é o ponto de partida da tabela da Elegoo para resina padrão; a sua garrafa pode pedir 2,2 s ou 2,8 s.

### Bottom Exposure Time

**O que é:** o tempo de exposição das camadas de base, em segundos. **Quando mexer:** se a base descolar ou grudar demais. **Valor inicial:** 32,000 s (na tela). **Exemplo:** 32 s é mais de dez vezes a exposição normal — é o que segura a peça na plataforma.

### Transition Layer Count

**O que é:** quantas camadas fazem a transição entre a base e as camadas normais. **Quando mexer:** se aparecer uma linha na altura da base. **Valor inicial:** 5 (na tela). **Exemplo:** suba para 8 ou 10 para suavizar a linha.

### Transition Type

**O que é:** como a exposição cai durante a transição. **Quando mexer:** raramente — o linear serve para quase tudo. **Valor inicial:** Linear (na tela). **Exemplo:** o tipo linear cai a mesma quantidade por camada (4,92 s, no padrão).

### Transition Layer Interval Time Difference

**O que é:** o passo da queda de exposição entre as camadas de transição, em segundos. **Quando mexer:** junto com o número de camadas de transição. **Valor inicial:** 4,92 s (na tela). **Exemplo:** (32 − 2,5) / 6 ≈ 4,92 s — é a conta da transição linear em 5 camadas mais a primeira normal.

### Waiting Mode During Printing

**O que é:** o modo de espera entre os movimentos da plataforma. **Quando mexer:** raramente. **Valor inicial:** Resting time (na tela). **Exemplo:** o modo "Resting time" pausa a plataforma nos tempos definidos abaixo.

### Rest Time Before Release

**O que é:** a pausa antes de descolar a camada do filme, em segundos. **Quando mexer:** se a camada descolar com dificuldade. **Valor inicial:** 0,000 s (na tela). **Exemplo:** 0 s é o padrão — a plataforma começa a subir imediatamente.

### Rest Time After Release

**O que é:** a pausa depois de descolar, em segundos. **Quando mexer:** se a resina não tiver tempo de voltar para baixo da peça. **Valor inicial:** 0,000 s (na tela). **Exemplo:** em resinas viscosas, suba para 0,5 s.

### Rest Time After Retract

**O que é:** a pausa depois que a plataforma desce para a próxima camada, em segundos. **Quando mexer:** se aparecerem bolhas ou falhas nas camadas. **Valor inicial:** 0,500 s (na tela). **Exemplo:** 1,0 s em resinas viscosas; 0,5 s basta para resinas fluidas.

### Light-off Delay / Bottom Light-off Delay

**O que é:** o atraso antes de acender a luz, em segundos (no perfil). **Quando mexer:** raramente. **Valor inicial:** 0,0 s / 0,0 s (no perfil). **Exemplo:** um atraso maior dá mais tempo para a resina se assentar antes da exposição.

### Bottom Lift Distance / Lift Distance (no perfil)

**O que é:** a distância de elevação da plataforma, em mm (no perfil). **Quando mexer:** não há campo na tela para a Mars 5 Ultra na 2.3.1 — o valor do perfil (0,05 mm) é um marcador interno, não a elevação real. **Valor inicial:** 0,05 mm (no perfil). **Exemplo:** não use esse número para calcular nada — a elevação real é controlada pelo firmware da impressora.

### Lift Speed / Retract Speed (no perfil)

**O que é:** as velocidades de subida e descida, em mm/min (no perfil). **Quando mexer:** não há campo na tela para a Mars 5 Ultra na 2.3.1 — o valor do perfil (0,05 mm/min) é um marcador interno. **Valor inicial:** 0,05 mm/min (no perfil). **Exemplo:** idem — não use esse número; a velocidade real é do firmware.

## A.3 Avançado (Advance)

### Bottom Light PWM / Light PWM

**O que é:** a potência da luz UV, de 0 a 255. **Quando mexer:** se a resina for muito sensível. **Valor inicial:** 255 / 255 (na tela). **Exemplo:** 255 é o máximo — reduza só se a resina curar rápido demais e entupir os detalhes.

### Picture Grayscale

**O que é:** o nível de cinza da imagem projetada, de 0 a 255. **Quando mexer:** raramente. **Valor inicial:** 255 (na tela). **Exemplo:** 255 é branco total — a imagem usa toda a faixa.

### Anti-aliasing

**O que é:** a suavização das bordas dos pixels. **Quando mexer:** para suavizar curvas em miniaturas. **Valor inicial:** None (na tela; o perfil marca True internamente, mas a tela mostra None — vale o que está na tela). **Exemplo:** com antisserrilhamento, as bordas curvas saem mais lisas e os detalhes finos perdem um pouco de nitidez.

### Shrinkage Compensation

**O que é:** a compensação do encolhimento da resina, em porcentagem. **Quando mexer:** se as peças saírem sistematicamente menores que o modelo. **Valor inicial:** desligado; 100% nos três eixos (no perfil). **Exemplo:** meça um cubo de calibração: se sair 19,8 mm, ligue a compensação em 101%.

### Tolerance Compensation / Bottom Tolerance Compensation

**O que é:** a compensação de tolerância dimensional, geral e na base. **Quando mexer:** se os encaixes saírem apertados ou folgados de forma sistemática. **Valor inicial:** desligado (na tela). **Exemplo:** uma rosca que não entra pode precisar de 0,1 mm de compensação — meça antes de mexer.

### Print Time Compensation

**O que é:** a compensação do tempo de impressão. **Quando mexer:** raramente. **Valor inicial:** desligado (na tela). **Exemplo:** não afeta a peça — só a estimativa de tempo.

### Mask

**O que é:** a máscara de exposição. **Quando mexer:** nunca, na Mars 5 Ultra. **Valor inicial:** desligado (na tela). **Exemplo:** a máscara só faz sentido em impressoras que pedem imagem de máscara.

### Edge Width / Edge Exposure

**O que é:** a largura e a exposição da borda da imagem (no perfil). **Quando mexer:** raramente. **Valor inicial:** 0,0 mm / 4,0 s (no perfil). **Exemplo:** a borda com exposição própria reduz o vazamento de luz nas laterais.

## A.4 Suportes

### Contact Diameter (Tip Diameter)

**O que é:** o diâmetro da ponta do suporte que toca o modelo, em mm. **Quando mexer:** para trocar a marca que o suporte deixa. **Valor inicial:** 1,00 mm (Middle, na tela); 0,5 mm (Light) / 0,8 mm (Heavy) no perfil. **Exemplo:** ponta fina (0,5 mm) deixa marca pequena e segura pouco; ponta grossa (1,0 mm) segura bem e marca mais.

### Contact Depth

**O que é:** o quanto a ponta penetra no modelo, em mm. **Quando mexer:** se os suportes soltarem ou marcarem demais. **Valor inicial:** 0,60 mm (Middle, na tela); 0,3 mm (Light) / 0,4 mm (Heavy) no perfil. **Exemplo:** contato raso solta fácil e marca pouco; contato fundo segura bem e deixa cratera.

### Tip Upper / Tip Down Diameter

**O que é:** os diâmetros da parte de cima e de baixo da ponta, em mm. **Quando mexer:** raramente — vêm do preset. **Valor inicial:** 0,60 / 1,50 (Middle, na tela). **Exemplo:** a ponta é um cone: fina onde toca o modelo, grossa onde encontra o corpo do suporte.

### Connection Length

**O que é:** o comprimento da conexão entre a ponta e o corpo do suporte, em mm. **Quando mexer:** raramente. **Valor inicial:** 3,00 mm (Middle, na tela). **Exemplo:** conexão longa afasta o corpo do suporte da peça — menos marca, mais balanço.

### Touch Shape / Connection Shape

**O que é:** o formato do ponto de contato e da conexão. **Quando mexer:** raramente. **Valor inicial:** Sphere / Cone (na tela). **Exemplo:** o contato esférico distribui a força; a conexão cônica é mais rígida que a cilíndrica.

### Raft Shape

**O que é:** o formato da base (raft) do suporte. **Quando mexer:** se a base descolar. **Valor inicial:** Skate (na tela). **Exemplo:** o Skate é uma base larga e fina que ancora o conjunto na plataforma.

### Touch Tip Distance

**O que é:** a distância mínima entre as pontas de suporte, em mm. **Quando mexer:** para adensar ou espaçar os suportes automáticos. **Valor inicial:** 4,00 mm (na tela). **Exemplo:** distância menor significa mais suportes — mais resina e mais marcas.

### Support Angle

**O que é:** o ângulo máximo que um suporte pode inclinar, em graus. **Quando mexer:** raramente. **Valor inicial:** 45,00° (na tela). **Exemplo:** suportes muito inclinados perdem força — o ângulo limite evita isso.

### Z Lift Height (in support mode)

**O que é:** a altura de elevação no modo de suportes, em mm. **Quando mexer:** raramente. **Valor inicial:** 5,000 mm (na tela). **Exemplo:** é a altura que a plataforma sobe para descolar a camada durante a impressão com suportes.

### Support Density

**O que é:** a densidade dos suportes automáticos, em porcentagem. **Quando mexer:** para adensar ou espaçar o suporte automático. **Valor inicial:** 50% (no perfil). **Exemplo:** na 2.3.1, o Basic usa a densidade em porcentagem — o Pro usa a distância média (Middle Distance) em mm.

### Middle Distance / Model Bottom Support Density

**O que é:** a distância entre os suportes do meio e a densidade de suportes na base do modelo. **Quando mexer:** para ajustar a sustentação da base. **Valor inicial:** 8,0 mm / 100% (no perfil). **Exemplo:** a base do modelo precisa de sustentação total — 100% é o padrão.

### Min Length / Min Connect Height

**O que é:** o comprimento mínimo de um suporte e a altura mínima de conexão, em mm. **Quando mexer:** raramente. **Valor inicial:** 5,0 mm / 3,0 mm (no perfil). **Exemplo:** suportes menores que o mínimo são descartados pelo gerador automático.

### Cross Width / Cross Diameter / Cross Spacing

**O que é:** a largura, o diâmetro e o espaçamento das travessas que ligam os suportes entre si. **Quando mexer:** raramente. **Valor inicial:** 4,0 mm / 0,8 mm / Z 2,0 mm e XY 30,0 mm (no perfil). **Exemplo:** as travessas transformam suportes isolados numa estrutura rígida.

## A.5 Escavação e drenos

### Wall Thickness

**O que é:** a espessura da parede da peça oca, em mm. **Quando mexer:** sempre que escavar. **Valor inicial:** 1,20 mm (na tela). **Exemplo:** 1,2 mm a 1,5 mm para peças decorativas; 2,0 mm a 3,0 mm para peças com esforço.

### Precision

**O que é:** a precisão do cálculo da cavidade. **Quando mexer:** raramente. **Valor inicial:** 0,2 (na tela). **Exemplo:** valores menores são mais precisos e mais lentos.

### Infill Structure / Infill Density

**O que é:** a estrutura interna de reforço e a sua densidade. **Quando mexer:** para reforçar peças ocas grandes. **Valor inicial:** None / 30% (na tela). **Exemplo:** a treliça interna reforça a peça ao custo de mais resina.

### Dig Hole Diameter / Depth

**O que é:** o diâmetro e a profundidade do furo de drenagem, em mm. **Quando mexer:** sempre que furar. **Valor inicial:** 3,00 mm / 8,0 mm (na tela). **Exemplo:** 3 mm serve para a maioria das peças; suba para 4 mm ou 5 mm em resinas viscosas.

### Retain Plug

**O que é:** manter o tampão — o disco retirado pelo furo — para fechar depois. **Quando mexer:** quando o furo ficar visível e você quiser fechá-lo após a lavagem. **Valor inicial:** desligado (na tela). **Exemplo:** o tampão é colado com resina e curado no lugar, fechando o furo sem deixar marca grande.

---

### Build Area Offset

- **Onde:** Machine
- **Padrão (Mars 5 Ultra):** desligado
- **O que faz:** desloca a origem da área de construção. Deixe desligado — um deslocamento errado corta a peça na borda da plataforma.

### Image Gray — faixa de cinza

- **Onde:** Print (interno do perfil)
- **Padrão:** faixa 95–255, meio 255
- **O que faz:** a imagem da camada não é preto e branco puro — há uma faixa de cinza intermediária que o programa usa para o antisserrilhamento e para os meios-tons. Na prática, não mexa: o valor vem do perfil da impressora.

### Boss — o reforço da base do suporte

- **Onde:** suporte, parâmetros gerais
- **Padrão:** altura 1,0 mm, diâmetro inferior 2,2 mm
- **O que faz:** o boss é um pequeno reforço cônico na base do suporte, onde ele encontra a raft. Ele evita que o suporte descole da raft no meio da impressão. Se os seus suportes descolam da raft, o boss é o primeiro suspeito — mas o valor padrão serve para a maioria dos casos.

### Middle Support Distance

- **Onde:** suporte, parâmetros gerais
- **Padrão:** 8,0 mm
- **O que faz:** a distância máxima entre dois suportes do meio. Se a peça tiver uma área grande sem suporte no meio, o programa coloca um suporte intermediário a cada 8 mm. Aumentar o valor deixa a peça com menos suportes (e mais risco de afundar no meio); diminuir deixa mais suportes (e mais marcas).

### Max Offset from Contact

- **Onde:** suporte, parâmetros gerais
- **Padrão:** 15,0 mm
- **O que faz:** a distância máxima que um suporte pode ficar do ponto de contato ideal. Um suporte muito longe do ponto que deveria segurar não segura nada — ele só gasta resina. Se o Auto Support colocar suportes longe demais da peça, este é o limite que ele respeita.

### Model Bottom Support Density

- **Onde:** suporte, parâmetros gerais
- **Padrão:** 100%
- **O que faz:** a densidade de suportes na parte inferior do modelo — a face que fica mais perto da plataforma. A 100%, a base é totalmente apoiada; abaixo disso, o programa deixa espaços. Não baixe: a base é a parte que mais precisa de apoio.

### Os três presets, lado a lado

| Parâmetro | Light (suporte[0]) | Middle (suporte[1]) | Heavy (suporte[2]) |
|---|---|---|---|
| Diâmetro da ponta | 0,5 mm | 1,0 mm | 0,8 mm |
| Profundidade de contato | 0,3 mm | 0,6 mm | 0,4 mm |
| Ponta superior | 0,3 mm | 0,6 mm | 0,4 mm |
| Ponta inferior | 0,8 mm | 1,5 mm | 1,2 mm |
| Comprimento de conexão | 2,0 mm | 3,0 mm | 2,0 mm |
| Diâmetro do meio (superior / inferior) | 0,8 / 1,0 mm | 1,5 / 2,5 mm | 1,2 / 2,0 mm |
| Diâmetro da base / espessura | 10,0 / 0,8 mm | 12,0 / 1,0 mm | 12,0 / 1,0 mm |
| Forma da raft | 0 | 1 (Skate) | 0 |

> **Nota:** os valores desta tabela vêm do arquivo de configuração do perfil da Mars 5 Ultra (`.cfgx`). Há uma divergência conhecida: na tela de suportes, o preset Heavy aparece destacado, mas os valores exibidos correspondem ao Middle. A tabela acima é a do arquivo — e é a referência para comparar os presets. Se você observar outro comportamento na sua instalação, confie no que a tela mostra no momento da edição.

# Apêndice B — Glossário

**Antisserrilhamento (Anti-aliasing):** a suavização das bordas dos pixels na imagem projetada. Com antisserrilhamento, os pixels da borda ficam em tons de cinza e a curva sai mais lisa; sem ele, a borda sai serrilhada.

**Base (Bottom layers):** as primeiras camadas da impressão, com exposição longa, que grudam a peça na plataforma. Na Mars 5 Ultra, são 2 camadas a 32 s.

**Build plate (plataforma):** a placa metálica onde a peça cresce, pendurada de cabeça para baixo. A base da impressão gruda nela.

**Cavidade (Cavity):** o interior oco de uma peça escavada. Uma cavidade fechada acumula resina líquida — o Cavity Detector avisa.

**ChituManager:** o programa de gerenciamento de impressoras da Chitu, distribuído separadamente. O CHITUBOX Basic pede para instalá-lo ao clicar em Resin Alliance ou ChituManager.

**Collision Detector:** o detector de colisão — marca em vermelho os modelos que se sobrepõem na plataforma.

**Cavity Detector:** o detector de cavidades — avisa quando um modelo oco tem uma cavidade fechada.

**CTB:** o formato de arquivo fatiado do CHITUBOX, aceito pela maioria das impressoras MSLA. Guarda as imagens de cada camada e os tempos de exposição.

**CTP:** o formato de projeto do CHITUBOX. Guarda modelos, orientação, suportes, escavação e parâmetros — mas não serve para imprimir.

**Cura (Curing):** a exposição da peça à luz UV depois da lavagem, para terminar de endurecer a resina. Sem cura, a peça fica mole e liberando monômeros.

**Delaminação:** a separação das camadas da peça, geralmente por exposição curta ou resina fria.

**Dig Hole:** a ferramenta de furos de drenagem — abre um furo na parede da peça oca para a resina escoar.

**Elevação (Lift):** o movimento de subida da plataforma a cada camada, para descolar a camada curada do filme do tanque.

**Exposição (Exposure Time):** o tempo que cada camada fica exposta à luz UV. A exposição normal da Mars 5 Ultra é 2,5 s; a da base, 32 s.

**FEP:** o filme transparente no fundo do tanque, por onde a luz UV passa. A camada curada descola dele a cada ciclo. Um filme riscado ou opaco estraga as impressões.

**GOO:** o formato de arquivo fatiado alternativo, usado por algumas impressoras. O CHITUBOX exporta `.goo` além de `.ctb`.

**Hollow:** a escavação — transformar uma peça maciça numa casca oca, para economizar resina.

**Ilha (Island):** uma parte do modelo que começa numa camada sem ligação com a camada anterior — fica flutuando e precisa de suporte. O Detect Islands lista as ilhas.

**Infill:** a estrutura interna de reforço de uma peça oca — uma treliça que ocupa parte da cavidade.

**LCD (tela):** a tela de cristal líquido embaixo do tanque, que projeta a imagem de cada camada em luz UV. A resolução da tela (8520 × 4320 px na Mars 5 Ultra) decide o detalhe mínimo no plano XY.

**Mirror:** o espelhamento da imagem projetada — uma característica do hardware, já configurada no perfil da impressora.

**MSLA:** Masked Stereolithography — a impressão em resina com tela LCD e luz UV. É o tipo da Mars 5 Ultra.

**Perfil (Profile):** o conjunto de parâmetros de uma impressora e uma resina — exposição, altura de camada, suportes e o resto.

**Pixel:** o menor ponto da tela LCD. Na Mars 5 Ultra, cada pixel tem ~18 µm — é o menor detalhe que a impressora reproduz no plano XY.

**Plataforma (Build plate):** veja "Build plate".

**Pré-via (Preview):** a tela de revisão do fatiamento, com a vista 3D, a imagem 2D da camada e a detecção de ilhas.

**PWM:** a potência da luz UV, de 0 a 255. 255 é o máximo.

**Raft:** a jangada — a base larga dos suportes, que ancora o conjunto na plataforma. O formato padrão é o Skate.

**Resina (Resin):** o material líquido fotopolimerizável, que cura com luz UV. A resina não curada irrita a pele e não pode ir para o ralo.

**Rest Time:** a pausa entre os movimentos da plataforma — antes de descolar, depois de descolar e depois de descer.

**Skate:** o formato de raft do CHITUBOX — uma base larga e fina, com área maior que a soma dos pilares.

**Slice (Fatiar):** gerar as imagens de cada camada a partir do modelo 3D — o passo que transforma o modelo no arquivo de impressão.

**Slice Settings:** a tela de parâmetros de fatiamento — Machine, Resin, Print e Advance.

**Suporte (Support):** o pilar de resina que segura uma parte do modelo que não toca na plataforma nem na camada anterior. Os presets são Light, Middle e Heavy.

**Transição (Transition layers):** as camadas entre a base e as camadas normais, em que a exposição cai aos poucos de 32 s para 2,5 s.

**Vat (tanque):** o recipiente com resina líquida, com o filme FEP no fundo e a tela LCD embaixo.

**Voxel:** o "pixel 3D" — um pixel da tela multiplicado pela altura da camada. É a menor unidade de resina que a impressora cura.

---

### Monômero

A unidade básica da resina líquida. O monômero é o que irrita a pele e o que a luz UV transforma em polímero (a peça sólida). A resina não curada é perigosa justamente porque é monômero livre; a peça curada é segura porque o monômero virou polímero.

### Polimerização

A reação química que transforma a resina líquida em sólida, ativada pela luz UV. A polimerização acontece na impressão (camada por camada) e continua na cura (o pós-processamento). Uma peça mal curada é uma peça com a polimerização incompleta — e ainda tem monômero livre dentro.

### Encolhimento (shrinkage)

A resina encolhe ao curar — tipicamente entre 1% e 3%, dependendo da resina. É por isso que peças funcionais saem menores que o modelo: o encolhimento é real e se compensa no Shrinkage Compensation (Capítulo 6).

### Tolerância

A diferença aceitável entre a medida do modelo e a medida da peça impressa. Uma peça com tolerância de 0,1 mm pode medir 0,1 mm a mais ou a menos e ainda servir. Peças decorativas aceitam tolerâncias grandes; peças funcionais (engrenagens, encaixes) pedem tolerâncias pequenas — e, portanto, calibração.

### Warping (empenamento)

A deformação da peça durante a impressão ou a cura, geralmente por encolhimento desigual. Peças planas e grandes empenam mais. A prevenção é a orientação (nunca deite uma peça grande) e a cura uniforme (gire a peça durante a cura).

### Elegoo Mars 5 Ultra

A impressora de referência deste guia: MSLA de 9K (8520×4320 px), área de 153,360×77,760×165,000 mm. É uma impressora de entrada com resolução alta — e os parâmetros deste guia são os dela.

### LCD (tela)

A tela de cristal líquido que projeta a imagem da camada na resina. A tela é um consumível: dura de 500 a 2000 horas de impressão, dependendo do uso. Uma tela com pixels mortos deixa buracos nas camadas.

### .ctb

O formato de arquivo fatiado do CHITUBOX — o que a impressora lê. Contém as imagens de cada camada e os tempos de exposição. O `.ctb` é gerado na exportação (Capítulo 9).

### .ctp

O formato de projeto do CHITUBOX — o que guarda o trabalho (modelos, orientação, suportes, parâmetros) para continuar depois. Salve o `.ctp` antes de exportar o `.ctb`.

### Voxel

O "pixel 3D" da impressão em resina: a menor unidade de volume que a impressora pode curar — determinada pelo tamanho do pixel da tela (XY) e pela altura da camada (Z). Na Mars 5 Ultra, o voxel é de aproximadamente 18 µm × 18 µm × 50 µm.

### Peeling (descolamento)

O momento em que a plataforma sobe e a camada curada se descola do filme do tanque. É o instante de maior esforço mecânico da impressão — e é onde a sucção (seção 3.8) atua. Um peeling suave (subida lenta) protege a peça; um peeling brusco arranca a camada.

### Overhang (balanço)

Uma parte da peça que fica "no ar", sem nada embaixo — como o queixo de um busto ou a aba de um chapéu. Overhangs precisam de suportes: sem apoio, a resina cura no ar e cai no tanque.

### Ilha (island)

Uma parte da peça que começa numa camada sem estar conectada a nada abaixo dela. Cada ilha é uma impressão que vai falhar — a menos que tenha um suporte. O Detect Islands (Capítulo 9) encontra as ilhas antes da impressão.

### Raft

A base larga que os suportes formam na plataforma — a fundação da impressão. A raft distribui a força de adesão e dá aos suportes uma base comum. No CHITUBOX, a forma da raft é a Skate (no preset Middle) ou a forma padrão dos outros presets.

### Skate

A forma de raft do preset Middle: uma base em forma de "patim", mais larga que o conjunto de suportes. A Skate adere melhor à plataforma que a raft comum — e é a escolha certa para peças pesadas.

### Touch Tip

A ponta do suporte que toca a peça — o ponto de contato. O diâmetro da ponta decide o tamanho da marca que o suporte deixa: pontas finas (0,5 mm) marcam pouco; pontas grossas (1,0 mm) marcam mais, mas seguram mais.

### Contact Depth

A profundidade que a ponta do suporte penetra na peça. Uma profundidade maior segura melhor — e deixa uma marca mais funda. O padrão do Middle (0,6 mm) é o equilíbrio.

### Z Lift Height

A altura que a plataforma sobe para descolar a camada do filme, no modo de suportes. O padrão é 5,0 mm — o suficiente para descolar sem puxar demais a peça.

### Anti-aliasing

A suavização das bordas da imagem da camada, que reduz o serrilhado nas superfícies curvas. No perfil da Mars 5 Ultra, o antisserrilhamento aparece como "None" na interface — e ligá-lo (quando disponível) melhora o acabamento das curvas, ao custo de um pouco de nitidez.

### Pixel

O menor ponto da tela LCD. Na Mars 5 Ultra, o pixel tem 18 µm de lado — e é o que define o detalhe mínimo em X e Y. Um detalhe menor que um pixel não existe na impressão.

### Camada de base (bottom layer)

As primeiras camadas da impressão, curadas com exposição longa (32 s) para grudar na plataforma. O número de camadas de base (2, no perfil) é o que segura a peça — e o que torna a base difícil de soltar se a exposição for longa demais.

### Camada de transição (transition layer)

As camadas entre a base e o corpo da peça, em que a exposição cai gradualmente de 32 s para 2,5 s. O número de camadas de transição (5, no perfil) é o que evita a linha visível na altura da base.

### Shrinkage Compensation

A compensação do encolhimento da resina ao curar. Ligada, a peça é impressa um pouco maior (101% por padrão) para encolher até o tamanho certo. É o ajuste para peças funcionais que precisam medir certo.

### Mask

A máscara da imagem da camada — a parte da imagem que a luz não acende. A máscara protege as bordas da tela e evita que a luz vaze para fora da área de impressão. O padrão é desligado para a Mars 5 Ultra.

# Apêndice C — Menus e atalhos

## C.1 O menu principal

| Item | Atalho | O que faz |
|---|---|---|
| New Project | Ctrl+N | Novo projeto vazio |
| Open Project | Ctrl+P | Abrir projeto (`.ctp`) |
| Save Project | Ctrl+S | Salvar projeto (`.ctp`) |
| Open | Ctrl+O | Importar modelo (`.stl`, `.obj`, `.3mf`) |
| Export Model | — | Exportar o modelo selecionado |
| Recently Opened | — | Projetos e modelos recentes |
| Account | — | Dados da conta Chitu |
| Community | — | Links para a comunidade |
| Feedback | — | Enviar comentários |
| Language | — | Troca o idioma |
| Help | — | Submenu de ajuda |
| Settings | — | Configurações do programa |
| Examples | — | Modelos de exemplo |
| Exit | — | Fecha o programa |

## C.2 O submenu Help

| Item | O que faz |
|---|---|
| Check For Updates | Verifica se há versão nova |
| Update Log | O registro de mudanças da versão |
| Factory Settings | Restaura as configurações de fábrica |
| Export Configura… | Exporta as configurações |
| Import Configur… | Importa as configurações |
| About CHITUBOX | Mostra a versão (Basic v2.3.1) e os módulos |
| Quality Improv… | Programa de melhoria da qualidade |
| Open Log Path | Abre a pasta de registros do programa |
| User Manual | O manual do usuário (em inglês) |
| Plugins | Gerencia os plugins |
| Shortcut | A lista de atalhos de teclado |
| Trim Translation | Ajustes de tradução da interface |

## C.3 Atalhos de teclado

| Atalho | Ação |
|---|---|
| Ctrl+N | Novo projeto |
| Ctrl+O | Importar modelo |
| Ctrl+P | Abrir projeto |
| Ctrl+S | Salvar projeto |
| Ctrl+Shift+S | Salvar projeto como |
| Ctrl+L | Histórico |
| Ctrl+A | Selecionar tudo |
| Ctrl+Z | Desfazer |
| Ctrl+Y | Refazer |
| Ctrl+V | Colar |
| Delete | Excluir o modelo selecionado |
| Ctrl+M | Mover (Move) |
| Ctrl+R | Girar (Rotate) |
| Ctrl+Alt+S | Escalar (Scale) |
| Ctrl+I | Espelhar (Mirror) |
| Shift+H | Vista padrão |
| Shift+F | Vista frontal |
| Shift+B | Vista traseira |
| Shift+L | Vista esquerda |
| Shift+R | Vista direita |
| Shift+T | Vista superior |
| Shift+G | Vista inferior |
| Shift+P | Perspectiva |
| Shift+O | Ortográfica |
| Setas (cima / baixo) | Mover a seleção |

## C.4 Atalhos do modo de suportes

| Atalho | Ação |
|---|---|
| A | Adicionar suporte |
| D | Remover suporte |
| E | Editar suporte |
| Tab | Trocar de preset (Light / Middle / Heavy) |
| Ctrl+1 / Ctrl+2 / Ctrl+3 | Trocar direto para o preset 0 / 1 / 2 |
| Setas (esquerda / direita) | Ilha anterior / seguinte |
| Alt+S | Trocar o modo de exibição dos suportes |
| Ctrl+arrastar | Selecionar vários suportes com um retângulo |
| Duplo clique num nó (modo de edição) | Gerar suporte em árvore |

## C.5 Formatos de arquivo

| Formato | O que é | Quando usar |
|---|---|---|
| `.stl` | Modelo 3D (malha) | Importar modelos — o formato mais comum |
| `.obj` | Modelo 3D (malha com material) | Importar modelos com cor ou textura |
| `.3mf` | Modelo 3D (com metadados) | Importar modelos de outros fatiadores |
| `.ctp` | Projeto do CHITUBOX | Salvar e continuar o trabalho depois |
| `.ctb` | Arquivo fatiado | Imprimir na Mars 5 Ultra e na maioria das MSLA |
| `.goo` | Arquivo fatiado alternativo | Impressoras que pedem `.goo` |

## C.6 Os painéis flutuantes

| Painel | Atalho | O que controla |
|---|---|---|
| Move | Ctrl+M | Posição X, Y e Z; "Put on The Plate"; "Centered" |
| Rotate | Ctrl+R | Ângulo X, Y e Z; passos de ±45°; "Flatten by Face"; "Auto Orientation" |
| Scale | Ctrl+Alt+S | Tamanho em mm; proporção em %; "Lock Ratio"; "Scale to Fit" |
| Mirror | Ctrl+I | Espelhar em X, Y ou Z; "Keep The Original Model" |
| Copy | (barra superior) | Número de cópias |
| Auto Layout | (barra superior) | Organização automática; distância mínima |
| Hollow | (barra superior) | Escavação; espessura da parede; precisão; infill |
| Dig Hole | (barra superior) | Dreno; forma; diâmetro; profundidade |
| Support | (aba do painel direito) | Presets Light / Middle / Heavy; Auto Support; manual |

> **Nota:** o fechamento dos painéis flutuantes é sempre pelo botão X do título do painel — o Escape não os fecha. Esta é uma das diferenças de comportamento em relação a outros programas, e vale lembrar: se o painel "sumiu", confira se ele não está aberto atrás da janela ou fora da área visível.

## C.7 Os ícones da barra superior

| Ícone | Nome | O que faz |
|---|---|---|
| Menu (hambúrguer) | Menu principal | New Project, Open, Save, Settings, Exit |
| Pasta | Open | Importar um modelo (Ctrl+O) |
| Disquete | Save | Salvar o projeto (Ctrl+S) |
| Dois quadrados | Copy | Abrir o painel de cópias |
| Quadrados organizados | Auto Layout | Abrir o painel de organização automática |
| Cubo oco | Hollow | Abrir o painel de escavação |
| Círculo com furo | Dig Hole | Abrir o painel de drenos |
| Chave inglesa | Repair | Reparar a malha do modelo selecionado |
| Peças | Standard Parts | Biblioteca de peças padrão (depende de conteúdo web) |
| Aliança | Resin Alliance | Perfil de resinas (pede o ChituManager) |
| Impressora | ChituManager | Gerenciador de impressoras (pede instalação) |
| Sino | Notificações | Avisos do programa |
| Pessoa | Login | Entrar com a conta CHITUBOX (opcional) |
