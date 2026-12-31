---
title: "Creality Print — Guia Completo"
subtitle: "Do primeiro fatiamento em FDM ao domínio das configurações"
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

**Versão coberta: Creality Print 7.3.3.6461** — a última versão estável, publicada em 25 de novembro de 2026. Tudo o que está aqui foi visto, clicado e fotografado no Creality Print 7.3.3 rodando em Linux, a partir do AppImage oficial. A versão é o ponto de partida deste guia, então vale repetir: **as telas, os menus e os valores deste guia são os da 7.3.3**. Se você está numa versão mais nova, os conceitos continuam valendo — fatiamento, perfis, suportes, prévia — mas os nomes de menu, a posição dos botões e alguns valores padrão podem diferir.

Duas versões vizinhas merecem um aviso, porque aparecem na página de lançamentos e confundem:

- **A 7.3.4, de 19 de dezembro de 2026, ainda é uma pré-release.** Ela corrige uma falha de segurança ao importar arquivos de projeto `.3mf` — a Creality recomenda atualizar para a 7.3.4 ou superior, principalmente para quem abre projetos 3MF vindos de plataformas de terceiros. Como ainda não é estável, este guia não a cobre; quando ela virar estável, o fluxo é o mesmo e os valores mudam pouco.
- **A 8.0.0 também está na página de lançamentos como pré-release.** Ela traz torre de purga sem desperdício (prime-tower-free) para impressão multicolor na SPARKX i8, algoritmo de cor completa CMYW, criação por IA e melhorias na biblioteca de filamentos. É o futuro do programa — e não o presente. Nada deste guia depende dela.

**Impressora de referência: Creality K2 Plus.** É a impressora topo de linha da série Flagship da Creality, com mesa de 350 × 350 × 350 mm, e é a impressora usada em todas as capturas e em todos os valores deste guia. O filamento de referência é o **Hyper PLA**, o perfil padrão que o programa seleciona ao ativar a K2 Plus. **Atenção aos valores:** o padrão da 7.3.3 para essa combinação é bico a **220 °C**, camada de **0,2 mm**, duas paredes, preenchimento de **15% em grade**, velocidade de parede externa de **200 mm/s** e interna de **300 mm/s**, retração de **0,8 mm a 40 mm/s** e deslocamento (travel) de **500 mm/s**. O Capítulo 6 explica cada um desses números e o Apêndice A lista todos os parâmetros com os valores exatos do perfil. Se a sua impressora for outra, os valores mudam (cada máquina e cada filamento têm os seus), mas o caminho para encontrá-los é o mesmo — o Capítulo 3 ensina a trocar de impressora e o Capítulo 5 a trocar de filamento.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi pensada para quem está começando em FDM. Se você já imprime em resina e está migrando, os Capítulos 1 e 2 situam você no programa, e o Capítulo 7 (suportes e aderência) é o que mais muda em relação ao que você conhece — em FDM não há tanque nem filme, e a peça se apoia na mesa, não fica pendurada. O Apêndice A explica os parâmetros do programa um a um, para consulta rápida.

**A ficha de consulta:** ao longo do guia, cada ajuste importante aparece no mesmo formato — *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. A ideia é que você consiga responder, em segundos, "mexo nisso ou deixo quieto?".

> **Dica:** o Creality Print é um fatiador completo e gratuito, baseado no OrcaSlicer, com código aberto sob a licença AGPL-3.0. Isso significa duas coisas práticas: primeiro, quem já usou o OrcaSlicer, o Bambu Studio ou o PrusaSlicer vai reconhecer quase tudo — os painéis, os nomes dos parâmetros e os atalhos são da mesma família. Segundo, o programa não cobra nada por nenhum recurso de fatiamento: perfis, suportes, multi-mesa, prévia de G-code e exportação são todos gratuitos e funcionam sem conta. O que pede login são só as funções de nuvem — AI Creation, Online Models e impressão remota — e este guia mostra o que funciona sem entrar.

---

# Capítulo 1 — Começando

## 1.1 O que é o Creality Print

O Creality Print é o fatiador oficial da Creality para impressão 3D em FDM (fused deposition modeling, a impressão por deposição de filamento fundido). Ele pega um modelo 3D e prepara tudo o que a impressora precisa: posiciona a peça na mesa, calcula as paredes, o preenchimento e os suportes, gera os caminhos do bico camada por camada e grava o arquivo final em G-code — a linguagem que a impressora entende.

Se você vem da resina (CHITUBOX, Lychee), a lógica é parecida — modelo, fatiamento, arquivo para a impressora — mas o processo físico é outro: em vez de uma tela LCD curando resina líquida, um bico aquecido deposita filamento derretido, camada sobre camada, sobre uma mesa aquecida. Isso muda quase tudo nos parâmetros: não há tempo de exposição nem altura de elevação; há temperatura de bico e de mesa, velocidade de parede, retração, preenchimento e ventilação. E a peça não fica pendurada de cabeça para baixo — ela se apoia na mesa, o que muda completamente a lógica dos suportes.

O que o Creality Print tem de diferente:

- **É o fatiador que a Creality entrega junto com a impressora.** K2 Plus, K1 Max, K1, K1C, K1 SE, Ender-3 V3, CR Series, Hi Series, Sermoon, Sonic Pad — os perfis vêm prontos, com o tamanho da mesa, as velocidades máximas, as temperaturas e as retrações de partida já configuradas. O assistente de impressoras traz dezenas de modelos, e ainda aceita impressoras de outras marcas (Anker, Anycubic, Bambu Lab, BIQU, Elegoo, Prusa, Qidi, Sovol, Voron e outras).
- **É baseado no OrcaSlicer, com código aberto.** Quem já usou o OrcaSlicer vai se sentir em casa: Prepare, Preview e Device no topo, Filament e Process no painel direito, Global e Objects no painel esquerdo, e os mesmos atalhos (M para mover, R para girar, S para escalar, Ctrl+I para importar). A diferença está nos recursos próprios: a integração com a Creality Cloud, o MakeNow (criação por IA), a biblioteca de modelos online e o gerenciamento de dispositivos com impressão remota.
- **O fatiamento é gratuito e completo sem conta.** Perfis, suportes, multi-mesa, prévia de G-code, exportação e impressão por pendrive funcionam sem login. A conta só entra para as funções de nuvem — e este guia marca claramente onde ela é pedida.
- **Roda em Windows, macOS e Linux.** A versão deste guia é o AppImage para Linux x86_64, baixado do GitHub oficial da Creality. No Linux, o AppImage não precisa de instalação — mas precisa de dois cuidados que o Capítulo 1.3 explica: extrair quando o FUSE não está disponível e gerar os locales antes da primeira abertura.

> **Dica:** se você já usou o Bambu Studio, o OrcaSlicer ou o PrusaSlicer, vai reconhecer o fluxo — importar, posicionar, escolher filamento e processo, fatiar, revisar a prévia, exportar. Os nomes mudam pouco e os painéis ficam nos mesmos lugares. Este guia usa os nomes do Creality Print 7.3.3.

## 1.2 FDM em poucas palavras

Uma impressora FDM tem um bico (o nozzle) que aquece o filamento até ele derreter, uma mesa (a build plate) que segura a peça, e um sistema de movimento que desloca o bico (ou a mesa) em X, Y e Z. A cada camada, o bico deposita um fio de plástico derretido no formato daquela fatia, a mesa desce um pouco (ou o bico sobe), e a próxima camada é depositada por cima. No fim, a peça está pronta sobre a mesa — sem lavagem e sem cura, ao contrário da resina.

Três consequências práticas desse processo, que explicam quase todos os parâmetros do Creality Print:

- **A peça se apoia na mesa.** Tudo o que não estiver ligado à mesa (ou a uma camada anterior) precisa de suporte — mas, ao contrário da resina, a peça não fica pendurada: as partes em balanço (overhangs) podem ser impressas até certo ângulo sem suporte, porque o filamento derretido se apoia parcialmente na camada de baixo. O ângulo-limite padrão do perfil da K2 Plus é de 30° — acima disso, o programa sugere suporte.
- **A primeira camada é a mais crítica.** Se ela não grudar na mesa, nada adere — a peça solta no meio da impressão e vira um emaranhado de filamento (o famoso "espaguete"). Por isso o perfil usa primeira camada de 0,2 mm com linha mais larga (0,5 mm), velocidade reduzida (60 mm/s) e brim automático de 5 mm.
- **O filamento é um fio, e o bico precisa parar de extrudar nos deslocamentos.** Cada vez que o bico viaja de um ponto a outro sem imprimir, ele retrai o filamento (0,8 mm a 40 mm/s no perfil da K2 Plus) para não deixar fios (stringing) entre as partes. A retração é um dos ajustes que mais se calibra em FDM — e o Capítulo 5 explica como.

## 1.3 Instalar o Creality Print 7.3.3 no Linux

A fonte oficial é o GitHub da Creality — o repositório `CrealityOfficial/CrealityPrint`, na página de releases. A página `creality.com/download` não oferece Linux: ela mesma orienta a buscar as versões mais recentes e a versão Linux no GitHub. O arquivo para Linux é o AppImage x86_64: `CrealityPrint-V7.3.3.6461-x86_64-Release.AppImage`, com aproximadamente 195 MB. O hash SHA-256 do arquivo é `a17cb313434eda3edffafd0e4c0a8cd4b73853a44b64495d4a1b3bd08ebd75b0` — confira o hash depois de baixar, antes de executar. Há também uma versão Flatpak, e um segundo build do AppImage (6465) na mesma release; este guia usa o 6461, que é o build principal.

Requisitos mínimos: 4 GB de RAM (8 GB recomendados), OpenGL e cerca de 600 MB livres em disco. Na prática, fatiar modelos grandes com a prévia aberta pede memória — a máquina onde este guia foi feito tem 7,8 GB, e foi preciso fechar outro programa pesado antes de rodar o Creality Print junto com o resto.

No Linux, o AppImage normalmente roda direto, com um duplo clique ou `./CrealityPrint-*.AppImage`. Mas há duas armadilhas que este guia encontrou e que você pode encontrar também:

**Sem FUSE, o AppImage não monta.** Se o sistema não tiver o FUSE instalado, a execução direta falha. A saída é extrair o AppImage e rodar o conteúdo extraído:

```bash
./CrealityPrint-V7.3.3.6461-x86_64-Release.AppImage --appimage-extract
./squashfs-root/AppRun
```

A extração cria a pasta `squashfs-root/` com o programa inteiro dentro — perfis de impressora, filamentos, processos e modelos de exemplo ficam em `squashfs-root/resources/`. Rodar pelo `AppRun` é equivalente a rodar o AppImage: ele ajusta as variáveis de ambiente e abre o programa normalmente.

**Sem locales, o programa abre e fecha.** Na primeira execução numa máquina sem os locales gerados, o Creality Print mostra o diálogo "Switching CrealityPrint to language en_GB failed" e encerra. A correção é gerar os locales antes de rodar:

```bash
sudo locale-gen en_GB.UTF-8 en_US.UTF-8
```

Depois disso, o lançamento recomendado — o que este guia usou em todas as capturas — é:

```bash
HOME=/home/seu-usuario DISPLAY=:0 LANG=en_GB.UTF-8 LC_ALL=en_GB.UTF-8 LIBGL_ALWAYS_SOFTWARE=1 ./squashfs-root/AppRun
```

O `LIBGL_ALWAYS_SOFTWARE=1` força a renderização 3D por software. Numa máquina sem aceleração 3D (como uma máquina virtual), sem essa variável a janela 3D pode ficar preta ou o programa pode travar ao abrir a prévia. Com ela, tudo funciona — só um pouco mais devagar. Se a sua máquina tem placa de vídeo com driver instalado, experimente sem a variável; se a janela 3D falhar, volte a usá-la.

> **Atenção:** o AppImage 7.3.3 baixa, na primeira abertura, a configuração mais recente de parâmetros ("Fetching the latest parameter configuration files, please wait"). É um download pequeno, dos servidores da Creality, e acontece uma vez. Se a rede estiver lenta ou bloqueada, o programa continua com os perfis que já vêm embutidos — nada trava por causa disso.

> **Nota:** os arquivos de configuração do usuário ficam em `~/.config/Creality/Creality Print/7.3/` — perfis de impressora, filamentos e processos que você criar ou modificar, o arquivo `Creality.conf` com as preferências e o caminho de downloads da nuvem. Fazer backup dessa pasta é fazer backup de todos os seus perfis personalizados. O Capítulo 2.8 explica o que cada arquivo guarda.

## 1.4 A primeira impressão em 10 passos

Este é o caminho mínimo, do zero ao arquivo na impressora. Os capítulos seguintes explicam cada passo em detalhe; aqui, só o mapa:

1. **Abra o Creality Print e escolha o modo.** Na primeira abertura, o programa pergunta entre a AI Edition (Beta) e a Professional Edition. Escolha a **Professional Edition** — é a interface completa, com todos os parâmetros, e é a que este guia usa. A AI Edition é uma interface simplificada, voltada para criação por IA (Capítulo 10).
2. **Escolha a região de login.** O programa pergunta a área de login — Ásia-Pacífico, China Continental, Europa, América do Norte ou Outras. Não há opção de América do Sul; a América do Norte vem pré-selecionada e funciona. A região só importa se você for criar conta e usar a nuvem — para fatiar sem login, tanto faz.
3. **Adicione a impressora.** Na tela de boas-vindas, clique em "Skip Printer Connection for Now" (ou conecte a impressora pela rede, se ela estiver ligada). Na lista de impressoras, escolha a sua — neste guia, a **Creality K2 Plus** na série Flagship — e confirme. O Capítulo 3 detalha o assistente.
4. **Importe um modelo.** `Ctrl+I` (ou o botão Add, o cubo com `+` na barra de ferramentas) e escolha um `.stl`, `.3mf`, `.obj` ou outro formato suportado. Comece com algo pequeno e simples — o programa traz modelos de exemplo embutidos, como o `Block20XY.stl`, um cubo de calibração de 20 mm.
5. **Confira o filamento e o processo.** No painel direito, o filamento deve ser o **Hyper PLA** e o processo o **0.20mm Standard**. Se estiverem certos, não mexa em nada na primeira vez (Capítulos 5 e 6).
6. **Fatie.** Clique no botão **Slice plate**, no canto inferior direito. O programa calcula os caminhos do bico e abre a aba Preview automaticamente (Capítulo 8).
7. **Revise a prévia.** Na aba Preview, confira o tempo estimado, o peso de filamento e o comprimento. Percorra as camadas no slider da direita e veja se a peça está completa, sem buracos nem suportes estranhos.
8. **Exporte o G-code.** No botão **Send print**, abra o menu e escolha **Export G-code**. Salve o arquivo `.gcode` — é ele que vai para a impressora (Capítulo 9).
9. **Imprima.** Copie o `.gcode` para o pendrive (ou envie pela rede, se a impressora estiver conectada) e inicie a impressão na impressora.
10. **Confira a primeira camada.** Fique perto da impressora nos primeiros minutos: a primeira camada tem que grudar na mesa, sem descolar nas bordas e sem "espaguete". Se descolar, o problema é quase sempre nivelamento, mesa suja ou temperatura — o Capítulo 11 lista os sintomas e as correções.

> **Exemplo — o cubo de 20 mm:** importado o `Block20XY.stl` de exemplo que acompanha o programa, sem girar e sem suportes, o Creality Print calcula 100 camadas a 0,2 mm, volume de 7.978,3 mm³, tempo estimado de **13m18s**, **4,35 g** de filamento (1,46 m) e custo de **0,09** na moeda configurada. É a sua primeira impressão de teste ideal: se o cubo sair com 20 mm em X, Y e Z, a impressora e o perfil estão no caminho certo. O Capítulo 13, Projeto 1, usa exatamente esse cubo para calibrar a máquina.

## 1.5 O que o Creality Print não faz sem login (e o que fazer no lugar)

Alguns botões do programa levam a funções que pedem conta na Creality Cloud. É melhor saber agora do que descobrir no meio de um projeto:

- **AI Creation (MakeNow):** abre a página de ferramentas de criação por IA — Tada!, Flexi Buddies, Spiral Fidget Toys, WaveTower, MagicRelief, Dragon Maker, Lampshade Generator, FrameStudio, ClickerMaker, FlexiToys, FlexiWeave, CubeMe, SnapForm e SignForge. Ver as ferramentas é grátis, mas clicar em qualquer uma delas abre o diálogo "Tip — Please login first", com os botões Cancel e Sign In. Sem conta, não dá para usar nenhuma. O Capítulo 10 descreve cada ferramenta pelo que se vê na tela, sem precisar entrar.
- **Online Models:** abre a biblioteca da Creality Cloud — milhares de modelos gratuitos, com visualizações, downloads, curtidas e configurações de impressão prontas. Navegar e ver os modelos é grátis; baixar e abrir um modelo no programa também funcionou sem login neste guia. O que pede conta é favoritar, comentar e publicar.
- **Device — impressão remota:** a aba Device gerencia impressoras na rede. Adicionar por varredura (Scan Add) funciona sem login e procura dispositivos na rede local; já o envio remoto pela nuvem e o monitoramento fora da rede local pedem o login ("Login / Register now to link your device and unlock remote printing").
- **Upload (3mf) to CrealityCloud:** o item do menu File que envia o projeto para a nuvem. Sem login, fica cinza e não abre.
- **Login no canto superior direito:** o ícone de fone de ouvido e o botão "Pro" no topo. O "Pro" alterna entre a Professional Edition e a AI Edition (Beta) — não é um plano pago, é o modo de interface. O ícone de fone abre a ajuda e o suporte.

> **Nota:** nada neste guia precisa de conta, exceto a seção do Capítulo 10 que descreve o uso das ferramentas de IA — e mesmo lá, a descrição é feita a partir do que aparece na tela sem entrar. Todo o fluxo de fatiar, revisar, exportar e imprimir funciona sem login, sem cadastro e sem cartão.

## 1.6 Creality Print, OrcaSlicer, Bambu Studio, PrusaSlicer e Cura: qual usar

Os cinco grandes fatiadores de FDM fazem o mesmo trabalho — importar, posicionar, escolher filamento e processo, fatiar, revisar, exportar — e a escolha entre eles é mais de ecossistema que de capacidade. O que muda:

- **Creality Print:** gratuito, baseado no OrcaSlicer, com os perfis da Creality prontos e a integração com a Creality Cloud (MakeNow, Online Models, Device). É o fatiador que a Creality entrega na caixa e o único com suporte oficial às funções de rede das impressoras Creality (K2, K1, Ender-3 V3 e as demais com firmware Creality). O ponto forte é a integração: a impressora que você comprou já vem com o perfil certo e com o caminho de envio pronto.
- **OrcaSlicer:** o fatiador de código aberto do qual o Creality Print deriva. Gratuito, com os mesmos painéis e os mesmos parâmetros, e com perfis de dezenas de marcas. Se você tem impressoras de marcas diferentes, o OrcaSlicer centraliza tudo num só programa. O ponto fraco é não ter a integração com a nuvem da Creality.
- **Bambu Studio:** o fatiador da Bambu Lab, também derivado do OrcaSlicer. A interface é quase idêntica à do Creality Print — Prepare, Preview, Device, Filament, Process — e quem usa um vai reconhecer o outro na hora. É a melhor opção para impressoras Bambu, e a pior para Creality (os perfis de rede não funcionam).
- **PrusaSlicer:** o fatiador da Prusa, também de código aberto, com a maior comunidade e o maior número de recursos de calibração. A interface é mais antiga e os nomes dos parâmetros diferem um pouco, mas o motor de fatiamento é o mesmo (o PrusaSlicer é a base de toda a família Orca/Bambu/Creality).
- **Cura:** o fatiador da UltiMaker, o mais antigo dos cinco, com o maior número de parâmetros expostos e de plugins. É a melhor opção para quem quer ajustar cada detalhe — e a mais confusa para quem está começando.

> **Dica:** não existe "o melhor fatiador" — existe o que conversa com a sua impressora. Se você tem uma Creality, o Creality Print é o caminho mais curto: perfil pronto, envio pronto e suporte oficial. Se um dia migrar para o OrcaSlicer ou o Bambu Studio, o fluxo é o mesmo e os conceitos são os mesmos — só os nomes e os lugares mudam. O que você aprende aqui (primeira camada, retração, suportes, prévia de G-code) vale em qualquer um dos cinco.

## 1.7 O fluxo completo, em detalhe

O Capítulo 1, seção 1.4, deu o mapa em 10 passos. Aqui, o mesmo mapa com o que pode dar errado em cada passo — para você reconhecer o problema quando ele aparecer:

1. **Escolher o modo.** Se você abrir o programa e cair na AI Edition por engano, os painéis de parâmetros somem — a interface fica simplificada, com poucos botões. Não é um erro: é o outro modo. Clique em "AI (Beta)" no canto superior direito para voltar ao "Pro" (a Professional Edition). O Capítulo 2.2 explica os dois modos.
2. **Adicionar a impressora.** Se a lista de impressoras não mostrar a sua, verifique a série — a K2 Plus está na Flagship Series, a Ender-3 V3 na Ender Series. O assistente tem busca: digite "K2" no campo de pesquisa e a lista filtra. Se a sua impressora não existir no programa, escolha o modelo mais próximo da mesma série e ajuste o tamanho da mesa depois (Capítulo 3.10).
3. **Importar o modelo.** Se o modelo chegar minúsculo ou gigante, é a unidade (polegadas vs. milímetros) — o Capítulo 4.8 explica como corrigir com a escala. Se chegar com partes faltando ou com a malha furada, é o arquivo — repare antes de continuar (Capítulo 4.9).
4. **Conferir filamento e processo.** Se o filamento estiver errado (por exemplo, ABS selecionado quando você vai imprimir PLA), as temperaturas vão estar erradas — e a peça vai sair com defeito ou nem grudar. Confira sempre antes de fatiar: o chip verde do filamento e o nome do processo no painel direito.
5. **Fatiar.** Se o botão Slice plate estiver cinza, falta alguma coisa: ou não há modelo na mesa, ou o perfil está incompleto (por exemplo, sem impressora ativa). O programa mostra o progresso na barra inferior ("Slicing plate 1: Generating G-code").
6. **Revisar a prévia.** Se a prévia mostrar a peça com buracos, com suportes onde não devia ou com paredes faltando, volte ao Prepare e ajuste — não exporte um fatiamento duvidoso. A prévia é a sua última chance de ver o erro antes da impressora.
7. **Exportar o G-code.** Se o botão Send print não mostrar "Export G-code", abra o menu do botão (a setinha ao lado) e escolha a opção. O arquivo sai com o nome do modelo e a extensão `.gcode`.
8. **Imprimir.** Se a impressora não reconhecer o arquivo no pendrive, verifique o formato (tem que ser `.gcode`) e o nome (evite caracteres especiais e nomes muito longos). Se a impressão começar e a primeira camada não grudar, cancele na hora — continuar só gasta filamento.
9. **A primeira camada.** Se as linhas da primeira camada não se tocarem, o bico está longe demais da mesa; se o filamento sair "esmagado" e transparente, o bico está perto demais. O Capítulo 11.1 explica como ler a primeira camada.
10. **O fim da impressão.** Quando a impressão termina, espere a mesa esfriar um pouco antes de tirar a peça — o PLA solta mais fácil com a mesa morna, e forçar a peça quente pode entortar a mesa ou quebrar a peça.

## 1.8 O kit mínimo para começar

Para acompanhar este guia, você precisa de:

- **Uma impressora Creality com perfil no programa** (neste guia, a K2 Plus; qualquer Creality FDM serve, e o Capítulo 3.10 lista as séries).
- **Um rolo de PLA** — o Hyper PLA é o filamento de referência deste guia, mas qualquer PLA funciona para os primeiros projetos. Evite começar por ABS ou PETG: o PLA é o mais tolerante a erros.
- **Uma mesa limpa.** Álcool isopropílico e um pano sem fiapos para limpar a mesa antes de cada impressão. Gordura de dedo é a causa mais comum de primeira camada que não gruda.
- **Um pendrive** (se a impressora não estiver na rede) para levar o `.gcode` até a máquina.
- **Um paquímetro** — para medir o cubo de calibração e confirmar os 20 mm. Uma régua serve para começar, mas o paquímetro tira a dúvida.
- **Espátula ou removedor de peças** — para soltar a peça da mesa sem forçar.

Opcional, mas útil: um segundo bico (0,6 mm para peças grandes e rápidas, 0,2 mm para detalhes finos), filamento de outra cor para testar a troca de filamento, e uma balança de cozinha para pesar as peças e conferir o consumo estimado pelo programa.

## 1.9 O vocabulário mínimo

- **Fatiar (slice):** transformar o modelo 3D em camadas e gerar os caminhos do bico — o G-code.
- **G-code:** a linguagem da impressora — linhas de comando com movimentos (G1), temperaturas (M104/M140) e velocidades.
- **Mesa (bed / build plate):** a superfície onde a peça é impressa. Pode ser de PEI texturizado, PEI liso, vidro ou resina epóxi.
- **Bico (nozzle):** a ponta aquecida por onde sai o filamento derretido. O diâmetro padrão é 0,4 mm.
- **Parede (wall / perimeter):** as linhas externas da peça. Duas paredes é o padrão do perfil 0.20mm Standard.
- **Preenchimento (infill):** a estrutura interna da peça. 15% em grade é o padrão — leve e rápido.
- **Suporte (support):** a estrutura temporária que segura as partes em balanço. Remove-se depois da impressão.
- **Brim:** a "aba" de material ao redor da base da peça, que aumenta a aderência. O perfil usa brim automático de 5 mm.
- **Skirt:** o contorno impresso ao redor da peça antes de começar, para purgar o bico. O perfil usa 0 voltas (desligado).
- **Raft:** a "jangada" de material sob a peça inteira, usada quando a aderência é muito difícil. O perfil não usa.
- **Retração (retraction):** o recuo do filamento quando o bico viaja sem imprimir, para não deixar fios. 0,8 mm a 40 mm/s na K2 Plus.
- **Costura (seam):** o ponto onde cada camada começa e termina — fica uma pequena marca na lateral. O perfil usa costura alinhada (aligned).
- **Torre de purga (prime tower / wipe tower):** a torre impressa ao lado da peça em impressões multicolor, para purgar o filamento na troca de cor. Ligada no perfil padrão.
- **Placa (plate):** cada mesa virtual do projeto. Um projeto pode ter várias placas, cada uma com seus modelos.
- **Perfil (preset):** um conjunto salvo de parâmetros — de impressora (machine), de filamento (filament) ou de processo (process).

---

## 1.10 A primeira calibração: o que fazer antes da primeira peça

Antes da primeira impressão, a impressora precisa de três calibrações — e o Creality Print não faz nenhuma delas sozinho:

- **Nivelamento da mesa:** a K2 Plus tem nivelamento automático — ela mede a mesa com o sensor e compensa a inclinação. Rode o nivelamento pela tela da impressora antes da primeira impressão, e de novo sempre que trocar a mesa ou mover a impressora.
- **Z-offset:** a distância entre o bico e a mesa. O nivelamento automático mede, mas o ajuste fino é visual: imprima a primeira camada e veja se as linhas se tocam sem buracos (Capítulo 7.6). O Z-offset fica nas configurações da impressora, não no Creality Print.
- **Calibração do extrusor (E-steps):** a quantidade de filamento que o extrusor empurra por milímetro. A K2 Plus vem calibrada de fábrica — só mexa se o fluxo estiver sistematicamente errado (Capítulo 5.4).

> **Dica:** a primeira impressão deve ser o cubo de 20 mm (Projeto 1). Ele testa o nivelamento, o Z-offset, o fluxo e a aderência de uma vez — e leva 13 minutos. Se o cubo sair com 20,00 mm nos três eixos, a impressora está calibrada. Se não sair, o cubo diz o que ajustar.

## 1.11 O fluxo de trabalho completo, do zero à peça

O fluxo completo, para fixar:

1. **Modele ou baixe** o modelo — em STL, 3MF ou OBJ.
2. **Abra o Creality Print** e confira se a impressora certa está selecionada (K2 Plus, no nosso caso).
3. **Importe o modelo** (Ctrl+I ou o botão Add) e confira o tamanho e a posição na mesa.
4. **Oriente o modelo** (Rotate) para a melhor posição — faces planas para baixo, detalhes para cima.
5. **Escolha o filamento** (o chip no painel direito) e o processo (0.20mm Standard).
6. **Ligue o suporte** se a peça tiver balanços — e o brim se a peça for alta e estreita.
7. **Fatite (Slice plate)** e revise a prévia — tempo, peso, tipos de linha, primeira camada.
8. **Exporte o G-code** e copie para o pendrive, ou envie pela rede.
9. **Imprima** e observe a primeira camada — ela diz se vai dar certo.
10. **Remova os suportes** depois que a peça esfriar, e lixe se for peça de exposição.

Depois da terceira ou quarta peça, esse fluxo vira automático — dez passos que levam dois minutos entre o modelo e o G-code.

## 1.12 Segurança: o que nunca fazer

- **Nunca deixe a impressora imprimindo sem supervisão nas primeiras vezes.** Depois que você confia na máquina, imprimir à noite é normal — mas a primeira impressão de um modelo novo merece os primeiros 15 minutos de olho.
- **Nunca toque no bico quente.** O bico chega a 220 °C (PLA) ou 260 °C (ABS) — queima na hora. Espere esfriar abaixo de 50 °C antes de tocar.
- **Nunca imprima ABS ou ASA num quarto fechado.** Os fumos irritam as vias respiratórias — ventile ou use exaustão.
- **Nunca puxe o filamento à força com o bico frio.** O filamento quebra dentro do extrusor e entope. Aqueça o bico antes de trocar o rolo.
- **Nunca desligue a impressora no meio do resfriamento.** O bico precisa esfriar com a ventoinha ligada — desligar quente entope o bico com filamento derretido parado dentro.

## 1.13 O que o Creality Print não faz

Para não criar expectativa errada, o que o programa não faz:

- **Não modela.** O Creality Print é um fatiador — ele não cria nem edita modelos 3D. Para modelar, use o Blender, o Fusion 360, o FreeCAD ou o Tinkercad, e importe o resultado.
- **Não repara malhas.** Se o modelo chegar com buracos ou normais invertidas, o programa não corrige — repare no programa de origem ou num reparador online (Capítulo 4.9).
- **Não controla a impressora em tempo real sem rede.** Sem impressora vinculada, o programa só gera o G-code — o controle da impressão é pela tela da máquina.
- **Não imprime sem fatiar.** Não há "imprimir direto do STL" — o fluxo é sempre modelo, fatiamento, G-code, impressão.

## 1.14 A comunidade e a ajuda

Quando travar num problema que este guia não cobre:

- **A página de lançamentos do GitHub** (CrealityOfficial/CrealityPrint) tem as notas de cada versão — e os problemas conhecidos.
- **A biblioteca Online Models** (Capítulo 10) tem modelos com Print Settings testadas pela comunidade.
- **Os fóruns de impressão 3D** (em português, o grupo Impressão 3D Brasil) têm quem já passou pelo mesmo problema — leve o modelo, o perfil e uma foto da peça.

> **Exemplo — como pedir ajuda:** "K2 Plus, Hyper PLA, perfil 0.20mm Standard, o cubo de 20 mm sai com 20,30 mm em X e 19,90 mm em Y. O fluxo está em 0,95. O que ajustar?" — com a impressora, o filamento, o perfil e os números, quem responde sabe por onde começar. Sem os números, ninguém sabe.

---

## 1.15 O primeiro mês com a impressora: o plano

O primeiro mês tem uma ordem — não tente tudo de uma vez:

- **Semana 1:** o cubo de 20 mm (Projeto 1) e o Benchy (Projeto 3). Aprenda o fluxo — importar, fatiar, exportar, imprimir. Não mexa nos parâmetros ainda.
- **Semana 2:** o teste de balanço (Projeto 4) e a caixa com tampa (Projeto 5). Aprenda a orientação e a tolerância. Ajuste o fluxo se o cubo mediu errado.
- **Semana 3:** o suporte de parede (Projeto 6) e o vaso espiral (Projeto 7). Aprenda as paredes, o preenchimento e o modo espiral. Teste um filamento novo (PETG) com a torre de temperatura.
- **Semana 4:** a miniatura (Projeto 10) e o modelo da biblioteca (Projeto 11). Aprenda a camada fina, o suporte em árvore e a biblioteca. Crie os seus três perfis (Rascunho, Padrão, Qualidade — Capítulo 6.8).

Depois do primeiro mês, você imprime sem pensar no fluxo — e pensa só na peça.

## 1.16 O que comprar junto com a impressora

O kit mínimo para começar, além da impressora e do filamento:

- **Um paquímetro digital** — para medir o cubo e calibrar o fluxo. Sem paquímetro, você adivinha.
- **Álcool isopropílico e pano sem fiapos** — para limpar a mesa antes de cada impressão.
- **Um alicate de corte** — para remover os suportes.
- **Lixas 220 e 400** — para o acabamento das peças de exposição.
- **Sacos zip e sílica** — para guardar os rolos (Capítulo 5.11).
- **Um pendrive pequeno (8 GB ou 16 GB, FAT32)** — para levar o G-code até a impressora.
- **Um rolo de PLA a mais** — o primeiro rolo acaba no meio de um projeto, sempre.

## 1.17 A impressora e a casa: onde colocar

- **Numa mesa firme e nivelada** — a impressora vibra, e a mesa mole amplifica a vibração (ringing).
- **Longe de correntes de ar** — janela aberta e ventilador direto na impressora causam warping e delaminação.
- **Com ventilação** — principalmente para ABS e ASA (Capítulo 5.6).
- **Com espaço ao redor** — a K2 Plus precisa de espaço atrás e nas laterais para a mesa se mover (350 mm de curso).
- **Longe do quarto** — a impressora faz barulho (ventoinhas, motores) e imprime por horas. O ideal é um cômodo separado, ou a garagem.

---

## 1.18 O Creality Print e o OrcaSlicer: as diferenças

O Creality Print é baseado no OrcaSlicer — e quem já usou o OrcaSlicer vai reconhecer a interface: o Prepare, o Preview, o Device, os perfis de máquina, filamento e processo, a tabela de tipos de linha. As diferenças são o que a Creality adicionou:

- **As impressoras Creality prontas:** os perfis da K2 Plus, da K1, da Ender-3 V3 e das demais já vêm no programa — no OrcaSlicer, é preciso importar ou criar.
- **A aba AI Creation (MakeNow):** as ferramentas de IA são da Creality Cloud — não existem no OrcaSlicer.
- **A aba Online Models:** a biblioteca da Creality Cloud — o OrcaSlicer tem a sua própria integração com modelos, mas não esta biblioteca.
- **O Device com a nuvem Creality:** o gerenciamento de impressoras pela Creality Cloud — o OrcaSlicer usa o seu próprio sistema de dispositivos.
- **O CFS e o mixed filaments:** o sistema de troca de filamento da Creality — o OrcaSlicer tem o AMS da Bambu Lab, que é outro sistema.

O núcleo é o mesmo — o fatiamento, os perfis, a prévia, o G-code. Quem aprende o Creality Print aprende o OrcaSlicer, e vice-versa. E os perfis são compatíveis em grande parte — um perfil de processo do OrcaSlicer pode ser adaptado para o Creality Print, e o menu Import Configs existe para isso (Capítulo 3.12).

## 1.19 O Creality Print e os outros fatiadores: quando usar cada um

- **Creality Print:** para quem tem impressora Creality — os perfis prontos, a nuvem e o CFS fazem dele a escolha natural.
- **OrcaSlicer:** para quem tem impressoras de várias marcas — os perfis de terceiros são mais completos, e a comunidade é maior.
- **Bambu Studio:** para quem tem impressora Bambu Lab — é o fatiador oficial, com o AMS integrado.
- **PrusaSlicer:** para quem tem impressora Prusa — os perfis da Prusa são os mais testados, e o programa é o mais estável.
- **Cura:** para quem tem impressora Ultimaker ou genérica — o fatiador mais antigo, com a maior biblioteca de plugins.

A escolha do fatiador é a escolha do ecossistema — e o Creality Print é o ecossistema da Creality. Para a K2 Plus, não há motivo para usar outro: os perfis prontos, a nuvem e o CFS são feitos para ela.

---

## 1.20 O Creality Print no Windows e no macOS: o que muda

Este guia foi feito no Linux — mas o Creality Print existe para Windows e macOS também, e o programa é o mesmo. O que muda:

- **A instalação:** no Windows, o instalador `.exe` — duplo clique e seguir o assistente. No macOS, o `.dmg` — arrastar para a pasta de Aplicativos. No Linux, o AppImage (Capítulo 1.3) — com a extração e os locales.
- **O FUSE e os locales:** só o Linux precisa da extração do AppImage e do `locale-gen`. No Windows e no macOS, o programa abre direto depois de instalar.
- **A exportação de G-code:** no Windows e no macOS, o diálogo de salvar abre normalmente ao clicar no botão "Export G-code" — a limitação observada no Linux (Capítulo 9.3) pode não existir nessas plataformas.
- **O slider de camadas e o painel Advanced:** os comportamentos observados no Linux (Capítulos 8.5 e 11.17) podem não existir no Windows e no macOS — ou podem existir. Se você estiver no Windows ou no macOS e o slider funcionar, use-o normalmente — a prévia é a mesma.
- **Os arquivos de configuração:** no Windows, em `%APPDATA%/Creality/`; no macOS, em `~/Library/Application Support/Creality/`; no Linux, em `~/.config/Creality/` (Capítulo 2.14). Os perfis JSON têm o mesmo formato nas três plataformas — dá para copiar os perfis de um sistema para outro.

Os valores, os perfis, os menus e o fluxo são os mesmos nas três plataformas — este guia vale para as três, com as ressalvas acima.

## 1.21 O Creality Print e a Creality Cloud: o resumo

A Creality Cloud é a nuvem da Creality — e o Creality Print se conecta a ela para quatro coisas (Capítulo 10.11): as ferramentas do MakeNow, o envio pela nuvem, o upload de projetos e a vinculação da impressora. Sem conta, o programa funciona para tudo o mais: importar, fatiar, revisar, exportar e imprimir pelo pendrive.

A nuvem é uma conveniência, não um requisito. O fluxo do pendrive (Capítulo 9.10) não precisa de conta, de internet nem de nuvem — e é o fluxo que este guia recomenda para a primeira impressão. Quando (e se) você quiser a IA, o monitoramento remoto e o envio pela nuvem, crie a conta na Creality Cloud — e só então. O programa não cobra nada pela conta — e não pede a conta para funcionar.

## 1.22 O que este guia cobre e o que não cobre

Este guia cobre o Creality Print 7.3.3 com a K2 Plus e o Hyper PLA — o fluxo completo, do primeiro fatiamento ao domínio das configurações. O que o guia cobre:

- **A instalação no Linux** (Capítulo 1.3) e as diferenças para Windows e macOS (Capítulo 1.20).
- **A interface completa** (Capítulo 2) — as telas, os painéis, os atalhos e os arquivos de configuração.
- **Os perfis** (Capítulos 3, 5 e 6) — a máquina, o filamento e o processo, com os valores reais extraídos dos arquivos do programa.
- **O trabalho na mesa** (Capítulo 4) — mover, girar, escalar, organizar e corrigir a escala.
- **Os suportes e a aderência** (Capítulo 7) — quando ligar, qual tipo usar e como ajustar.
- **O fatiamento e a prévia** (Capítulo 8) — os números, a tabela de tipos de linha e o G-code.
- **A exportação e a impressão** (Capítulo 9) — o G-code, o pendrive, a rede e a nuvem.
- **A nuvem** (Capítulo 10) — o MakeNow e a biblioteca Online Models, sem login.
- **Os problemas** (Capítulo 11) — 50 problemas comuns, com sintoma, causa e solução.
- **O custo** (Capítulo 12) — quanto custa imprimir, e quando vale a pena.
- **Os projetos** (Capítulo 13) — 11 peças para dominar o programa, mais as variações e o guia de bolso.
- **Os apêndices** — os parâmetros um a um (A), o glossário (B) e os menus e atalhos (C).

O que o guia não cobre — porque depende de conta, de outro equipamento ou de outro programa:

- **O uso das ferramentas do MakeNow** — que pedem login (Capítulo 10.3). O guia descreve o que aparece na tela sem entrar.
- **A impressão multicolor com CFS** — que precisa do CFS instalado. O guia explica como funciona (Capítulo 5.14) e como trocar a cor sem CFS (Capítulo 5.15).
- **A modelagem 3D** — que é outro programa (Blender, Fusion 360, FreeCAD, Tinkercad). O guia ensina a imprimir o modelo — não a desenhá-lo.
- **A manutenção avançada da impressora** — a troca de peças internas, a calibração de E-steps e os ajustes de firmware. O guia cobre a manutenção mensal (Capítulo 13.15) e os sintomas mecânicos (Capítulo 11).

Se o seu problema não está neste guia, os lugares para procurar são a página de lançamentos do GitHub (CrealityOfficial/CrealityPrint), a biblioteca Online Models (Capítulo 10) e os fóruns de impressão 3D (Capítulo 1.14).

---

# Capítulo 2 — Interface do Creality Print: telas, painéis e atalhos

## 2.1 A janela principal

A janela principal do Creality Print 7.3.3 tem quatro regiões bem separadas, e entender essa divisão é entender o programa inteiro:

- **A barra superior** — no topo, com o menu File à esquerda, as abas AI Creation, Online Models, Prepare, Preview e Device no centro, e o seletor de modo (Pro / AI Beta) e a ajuda à direita. É a navegação entre as grandes áreas do programa.
- **A barra de ferramentas** — logo abaixo da barra superior, com os ícones de Add, Arrange, Move, Rotate, Scale e as ferramentas de cena. É onde ficam as ações sobre os modelos.
- **O painel esquerdo (Printer)** — com a impressora ativa, o tipo de mesa (bed type), o diâmetro do bico (nozzle diameter) e as abas Global e Objects. É o controle da máquina e da lista de objetos.
- **O painel direito (Filament e Process)** — com o filamento ativo, os filamentos misturados, o processo (o perfil de fatiamento) e os parâmetros. É o controle do material e do fatiamento.
- **A área central (a mesa 3D)** — com a mesa renderizada, o modelo, os botões de vista TOP e FRONT, e, no canto inferior direito, os botões Slice plate e Send print. É onde o trabalho acontece.

![A tela Prepare com a Creality K2 Plus ativa e o cubo de 20 mm na mesa](imagens/cap-02-04.png)

Na imagem, a mesa é a "Creality Textured PEI Plate" — escura, com o logotipo CREALITY no centro e o aviso "Warning hot surface" nas bordas. O cubo verde de 20 mm está no centro da mesa, e a caixa de informações no canto inferior esquerdo mostra os dados do objeto: nome, tamanho (20,00 × 20,00 × 20,00 mm), volume (7.978,3 mm³) e triângulos (35.150). O painel direito mostra o filamento "01 Hyper PLA" e o processo "0.20mm Standard @Creality K2 Plus 0.4 nozzle", com as seções Layer height, Seam, Precision e Walls and surfaces visíveis.

> **Dica:** a janela lembra a última posição e o último tamanho. Se você fechar o programa com a janela maximizada, ela reabre maximizada. Os painéis esquerdo e direito podem ser recolhidos pelos botões de seta no topo de cada painel — útil num monitor pequeno, para dar mais espaço à mesa 3D.

## 2.2 Os dois modos: Professional Edition e AI Edition (Beta)

Na primeira abertura, o programa pergunta: "Please select software mode" — **AI Edition (Beta)** ou **Professional Edition**. A Professional Edition é a interface completa, com todos os parâmetros, e vem selecionada por padrão. A AI Edition é uma interface simplificada, voltada para criação por IA, com menos botões e menos painéis.

![A tela de seleção de modo: AI Edition (Beta) ou Professional Edition](imagens/cap-01-01.png)

A diferença prática é grande. Na Professional Edition, você vê os painéis de Printer, Filament e Process, a barra de ferramentas completa e os botões de fatiamento — é a interface deste guia. Na AI Edition, os painéis somem e a tela mostra só a mesa, com três botões no topo: "Current No Device / Please add printer", Import Models, Add Plate e Support. É uma interface de "importar e imprimir", sem acesso direto aos parâmetros.

> **Atenção:** o modo pode ser trocado a qualquer momento, sem fechar o programa: o botão no canto superior direito alterna entre "Pro" e "AI (Beta)". Se você abrir o programa e os painéis de parâmetros tiverem sumido, não é um erro — você está na AI Edition. Clique no botão "AI (Beta)" no canto superior direito para voltar ao "Pro".

Este guia usa a Professional Edition em todos os capítulos. A AI Edition aparece só no Capítulo 10, na parte de criação por IA.

## 2.3 A região de login

Logo depois do modo, o programa pergunta: "Please select your login area" — Asia-Pacific, Chinese Mainland, Europe, **North America** ou Others. A América do Norte vem pré-selecionada. Não há opção de América do Sul.

![A tela de seleção da região de login, com North America pré-selecionado](imagens/cap-01-02.png)

A região só importa se você for criar conta e usar a nuvem — ela define em qual servidor os seus dados ficam e quais modelos aparecem primeiro na biblioteca. Para fatiar sem login, a escolha é irrelevante: o programa funciona igual com qualquer região. Deixe a América do Norte selecionada e siga em frente.

> **Nota:** se você já tem conta na Creality Cloud (a mesma do aplicativo Creality Cloud no celular), a região deve ser a mesma da conta. Se a região estiver errada, o login falha com erro de credenciais mesmo com a senha certa — e a correção é trocar a região aqui, não a senha.

## 2.4 A tela de boas-vindas e a conexão da impressora

Depois da região, o programa mostra a tela "Welcome to Creality Print — Add printers and manage print jobs from the cloud", com três opções:

- **Log in to Creality Cloud to sync printers** — entra com a conta e sincroniza as impressoras que já estão vinculadas a ela.
- **Connect Printer via LAN** — procura impressoras na rede local, sem precisar de conta.
- **Skip Printer Connection for Now** — pula a conexão e vai direto para o programa, sem impressora vinculada.

![A tela de boas-vindas, com as três opções de conexão](imagens/cap-01-03.png)

Para acompanhar este guia, clique em **Skip Printer Connection for Now**. O programa abre o assistente de impressoras (Capítulo 3), onde você escolhe o modelo — e a impressora fica ativa para fatiar, mesmo sem estar conectada fisicamente. A conexão com a impressora real só faz falta na hora de enviar a impressão pela rede; para fatiar e exportar o G-code, não precisa de impressora nenhuma ligada.

> **Dica:** o texto "Fetching the latest parameter configuration files, please wait" pode aparecer por alguns segundos no meio da tela de boas-vindas. É o programa baixando a configuração mais recente de parâmetros dos servidores da Creality. Espere terminar — ou ignore: os perfis embutidos já são suficientes para começar.

## 2.5 O menu File

O menu File (o botão com o hambúrguer ☰ e o texto "File" no canto superior esquerdo) é o menu principal do programa. Ele contém:

| Item | Atalho | O que faz |
|---|---|---|
| New Project | Ctrl+N | Cria um projeto novo, vazio, com a mesa limpa |
| Open Project... | Ctrl+O | Abre um projeto salvo (`.3mf` ou o formato de projeto do programa) |
| Recent Projects | — | Lista os projetos abertos recentemente |
| Save Project | Ctrl+S | Salva o projeto atual |
| Save Project as... | Shift+Ctrl+S | Salva o projeto com outro nome ou lugar |
| Import | — | Submenu: importar modelos, configurações e presets antigos |
| Export | — | Submenu: exportar o projeto e os arquivos |
| Upload (3mf) to CrealityCloud | — | Envia o projeto para a nuvem (pede login; fica cinza sem conta) |
| Quit | Ctrl+Q | Fecha o programa |

![O menu File aberto, com New Project, Open Project, Save Project, Import, Export e Quit](imagens/cap-03-01.png)

O submenu **Import** tem três itens: "Import 3MF/STL/STEP/SVG/OBJ/AMF..." (Ctrl+I — o mesmo que o botão Add), "Import Configs..." (importa arquivos de configuração de outro programa ou de um backup) e "Import 5.x Presets..." (importa os presets da linha 5.x do Creality Print, para quem está migrando de uma versão antiga).

![O submenu Import, com a importação de modelos, de configurações e de presets 5.x](imagens/cap-03-02.png)

> **Atenção:** o "Save Project" salva o projeto — modelos, posições, filamentos e processos — mas não salva o G-code. O G-code é gerado pelo fatiamento e exportado separadamente (Capítulo 9). Se você fechar o programa sem salvar o projeto, perde as posições e os ajustes; o G-code exportado, não — ele já está no disco.

## 2.6 A barra superior: AI Creation, Online Models, Prepare, Preview e Device

As cinco abas no centro da barra superior são as cinco áreas do programa:

- **AI Creation** — a página do MakeNow, com os templates criativos e as ferramentas de criação por IA (Capítulo 10). É uma página web embutida no programa e leva alguns segundos para carregar.
- **Online Models** — a biblioteca da Creality Cloud, com milhares de modelos gratuitos para baixar (Capítulo 10).
- **Prepare** — a tela principal de trabalho: a mesa 3D, os modelos, os painéis de impressora, filamento e processo. É onde você passa 90% do tempo.
- **Preview** — a prévia do fatiamento: o G-code renderizado camada por camada, com tempo, peso, comprimento e a tabela de tipos de linha (Capítulo 8).
- **Device** — o gerenciamento de impressoras: grupos, varredura de rede, adição manual e tarefas (Capítulo 9).

As abas Prepare, Preview e Device formam o fluxo de trabalho: preparar, revisar, imprimir. As abas AI Creation e Online Models são as portas de entrada para o conteúdo da nuvem. A aba ativa fica verde — Prepare verde significa que você está na mesa 3D.

## 2.7 O painel esquerdo: Printer, Bed type, Nozzle e Global/Objects

O painel esquerdo tem três campos e duas abas:

- **Printer** — o campo com a impressora ativa ("Creality K2 Plus") e um ícone de lápis ao lado, que abre o editor de impressora. Clicar no campo abre a lista de impressoras instaladas para trocar de máquina sem passar pelo assistente.
- **Bed type** — o tipo de mesa ("Textured PEI Plate"). Clicar abre a lista de mesas disponíveis para a impressora ativa.
- **Nozzle diameter** — o diâmetro do bico ("0.4-Standard"). Clicar abre a lista de bicos disponíveis para a impressora ativa (0,2 / 0,4 / 0,6 / 0,8 mm na K2 Plus).
- **Global / Objects** — as duas abas que controlam o que o painel direito mostra. Em **Global**, o painel direito mostra os parâmetros do projeto inteiro. Em **Objects**, o painel direito mostra os parâmetros do objeto selecionado — e o painel esquerdo vira a árvore de objetos.

![O painel esquerdo com a impressora, o tipo de mesa, o bico e as abas Global e Objects](imagens/cap-02-02.png)

O ícone de engrenagem no topo do painel abre as configurações da impressora, e o ícone de seta recolhe o painel. O ícone de Wi-Fi ao lado do campo Printer indica o estado da conexão com a impressora — sem impressora vinculada, ele fica apagado.

> **Dica:** a lista de mesas (bed types) da K2 Plus tem cinco opções: Cool Plate, Smooth PEI Plate / High Temp Plate, Textured PEI Plate (o padrão), Customized Plate e Epoxy Resin Plate. Trocar a mesa muda a textura renderizada na tela 3D e os parâmetros de primeira camada do perfil — a Smooth PEI, por exemplo, mostra o aviso "please apply glue before print" na mesa. O Capítulo 3.6 explica cada tipo.

## 2.8 O painel direito: Filament e Process

O painel direito é onde o fatiamento é configurado, e tem duas seções principais:

**Filament** — o filamento ativo, mostrado como um chip verde ("01 Hyper PLA") com o número do slot e o nome. Clicar no chip abre a lista de filamentos do sistema: na seção Creality, CR-ABS, CR-PETG, CR-PLA, CR-Silk, ENDER FAST PLA, Hyper ABS, Hyper PETG, Hyper PLA (o padrão, destacado em verde) e Hyper PLA-CF; na seção Generic, Generic ABS, Generic ASA, Generic PC, Generic PETG e os demais genéricos. Abaixo do chip, "Mixed filaments" e "Add mixed filament" — o recurso de mistura de filamentos para impressoras com CFS (o sistema de troca de filamento da Creality).

![A lista de filamentos do sistema, com o Hyper PLA destacado como padrão](imagens/cap-08-01.png)

**Process** — o perfil de processo ativo ("0.20mm Standard @Creality K2 Plus 0.4 nozzle"), com as abas All e Obj (todos os parâmetros ou só os do objeto) e o interruptor Advanced. Abaixo, as seções de parâmetros: Layer height (altura de camada 0,2 mm, primeira camada 0,2 mm), Seam (costura alinhada), Precision (parede precisa) e Walls and surfaces (só uma parede nas superfícies superiores, marcada; só uma parede na primeira camada, desmarcada). O Capítulo 6 explica cada seção.

Os ícones no topo do painel direito são: adicionar filamento (+), remover filamento (−), configurações do filamento (engrenagem) e recolher o painel. O ícone de disquete salva o perfil atual, e o ícone de seta circular restaura os valores do perfil do sistema.

> **Atenção:** o interruptor "Advanced" do Process não respondeu aos cliques na sessão deste guia — ficou desligado mesmo após vários cliques medidos com precisão. Não é um problema do seu computador: é um comportamento observado na 7.3.3 no Linux. Os parâmetros avançados continuam acessíveis — eles estão nos arquivos de perfil do programa e nas seções que o painel já mostra. O Apêndice A lista todos eles com os valores reais.

## 2.9 A barra de ferramentas

A barra de ferramentas, logo abaixo da barra superior, tem os ícones de ação sobre os modelos, da esquerda para a direita:

- **Add** (o cubo com `+`) — importa um modelo (Ctrl+I). Abre o seletor de arquivos com os formatos suportados: `.3mf`, `.stl`, `.oltp`, `.stp`, `.step`, `.svg`, `.amf`, `.obj`, `.gltf`, `.glb`, `.fbx`, `.dae`, `.3ds`, `.ply` e `.off`.
- **Arrange** (a grade) — organiza os modelos na mesa automaticamente.
- **Move** (M) — move o modelo selecionado.
- **Rotate** (R) — gira o modelo selecionado.
- **Scale** (S) — escala o modelo selecionado.
- **Place on Face** — deita o modelo sobre uma das suas faces.
- **Mirror** — espelha o modelo.
- **Cut** — corta o modelo num plano.
- **Text** (o A) — adiciona texto em relevo na peça.
- **Paint** — pinta partes do modelo com outro filamento (para impressão multicolor).
- **Support** — adiciona suportes manuais.
- **Seam** — edita a posição da costura.

Passar o mouse sobre um ícone mostra o nome e o atalho — por exemplo, "Rotate [R]" sobre o ícone de girar. O Capítulo 4 explica cada ferramenta com o que ela faz na prática.

> **Nota:** nem todos os ícones ficam ativos o tempo todo. Sem modelo selecionado, Move, Rotate, Scale, Mirror, Cut e Text ficam cinza — eles só funcionam com um objeto na mesa e selecionado. O Add e o Arrange funcionam sempre.

## 2.10 A mesa 3D e a câmera

A área central mostra a mesa da impressora em 3D, com a grade, o logotipo da Creality e os avisos de superfície quente. Os controles da câmera são:

- **Botão esquerdo do mouse, arrastar:** gira a câmera ao redor da mesa.
- **Roda do mouse:** aproxima e afasta (zoom).
- **Botão direito do mouse, arrastar:** desloca a vista (pan).
- **Botões TOP e FRONT** (no canto superior direito da área 3D): colocam a câmera exatamente por cima ou exatamente de frente.
- **O cubo de eixos** no canto inferior esquerdo da mesa: mostra a orientação X (vermelho), Y (verde) e Z (azul).

![A mesa da K2 Plus ampliada, com o cubo selecionado e os botões laterais da mesa](imagens/cap-04-02.png)

Na lateral direita da mesa, cinco botões redondos aparecem quando há um modelo: excluir a mesa (X), duplicar a mesa, organizar automaticamente (AUTO), travar a mesa (cadeado) e as configurações da mesa (engrenagem). Eles controlam a placa ativa — não o modelo. Para controlar o modelo, use a barra de ferramentas ou a aba Objects.

> **Dica:** se a mesa sumir da tela depois de muito zoom, use o atalho de enquadrar (o programa recentraliza a vista) ou clique em TOP e depois gire de novo. O zoom da roda do mouse é centrado no cursor — aponte para a peça antes de girar a roda, senão o zoom vai para o ponto errado da mesa.

## 2.11 As abas Global e Objects

A aba **Global** é o modo padrão: o painel direito mostra os parâmetros do projeto inteiro, e qualquer mudança vale para todas as peças de todas as placas. É o modo certo para 95% do trabalho — escolher o filamento, o processo, a altura de camada.

A aba **Objects** muda os dois painéis: o esquerdo vira a árvore de objetos (Plate 1, com o modelo dentro, e Outside, para os objetos fora da mesa), e o direito mostra os parâmetros do objeto selecionado — Bed type, Print sequence (By layer), Spiral vase, First layer filament sequence e Other layers filament sequence.

![A aba Objects, com a árvore de objetos e os parâmetros do objeto selecionado](imagens/cap-09-01.png)

Use Objects quando precisar que uma peça seja diferente das outras: uma peça com mais paredes, outra com preenchimento diferente, uma peça em outro filamento. Para o resto, fique em Global — é mais simples e evita o erro clássico de mudar um parâmetro achando que vale para tudo e descobrir depois que só valia para uma peça.

## 2.12 Os botões Slice plate e Send print

No canto inferior direito da área 3D ficam os dois botões que fecham o fluxo:

- **Slice plate** — fatia a placa ativa. O botão fica verde quando há um modelo na mesa e o perfil está completo. Ao clicar, o programa mostra o progresso na barra inferior ("Slicing plate 1: Generating G-code") e abre a aba Preview sozinho quando termina.
- **Send print** — envia a impressão. O botão tem um menu (a setinha ao lado) com cinco opções: Send print (envia para a impressora conectada), Send to Multi-device (envia para várias impressoras ao mesmo tempo), Export G-code (salva o `.gcode` no disco), Export all sliced file (exporta todos os arquivos fatiados) e Upload to CrealityCloud (envia para a nuvem). Clicar numa opção do menu troca a ação do botão — o botão passa a mostrar o nome da opção escolhida. Clicar no corpo do botão, com a ação Send print, abre a janela de envio: Single Plate ou All Plates, o nome do arquivo `.gcode` (por exemplo, `Block20XY.stl_PLA_13m18s`), a impressora (Creality K2 Plus 0.4 nozzle), a prévia do modelo com peso e tempo, a seleção de impressora em My Device e o botão Start Print. Sem impressora adicionada, a janela avisa "There is currently no printer added. Please go to the device page to add it" — e o botão Start Print fica apagado.

![A janela de envio (Send print), com o nome do arquivo .gcode, a seleção de impressora e o botão Start Print](imagens/cap-10-01.png)

> **Atenção:** na sessão deste guia, clicar em "Export G-code" no menu trocou o botão para "Export G-code", mas clicar no botão depois disso não abriu o diálogo de salvar nem gerou arquivo `.gcode` — a busca por arquivos novos voltou vazia. É um comportamento observado na 7.3.3 no Linux, possivelmente ligado ao diálogo de arquivos do sistema. Se acontecer com você, use o caminho alternativo: menu File > Export, que abre o diálogo de exportação do projeto. O Capítulo 9.3 explica os dois caminhos.

## 2.13 Atalhos de teclado

Os atalhos que mais importam no dia a dia:

| Atalho | Ação |
|---|---|
| Ctrl+N | Novo projeto |
| Ctrl+O | Abrir projeto |
| Ctrl+S | Salvar projeto |
| Shift+Ctrl+S | Salvar projeto como |
| Ctrl+I | Importar modelo (Add) |
| Ctrl+Q | Sair |
| M | Mover o modelo selecionado |
| R | Girar o modelo selecionado |
| S | Escalar o modelo selecionado |
| Ctrl+Z | Desfazer |
| Ctrl+Y | Refazer |
| Delete | Excluir o modelo selecionado |
| Ctrl+A | Selecionar tudo |
| Esc | Cancelar a ferramenta ativa / fechar menu |

O Apêndice C lista todos os atalhos e todos os itens de menu, com a posição de cada um na interface.

## 2.14 Os arquivos de configuração: onde o programa guarda tudo

Os perfis do sistema ficam dentro do AppImage (ou da pasta extraída), em `resources/profiles/` — um diretório por marca, com os arquivos de máquina (`machine/`), filamento (`filament/`) e processo (`process/`). Os seus perfis e as suas preferências ficam em `~/.config/Creality/Creality Print/7.3/`:

- `system/Creality/` — os perfis do sistema copiados para o usuário (filamentos, máquinas, processos).
- `user/default/` — os seus perfis: filamentos, máquinas e processos personalizados.
- `Creality.conf` — as preferências: impressora ativa, região, idioma, caminho de download, nível de log e as chaves de backup.
- `cloud_download_data/` — os modelos baixados da nuvem.

Fazer backup de `~/.config/Creality/` é fazer backup de todos os seus perfis personalizados. Se trocar de computador, copie essa pasta e os seus perfis vão junto.

> **Dica:** os arquivos de perfil são JSON — texto puro, legível. Abrir o arquivo `Creality K2 Plus 0.4 nozzle.json` mostra, por exemplo, `"printable_area": "0x0,350x0,350x350,0x350"`, `"printable_height": 350`, `"machine_max_acceleration_x": 30000` e `"retraction_length": 0.8`. O Apêndice A foi escrito a partir desses arquivos, com os valores exatos — não de memória.

## 2.15 A vista 3D: câmera, zoom e os botões TOP/FRONT

A área central é a vista 3D da mesa. Os controles:

- **Girar a câmera:** arraste com o botão esquerdo do mouse sobre o vazio (não sobre o modelo) — ou com o botão do meio.
- **Zoom:** a roda do mouse — aproxima e afasta. O zoom é centrado no cursor, não no centro da tela: posicione o cursor sobre o que quer ver antes de girar a roda.
- **Pan (mover a vista):** arraste com o botão direito, ou com o botão do meio segurado.
- **TOP / FRONT:** os botões no canto direito da vista mudam a câmera para a vista de cima (TOP) ou de frente (FRONT) — úteis para conferir a posição do modelo na mesa e a altura.
- **Enquadrar tudo:** o atalho de enquadrar (ou o duplo clique no vazio) ajusta a câmera para mostrar a mesa inteira.

> **Dica:** a vista de cima (TOP) é a melhor para conferir se os modelos estão sobrepostos — de cima, a sobreposição aparece como um modelo em cima do outro. A vista de frente (FRONT) é a melhor para conferir se o modelo está flutuando — de frente, a base flutuante aparece como um vão entre o modelo e a mesa.

## 2.16 A barra de status inferior: o que ela mostra

A barra na parte inferior da janela mostra, da esquerda para a direita:

- **A posição do cursor na mesa** (X, Y) e a altura (Z) do ponto sob o cursor — útil para medir onde o modelo está.
- **A velocidade (Speed)** do movimento atual na prévia — o valor que aparece durante o Steps (Capítulo 8.5).
- **O progresso do fatiamento** — "Slicing plate 1: Generating G-code." com a porcentagem, durante o fatiamento.
- **O estado do programa** — pronto, fatiando, exportando.

Na prévia, a barra mostra a posição do bico no passo atual (X, Y, Z) e a velocidade — é o que permite acompanhar o G-code passo a passo (Capítulo 8.5).

## 2.17 As placas: o que são e quando usar mais de uma

Uma placa (plate) é uma mesa virtual — um conjunto de modelos que são fatiados e impressos juntos. O projeto pode ter várias placas: a placa 1 com as peças grandes, a placa 2 com as pequenas, a placa 3 com as peças de outro filamento.

Os botões na lateral direita da mesa gerenciam as placas:

- **+ (adicionar placa):** cria uma placa nova, vazia.
- **X (excluir placa):** apaga a placa atual — e os modelos dela. Cuidado: não há confirmação em alguns casos.
- **Duplicar:** copia a placa inteira, com os modelos e as posições.
- **AUTO (auto-arrange):** organiza os modelos da placa.
- **Cadeado:** trava a placa — os modelos não podem ser movidos nem apagados por engano.
- **Engrenagem:** as configurações da placa.

> **Exemplo — quando usar várias placas:** você tem 10 peças para imprimir, mas a mesa só cabe 4. Coloque 4 na placa 1, 4 na placa 2 e 2 na placa 3 — e imprima uma placa por vez. O programa fatia cada placa separadamente, e o G-code de cada placa é um arquivo separado. É mais organizado que apagar e importar de novo a cada impressão.

## 2.18 O que o programa salva e onde

O Creality Print guarda três tipos de coisa, em três lugares:

- **O projeto (.3mf):** o que você salva com Ctrl+S — modelos, posições, filamento, processo e placas. Salve na pasta do seu projeto, não na pasta do programa.
- **Os perfis personalizados:** em `~/.config/Creality/Creality Print/7.3/user/default/` — `filament/`, `machine/` e `process/`. Faça backup dessa pasta.
- **O backup automático:** em `/tmp/crealityprint_model/` — uma cópia do projeto a cada 10 minutos (`backup_interval`: 10, `backup_switch`: ligado). Se o programa fechar sem salvar, confira lá — o projeto pode estar recuperável. O `/tmp` é limpo ao reiniciar o sistema, então não confie nele como backup permanente.

---

## 2.19 Os ícones do canto superior direito: o que cada um faz

No canto superior direito da janela, além do botão Pro, há três ícones:

- **O ícone de fone de ouvido (headset):** o suporte — abre a ajuda ou o contato com a Creality. Na sessão deste guia, clicar nele não abriu nenhuma tela — é um comportamento observado na 7.3.3 no Linux.
- **O ícone de engrenagem:** as configurações do programa. Na sessão deste guia, clicar nele não abriu nenhuma tela de Preferências — a configuração fica nos arquivos de `~/.config/Creality/` (Capítulo 2.14).
- **O ícone de minimizar/maximizar/fechar:** os controles da janela, no padrão do sistema.

> **Nota:** a ausência de uma tela de Preferências visível é uma das limitações observadas na 7.3.3 no Linux (Capítulo 11.17). As configurações que noutros programas ficam na tela de Preferências — idioma, pasta de downloads, backup automático — ficam no arquivo `Creality.conf`, em `~/.config/Creality/Creality Print/7.3/` (Capítulo 2.14).

## 2.20 O modo escuro e o idioma

O `Creality.conf` traz `dark_color_mode`: 0 — o modo claro está ativo, e o modo escuro está desligado. O idioma está em `en_US` — o programa roda em inglês, mesmo com o sistema em português. A troca de idioma é feita no assistente de primeira execução (Capítulo 1) ou no arquivo de configuração — e o programa pede os locales `en_GB.UTF-8` e `en_US.UTF-8` instalados, senão mostra o erro de locale e fecha (Capítulo 11.12).

## 2.21 O backup automático: o que ele salva

O backup automático (`backup_switch`: ligado, `backup_interval`: 10 minutos) salva uma cópia do projeto em `/tmp/crealityprint_model/`, com a data e a hora no nome da pasta — por exemplo, `Wed_Dec_30/23_40_15#25604#34`. A cada 10 minutos de trabalho, uma cópia nova.

O backup é a rede de segurança quando o programa fecha sem salvar (Capítulo 11.25) — mas o `/tmp` é limpo ao reiniciar o sistema, então o backup não substitui o salvar (Ctrl+S). Salve sempre — o backup é para emergências, não para rotina.

---

## 2.22 O painel esquerdo em detalhe: a impressora, a mesa e o bico

O painel esquerdo tem três campos — e cada um controla uma coisa:

- **Printer (impressora):** o seletor da impressora ativa, com o ícone de lápis ao lado — o lápis abre a edição do perfil da máquina. Trocar a impressora aqui troca o filamento, o processo e a mesa (Capítulo 3.14).
- **Bed type (tipo de mesa):** o seletor da mesa — Textured PEI Plate, Smooth PEI Plate, Cool Plate, Customized Plate ou Epoxy Resin Plate (Capítulo 3.6). A mesa escolhida muda a temperatura da mesa e o aviso que aparece na mesa 3D.
- **Nozzle diameter (diâmetro do bico):** o campo do bico — 0,4-Standard na K2 Plus. O bico define os perfis de processo disponíveis (Capítulo 3.7) e a altura de camada máxima (Capítulo A.1).

Abaixo dos três campos, as abas Global e Objects (Capítulo 2.11) — e abaixo delas, o conteúdo da aba ativa. O painel esquerdo é o lugar da máquina; o painel direito é o lugar do material e do processo.

## 2.23 O painel direito em detalhe: o filamento, o processo e os botões

O painel direito tem, de cima para baixo:

- **O chip do filamento:** "01 Hyper PLA" — o filamento ativo, com o número do slot. Clicar abre a lista de filamentos (Capítulo 5.2).
- **Mixed filaments:** o recurso de mistura de filamentos, para o CFS (Capítulo 5.7).
- **Add mixed filament:** adiciona um segundo filamento à placa.
- **O processo:** "0.20mm Standard @Creality K2 Plus 0.4 n..." — o perfil de processo ativo. Clicar abre a lista de processos.
- **Os botões All / Obj:** o modo de edição — All (todos os objetos) ou Obj (só o objeto selecionado).
- **O botão Advanced:** o painel avançado — que não respondeu a cliques na sessão deste guia (Capítulo 11.17).
- **As seções de parâmetros:** Layer height, Seam, Precision, Walls and surfaces — e as demais, quando o painel expande.
- **O botão de salvar (disquete):** salva os ajustes como um novo perfil (Capítulo 6.8).
- **Os botões Slice plate e Send print:** no canto inferior direito — o fatiamento e a exportação (Capítulos 8 e 9).

> **Nota:** o chip do filamento sumiu do painel direito uma vez na sessão deste guia — depois de clicar no ícone de engrenagem no topo do painel — e voltou sozinho ao trocar de aba (Preview e de volta para Prepare). É um comportamento transitório, não um problema persistente: se o chip sumir, troque de aba e volte.

---

## 2.24 A barra de ferramentas em detalhe

A barra de ferramentas, abaixo do topo, tem os ícones de trabalho — da esquerda para a direita:

- **Add (o cubo com o +):** importa um modelo. O tooltip diz "Add [Ctrl+I]".
- **Move, Rotate, Scale:** as ferramentas de transformação (Capítulo 4).
- **Mirror, Cut, Place on Face:** as ferramentas de edição (Capítulo 4.6).
- **Arrange:** organiza os modelos na mesa (Capítulo 4.5).
- **O seletor de vista:** os botões TOP/FRONT e o controle de câmera, no canto direito da vista.

Os ícones mostram o tooltip ao passar o mouse — e o tooltip traz o atalho. Se você não lembrar o atalho de uma ferramenta, passe o mouse sobre o ícone e leia o tooltip.

## 2.25 O menu de contexto: o que o botão direito faz

O botão direito do mouse sobre o modelo, na sessão deste guia, **não abriu um menu de contexto** — só selecionou o modelo, com o contorno branco e a caixa de informações. É um comportamento observado na 7.3.3 no Linux: o menu de contexto que existe noutros fatiadores (duplicar, apagar, espelhar, colocar na mesa) não aparece aqui.

As ações que noutros programas ficam no menu de contexto estão na barra de ferramentas (duplicar, espelhar, cortar) e na aba Objects (apagar, renomear). Se você clicar com o botão direito esperando um menu, use a barra de ferramentas em vez disso.

## 2.26 A janela principal: o layout completo

A janela principal, de cima para baixo:

1. **A barra de título:** o nome do programa e do projeto, e os controles da janela.
2. **A barra de menus:** File, e os menus de ajuda e configuração.
3. **A barra de abas:** AI Creation, Online Models, Prepare, Preview, Device — e o botão Pro no canto direito.
4. **A barra de ferramentas:** Add, Move, Rotate, Scale, Mirror, Cut, Arrange.
5. **A área de trabalho:** o painel esquerdo (impressora, mesa, bico, Global/Objects), a vista 3D (a mesa com os modelos) e o painel direito (filamento, processo, parâmetros).
6. **A barra de status:** a posição do cursor, a velocidade e o estado do programa (Capítulo 2.16).
7. **Os botões de ação:** Slice plate e Send print, no canto inferior direito.

O layout é o mesmo nas três abas principais — Prepare, Preview e Device mudam só o conteúdo da área de trabalho. As abas AI Creation e Online Models mudam a janela inteira para a página web.

---

## 2.27 Os formatos de arquivo: o que cada um guarda

O Creality Print importa vários formatos — e cada um guarda uma coisa diferente:

| Formato | O que guarda | Quando usar |
|---|---|---|
| STL (.stl) | Só a geometria (os triângulos) | O formato universal — todo programa de modelagem exporta STL |
| 3MF (.3mf) | A geometria, as cores, os materiais, as posições e os perfis | O formato de projeto — para guardar o trabalho completo |
| OBJ (.obj) | A geometria e as cores (com o arquivo .mtl) | Para modelos com cor, vindos de escaneamento ou de modelagem orgânica |
| STEP / STP (.step, .stp) | A geometria exata (CAD) | Para peças de engenharia, vindas do Fusion 360 ou do FreeCAD |
| SVG (.svg) | Um desenho 2D | Para extrusar um desenho 2D numa peça 3D (um letreiro, um logo) |
| AMF (.amf) | A geometria, as cores e os materiais | O antecessor do 3MF — raramente usado hoje |
| GLTF / GLB (.gltf, .glb) | A geometria, as cores e as texturas | Para modelos vindos de jogos e de realidade virtual |
| FBX (.fbx) | A geometria e a animação | Para modelos vindos de animação 3D |
| DAE (.dae) | A geometria (COLLADA) | Para modelos vindos de programas antigos |
| 3DS (.3ds) | A geometria (3D Studio) | Para modelos antigos |
| PLY (.ply) | A geometria e as cores | Para modelos vindos de escaneamento 3D |
| OFF (.off) | A geometria | Para modelos matemáticos e acadêmicos |
| OLTP (.oltp) | O formato próprio da Creality | Para arquivos gerados pelo ecossistema Creality |

O STL é o formato do dia a dia — e o 3MF é o formato do projeto. Os demais são para casos específicos: o STEP para peças de engenharia (porque guarda a geometria exata, não os triângulos), o SVG para letreiros (porque é 2D), e o OBJ para modelos com cor.

> **Dica:** quando o programa de modelagem oferecer STL e 3MF, escolha o 3MF — ele guarda a unidade (milímetros) e as cores, e o STL não guarda nem a unidade (Capítulo 4.8). O 3MF evita o erro de escala que o STL causa.

## 2.28 Os atalhos de câmera: girar, zoom e enquadrar

Os atalhos de câmera, para fixar:

- **Girar:** arraste com o botão esquerdo sobre o vazio — ou com o botão do meio.
- **Zoom:** a roda do mouse — centrada no cursor.
- **Pan:** arraste com o botão direito — ou com o botão do meio segurado.
- **TOP:** a vista de cima — para conferir a posição na mesa.
- **FRONT:** a vista de frente — para conferir a altura e a flutuação.
- **Enquadrar tudo:** o duplo clique no vazio — ou o atalho de enquadrar — ajusta a câmera para mostrar a mesa inteira.

> **Dica:** a câmera é a ferramenta mais usada do programa — e a menos ensinada. Passe 5 minutos girando, dando zoom e mudando de vista antes da primeira impressão: conhecer a câmera é conhecer a mesa.

---

## 2.29 A prévia vazia: o que a aba Preview mostra sem fatiar

Antes de fatiar, a aba Preview mostra a mesa vazia — o mesmo prato, sem modelo e sem números. É o estado inicial da prévia: sem tempo estimado, sem peso e sem tabela de tipos de linha — porque não há G-code para mostrar.

![A aba Preview com a mesa vazia, antes do primeiro fatiamento](imagens/cap-02-01.png)

A prévia vazia é normal — ela só ganha conteúdo depois do Slice plate. Se você abrir a Preview e a mesa estiver vazia, volte ao Prepare, confira se há um modelo na mesa e fatie. A prévia não é o lugar de importar modelos — é o lugar de revisar o fatiamento.

## 2.30 A aba Objects em detalhe: a árvore da placa

A aba Objects mostra a árvore da placa — e a captura abaixo é a árvore com o cubo de 20 mm:

![A aba Objects com a árvore da placa 1 e o cubo Block20XY.stl](imagens/cap-09-01.png)

A árvore tem a placa (Plate 1), o modelo (Block20XY.stl) e o estado (Outside — fora de qualquer grupo). Clicar no nome do modelo na árvore seleciona o modelo na mesa — e o painel da direita mostra as configurações daquele objeto: o tipo de mesa, a sequência de impressão (By layer), o modo espiral (Spiral vase) e a sequência de filamentos por camada (First layer filament sequence e Other layers filament sequence, ambas em Auto).

A seleção pela árvore é o jeito de selecionar um modelo que está atrás de outro na vista — ou um modelo muito pequeno para clicar na mesa. E a árvore mostra de uma vez tudo o que está na placa — se um modelo sumiu da mesa (Capítulo 11.31), a árvore diz se ele foi importado ou não.

## 2.31 O que fazer quando o programa trava

Se o Creality Print travar — a janela não responde, o fatiamento não termina, a página web fica branca:

1. **Espere 30 segundos.** O fatiamento de um modelo grande leva minutos, e a página web leva 20 segundos para carregar — o programa pode estar trabalhando, não travado.
2. **Confira a memória.** Um modelo com milhões de triângulos consome muita RAM — e o sistema pode estar sem memória. Feche outros programas.
3. **Salve o projeto.** Se a janela responder, salve com Ctrl+S antes de qualquer coisa — o trabalho salvo não se perde.
4. **Feche e reabra.** Se nada responder, feche o programa e reabra — o backup automático (Capítulo 2.21) pode ter uma cópia do projeto em `/tmp/crealityprint_model/`.
5. **Simplifique o modelo.** Se o travamento se repetir no mesmo modelo, o modelo é o problema — simplifique a malha antes de importar (Capítulo 4.9).

> **Atenção:** nunca mate o processo do programa sem tentar salvar primeiro — o trabalho não salvo se perde, e o backup automático só salva a cada 10 minutos. O Ctrl+S é o hábito que mais protege o trabalho.

---

# Capítulo 3 — Impressora, perfis e mesa: o que cada perfil controla

## 3.1 Adicionar uma impressora: o assistente

O assistente de impressoras abre na primeira execução (depois de clicar em "Skip Printer Connection for Now") e também pelo ícone de lápis ao lado do campo Printer. Ele tem uma barra de busca no topo ("Please search for the printer you want..."), um seletor de séries à esquerda e os cartões das impressoras à direita.

![O assistente de impressoras, com a série Flagship e os cartões da K2 Plus, K1 Max, K1, K1C, K1 SE e K3/Z2](imagens/cap-01-04.png)

As séries da Creality, na ordem em que aparecem: Flagship Series, Ender Series, CR Series, Hi Series, Sermoon Series, Sonic Pad, mBox Series, CFS-C Series e Education Series. Abaixo delas, a SPARKX Series e a seção Other, com Anker, Anycubic, Artillery, BBL, BIQU, CONSTRUCT3D e dezenas de outras marcas. Cada cartão mostra a foto da impressora, o nome e o tamanho da mesa — a K2 Plus mostra "350*350*350", a K1 Max "300*300*300" e a K1 "220*220*250".

Para adicionar, clique no cartão da impressora — um tique verde aparece no canto do cartão — e depois em **Confirm**, no canto inferior direito da janela.

> **Atenção:** o botão Confirm é exigente com o clique. Na sessão deste guia, cliques simples no botão não fizeram nada — foi preciso um duplo clique com pressão (pressionar, segurar 0,4 segundo e soltar, duas vezes) exatamente no centro do botão. Se o Confirm não responder, tente o duplo clique com pressão antes de concluir que o programa travou. E se aparecer o aviso "Please select at least one printer." mesmo com o tique verde visível no cartão, clique de novo no cartão para dessincronizar e ressincronizar a seleção — a janela às vezes perde o estado da seleção.

Depois de confirmar, o programa pode mostrar o popup do "User Experience Improvement Program" (o programa de melhoria da experiência do usuário, que envia dados anônimos de uso para a Creality). É opcional: clique em Cancel para recusar ou em Confirm para aceitar. Recusar não muda nada no funcionamento do programa.

![A tela Prepare com a K2 Plus ativa e o popup do programa de melhoria da experiência](imagens/cap-02-03.png)

## 3.2 O que o perfil da K2 Plus contém

O perfil da Creality K2 Plus com bico de 0,4 mm é um arquivo JSON com mais de cem campos. Os que mais importam:

| Campo | Valor | O que significa |
|---|---|---|
| printable_area | 0x0, 350x0, 350x350, 0x350 | A mesa tem 350 × 350 mm |
| printable_height | 350 | Altura máxima de impressão: 350 mm |
| nozzle_diameter | 0,4 mm | O bico padrão da K2 Plus |
| min_layer_height | 0,08 mm | A camada mais fina que o perfil aceita |
| max_layer_height | 0,32 mm | A camada mais grossa que o perfil aceita |
| machine_max_speed_x / y | 800 mm/s | A velocidade máxima de deslocamento em X e Y |
| machine_max_acceleration_x / y | 30.000 mm/s² | A aceleração máxima em X e Y |
| retraction_length | 0,8 mm | Quanto o filamento recua nos deslocamentos |
| retraction_speed | 40 mm/s | A velocidade da retração |
| deretraction_speed | 40 mm/s | A velocidade do retorno do filamento |
| z_hop | 0,4 mm | Quanto o bico sobe ao viajar (para não raspar a peça) |
| extruder_clearance_radius | 64 mm | O raio livre ao redor do bico, usado no modo de impressão por objeto |

A K2 Plus é uma impressora CoreXY de alta velocidade — 800 mm/s de deslocamento e 30.000 mm/s² de aceleração são números de máquina rápida, bem acima de uma Ender-3 clássica. Na prática, o fatiamento usa velocidades bem menores (a parede externa vai a 200 mm/s no perfil padrão) — os 800 mm/s são o teto da máquina, não a velocidade de impressão.

> **Exemplo — o que muda se você trocar o bico:** a K2 Plus tem perfis para 0,2, 0,4, 0,6 e 0,8 mm. Trocar o bico no campo "Nozzle diameter" troca o perfil inteiro — altura de camada máxima, largura de linha, velocidades e retrações. Um bico de 0,6 mm imprime mais rápido e com camadas mais grossas (até 0,48 mm); um bico de 0,2 mm imprime detalhes finos, mas devagar. Não troque só o número no campo: troque o bico físico também, e confira se o perfil mudou junto.

## 3.3 As séries e os modelos no assistente

A Creality organiza as impressoras em séries, e saber a série da sua máquina acelera a busca:

- **Flagship Series:** K2 Plus (350×350×350), K1 Max (300×300×300), K1 (220×220×250), K1C (220×220×250), K1 SE (220×220×250), K3/Z2 (260×260×260). As máquinas fechadas, rápidas, com nivelamento automático e, na K2 Plus, com CFS para multicolor.
- **Ender Series:** a linha mais popular da Creality — Ender-3, Ender-3 V3, Ender-3 S1, Ender-3 Max, Ender-5 e as demais. Mesas de 220×220 a 400×400 mm, conforme o modelo.
- **CR Series:** CR-10, CR-10 SE, CR-10 Smart, CR-6 SE, CR-M4 e as demais de mesa grande.
- **Hi Series:** a linha Hi, compacta e de entrada.
- **Sermoon Series:** a linha Sermoon, voltada para educação e escritório.
- **Sonic Pad:** o Sonic Pad, o controlador que transforma impressoras antigas em impressoras com Klipper.
- **mBox Series, CFS-C Series, Education Series:** as linhas de acessórios e de educação.
- **SPARKX Series:** a linha SPARKX, com a SPARKX i8 — a máquina multicolor com o algoritmo CMYW que a versão 8.0.0 vai explorar.
- **Other:** Anker, Anycubic, Artillery, BBL (Bambu Lab), BIQU, Comgrow, Dremel, Elegoo, FLSun, Flashforge, FlyingBear, Kingroon, Peopoly, Prusa, Qidi, Raise3D, Ratrig, Snapmaker, Sovol, Tronxy, TwoTrees, UltiMaker, Voron, Voxelab e outras. Se a sua impressora não é Creality, ela provavelmente está aqui.

> **Dica:** a busca do assistente filtra por nome. Digite "K2" e só aparecem as K2; digite "Ender-3 V3" e só aparece ela. É mais rápido que navegar pelas séries — principalmente na seção Other, que tem dezenas de marcas.

## 3.4 Trocar de impressora depois de instalada

Com a impressora instalada, trocar de máquina é um clique: abra o campo Printer no painel esquerdo e escolha outra impressora da lista. O programa troca o perfil de máquina, o bico, a mesa e os processos disponíveis — e avisa se o modelo na mesa não couber na mesa nova.

Se a impressora que você quer não está instalada, clique no lápis ao lado do campo Printer para reabrir o assistente e adicionar mais uma. O programa aceita várias impressoras instaladas ao mesmo tempo, e cada uma guarda os seus próprios perfis de filamento e de processo.

> **Atenção:** trocar de impressora troca o perfil de processo ativo para o padrão da impressora nova. Se você personalizou o processo da K2 Plus e trocar para uma Ender-3 V3, as personalizações não vão junto — elas ficam guardadas no perfil da K2 Plus. Para levar um processo de uma impressora para outra, exporte o perfil (Capítulo 6.8) e importe na outra máquina.

## 3.5 Importar o modelo: formatos e o que verificar na chegada

O botão Add (o cubo com `+`, ou Ctrl+I) abre o seletor de arquivos. Os formatos aceitos aparecem na lista do seletor: `.3mf`, `.stl`, `.oltp`, `.stp`, `.step`, `.svg`, `.amf`, `.obj`, `.gltf`, `.glb`, `.fbx`, `.dae`, `.3ds`, `.ply` e `.off`. O `.stl` é o formato mais comum; o `.3mf` é o mais completo — ele guarda, além da geometria, as cores, os materiais e as configurações do projeto.

![O botão Add e os formatos aceitos no seletor de arquivos](imagens/cap-04-01.png)

Na chegada, confira três coisas:

1. **O tamanho.** A caixa de informações no canto inferior esquerdo mostra o nome, o tamanho em milímetros, o volume e o número de triângulos. O cubo de exemplo, `Block20XY.stl`, chega com 20,00 × 20,00 × 20,00 mm, volume de 7.978,3 mm³ e 35.150 triângulos. Se o modelo chegar com 0,02 mm ou com 20.000 mm, é a unidade — corrija na escala (Capítulo 4.8).
2. **A posição.** O modelo chega centralizado na mesa, com a base apoiada. Se chegar flutuando ou afundado, use o Move para baixar até a mesa (Capítulo 4.2).
3. **A orientação.** O modelo chega na orientação do arquivo. Se a face que devia ficar para baixo estiver para cima, gire antes de fatiar (Capítulo 4.3).

> **Dica:** o programa traz modelos de exemplo embutidos em `resources/creality_models/`: `3DBenchy.stl` (o barquinho de teste), `Block20XY.stl` (o cubo de 20 mm), `Overhang.stl` (o teste de balanço), `Square columns Z axis.stl`, `Square prism Z axis.stl`, `ksr_fdmtest_v4.3mf`, `ksr_fdmtest_v4.stl` e `torus.stl` (o toro). O Benchy é o teste clássico de FDM — se ele sair bem, a impressora está calibrada.

## 3.6 Os tipos de mesa (bed types)

O campo Bed type controla qual mesa o perfil usa — e cada mesa tem textura, temperatura de primeira camada e aderência diferentes:

| Mesa | Quando usar | Observação |
|---|---|---|
| Textured PEI Plate | O padrão, para PLA e PETG | Aderência boa sem cola; a textura fica marcada na base da peça |
| Smooth PEI Plate / High Temp Plate | Peças com base lisa e brilhante | O programa mostra o aviso "please apply glue before print" — a mesa lisa pede cola para o PLA não descolar |
| Cool Plate | PLA em temperatura ambiente | Mesa fria, para quem imprime PLA sem aquecer a mesa |
| Epoxy Resin Plate | Peças que precisam de aderência extra | Superfície de resina epóxi, mais agressiva |
| Customized Plate | Mesa personalizada | Para mesas de terceiros ou modificadas |

![A lista de tipos de mesa, com a Textured PEI Plate destacada como padrão](imagens/cap-02-05.png)

Trocar a mesa muda a textura renderizada na tela 3D — a Smooth PEI mostra "Creality Smooth PEI Plate" com as abas "A Plate" e o aviso de cola; a Textured PEI mostra "Creality Textured PEI Plate" com o aviso "Warning hot surface". É uma confirmação visual útil: se a mesa na tela não é a que está na impressora, o perfil está errado.

> **Exemplo — a mesa certa para cada filamento:** PLA vai bem na Textured PEI sem cola. PETG gruda demais na Textured PEI e pode arrancar a textura — use a Smooth PEI com cola, ou a Cool Plate. ABS precisa de mesa quente e de aderência forte — a Textured PEI com brim largo é o ponto de partida. O Capítulo 5.6 detalha as temperaturas de mesa por filamento.

## 3.7 O diâmetro do bico (nozzle diameter)

O campo Nozzle diameter mostra o bico ativo — "0.4-Standard" na K2 Plus — e a lista de bicos disponíveis para a impressora. A K2 Plus tem perfis para 0,2, 0,4, 0,6 e 0,8 mm. O bico define a largura de linha mínima e máxima, a altura de camada máxima e as velocidades do perfil:

- **0,2 mm:** detalhes finos, letras pequenas, miniaturas. Camada máxima de 0,16 mm. Lento — uma peça que leva 1 hora com o bico 0,4 pode levar 3 horas com o 0,2.
- **0,4 mm:** o padrão, o equilíbrio entre detalhe e velocidade. Camada máxima de 0,32 mm. É o bico deste guia.
- **0,6 mm:** peças grandes e funcionais, onde a velocidade importa mais que o detalhe. Camada máxima de 0,48 mm.
- **0,8 mm:** peças muito grandes, vasos e protótipos rápidos. Camada máxima de 0,64 mm, mas os detalhes somem.

> **Atenção:** o campo Nozzle diameter só troca o perfil — não troca o bico físico. Se você selecionar 0,6 mm no programa e imprimir com o bico 0,4 instalado, o fatiamento vai gerar linhas de 0,6 mm que o bico 0,4 não consegue extrudar — a peça sai com falhas. Troque o bico na impressora primeiro, depois troque no programa.

## 3.8 A mesa virtual e as placas (plates)

Cada projeto tem uma ou mais placas (plates) — mesas virtuais independentes, cada uma com os seus modelos. A placa ativa é a que aparece na tela 3D, com o número "01" no canto superior direito da mesa. O seletor de placas fica no canto superior esquerdo da área 3D, com a miniatura da placa ativa.

Várias placas servem para organizar a impressão: uma placa para as peças grandes, outra para as pequenas; uma placa por cor, numa impressão multicolor; ou uma placa por dia, num projeto longo. Cada placa é fatiada separadamente — o botão Slice plate fatia só a placa ativa — e exportada separadamente.

Os botões na lateral direita da mesa controlam a placa: excluir (X), duplicar, organizar automaticamente (AUTO), travar (cadeado) e as configurações da placa (engrenagem). Duplicar a placa copia todos os modelos com as posições e os parâmetros — útil para imprimir o mesmo lote duas vezes.

## 3.9 O que o perfil controla, campo a campo

O perfil da impressora controla tudo o que é da máquina — e nada do que é do material ou do processo:

- **O tamanho da mesa e a altura máxima** — definem onde o modelo pode ficar e quão alto ele pode ser. Um modelo maior que a mesa não fatia: o programa marca em vermelho.
- **As velocidades e acelerações máximas** — o teto que o processo pode pedir. O processo pede 200 mm/s de parede externa; a máquina permite 800 mm/s. Se o processo pedisse 900 mm/s, a máquina limitaria a 800.
- **A retração e o z-hop** — quanto o filamento recua e quanto o bico sobe nos deslocamentos. São da máquina porque dependem do extrusor (direto ou Bowden) e do bico.
- **O G-code de início e de fim** — os comandos que a impressora executa antes e depois da impressão: aquecer, nivelar, purgar, desligar. O G-code gerado para a K2 Plus é estilo Klipper, com comandos como `SET_VELOCITY_LIMIT` e `EXCLUDE_OBJECT` (Capítulo 8.5).
- **A folga do extrusor (clearance)** — o raio livre ao redor do bico, usado no modo de impressão por objeto (Capítulo 4.7).

O perfil de filamento controla o material (temperaturas, fluxo, ventoinha, retração fina) e o perfil de processo controla o fatiamento (camada, paredes, preenchimento, suportes, velocidades). Os Capítulos 5 e 6 detalham cada um.

## 3.10 Outras impressoras no Creality Print

Se a sua impressora não é a K2 Plus, o fluxo deste guia continua valendo — só os valores mudam. Algumas referências rápidas:

- **K1 Max (300×300×300):** a mesma família da K2 Plus, um pouco menor e sem CFS. Os perfis são parecidos; as velocidades máximas são as mesmas.
- **K1 / K1C / K1 SE (220×220×250):** as máquinas de entrada da linha Flagship. Mesa menor, mesmo fluxo. A K1C tem bico reforçado para filamentos com fibra.
- **Ender-3 V3 (220×220×250):** a Ender moderna, com CoreXZ e alta velocidade. O perfil padrão usa as mesmas alturas de camada, mas com velocidades menores que a K2 Plus.
- **Ender-3 (220×220×250) e Ender-3 S1:** as clássicas. Velocidades máximas bem menores — o perfil limita a parede externa a cerca de 50 mm/s, contra 200 mm/s da K2 Plus. Não copie os valores deste guia para uma Ender-3: use os do perfil dela.
- **CR-10 e CR-10 SE:** mesas grandes (300×300×400 ou mais). O fluxo é o mesmo; o que muda é o tempo — peças grandes levam horas.

> **Dica:** se a sua impressora não está no assistente, escolha o modelo mais próximo da mesma série e ajuste o tamanho da mesa no editor de impressora (o lápis ao lado do campo Printer). O tamanho da mesa é o campo que mais importa — errar a mesa faz o programa fatiar peças que não cabem, ou deixar de usar espaço que existe.

## 3.11 Importar um projeto 3MF: o que vem junto

O 3MF é o formato de projeto do Creality Print — ele guarda os modelos, as posições, os filamentos, os processos e as placas num só arquivo. Importar um 3MF (File > Open Project, ou Ctrl+O) restaura o projeto inteiro — é o jeito de continuar um trabalho de outro dia, ou de abrir um projeto que alguém te mandou.

O 3MF também é o formato que a biblioteca Online Models usa para as Print Settings (Capítulo 10.5) — baixar um modelo com as configurações prontas é baixar um 3MF com o perfil do autor embutido.

> **Atenção:** a 7.3.4 corrige uma falha de segurança na importação de arquivos 3MF — projetos 3MF vindos de plataformas de terceiros podem conter conteúdo malicioso. Na 7.3.3, só abra 3MF de fontes que você confia — a biblioteca oficial, os seus próprios arquivos e os de pessoas conhecidas. Não abra 3MF baixado de qualquer lugar da internet sem pensar.

## 3.12 Importar as configurações de outro fatiador

O menu Import tem duas opções para quem vem de outro programa:

- **Import Configs...:** importa as configurações de outro fatiador — perfis de filamento e de processo que você já tinha ajustado.
- **Import 5.x Presets...:** importa os perfis do Creality Print 5.x — a versão anterior do programa. Se você usava o Creality Print 5 e atualizou para o 7, esta é a opção para trazer os seus perfis — em vez de reconfigurar tudo do zero.

Os perfis importados aparecem na lista de filamentos e de processos, na seção de perfis do usuário — e podem ser selecionados como qualquer outro.

## 3.13 A lista de impressoras: as séries e os modelos

O seletor de impressoras tem três grupos — Creality, SPARKX e Other — e cada grupo tem as suas séries:

**Creality:**

- **Flagship Series:** K2 Plus (350×350×350), K1 Max (300×300×300), K1 (220×220×250), K1C (220×220×250), K1 SE (220×220×250), K3/Z2 (260×260×260).
- **Ender Series:** a linha Ender — a Ender-3 V3, a Ender-3 V3 KE, a Ender-3 V3 SE e as demais.
- **CR Series:** a linha CR — a CR-10, a CR-6 e as demais.
- **Hi Series:** a linha Hi — as impressoras de entrada da Creality.
- **Sermoon Series:** a linha Sermoon — as impressoras com câmara fechada para educação.
- **Sonic Pad:** o Sonic Pad — o controlador que transforma uma impressora comum numa impressora com Klipper.
- **mBox Series e CFS-C Series:** as linhas de acessórios e do sistema de filamento.
- **Education Series:** a linha para educação.

**SPARKX:** a SPARKX Series — a linha nova da Creality, com a SPARKX i8 (a impressora multicolor com a torre de purga sem desperdício que a 8.0.0 traz).

**Other:** Anker, Anycubic, Artillery, BBL (Bambu Lab), BIQU, CONSTRUCT3D e outras marcas — o Creality Print aceita perfis de impressoras de terceiros, porque é baseado no OrcaSlicer. Se a sua impressora não é Creality, provavelmente há um perfil dela aqui.

> **Dica:** se a sua impressora não estiver na lista, o perfil mais próximo da mesma marca e do mesmo tamanho funciona como ponto de partida — ajuste a área de impressão e as temperaturas e salve como um perfil personalizado (Capítulo 5.8). O perfil não precisa ser perfeito no primeiro dia — precisa ser ajustável.

## 3.14 Trocar de impressora no meio do projeto

Trocar de impressora no meio de um projeto é um clique no seletor da esquerda — mas tem consequências:

- **O filamento muda:** cada impressora tem o seu filamento padrão — trocar de K2 Plus para Ender-3 V3 troca o Hyper PLA pelo PLA da Ender.
- **O processo muda:** cada impressora tem os seus perfis de processo — o 0.20mm Standard da K2 Plus não é o mesmo da Ender.
- **A mesa muda:** a área de impressão muda — modelos que cabiam na K2 Plus (350 mm) podem não caber na Ender-3 V3 (220 mm).
- **Os modelos ficam:** os modelos e as posições não mudam — só os perfis. Se um modelo não couber na mesa nova, o programa marca em vermelho.

> **Exemplo — o projeto que muda de impressora:** você preparou um projeto na K2 Plus e a impressora quebrou. Troque para a Ender-3 V3, confira se os modelos cabem na mesa menor, ajuste o filamento e o processo, e fatie de novo. O projeto é o mesmo — os perfis é que mudam.

## 3.15 O que a mesa Textured PEI faz de diferente

A Textured PEI Plate é a mesa padrão da K2 Plus — e a textura faz diferença:

- **Aderência:** a textura aumenta a área de contato com a primeira camada — o PLA gruda sem cola, sem spray e sem fita.
- **Acabamento:** a base da peça sai com a textura da mesa — um acabamento fosco e texturizado, que esconde as marcas da primeira camada.
- **Durabilidade:** a PEI gasta com o tempo — depois de centenas de impressões, a textura some e a aderência cai. Quando a peça começar a descolar sem motivo, é hora de trocar a mesa — ou de usar a Smooth PEI, que dura mais.

A Smooth PEI Plate (a mesa lisa) dá uma base lisa e brilhante — melhor para peças de exposição, em que a base tem que ficar bonita. Mas precisa de cola antes de imprimir (Capítulo 2, seção da mesa lisa) — o aviso aparece na mesa quando você seleciona a Smooth PEI. A Cool Plate (a mesa fria) é para materiais que imprimem sem aquecimento da mesa — e a Epoxy Resin Plate é para resinas, não para FDM.

---

## 3.16 A Ender-3 V3 como alternativa

A Ender-3 V3 é a alternativa à K2 Plus quando o orçamento é menor — e o Creality Print tem o perfil dela pronto (Ender Series). As diferenças que importam:

- **Área menor:** 220×220×250 mm, contra 350×350×350 mm da K2 Plus. Peças grandes não cabem — e o projeto precisa ser cortado (Capítulo 4.6).
- **Aberta, não fechada:** a Ender-3 V3 não tem câmara fechada — o ABS fica mais difícil (precisa de uma caixa ou de um ambiente quente).
- **Sem CFS:** a Ender-3 V3 não tem troca automática de filamento — a impressão multicolor é manual, com pausa (Capítulo 5.7).
- **O mesmo programa:** o fluxo é o mesmo — importar, orientar, fatiar, exportar. Os valores mudam (temperaturas, velocidades), mas os conceitos são os mesmos. Tudo o que este guia ensina vale para a Ender-3 V3 — só os números do Apêndice A são da K2 Plus.

## 3.17 Outras impressoras Creality: o que muda

O Creality Print tem perfis para toda a linha Creality — e o que muda de uma impressora para outra são os números do Apêndice A: a área de impressão, as temperaturas, as velocidades e a retração. Os conceitos são os mesmos em todas — e o fluxo é o mesmo.

A exceção é a SPARKX i8 — a linha nova, com impressão multicolor sem torre de purga (prime-tower-free) e o algoritmo de cor completa CMYW, que a 8.0.0 traz (Capítulo "Versão coberta"). Na 7.3.3, a SPARKX i8 já aparece na lista de impressoras, mas os recursos novos dela só chegam na 8.0.0.

---

## 3.18 A mesa e o bico: a combinação certa

A mesa e o bico trabalham juntos — e a combinação errada causa problemas:

- **Textured PEI + bico 0,4:** a combinação padrão — funciona para PLA, PETG e ABS.
- **Smooth PEI + bico 0,4:** para peças de exposição — a base lisa e brilhante, com cola antes de imprimir.
- **Cool Plate + bico 0,4:** para materiais que imprimem sem aquecimento — e para a primeira camada de PLA quando a mesa quente deforma a base.
- **Bico 0,2 + qualquer mesa:** para miniaturas — a camada fina (0,06 mm a 0,14 mm) e a mesa Textured PEI.
- **Bico 0,8 + qualquer mesa:** para peças grandes — a camada grossa e a mesa Textured PEI, com brim largo para segurar a peça.

A mesa é um consumível (Capítulo 3.15) e o bico também (Capítulo 12.8) — troque quando gastarem, e a combinação volta a funcionar.

## 3.19 O perfil da máquina: o que ele controla

O perfil da máquina (o arquivo `Creality K2 Plus 0.4 nozzle.json`) controla tudo o que é físico na impressora:

- **A área de impressão** (350×350×350 mm) — o volume que cabe.
- **O diâmetro do bico** (0,4 mm) — o que define os perfis de processo.
- **As velocidades e acelerações máximas** (800 mm/s, 30.000 mm/s²) — os limites físicos.
- **A retração** (0,8 mm a 40 mm/s) — o recuo do filamento.
- **O z-hop** (0,4 mm) — a elevação do bico no travel.
- **As alturas de camada mínima e máxima** (0,08 mm e 0,32 mm) — os limites do bico.
- **A folga do extrusor** (64 mm) — o espaço para o modo por objeto.

O perfil da máquina é herdado do `fdm_creality_common.json` — o arquivo comum a todas as impressoras Creality — e do `fdm_machine_common.json` — o arquivo comum a todas as máquinas do programa. Os valores específicos da K2 Plus estão no arquivo dela; os valores comuns estão nos arquivos herdados.

## 3.20 Mudar o bico: o que fazer no programa e na impressora

Trocar o bico é trocar o hardware e o perfil:

1. **Na impressora:** aqueça o bico, desenrosque o bico velho com a chave, enrosque o bico novo — com cuidado, porque o bico quente queima. Aperte com a chave, mas sem forçar — o bico é de latão e a rosca é fina.
2. **No programa:** troque o bico no seletor (Capítulo 3.7) — ou selecione a impressora com o bico novo na lista (a K2 Plus aparece com 0,2, 0,4, 0,6 e 0,8 mm).
3. **No perfil:** o processo muda para os perfis do bico novo — a altura de camada máxima muda, e os perfis de 0,20 mm podem não existir para o bico 0,2 mm.
4. **Na calibração:** refaça o Z-offset e o nivelamento — o bico novo tem altura diferente, e a primeira camada precisa de ajuste.

> **Dica:** troque o bico com a impressora quente (200 °C) — o filamento derretido dentro do bico velho sai junto, e o bico novo enrosca limpo. Com a impressora fria, o filamento endurecido trava a rosca e o bico pode quebrar dentro do bloco.

---

## 3.21 Os modelos de exemplo que acompanham o programa

O Creality Print traz modelos de exemplo em `squashfs-root/resources/creality_models/` — e cada um serve para uma coisa:

- **3DBenchy.stl:** o barquinho — o teste completo (Projeto 3). Cerca de 60 mm de comprimento.
- **Block20XY.stl:** o cubo de 20 mm — a calibração (Projeto 1). 20,00 × 20,00 × 20,00 mm, 7.978,3 mm³, 35.150 triângulos.
- **Overhang.stl:** o teste de balanço — até que ângulo a impressora imprime sem suporte (Projeto 4).
- **Square columns Z axis.stl:** as colunas quadradas no eixo Z — o teste de precisão no eixo vertical. As colunas têm que sair retas e com as dimensões certas.
- **Square prism Z axis.stl:** o prisma quadrado no eixo Z — o teste de paredes verticais e de cantos. Os cantos têm que sair nítidos, sem ringing.
- **ksr_fdmtest_v4.3mf e ksr_fdmtest_v4.stl:** o teste FDM do KSR — um modelo com vários testes juntos (balanço, ponte, retração, detalhe). É o teste mais completo dos que acompanham o programa — imprima quando quiser um diagnóstico geral.
- **torus.stl:** o toro (a rosquinha) — o teste de curvas e de superfícies arredondadas. As curvas têm que sair lisas, sem facetas visíveis.

> **Exemplo — a sequência de testes:** novo filamento? Imprima o Block20XY (10 minutos) para o fluxo, o Overhang (20 minutos) para o balanço e o 3DBenchy (1h30) para o geral. Em duas horas, você sabe se o filamento funciona — e com que parâmetros.

---

## 3.22 O assistente passo a passo, com as telas

O assistente de seleção de impressora tem três momentos — e as capturas abaixo mostram cada um:

Depois de marcar a K2 Plus na lista, o cartão fica com o visto verde e o botão Confirm é liberado. A captura abaixo é o momento exato da seleção — o cartão da K2 Plus marcado, com o visto verde no canto:

![O cartão da Creality K2 Plus marcado com o visto verde no seletor de impressoras](imagens/cap-01-05.png)

Se o diálogo fechar sem confirmar — ou se você quiser trocar de impressora depois — o seletor pode ser reaberto sobre a tela de boas-vindas. A captura abaixo é o diálogo reaberto, com a Flagship Series na lista da esquerda e os cartões das impressoras:

![O diálogo de seleção de impressoras reaberto sobre a tela de boas-vindas](imagens/cap-01-06.png)

No diálogo reaberto, marcar a K2 Plus de novo mostra o mesmo visto verde no cartão — e o botão Confirm, embaixo, espera o clique duplo com pressão (Capítulo 3.1):

![A K2 Plus marcada no diálogo de seleção reaberto, com o visto verde](imagens/cap-01-07.png)

A busca filtra a lista: digitar "K2 Plus" no campo de busca, no topo do diálogo, deixa só o cartão da K2 Plus — útil quando a lista tem dezenas de impressoras e você quer ir direto à sua. A seleção também sobrevive a fechar e reabrir o diálogo: ao reabrir o seletor, o cartão da K2 Plus continua marcado com o visto verde, sem precisar marcar de novo. A captura abaixo é o diálogo reaberto, com a seleção mantida:

![O diálogo de seleção reaberto, com a K2 Plus ainda marcada — a seleção é mantida entre aberturas](imagens/cap-01-08.png)

> **Atenção:** o botão Confirm do diálogo precisa de um duplo clique com pressão (pressionar, segurar 0,3 a 0,4 segundos e soltar, duas vezes) no centro medido do botão — cliques simples não registraram na sessão deste guia. E o centro do botão muda a cada abertura do diálogo — meça com PIL antes de clicar, em vez de estimar (Capítulo 3.1).

## 3.23 O editor de impressora: o lápis ao lado do campo Printer

O ícone de lápis ao lado do campo Printer, no painel esquerdo, abre o editor do perfil da máquina — onde dá para mudar os valores do perfil: a área de impressão, as velocidades máximas, a retração, o z-hop e as alturas de camada.

O editor é o lugar de ajustar a máquina quando o perfil pronto não bate com a sua impressora — por exemplo, quando você trocou o bico por um de outra marca, ou quando a mesa foi trocada por uma maior. Mude o valor, salve com outro nome (para não sobrescrever o perfil do sistema) e o perfil novo aparece na lista de impressoras.

> **Dica:** não edite o perfil do sistema direto — salve uma cópia com o seu nome ("K2 Plus 0.4 — minha", por exemplo). Se a cópia ficar errada, o perfil do sistema continua lá, intacto. E faça backup da pasta de perfis antes de editar (Capítulo 2.14) — o backup é a rede de segurança.

## 3.24 O que fazer quando a impressora não está na lista

Se a sua impressora não aparecer no seletor — nem na Creality, nem na SPARKX, nem em Other:

1. **Confira o nome.** A impressora pode estar com outro nome na lista — a Ender-3 V3 KE aparece como "Ender-3 V3 KE", e a K1 SE como "K1 SE". Procure pelo modelo exato, não pela linha.
2. **Use a busca.** Digite o modelo no campo de busca (Capítulo 3.22) — a busca filtra por nome e por série.
3. **Escolha a mais próxima.** Se o modelo exato não existir, escolha o modelo mais próximo da mesma série e do mesmo tamanho — e ajuste a área de impressão no editor (Capítulo 3.23). O tamanho da mesa é o campo que mais importa.
4. **Importe o perfil.** Se alguém te passou o perfil da impressora (um arquivo JSON), importe pelo menu Import > Import Configs (Capítulo 3.12).
5. **Crie o perfil.** Em último caso, crie o perfil do zero no editor de impressora — com a área, as velocidades e a retração do manual da impressora. É mais trabalho, mas funciona — e o perfil criado pode ser salvo e reutilizado.

> **Exemplo — a impressora genérica:** uma impressora FDM genérica, sem perfil no Creality Print, pode usar o perfil da Ender-3 como ponto de partida — mesma área (220×220×250 mm), mesmo bico (0,4 mm) e mesma retração Bowden. Ajuste a área se a mesa for diferente, ajuste as temperaturas para o seu filamento e salve como um perfil personalizado. O perfil não precisa ser perfeito no primeiro dia — precisa ser ajustável (Capítulo 3.13).

---

# Capítulo 4 — Mover, girar, escalar e organizar: o trabalho na mesa

## 4.1 Selecionar o modelo

Tudo começa pela seleção. Clique no modelo na mesa 3D para selecioná-lo: ele ganha um contorno branco e a caixa de informações reaparece no canto inferior esquerdo, com nome, tamanho, volume e triângulos. Clicar no vazio deseleciona. `Ctrl+A` seleciona tudo na placa; clicar com `Shift` em vários modelos seleciona vários de uma vez.

A seleção também pode ser feita pela aba Objects (Capítulo 2.11), clicando no nome do modelo na árvore — útil quando os modelos estão empilhados ou um está atrás do outro na vista.

> **Dica:** o modelo selecionado é o que as ferramentas Move, Rotate, Scale, Mirror e Cut afetam. Se você clicar numa ferramenta e nada acontecer, provavelmente não há modelo selecionado — clique no modelo primeiro.

## 4.2 Move (M): posicionar o modelo na mesa

A ferramenta Move desloca o modelo em X, Y e Z. Clique no ícone Move na barra de ferramentas (ou pressione M) com o modelo selecionado e arraste o modelo na mesa — ou use as setas do gizmo que aparece sobre o modelo: a seta vermelha move em X, a verde em Y e a azul em Z.

Na prática, o Move serve para três coisas:

- **Centralizar o modelo** depois de importar — o programa já centraliza na importação, mas se você moveu sem querer, o Move traz de volta.
- **Afastar modelos** quando há vários na mesa — dois modelos sobrepostos viram um só na impressão, e o programa não avisa.
- **Baixar o modelo até a mesa** — se o modelo chegou flutuando, arraste para baixo até a base tocar a mesa. Um modelo flutuando 1 mm acima da mesa imprime no ar: a primeira camada não gruda em nada e a impressão falha.

> **Atenção:** mover em Z para cima deixa o modelo flutuando — e o fatiador não corrige. Antes de fatiar, confira se a base do modelo está em Z = 0. O botão Arrange também resolve: ele organiza todos os modelos na mesa, com a base apoiada.

## 4.3 Rotate (R): girar o modelo

A ferramenta Rotate gira o modelo nos três eixos. Clique no ícone Rotate na barra de ferramentas (ou pressione R) com o modelo selecionado: um gizmo de rotação aparece sobre o modelo, com anéis coloridos para cada eixo — vermelho para X, verde para Y, azul para Z. Arraste um anel para girar naquele eixo.

![O cubo de 20 mm com a ferramenta Rotate ativa](imagens/cap-04-02.png)

Em FDM, a orientação decide a qualidade e a necessidade de suporte:

- **Faces planas para baixo** imprimem sem suporte e com a melhor qualidade de base. Um cubo com a face para baixo é o caso ideal.
- **Faces planas para cima** imprimem bem, mas a última camada fica com as marcas das linhas do bico — é a "top surface" da prévia.
- **Faces inclinadas** até 30° da vertical imprimem sem suporte no perfil padrão. Acima disso, o programa sugere suporte (Capítulo 7).
- **Peças com detalhes finos para cima** (texto, relevo) devem ter o detalhe virado para cima — a última camada tem a melhor resolução.

> **Exemplo — o cubo inclinado:** gire o cubo 45° em X e ele fica apoiado numa aresta — a pior orientação possível: a base é uma linha, a peça descola e os balanços passam de 30°. Gire de volta para 0° e o cubo volta a ser trivial. O Projeto 2 do Capítulo 13 usa o cubo inclinado para mostrar o que a orientação faz com os suportes.

> **Nota:** na sessão deste guia, o gizmo de rotação apareceu pequeno e discreto sobre o modelo — os anéis são finos e fáceis de confundir com a borda do modelo. Se você clicar em Rotate e não vir o gizmo, aproxime a câmera com a roda do mouse antes de arrastar: o gizmo cresce com o zoom.

## 4.4 Scale (S): escalar o modelo

A ferramenta Scale muda o tamanho do modelo. Clique no ícone Scale (ou pressione S) com o modelo selecionado e arraste as alças do gizmo — ou digite o valor exato no painel que aparece. Por padrão, a escala é uniforme: mudar X muda Y e Z juntos, mantendo as proporções. Dá para destravar e escalar cada eixo separadamente, mas isso deforma o modelo — use só quando souber o que está fazendo.

A escala também é o lugar de corrigir a unidade. Se o modelo chegou com 0,02 mm (porque o arquivo estava em metros) ou com 20.000 mm (porque estava em polegadas), a escala corrige: multiplique por 1.000 no primeiro caso, por 25,4 no segundo — ou use o campo de tamanho e digite o tamanho certo em milímetros, que o programa calcula a escala sozinho.

> **Dica:** escalar para cima aumenta o tempo e o filamento ao cubo da escala — dobrar o tamanho multiplica o volume por oito. O cubo de 20 mm leva 13 minutos e 4,35 g; o mesmo cubo com 40 mm levaria cerca de 1h40 e 35 g. Confira o tempo na prévia antes de imprimir uma peça gigante por engano.

## 4.5 Arrange: organizar a mesa

O botão Arrange (a grade na barra de ferramentas) organiza todos os modelos da placa automaticamente: distribui na mesa, com espaçamento, e com a base apoiada. É o botão a apertar depois de importar vários modelos de uma vez — em vez de arrastar um por um, um clique resolve.

O Arrange respeita a folga do extrusor (o `extruder_clearance_radius` do perfil, 64 mm na K2 Plus) no modo de impressão por objeto — os modelos ficam afastados o suficiente para o bico não bater nas peças já impressas. No modo por camada (o padrão), o espaçamento é menor, porque o bico imprime todas as peças camada a camada.

## 4.6 Duplicar, espelhar e cortar

- **Duplicar:** os botões na lateral direita da mesa duplicam a placa inteira. Para duplicar só um modelo, selecione-o e use o atalho de duplicar (ou o botão de cópia na barra de ferramentas). A cópia chega ao lado do original, e o Arrange organiza as duas.
- **Mirror (espelhar):** inverte o modelo num eixo — útil para imprimir a peça "ao contrário", como a mão esquerda quando você só tem a direita. O espelhamento muda a geometria: uma peça com texto espelhado sai com o texto ao contrário. Confira na prévia antes de imprimir.
- **Cut (cortar):** divide o modelo num plano — para imprimir uma peça grande em duas partes, ou para tirar a base de uma peça e imprimi-la separada. O corte cria duas partes independentes, cada uma com a sua base plana.
- **Place on Face:** deita o modelo sobre uma das suas faces — clique numa face e o programa gira o modelo até aquela face ficar para baixo. É o jeito mais rápido de orientar uma peça com uma face plana óbvia.

## 4.7 Print sequence: por camada ou por objeto

O campo Print sequence, na aba Objects, controla a ordem de impressão quando há vários modelos na mesa:

- **By layer (por camada, o padrão):** o bico imprime uma camada de todos os modelos, depois a próxima camada de todos, e assim por diante. É o modo mais rápido e o mais seguro — se uma peça descolar, as outras continuam.
- **By object (por objeto):** o bico imprime uma peça inteira, depois a próxima. É útil quando as peças têm alturas muito diferentes ou quando você quer tirar uma peça pronta sem esperar as outras. Mas exige espaçamento maior entre as peças (a folga do extrusor de 64 mm) — senão o bico bate nas peças já impressas.

> **Atenção:** no modo por objeto, a altura máxima das peças é limitada pela folga do extrusor — peças altas demais não cabem, porque o bico não consegue passar por cima das vizinhas. O programa avisa quando a altura passa do limite. Para a maioria dos casos, fique no modo por camada.

## 4.8 A escala e a unidade: o erro mais comum

O erro mais comum de quem começa em FDM é a unidade. Os arquivos `.stl` não guardam a unidade — só os números. Um modelo desenhado em polegadas chega com os números em polegadas; um modelo desenhado em metros chega com os números em metros. O programa assume milímetros, e o resultado é um modelo 25,4 vezes maior (polegadas) ou 1.000 vezes menor (metros) que o esperado.

O sintoma é inconfundível: o modelo chega minúsculo (um ponto na mesa) ou gigante (maior que a mesa, marcado em vermelho). A correção é a escala: selecione o modelo, abra o Scale e digite o tamanho certo em milímetros no campo de tamanho — ou multiplique por 25,4 (polegadas) ou por 1.000 (metros).

> **Exemplo — o Benchy em polegadas:** o `3DBenchy.stl` tem cerca de 60 mm de comprimento. Se ele chegar com 2,36 mm, o arquivo estava em polegadas — multiplique por 25,4 e ele volta aos 60 mm. Se chegar com 60.000 mm, estava em metros — divida por 1.000.

## 4.9 Modelos com problema: o que verificar antes de fatiar

Antes de fatiar, confira o modelo:

- **Malha fechada:** o modelo precisa ser um sólido fechado — sem buracos na malha. Um modelo com buraco fatia com falhas: paredes faltando, preenchimento vazando. O programa não tem um reparador embutido tão visível quanto o do CHITUBOX — se o modelo chegar com defeito, repare no programa de origem ou num reparador online antes de importar.
- **Normais invertidas:** se o modelo aparecer "de dentro para fora" na tela (com as faces escuras), as normais estão invertidas. O fatiamento pode gerar paredes invertidas. Corrija no programa de origem.
- **Muitos triângulos:** o cubo de exemplo tem 35.150 triângulos — é um número alto para um cubo, porque o arquivo guarda o texto em relevo na face. Modelos com milhões de triângulos fatiam devagar e ocupam muita memória. Se o fatiamento travar, simplifique a malha antes de importar.
- **Posição:** base em Z = 0, sem flutuar e sem afundar. Um modelo afundado 0,5 mm na mesa perde 0,5 mm de altura na impressão — e a primeira camada fica esmagada.

## 4.10 Copiar e colar modelos entre placas

Copiar um modelo de uma placa para outra é arrastar — ou usar o copiar e colar: selecione o modelo, copie (Ctrl+C), vá para a placa de destino e cole (Ctrl+V). O modelo chega na mesma posição relativa — e o Arrange organiza se precisar.

O copiar e colar também funciona entre projetos: copie o modelo num projeto, abra o outro e cole. É o jeito de reaproveitar um modelo que você já posicionou e configurou — sem importar de novo e sem reposicionar.

## 4.11 O gizmo de seleção: o que cada alça faz

Quando o modelo está selecionado, o gizmo mostra as alças da ferramenta ativa:

- **Move:** três setas (X vermelha, Y verde, Z azul) e três planos (XY, XZ, YZ) — arrastar uma seta move num eixo; arrastar um plano move em dois eixos.
- **Rotate:** três anéis (X vermelho, Y verde, Z azul) — arrastar um anel gira naquele eixo.
- **Scale:** três alças nos cantos (X, Y, Z) e uma alça central para a escala uniforme — arrastar uma alça escala num eixo; arrastar a central escala tudo junto.

O gizmo é pequeno quando a câmera está longe — aproxime com a roda do mouse antes de arrastar (Capítulo 4.3). E o gizmo some quando você clica no vazio — é o sinal de que o modelo foi deselecionado.

## 4.12 Modelos sobrepostos: o problema silencioso

Dois modelos sobrepostos na mesa viram um só na impressão — e o programa não avisa. O fatiamento funde os dois modelos onde eles se tocam, e a peça sai com uma geometria que nenhum dos dois modelos tinha.

O sintoma na prévia é a linha de contorno estranha — um modelo dentro do outro, ou uma parede que não devia existir. A prevenção é a vista de cima (TOP, Capítulo 2.15): de cima, a sobreposição aparece como um modelo em cima do outro. E o Arrange resolve — ele distribui os modelos sem sobreposição.

> **Atenção:** a sobreposição é diferente do modelo que encosta no outro de propósito — como as duas metades de uma peça cortada (Capítulo 4.6). As metades cortadas se tocam na face do corte e formam uma peça só — isso é intencional. A sobreposição acidental é quando dois modelos independentes se cruzam sem querer.

## 4.13 A altura do modelo: quando a peça é alta demais

A K2 Plus imprime até 350 mm de altura — mas a altura prática é menor. Peças muito altas têm três problemas:

- **Vibração:** a peça alta vibra com o movimento da mesa — e a vibração deixa marcas (ringing) na superfície.
- **Aderência:** a peça alta tem mais alavanca sobre a base — qualquer vibração descola a base.
- **Tempo:** a peça alta leva horas — e cada hora é uma chance de algo dar errado.

Para peças acima de 200 mm, use brim de 10 mm, imprima devagar (parede externa a 150 mm/s) e considere cortar a peça em duas partes (Capítulo 4.6) e colar depois. Cortar e colar é mais rápido e mais seguro que imprimir uma peça alta inteira.

---

## 4.14 A escala não uniforme: quando deformar de propósito

A escala uniforme (X, Y e Z juntos) mantém as proporções — é o padrão. A escala não uniforme (cada eixo separado) deforma o modelo — e quase sempre é um erro. Mas há dois casos em que deformar é intencional:

- **A peça que precisa ser mais larga e não mais alta:** um suporte que precisa de mais largura na base, sem ficar mais alto. Escale X e Y em 110% e deixe Z em 100%.
- **A peça que precisa ser mais baixa:** uma tampa que precisa ser mais fina, sem mudar o diâmetro. Escale Z em 80% e deixe X e Y em 100%.

Fora esses casos, deixe a escala uniforme ligada — a deformação acidental é o erro mais comum de quem mexe no Scale sem perceber que destravou os eixos.

## 4.15 O modelo fora da mesa: o que acontece

Um modelo fora da mesa — total ou parcialmente — é marcado em vermelho, e o programa não fatia. As causas:

- **O modelo é grande demais:** maior que 350 mm num eixo — corte o modelo (Capítulo 4.6) ou imprima em escala menor.
- **O modelo foi movido para fora:** arraste de volta para o centro, ou use o Arrange (Capítulo 4.5).
- **A impressora trocada é menor:** o modelo cabia na K2 Plus e não cabe na Ender-3 V3 (Capítulo 3.14) — escale ou corte.

O programa marca em vermelho só a parte fora da mesa — se um canto do modelo passar da borda, só o canto fica vermelho. Mova o modelo até o vermelho sumir.

## 4.16 A rotação e a mesa: girar sem sair da mesa

Girar um modelo grande pode tirá-lo da mesa — a diagonal do modelo é maior que o lado, e ao girar 45°, os cantos passam da borda. O sintoma é o modelo marcado em vermelho depois de girar.

A solução é girar e depois usar o Arrange — ele recentraliza o modelo na mesa. Ou girar em 90° em vez de 45° — a 90°, o modelo troca X por Y e continua cabendo, se a mesa for quadrada (350×350 mm na K2 Plus).

---

## 4.17 O centro da mesa e a origem: onde o modelo fica

A mesa tem uma origem — o ponto (0, 0) — no canto, e o centro em (175, 175) na K2 Plus (350×350 mm). O programa centraliza o modelo na importação — o centro do modelo vai para o centro da mesa.

O centro da mesa é o melhor lugar para imprimir: a mesa é mais plana no centro, a temperatura é mais uniforme, e o bico tem o menor deslocamento. Modelos no canto da mesa imprimem pior — a mesa é menos plana nas bordas, e a temperatura cai. Para peças críticas, imprima no centro; para peças pequenas, o centro também é o lugar — e o Arrange coloca os modelos ao redor do centro, não no canto.

## 4.18 A caixa de informações do modelo selecionado

Quando o modelo está selecionado, a caixa de informações no canto inferior esquerdo mostra os dados do modelo — e a captura abaixo é o cubo selecionado, com o contorno branco e a caixa visível:

![O cubo de 20 mm selecionado, com o contorno branco e a caixa de informações](imagens/cap-04-03.png)

A caixa traz o nome do arquivo (Block20XY.stl), o tamanho (20,00 × 20,00 × 20,00 mm), o volume (7.978,3 mm³) e o número de triângulos (35.150). O contorno branco ao redor do modelo é o sinal visual da seleção — sem ele, o modelo não está selecionado e as ferramentas não fazem nada.

O zoom na captura mostra também o pequeno gizmo sobre o cubo — o marcador de 20 mm e as alças da ferramenta ativa. O gizmo é pequeno no zoom padrão e cresce com a aproximação da câmera (Capítulo 4.3) — se você não vir o gizmo, aproxime antes de arrastar.

## 4.19 O modelo e a mesa: o resumo visual

O estado do modelo na mesa, de relance:

| Sinal | O que significa | O que fazer |
|---|---|---|
| Contorno branco | O modelo está selecionado | Use as ferramentas — elas afetam este modelo |
| Sem contorno | Nenhum modelo selecionado | Clique no modelo antes de usar uma ferramenta |
| Modelo vermelho | Fora da mesa ou grande demais | Mova para o centro ou use o Arrange |
| Modelo com a base na mesa | Z = 0, apoiado | Pronto para fatiar |
| Modelo flutuando | Base acima da mesa | Arraste para baixo até a base tocar a mesa |
| Dois modelos sobrepostos | Um em cima do outro | Use o Arrange para separar |
| Gizmo visível | A ferramenta ativa está pronta | Arraste as alças do gizmo |

O resumo visual é o que você confere antes de fatiar — 10 segundos de olhar para a mesa e a tabela acima diz se está tudo certo. Se algum sinal estiver errado, corrija antes de clicar em Slice plate: fatiar de novo leva segundos, e reimprimir leva horas.

---

# Capítulo 5 — Filamento: o que o perfil controla

## 5.1 O filamento padrão: Hyper PLA

Quando você ativa a K2 Plus, o programa seleciona o **Hyper PLA** — o filamento padrão da Creality para impressão rápida. O chip verde no painel direito mostra "01 Hyper PLA": o "01" é o número do slot (a posição no CFS ou no extrusor) e "Hyper PLA" é o nome do perfil.

O Hyper PLA é um PLA otimizado para alta velocidade — ele funde e resfria mais rápido que o PLA comum, o que permite as velocidades do perfil da K2 Plus (parede externa a 200 mm/s, interna a 300 mm/s). Os valores do perfil, extraídos do arquivo `Hyper PLA @Creality K2 Plus 0.4 nozzle.json`:

| Campo | Valor | O que significa |
|---|---|---|
| nozzle_temperature | 220 °C | A temperatura do bico |
| nozzle_temperature_initial_layer | 220 °C | A temperatura do bico na primeira camada |
| filament_density | 1,24 g/cm³ | A densidade, usada no cálculo de peso |
| filament_diameter | 1,75 mm | O diâmetro do filamento |
| filament_cost | 20 | O custo por quilo, na moeda configurada |
| fan_min_speed / fan_max_speed | 100% / 100% | A ventoinha sempre no máximo para PLA |
| filament_max_volumetric_speed | 23 mm³/s | O volume máximo que o bico consegue fundir por segundo |
| filament_flow_ratio | 0,95 | A correção de fluxo — o programa extruda 95% do calculado |
| filament_minimal_purge_on_wipe_tower | 15 mm³ | A purga mínima na torre de purga |
| chamber_temperature | 35 °C | A temperatura da câmara (a K2 Plus é fechada) |

> **Dica:** o valor que mais importa para a velocidade é o `filament_max_volumetric_speed` — 23 mm³/s. Ele é o gargalo: por mais que o perfil peça 300 mm/s de parede interna, se a linha for larga demais, o volume por segundo passa de 23 mm³/s e o programa limita a velocidade sozinho. É por isso que a parede interna vai a 300 mm/s com linha de 0,42 mm, mas não iria com linha de 0,8 mm.

## 5.2 A lista de filamentos do sistema

Clicar no chip do filamento abre a lista de filamentos do sistema, em duas seções:

**Creality** — os filamentos da marca, com perfil pronto para a K2 Plus: CR-ABS, CR-PETG, CR-PLA, CR-Silk, ENDER FAST PLA, Hyper ABS, Hyper PETG, Hyper PLA (o padrão) e Hyper PLA-CF (PLA com fibra de carbono).

**Generic** — os filamentos genéricos, para material de outras marcas: Generic ABS, Generic ASA, Generic PC, Generic PETG e os demais. Os genéricos usam os valores de referência do material, sem a otimização da Creality — são o ponto de partida quando o seu filamento não tem perfil próprio.

> **Exemplo — trocar de PLA para PETG:** clique no chip, escolha CR-PETG e o programa troca as temperaturas (o PETG usa bico mais quente, cerca de 250 °C, e mesa mais quente), a ventoinha (o PETG usa menos ventilação que o PLA) e a retração. Não basta trocar o rolo na impressora — tem que trocar no programa também, senão o fatiamento usa as temperaturas do PLA no PETG.

## 5.3 As temperaturas: bico, mesa e câmara

As três temperaturas do perfil têm papéis diferentes:

- **Bico (nozzle):** 220 °C para o Hyper PLA. Quente demais, o filamento escorre e deixa fios; frio demais, o filamento não funde direito e as camadas não grudam. O PLA comum vai de 190 °C a 220 °C; o Hyper PLA foi feito para 220 °C.
- **Mesa (bed):** a temperatura da mesa não está no arquivo do filamento — ela vem do perfil de processo e do tipo de mesa. Para PLA na Textured PEI, a mesa fica entre 55 °C e 65 °C. Quente demais, a base deforma (o "elephant's foot", a base alargada); fria demais, a peça descola.
- **Câmara (chamber):** 35 °C para o Hyper PLA na K2 Plus, que é uma impressora fechada. A câmara aquecida evita o choque térmico nas peças grandes e é essencial para ABS (que precisa de 50 °C ou mais). Para PLA, a câmara morna basta.

> **Atenção:** a temperatura da mesa para o PLA não está nos arquivos de perfil do filamento nem do processo que este guia leu — ela é calculada pelo programa a partir do tipo de mesa e do material. Se você precisar do valor exato, ele aparece no G-code gerado (o comando M140) e na tela da impressora durante a impressão. Não invente um número: confira no G-code (Capítulo 8.5).

## 5.4 O fluxo (flow ratio) e a calibração

O `filament_flow_ratio` de 0,95 significa que o programa extruda 95% do volume calculado — uma correção de 5% para o Hyper PLA na K2 Plus. O fluxo compensa a diferença entre o filamento teórico e o real: o diâmetro real do filamento varia, a extrusão tem perdas, e o bico tem folga.

Se as paredes da peça saírem com falhas (linhas separadas, buracos), o fluxo está baixo — suba para 0,97 ou 1,00. Se as paredes saírem com excesso (rebarbas, cantos inchados), o fluxo está alto — desça para 0,93. O ajuste é de 0,01 em 0,01, e o efeito aparece na hora na próxima impressão.

> **Dica:** o teste clássico de fluxo é o cubo de parede única: imprima um cubo com uma só parede e meça a espessura da parede com o paquímetro. Se a parede devia ter 0,42 mm e tem 0,45 mm, o fluxo está 7% alto — multiplique o flow ratio por 0,42/0,45. O Projeto 1 do Capítulo 13 usa o cubo de 20 mm para esse teste.

## 5.5 A retração: o ajuste contra os fios (stringing)

A retração é o recuo do filamento quando o bico viaja sem imprimir. Na K2 Plus, o perfil usa 0,8 mm a 40 mm/s, com retorno (deretraction) a 40 mm/s e z-hop de 0,4 mm. São números pequenos porque a K2 Plus tem extrusor direto — o motor fica logo acima do bico, e o filamento responde na hora. Numa impressora Bowden (com o tubo longo entre o motor e o bico), a retração seria de 4 mm a 6 mm.

Os sintomas da retração errada:

- **Fios entre as partes (stringing):** a retração está curta ou lenta — suba o comprimento em 0,2 mm de cada vez, até 1,5 mm.
- **Falhas no início da linha (under-extrusion após o travel):** a retração está longa demais — o filamento demora a voltar. Desça o comprimento ou suba a velocidade de deretraction.
- **Bolhas no início da camada:** o z-hop está alto demais, ou a retração está longa. Desça o z-hop para 0,2 mm.

> **Exemplo — o teste de stringing:** o modelo `Overhang.stl` que acompanha o programa também serve para testar retração: imprima duas torres pequenas afastadas e veja se há fios entre elas. Sem fios, a retração está certa. Com fios finos como cabelo, suba 0,2 mm. Com fios grossos, suba 0,4 mm e confira a temperatura — filamento quente demais também deixa fios, mesmo com a retração certa.

## 5.6 Filamentos além do PLA: ABS, PETG, TPU e os especiais

| Filamento | Bico | Mesa | Ventoinha | Cuidados |
|---|---|---|---|---|
| PLA / Hyper PLA | 220 °C | 55–65 °C | 100% | O mais fácil; não precisa de câmara |
| PETG | 240–250 °C | 70–80 °C | 50% | Gruda demais na mesa — use cola ou mesa lisa |
| ABS / Hyper ABS | 250–260 °C | 90–100 °C | 0–20% | Precisa de câmara fechada e quente; solta fumaça — ventile |
| ASA | 250–260 °C | 90–100 °C | 0–20% | Como o ABS, mas resistente a UV (para peças externas) |
| TPU (flexível) | 220–240 °C | 50–60 °C | 50% | Imprima devagar (30 mm/s); a retração curta evita entupimento |
| PLA-CF / PLA com fibra | 220–240 °C | 55–65 °C | 100% | A fibra desgasta o bico — use bico de aço ou de rubi |
| Silk PLA | 200–220 °C | 55–65 °C | 100% | O brilho depende da temperatura — mais quente, mais brilhante |

> **Atenção:** ABS e ASA soltam fumos que irritam as vias respiratórias. Imprima com a câmara fechada e o ambiente ventilado — ou melhor, com exaustão. Não imprima ABS num quarto fechado onde alguém dorme. O PLA e o PETG são seguros para uso doméstico normal.

## 5.7 Misturar filamentos e o CFS

O recurso "Mixed filaments" do painel direito é para as impressoras com CFS (Creality Filament System) — o sistema de troca automática de filamento da K2 Plus, que alimenta até quatro rolos e troca de cor no meio da impressão. O "Add mixed filament" adiciona um segundo filamento à placa, e o programa gera a torre de purga (prime tower) para limpar o bico a cada troca.

Sem CFS, o recurso não faz nada — a K2 Plus sem o CFS instalado imprime com um só filamento por vez. Para imprimir em duas cores sem CFS, o caminho é pausar a impressão na altura certa, trocar o rolo manualmente e continuar — o programa gera o G-code com a pausa (o comando M600) se você configurar a troca de filamento por camada (Capítulo 6.7).

## 5.8 Criar o seu perfil de filamento

Quando o filamento que você usa não tem perfil pronto — um PLA de outra marca, por exemplo — crie o seu:

1. Selecione o filamento genérico mais próximo (Generic PLA para um PLA, Generic PETG para um PETG).
2. Ajuste as temperaturas e o fluxo conforme a embalagem do filamento e os seus testes.
3. Clique no ícone de disquete no topo do painel direito para salvar como um novo perfil, com o nome do filamento e da marca.
4. O perfil salvo aparece na lista de filamentos, na seção de perfis do usuário, e pode ser selecionado como qualquer outro.

> **Dica:** salve o perfil com o nome da marca e do material — "PLA PrintaLot Preto", por exemplo. Daqui a três meses, quando você comprar outro rolo da mesma marca, o perfil está lá, com os valores que já funcionaram. E se o rolo novo se comportar diferente, ajuste e salve de novo — os perfis são baratos de criar e caros de perder.

## 5.9 O filamento e a umidade

O PLA absorve umidade do ar — e o filamento úmido imprime mal: estala no bico, deixa bolhas na peça e perde resistência. Os sinais de filamento úmido são inconfundíveis: estalos e chiados durante a impressão, superfície áspera com microbolhas, e fios quebradiços que estalam ao dobrar.

Guarde os rolos em saco fechado com sílica, e seque o rolo úmido num secador de filamento (ou no forno, a 45 °C por 4 horas, com cuidado). Na K2 Plus, o CFS tem secagem embutida — deixe o rolo secando antes de imprimir peças críticas.

## 5.10 A secagem do filamento: quando e como

O filamento úmido é a causa mais subestimada de defeitos. Os sinais:

- **Estalos e chiados** durante a impressão — a água no filamento vira vapor no bico e estoura.
- **Superfície áspera com microbolhas** — o vapor deixa crateras na superfície.
- **Fios quebradiços** — o filamento úmido quebra ao dobrar, em vez de flexionar.
- **Stringing que não resolve com retração** — o vapor empurra o filamento para fora do bico.

A secagem é simples: secador de filamento a 45 °C por 4 horas para PLA e PETG, a 65 °C por 6 horas para ABS e Nylon. Sem secador, o forno a 45 °C por 4 horas funciona — com o termômetro conferindo, porque o forno comum oscila e pode derreter o rolo. Na K2 Plus com CFS, o CFS tem secagem embutida — deixe o rolo secando antes de imprimir peças críticas.

> **Dica:** o teste do filamento úmido é dobrar a ponta: o filamento seco flexiona e volta; o úmido quebra com um estalo seco. Faça o teste antes de cada impressão importante — leva 5 segundos e evita uma impressão perdida.

## 5.11 Guardar os rolos: o que funciona

- **Saco fechado com sílica:** o básico — o rolo dentro de um saco zip com dois sachês de sílica. Dura semanas.
- **Caixa hermética com sílica:** o melhor custo-benefício — uma caixa de plástico com vedação e um pote de sílica. Dura meses.
- **Secador de filamento:** o ideal — o rolo fica seco e pronto para usar. Alguns secadores alimentam a impressora direto, sem tirar o rolo.
- **Nunca deixe o rolo na impressora por semanas:** o filamento exposto ao ar absorve umidade em dias — principalmente em clima úmido. Tire o rolo e guarde fechado quando não for imprimir por mais de uma semana.

## 5.12 Os testes de calibração: temperatura, retração e fluxo

Três testes calibram o filamento novo — e cada um leva menos de uma hora:

- **Torre de temperatura:** uma torre com seções impressas a temperaturas diferentes (190 °C a 230 °C para PLA). A seção mais limpa — sem stringing, sem falhas, com boa aderência entre camadas — é a temperatura certa do seu filamento.
- **Teste de retração:** duas torres afastadas, impressas com retrações diferentes. A retração sem fios é a certa — comece em 0,8 mm e suba de 0,2 em 0,2 mm.
- **Cubo de parede única:** um cubo com uma só parede, para medir o fluxo com o paquímetro (Capítulo 5.4). A parede de 0,42 mm tem que medir 0,42 mm.

> **Exemplo — o filamento novo:** comprou um PLA de outra marca? Imprima a torre de temperatura primeiro (30 minutos), depois o teste de retração (20 minutos) e o cubo de parede única (10 minutos). Em uma hora, você tem a temperatura, a retração e o fluxo do filamento novo — e salva como perfil (Capítulo 5.8). Sem os testes, você adivinha — e adivinhar custa impressões perdidas.

## 5.13 O filamento e a cor: o que a cor muda

A cor do filamento muda mais do que parece:

- **Filamento branco e claro:** precisa de temperatura um pouco mais alta — o pigmento branco (dióxido de titânio) dificulta a fusão. Suba 5 °C.
- **Filamento preto:** funde mais fácil — o pigmento preto absorve calor. A temperatura do perfil funciona bem.
- **Filamento translúcido:** mostra as falhas internas — o preenchimento aparece através das paredes. Use 3 paredes em vez de 2 para esconder o preenchimento.
- **Filamento silk (seda):** o brilho depende da temperatura — mais quente, mais brilhante. Imprima a torre de temperatura para achar o brilho que você quer.
- **Filamento com fibra (CF):** desgasta o bico de latão — use bico de aço endurecido ou de rubi, ou troque o bico de latão com frequência.

---

## 5.14 O CFS em detalhe: como funciona

O CFS (Creality Filament System) é o sistema de troca automática de filamento da K2 Plus: uma caixa com quatro slots, cada um com um rolo, ligada à impressora por um tubo. O CFS alimenta o filamento do slot ativo, e quando o programa pede outra cor, o CFS recolhe o filamento atual e alimenta o próximo — automaticamente, no meio da impressão.

O CFS também seca os rolos — tem um secador embutido, que mantém os filamentos secos enquanto estão guardados. E o CFS detecta quando o rolo acaba — e troca para o próximo rolo do mesmo material, sem parar a impressão.

Sem o CFS, a K2 Plus imprime com um só filamento por vez — e a troca de cor é manual, com pausa (Capítulo 5.7). O CFS é um acessório — nem toda K2 Plus tem um. Se a sua não tem, o recurso "Mixed filaments" do painel direito não faz nada — e a impressão multicolor é com pausa manual.

## 5.15 Trocar o filamento no meio da impressão (sem CFS)

Sem CFS, a troca de filamento no meio da impressão é manual:

1. **Configure a pausa** na camada certa — no programa, marcando a camada de troca, ou no G-code, com o comando M600.
2. **A impressora pausa** na camada marcada — o bico se afasta e espera.
3. **Troque o rolo** — retire o filamento atual (com o bico quente) e coloque o novo.
4. **Purgue o bico** — extruda um pouco do filamento novo até sair limpo, sem a cor anterior.
5. **Continue a impressão** — pela tela da impressora.

A purga é o passo que decide se a troca fica limpa — se a cor anterior contaminar a nova, a peça sai manchada (Capítulo 11.24). Purgue até o filamento sair na cor nova, sem mistura.

---

## 5.16 O PLA-CF e os filamentos abrasivos: o cuidado com o bico

O PLA-CF (PLA com fibra de carbono) e os demais filamentos com fibra (PETG-CF, Nylon-CF) têm fibras curtas misturadas ao plástico — e as fibras desgastam o bico de latão. Um bico de latão dura cerca de 500 horas com PLA comum — com PLA-CF, dura 50 horas ou menos. O sintoma é o bico gasto: o furo alarga, as paredes saem grossas e o fluxo fica errado.

A solução é o bico de aço endurecido ou de rubi — que resiste às fibras. O bico de aço precisa de 5 °C a 10 °C a mais que o de latão, porque o aço conduz pior o calor — ajuste a temperatura quando trocar o bico. E o bico de rubi (com a ponta de rubi) é o mais durável — e o mais caro.

> **Atenção:** o filamento abrasivo também desgasta o tubo e a engrenagem do extrusor — não só o bico. Se você imprimir muito PLA-CF, confira a engrenagem do extrusor com frequência (Capítulo 11.37). O PLA-CF é ótimo para peças rígidas e leves — mas cobra o preço no desgaste.

## 5.17 O filamento e a temperatura ambiente

A temperatura ambiente afeta a impressão — principalmente no inverno:

- **Frio (abaixo de 15 °C):** a mesa e o bico demoram mais para aquecer, a peça esfria rápido demais e a aderência entre camadas cai. Feche a porta da impressora e suba a temperatura do bico em 5 °C.
- **Calor (acima de 30 °C):** o filamento amolece no tubo, a retração fica menos eficaz e o stringing aumenta. Desça a temperatura do bico em 5 °C e confira a ventilação.
- **Umidade alta:** o filamento absorve umidade mais rápido — guarde os rolos fechados (Capítulo 5.11) e seque antes de imprimir (Capítulo 5.10).

A K2 Plus, com a câmara fechada, isola a peça da temperatura ambiente — é uma das vantagens da impressora fechada. Mas o filamento no rolo, fora da câmara, continua exposto ao ambiente.

---

## 5.18 O filamento e o diâmetro real: por que medir

O perfil diz que o filamento tem 1,75 mm — mas o diâmetro real varia. Um rolo de 1,75 mm pode medir 1,72 mm ou 1,78 mm — e a diferença de 0,03 mm muda o fluxo em 3,5%. O volume do filamento depende do quadrado do diâmetro — uma variação pequena no diâmetro é uma variação grande no volume.

Meça o filamento com o paquímetro em três pontos do rolo e use a média no perfil — o campo `filament_diameter`. Se o filamento medir 1,72 mm, coloque 1,72 mm no perfil — o programa ajusta a extrusão sozinho. E meça de novo a cada rolo novo — cada rolo tem o seu diâmetro.

> **Exemplo — o fluxo que não fecha:** o cubo sai com as paredes grossas demais, e o flow ratio já está em 0,90 — abaixo do normal. Meça o filamento: se ele medir 1,80 mm em vez de 1,75 mm, o programa está extrudando 6% a mais sem saber — e o flow ratio baixo está compensando o diâmetro errado. Corrija o diâmetro no perfil e volte o flow ratio para 0,95.

## 5.19 A lista de filamentos na tela: o que aparece

A captura abaixo é a lista de filamentos aberta, com o Hyper PLA destacado em verde — o filamento ativo:

![A lista de filamentos do sistema, com o Hyper PLA destacado em verde](imagens/cap-08-01.png)

A lista mostra as duas seções — Creality e Generic — e o Hyper PLA marcado como o atual. O destaque verde é o sinal de qual filamento está ativo: trocar o filamento é clicar noutro nome da lista e confirmar que o chip do painel direito mudou. Se o chip não mudar, o clique não registrou — clique de novo no nome, com o painel focado.

> **Dica:** a lista de filamentos é longa — role para baixo para ver a seção Generic completa. Os filamentos genéricos ficam depois dos da Creality, e a lista não mostra tudo de uma vez — é preciso rolar.

## 5.20 O perfil de filamento do usuário: onde fica

Os perfis de filamento que você cria (Capítulo 5.8) ficam em `~/.config/Creality/Creality Print/7.3/user/default/filament/` — arquivos JSON como os do sistema, com o nome que você deu. Na sessão deste guia, essa pasta estava vazia — nenhum perfil de usuário tinha sido criado ainda.

Os perfis do sistema ficam em `squashfs-root/resources/profiles/Creality/filament/` (no AppImage extraído) e em `~/.config/Creality/Creality Print/7.3/system/Creality/filament/` (na configuração do usuário). Os perfis do usuário têm prioridade sobre os do sistema — se houver um perfil de usuário com o mesmo nome de um do sistema, o do usuário é o usado.

> **Dica:** o backup da pasta `user/default/` é o backup de todos os seus perfis — de filamento, de máquina e de processo. Copie essa pasta para um lugar seguro de tempos em tempos (Capítulo 2.18). Se trocar de computador, copie a pasta e os seus perfis vão junto.

## 5.21 O filamento e o perfil: o resumo

O capítulo 5 em uma tabela — o que cada ajuste faz e quando mexer:

| Ajuste | Valor padrão (Hyper PLA) | Quando mexer | Efeito |
|---|---|---|---|
| Temperatura do bico | 220 °C | Stringing, delaminação, falhas | Mais quente: mais fusão; mais frio: menos fios |
| Temperatura da mesa | 55–65 °C | Descolamento, warping | Mais quente: mais aderência |
| Temperatura da câmara | 35 °C | Delaminação em ABS | Mais quente: menos contração |
| Flow ratio | 0,95 | Paredes com falhas ou excesso | Mais: mais material; menos: menos material |
| Retração | 0,8 mm a 40 mm/s | Stringing | Mais: menos fios; menos: menos falhas |
| Ventoinha | 100% | Balanços caídos, pontes caídas | Mais: mais resfriamento |
| Velocidade volumétrica | 23 mm³/s | Impressão lenta demais | É o gargalo — não suba sem subir a temperatura |
| Diâmetro do filamento | 1,75 mm | Fluxo que não fecha | Meça o rolo e use o valor real |
| Purga na torre | 15 mm³ | Manchas na troca de cor | Mais: troca mais limpa |

A regra geral: mude um ajuste de cada vez, e imprima o cubo de 20 mm para ver o efeito. Mudar dois ajustes juntos não diz qual deles resolveu — ou causou — o problema. O cubo é o teste barato (Capítulo 5.4) e o diário (Capítulo 13.16) é o registro do que funcionou.

---

# Capítulo 6 — Processo: os parâmetros de fatiamento

## 6.1 O perfil de processo: 0.20mm Standard

O perfil de processo ativo na K2 Plus é o **0.20mm Standard @Creality K2 Plus 0.4 nozzle** — camada de 0,2 mm, o equilíbrio entre qualidade e velocidade. O programa traz vários perfis de processo para a K2 Plus com bico 0,4: 0.08mm Standard, 0.12mm Standard, 0.16mm Standard, 0.20mm Standard e 0.08mm HueForge (para litofanes e impressões com troca de cor por camada). Com o bico 0,2, há os perfis 0.06mm, 0.08mm, 0.10mm, 0.12mm e 0.14mm Standard; com o bico 0,6, o 0.18mm Standard; e os demais bicos têm os seus próprios.

A regra é simples: **camada mais fina, mais detalhe e mais tempo; camada mais grossa, mais rápido e menos detalhe**. O cubo de 20 mm com camada de 0,2 mm leva 13m18s; com camada de 0,12 mm, levaria cerca de 22 minutos; com camada de 0,28 mm, cerca de 10 minutos. Para a primeira impressão, fique no 0.20mm Standard — é o perfil que este guia usa em todos os valores.

Os valores do perfil 0.20mm Standard, extraídos do arquivo `0.20mm Standard @Creality K2 Plus 0.4 nozzle.json`:

| Grupo | Campo | Valor |
|---|---|---|
| Camada | layer_height | 0,2 mm |
| Camada | initial_layer_print_height | 0,2 mm |
| Linha | line_width | 0,42 mm |
| Linha | initial_layer_line_width | 0,5 mm |
| Paredes | wall_loops | 2 |
| Topo/base | top_shell_layers | 5 (0,8 mm) |
| Topo/base | bottom_shell_layers | 3 |
| Preenchimento | sparse_infill_density | 15% |
| Preenchimento | sparse_infill_pattern | grid (grade) |
| Preenchimento | internal_solid_infill_pattern | monotonic |
| Topo | top_surface_pattern | monotonicline |
| Costura | seam_position | aligned (alinhada) |
| Suporte | enable_support | 0 (desligado) |
| Suporte | support_type | normal (auto) |
| Suporte | support_threshold_angle | 30° |
| Aderência | brim_type | auto_brim |
| Aderência | brim_width | 5 mm |
| Aderência | skirt_loops | 0 |
| Velocidade | outer_wall_speed | 200 mm/s |
| Velocidade | inner_wall_speed | 300 mm/s |
| Velocidade | sparse_infill_speed | 270 mm/s |
| Velocidade | internal_solid_infill_speed | 250 mm/s |
| Velocidade | top_surface_speed | 200 mm/s |
| Velocidade | travel_speed | 500 mm/s |
| Velocidade | initial_layer_speed | 60 mm/s |
| Velocidade | bridge_speed | 50 mm/s |
| Torre | enable_prime_tower | 1 (ligada) |
| Torre | flush_into_support | 1 (ligado) |
| Torre | flush_into_infill | 0 (desligado) |

## 6.2 Altura de camada e largura de linha

A altura de camada é a espessura de cada fatia. 0,2 mm com bico 0,4 é o padrão porque é metade do diâmetro do bico — a regra prática é que a camada não passe de 75% do diâmetro do bico (0,3 mm para o bico 0,4) nem fique abaixo de 25% (0,1 mm). Abaixo disso, o bico "esmaga" a camada e a impressão fica lenta sem ganhar qualidade; acima disso, as camadas não grudam direito.

A largura de linha é a largura do fio depositado. O padrão é 0,42 mm — um pouco mais que o diâmetro do bico (0,4 mm), porque o filamento se espalha ao sair do bico. A primeira camada usa linha mais larga (0,5 mm) para grudar melhor na mesa.

> **Exemplo — a conta do tempo:** o cubo de 20 mm com camada de 0,2 mm tem 100 camadas. Com camada de 0,1 mm, teria 200 camadas — o dobro de camadas, o dobro de tempo, e o dobro de chances de algo dar errado. Com camada de 0,3 mm, teria 67 camadas — mais rápido, mas as camadas ficam visíveis na lateral da peça. Para peças funcionais, 0,2 mm é o ponto certo; para peças de exposição, 0,12 mm ou 0,16 mm; para protótipos rápidos, 0,28 mm.

## 6.3 Paredes, topo e base

As paredes (wall loops) são as linhas externas da peça. Duas paredes é o padrão — o suficiente para a maioria das peças. Mais paredes, mais resistência e mais tempo: cada parede extra adiciona o perímetro inteiro da peça em cada camada.

O topo (top shell) tem 5 camadas (0,8 mm) e a base (bottom shell) tem 3 camadas. São as "tampas" da peça — as camadas sólidas que fecham o preenchimento por cima e por baixo. Cinco camadas no topo garantem que o preenchimento não apareça através da superfície (o defeito chamado "pillowing", o topo afundado). Se o topo da peça sair com buracos ou com o preenchimento visível, suba o top shell para 6 ou 7 camadas.

A opção "Only one wall on top surfaces" (marcada por padrão) faz o programa usar uma só parede nas superfícies superiores — o acabamento fica mais limpo, sem a marca da segunda parede no topo. A opção "Only one wall on first layer" (desmarcada) faz o mesmo na primeira camada — marque se a primeira camada estiver com falhas nas bordas.

> **Dica:** para peças que precisam de resistência — um suporte, um gancho, uma engrenagem — suba as paredes para 3 ou 4 em vez de subir o preenchimento. As paredes respondem por quase toda a resistência da peça; o preenchimento é só o recheio. Uma peça com 4 paredes e 15% de infill é mais forte que uma com 2 paredes e 50% de infill — e mais leve.

## 6.4 Preenchimento (infill): densidade e padrão

O preenchimento é a estrutura interna da peça. O padrão é 15% em grade (grid) — leve, rápido e suficiente para a maioria das peças. O padrão interno sólido (internal solid infill) é monotonic, e o padrão da superfície superior (top surface) é monotonicline — os dois dão o acabamento mais liso no topo.

Os padrões de preenchimento, do mais leve ao mais forte:

- **Grid (grade):** o padrão. Rápido, leve, bom para peças decorativas e protótipos.
- **Triangles (triângulos):** mais forte que a grade, um pouco mais lento. Bom para peças funcionais.
- **Gyroid (giroide):** o mais forte por peso — a estrutura curva distribui a força em todas as direções. Mais lento, mas é o padrão para peças que vão sofrer esforço.
- **Honeycomb (colmeia):** forte e bonito, mas lento. Mais usado por estética que por resistência.
- **Cubic:** o equilíbrio entre força e velocidade, com estrutura tridimensional.

A densidade segue a mesma lógica: 15% para decorativas, 20–30% para funcionais, 50% ou mais para peças que vão sofrer carga, 100% (sólido) só quando a peça precisa ser maciça — e quase nunca precisa: uma peça com 4 paredes e 50% de gyroid é mais forte que uma peça sólida, e usa metade do filamento.

> **Exemplo — o custo do preenchimento:** o cubo de 20 mm com 15% de infill usa 4,35 g e leva 13m18s. Com 100% de infill, usaria cerca de 10 g e levaria 25 minutos — para uma peça que não precisa ser maciça. O preenchimento é o ajuste que mais desperdiça filamento quando exagerado.

## 6.5 Velocidades: o que cada número faz

As velocidades do perfil são por tipo de linha — e cada uma tem um motivo:

- **Parede externa (outer wall), 200 mm/s:** a parede que se vê. Mais devagar que a interna, porque a qualidade da superfície importa — velocidade demais na parede externa deixa marcas e ondulações.
- **Parede interna (inner wall), 300 mm/s:** a parede que não se vê. Vai rápido porque ninguém vai olhar para ela.
- **Preenchimento esparso (sparse infill), 270 mm/s:** o recheio. Vai rápido porque fica escondido.
- **Preenchimento sólido interno (internal solid infill), 250 mm/s:** as camadas sólidas internas. Um pouco mais devagar que o esparso, porque sustentam o topo.
- **Superfície superior (top surface), 200 mm/s:** a última camada. Devagar, como a parede externa, porque é a face que se vê.
- **Deslocamento (travel), 500 mm/s:** o movimento do bico sem extrudar. Vai no máximo que a máquina permite — quanto mais rápido, menos tempo perdido.
- **Primeira camada (initial layer), 60 mm/s:** devagar, para a primeira camada grudar bem na mesa. É o número mais importante da lista — subir a primeira camada para 100 mm/s é o jeito mais rápido de descolar a peça.
- **Ponte (bridge), 50 mm/s:** a velocidade sobre os vãos (bridges) — devagar, para o filamento esticar sem cair.

As acelerações do perfil são 5.000 mm/s² para as paredes externa e interna — bem abaixo do máximo da máquina (30.000 mm/s²). A aceleração controla o quanto a velocidade muda de repente: aceleração alta demais deixa marcas nos cantos (o "ringing", as ondulações ao lado dos cantos); aceleração baixa demais deixa a impressão lenta.

> **Dica:** se a peça sair com ondulações ao lado dos cantos (ringing), desça a aceleração da parede externa para 3.000 mm/s². Se a impressão estiver lenta demais e a peça for simples, suba a parede interna para 400 mm/s — mas confira o limite volumétrico do filamento (23 mm³/s para o Hyper PLA): acima dele, o bico não consegue fundir o filamento a tempo e a peça sai com falhas.

## 6.6 Costura (seam): onde a camada começa e termina

Cada camada começa e termina num ponto — a costura (seam). No ponto da costura fica uma pequena marca, porque o bico para e recomeça a extrusão ali. O perfil usa costura **alinhada (aligned)** — todas as costuras no mesmo lugar, formando uma linha vertical discreta na lateral da peça.

As opções de costura:

- **Aligned (alinhada):** todas as costuras no mesmo ponto. Uma linha visível, mas previsível — e fácil de lixar ou de esconder na parte de trás da peça.
- **Rear (traseira):** as costuras na parte de trás do modelo (o lado oposto à câmera). Bom para peças de exposição.
- **Random (aleatória):** cada camada começa num ponto diferente. Não há linha visível, mas há pontinhos espalhados por toda a superfície.
- **Nearest (mais próxima):** a costura no ponto mais próximo do fim da camada anterior — o mais rápido, mas imprevisível.

> **Exemplo — a costura no lugar certo:** num vaso, a costura alinhada forma uma linha vertical que parece parte do desenho. Num boneco, a costura alinhada na parte de trás some. Num cubo de calibração, tanto faz — o cubo é simétrico. Se a costura estiver aparecendo na frente da peça, mude para Rear ou gire o modelo para a costura ficar atrás.

## 6.7 Suportes no processo: o que o perfil traz desligado

O perfil 0.20mm Standard vem com o suporte **desligado** (`enable_support = 0`). O tipo de suporte configurado é o normal automático, com ângulo-limite de 30° — mas como o suporte está desligado, o ângulo não faz nada até você ligar.

Ligar o suporte é um clique no painel de processo (ou na aba de suportes) — e o Capítulo 7 explica quando ligar, qual tipo usar e como ajustar. O resumo: ligue quando a peça tiver balanços acima de 30° ou partes flutuando; deixe desligado quando a peça for plana ou quando os balanços forem pequenos.

## 6.8 Criar o seu perfil de processo

Quando um ajuste funciona — uma altura de camada, uma velocidade, um preenchimento — salve como perfil:

1. Ajuste os parâmetros no painel direito.
2. Clique no ícone de disquete no topo do painel para salvar o perfil com um nome — "0.20mm Rápido", por exemplo.
3. O perfil salvo aparece na lista de processos, junto com os do sistema, e pode ser selecionado como qualquer outro.

Os perfis personalizados ficam em `~/.config/Creality/Creality Print/7.3/user/default/process/` — arquivos JSON como os do sistema. Fazer backup dessa pasta é fazer backup dos seus processos.

> **Dica:** crie três perfis e pare por aí: um "Rascunho" (camada 0,28 mm, rápido, para protótipos), um "Padrão" (0,20 mm, o do sistema) e um "Qualidade" (0,12 mm, devagar, para peças de exposição). Três perfis cobrem 95% das impressões — mais que isso vira confusão na hora de escolher.

---

## 6.9 O gerador de paredes: classic ou Arachne

O `wall_generator` do perfil é o **classic** — o algoritmo clássico de geração de paredes. A alternativa é o **Arachne**, que ajusta a largura da linha para preencher as paredes finas — em vez de deixar um vão entre duas paredes que não cabem, o Arachne alarga uma parede para preencher o vão.

O classic é mais previsível: as paredes têm sempre a mesma largura (0,42 mm), e o que não cabe vira gap infill (o preenchimento de vão, 4 segundos no cubo). O Arachne é melhor para peças com paredes de espessura variada — ele preenche os vãos que o classic deixaria. Mas o Arachne muda a largura da linha ao longo da peça, o que pode deixar a superfície menos uniforme.

> **Dica:** para peças funcionais com paredes de espessura variada (uma caixa com paredes de 1 mm e de 1,5 mm), o Arachne preenche melhor. Para peças de exposição com paredes uniformes, o classic dá o acabamento mais limpo. O perfil padrão usa o classic — e para a maioria das peças, é o certo.

## 6.10 O ironing: o alisamento do topo

O ironing (alisamento) passa o bico quente sobre a última camada, sem extrudar (ou extrudando muito pouco), para alisar o topo. O perfil vem com o ironing desligado (`ironing_type`: no ironing) — porque ele dobra o tempo da última camada.

Quando ligar: peças de exposição com topo grande e plano — uma placa, uma tampa, uma base. O topo fica liso, sem as marcas das linhas. Quando não ligar: peças funcionais (o topo liso não importa) e peças com topo pequeno (o ganho é mínimo e o tempo é o mesmo).

> **Exemplo — o topo alisado:** uma placa com texto em relevo no topo, impressa com ironing, sai com o topo liso e o texto nítido. Sem ironing, o topo tem as marcas das linhas e o texto fica menos legível. O ironing é o acabamento que separa a peça "impressa" da peça "acabada".

## 6.11 A pele difusa (fuzzy skin): o acabamento texturizado

O fuzzy skin é um recurso que deixa a superfície da peça com uma textura áspera e fosca — o bico oscila levemente durante a parede externa, criando uma superfície que esconde as marcas de camada e dá um acabamento que parece lixa fina.

Não está no perfil padrão — é um recurso a ligar por peça. Use quando a peça vai ser manuseada (um cabo, um suporte) e a textura melhora a pegada — ou quando a peça tem marcas de camada que você quer esconder. Não use em peças de exposição que precisam de superfície lisa, nem em peças com encaixes — a textura muda as dimensões da superfície.

## 6.12 A compensação do pé de elefante (elephant foot)

O elephant's foot (Capítulo 11.21) é a base alargada — a primeira camada esmagada. O programa tem uma compensação para isso: a `elephant_foot_compensation`, que encolhe a primeira camada em X e Y para compensar o alargamento. O valor típico é 0,1 mm a 0,2 mm.

Se a base da peça sai sempre alargada, ligue a compensação com 0,15 mm — a primeira camada sai 0,15 mm menor de cada lado, e o esmagamento traz de volta ao tamanho certo. Se a base sai certa sem compensação, deixe desligado — a compensação numa base certa deixa a base menor que o resto.

---

## 6.13 As velocidades de ponte e de balanço (overhang)

Além da velocidade de ponte (50 mm/s), o perfil controla a velocidade dos balanços — as linhas inclinadas que se sustentam parcialmente. Os balanços imprimem mais devagar que as paredes normais, porque o filamento precisa de tempo para grudar na camada anterior antes de cair.

Se os balanços saírem caídos, desça a velocidade do balanço e suba a ventoinha — o resfriamento rápido é o que segura o filamento no ar. E se o balanço for maior que 60°, nem a velocidade baixa salva — é hora do suporte (Capítulo 7).

## 6.14 As paredes finas: o gap infill

Quando duas paredes não cabem no espaço — uma parede de 1 mm com linha de 0,42 mm, por exemplo — sobra um vão de 0,16 mm entre elas. O programa preenche o vão com o gap infill — o preenchimento de vão, que aparece na tabela de tipos de linha do cubo (4 segundos, 0,00 m, 0,00 g — desprezível no cubo, mas importante em peças com paredes finas).

O gap infill é o sintoma de uma parede com espessura que não é múltiplo da largura de linha. Se a peça tem paredes de 1 mm e a linha é 0,42 mm, duas paredes dão 0,84 mm e sobram 0,16 mm de vão. A solução é desenhar as paredes com espessura múltipla da linha (0,84 mm ou 1,26 mm, para duas ou três paredes) — ou usar o gerador Arachne (Capítulo 6.9), que ajusta a largura da linha para preencher o vão.

## 6.15 A primeira camada: a velocidade e a largura

A primeira camada tem dois números próprios: a velocidade (60 mm/s) e a largura de linha (0,5 mm). Os dois têm o mesmo objetivo — grudar na mesa:

- **A velocidade baixa (60 mm/s)** dá tempo para o filamento se espalhar e grudar antes de o bico se mover.
- **A linha larga (0,5 mm)** aumenta a área de contato com a mesa — mais filamento tocando a mesa, mais aderência.

Se a primeira camada não grudar, não suba a velocidade — desça para 40 mm/s e alargue a linha para 0,6 mm. A primeira camada é a base de tudo: se ela falhar, a impressão inteira falha.

## 6.16 Os perímetros pequenos: a velocidade reduzida

Os perímetros pequenos — os detalhes finos, os furos pequenos, as curvas fechadas — imprimem mais devagar que os perímetros grandes. O motivo é a física: numa curva fechada, o bico muda de direção o tempo todo, e a velocidade alta deixa a curva imprecisa.

O programa reduz a velocidade automaticamente nos perímetros pequenos — e é por isso que os furos saem menores que o desenhado (o furo de 3 mm sai com 2,8 mm, por exemplo). A correção é desenhar o furo 0,2 mm maior que o necessário — ou usar a compensação de furo (hole compensation), se o perfil tiver. Para peças com encaixes, o teste da caixa com tampa (Projeto 5) mostra a folga real.

---

## 6.17 O perfil HueForge: para litofanes

O perfil 0.08mm HueForge é para litofanes — as peças que revelam uma imagem quando a luz passa por elas. O litofane é impresso com camadas finas (0,08 mm) e com trocas de cor por camada — cada camada numa cor, e a espessura de cada cor forma a imagem.

O HueForge é um programa à parte que gera o litofane — e o perfil 0.08mm HueForge no Creality Print é o perfil de impressão para o litofane gerado no HueForge. Se você não usa o HueForge, o perfil não faz falta — mas ele mostra que o Creality Print tem perfis para técnicas específicas, não só para impressão comum.

## 6.18 Os perfis por bico: o que muda

Cada bico tem os seus perfis de processo — e o que muda é a altura de camada:

- **Bico 0,2 mm:** perfis de 0,06 mm a 0,14 mm — para miniaturas e detalhes finos. A camada máxima é 0,15 mm (75% de 0,2 mm).
- **Bico 0,4 mm:** perfis de 0,08 mm a 0,20 mm — o padrão, para a maioria das peças. A camada máxima é 0,32 mm.
- **Bico 0,6 mm:** perfil de 0,18 mm — para peças grandes e rápidas. A camada máxima é 0,45 mm.
- **Bico 0,8 mm:** perfis de camada grossa — para peças muito grandes, em que a velocidade importa mais que o detalhe.

A regra é a mesma em todos: a camada não passa de 75% do diâmetro do bico (Capítulo 6.2). Trocar o bico é trocar os perfis — e o programa mostra só os perfis do bico ativo.

---

## 6.19 O perfil 0.08mm Standard e a camada fina

O perfil 0.08mm Standard é o mais fino da K2 Plus com bico 0,4 — camada de 0,08 mm, o mínimo do bico (Capítulo A.1). É o perfil para miniaturas e para peças com detalhes muito finos — e o preço é o tempo: uma peça que leva 1 hora com 0,2 mm leva 2h30 com 0,08 mm.

A camada de 0,08 mm tem duas armadilhas:

- **O fluxo:** a camada fina precisa de fluxo preciso — qualquer erro no fluxo aparece na superfície. Calibre o fluxo com o cubo de parede única (Capítulo 5.4) antes de imprimir com 0,08 mm.
- **O tempo:** 2h30 para uma peça pequena é muito tempo — e cada hora é uma chance de algo dar errado. Use 0,08 mm só para peças que realmente precisam — miniaturas e litofanes. Para o resto, 0,12 mm já é fino o suficiente.

> **Exemplo — a miniatura em 0,08 mm:** uma miniatura de 80 mm com 0,08 mm leva cerca de 4 horas e mostra detalhes que a de 0,12 mm não mostra — os dedos, as escamas, o relevo do rosto. A de 0,12 mm leva 2h30 e mostra quase tudo — e a diferença só aparece olhando de perto. Para a maioria das miniaturas, 0,12 mm é o ponto certo; 0,08 mm é para as peças que vão ser fotografadas de perto.

## 6.20 Os perfis de processo por material: o que muda

O processo muda com o material — e não é só a temperatura (que é do filamento). O que muda no processo:

- **PLA:** ventoinha em 100%, velocidades altas (200–300 mm/s), suporte com folga de 0,2 mm, brim automático.
- **PETG:** ventoinha em 50%, velocidades um pouco menores, suporte com folga de 0,25 mm (o PETG gruda mais), brim de 5 mm — o PETG descola mais fácil que o PLA.
- **ABS:** ventoinha em 0–20%, velocidades menores, câmara fechada e quente, brim de 10 mm — o ABS contrai e descola sem brim largo.
- **TPU:** velocidades baixas (30 mm/s), retração curta ou desligada, sem suporte — o TPU flexível não sustenta suporte.

O perfil de processo da K2 Plus é por impressora e por bico — não por material. O material entra pelo perfil do filamento, que traz as temperaturas e a ventoinha. Mas os ajustes de processo por material (a folga do suporte, o brim, as velocidades) são seus — salve um perfil de processo por material (Capítulo 6.8): "0.20mm PLA", "0.20mm PETG", "0.20mm ABS". Três perfis de processo e três perfis de filamento cobrem tudo.

## 6.21 O perfil de processo do usuário: onde fica e como nomear

Os perfis de processo que você cria (Capítulo 6.8) ficam em `~/.config/Creality/Creality Print/7.3/user/default/process/` — arquivos JSON como os do sistema, com o nome que você deu. Os perfis do sistema ficam em `squashfs-root/resources/profiles/Creality/process/` (no AppImage extraído) e em `~/.config/Creality/Creality Print/7.3/system/Creality/process/`.

O nome do perfil é o que você vê na lista — e o nome tem que dizer o que o perfil faz. Os nomes que funcionam:

- **"0.20mm Padrão"** — o perfil do dia a dia, igual ao do sistema.
- **"0.28mm Rascunho"** — camada grossa, rápido, para protótipos.
- **"0.12mm Qualidade"** — camada fina, devagar, para peças de exposição.
- **"0.20mm PETG"** — o perfil ajustado para PETG, com a folga do suporte em 0,25 mm e a ventoinha em 50%.
- **"0.20mm ABS"** — o perfil ajustado para ABS, com o brim de 10 mm e a ventoinha em 10%.

O nome com a camada, o uso e o material — "0.20mm PETG", por exemplo — diz tudo o que você precisa para escolher. E o número de perfis tem limite prático: três perfis de processo e três de filamento cobrem 95% das impressões (Capítulo 6.8). Mais que isso vira confusão na hora de escolher — e a confusão custa impressões erradas.

> **Dica:** quando um perfil novo funcionar melhor que o antigo, apague o antigo — perfis duplicados e desatualizados são a fonte mais comum de "imprimi com o perfil errado". O perfil certo é o que está na lista, com o nome certo, e só ele.

---

# Capítulo 7 — Suportes e aderência: segurar a peça sem estragar

## 7.1 Por que FDM precisa de suportes

Em FDM, o filamento derretido precisa de algo embaixo para se apoiar. Uma camada depositada no ar cai — ou estica como uma ponte, se a distância for curta. A regra prática do perfil da K2 Plus é o ângulo de 30°: superfícies inclinadas até 30° da vertical se sustentam sozinhas (cada camada se apoia um pouco na anterior); acima de 30°, o programa sugere suporte.

Na prática, isso significa:

- **Paredes verticais e tetos planos para baixo** precisam de suporte. Um teto horizontal (uma superfície plana virada para baixo) é o pior caso: sem suporte, o filamento cai no vazio.
- **Balanços (overhangs) até 45°** muitas vezes imprimem sem suporte, com um pouco de queda na ponta — aceitável numa peça funcional, inaceitável numa peça de exposição.
- **Pontes (bridges) curtas** — até 10 ou 15 mm — imprimem sem suporte, porque o filamento estica de um lado ao outro e se sustenta. Pontes longas precisam de suporte ou de velocidade de ponte baixa (50 mm/s no perfil).

> **Exemplo — o teste de balanço:** o modelo `Overhang.stl` que acompanha o programa tem balanços em vários ângulos. Imprima sem suporte e veja até que ângulo a peça sai limpa — esse é o ângulo real da sua impressora com o seu filamento. Na K2 Plus com Hyper PLA, o limite prático fica entre 45° e 60°, acima dos 30° do perfil — o perfil é conservador de propósito.

## 7.2 Ligar o suporte: normal ou árvore

O Creality Print tem dois tipos de suporte:

- **Normal (normal):** o suporte clássico — colunas verticais com uma interface no topo, que sustentam a peça por baixo. É o tipo configurado no perfil (`support_type = normal(auto)`). Funciona bem para tetos planos e balanços grandes. O ponto fraco é a marca que deixa na peça e o material que consome.
- **Tree (árvore):** o suporte em forma de árvore — galhos que se ramificam e tocam a peça em poucos pontos. Usa menos material, deixa menos marca e é mais fácil de remover. O ponto fraco é que não sustenta bem tetos planos grandes — os galhos tocam em pontos, não numa área.

Para a maioria das peças, o suporte normal é o ponto de partida. Para peças orgânicas (miniaturas, bustos, dragões), a árvore é melhor — ela contorna a peça sem cobrir tudo.

> **Dica:** o suporte automático ("auto") coloca suporte em tudo o que passa do ângulo-limite. O suporte manual deixa você pintar onde quer suporte — ou onde não quer. Para uma peça com um balanço pequeno que você aceita imprimir com queda, o manual economiza material e tempo: pinte suporte só onde realmente precisa.

## 7.3 Os parâmetros do suporte

Os valores do perfil para o suporte normal:

| Campo | Valor | O que significa |
|---|---|---|
| support_threshold_angle | 30° | Acima disso, o programa coloca suporte |
| support_base_pattern | rectilinear | O padrão da base do suporte |
| support_interface_top_layers | 2 | Duas camadas de interface no topo do suporte |
| support_top_z_distance | 0,2 mm | A distância entre o topo do suporte e a peça |
| support_bottom_z_distance | 0,2 mm | A distância entre a base do suporte e a mesa |
| support_object_xy_distance | 0,35 mm | A distância lateral entre o suporte e a peça |
| support_on_build_plate_only | 0 | O suporte pode nascer sobre a peça, não só na mesa |
| support_style | default | O estilo padrão de suporte |

A distância Z de 0,2 mm é o ajuste mais sensível: é a folga entre o suporte e a peça. Com 0,2 mm, o suporte solta fácil e deixa pouca marca — mas a superfície apoiada fica mais áspera. Com 0 mm, a superfície fica lisa, mas o suporte gruda e arranca pedaços da peça ao remover. Para PLA, 0,2 mm é o equilíbrio certo. Para PETG, suba para 0,25 mm — o PETG gruda mais.

> **Atenção:** o suporte com distância Z zero e o suporte "solúvel" são coisas diferentes. O suporte solúvel usa outro material (PVA ou BVOH) que dissolve em água — e precisa de impressora com dois bicos ou CFS. O suporte normal usa o mesmo filamento da peça, com a folga de 0,2 mm para soltar. Não confunda os dois: o suporte normal nunca dissolve.

## 7.4 Brim, skirt e raft: a aderência da primeira camada

A aderência é a "aba" de material ao redor da base da peça, que aumenta a área de contato com a mesa. O perfil usa **brim automático de 5 mm** (`brim_type = auto_brim`, `brim_width = 5`):

- **Brim automático:** o programa coloca brim só quando a peça precisa — peças pequenas, peças altas e estreitas, peças com pouca área de contato. Peças grandes e planas não ganham brim, porque já grudam bem.
- **Brim manual:** você escolhe a largura — 5 mm para peças normais, 10 mm para peças difíceis, 0 mm para desligar.
- **Skirt:** o contorno impresso ao redor da peça antes de começar, para purgar o bico. O perfil usa 0 voltas (desligado) — a K2 Plus purga o bico no início do G-code, então o skirt não faz falta.
- **Raft:** a "jangada" de material sob a peça inteira. O perfil não usa. O raft é o último recurso — para peças que não grudam de jeito nenhum, ou para mesas muito irregulares. Ele gasta material e tempo, e a base da peça fica áspera.

> **Exemplo — quando o brim salva a impressão:** uma peça alta e estreita (um poste, uma torre) tem pouca área de contato com a mesa — qualquer vibração descola. Com brim de 10 mm, a área de contato triplica e a peça fica. Sem brim, a mesma peça descola na metade. Para peças assim, o brim não é opcional — é o que segura a impressão.

## 7.5 Remover os suportes: antes ou depois

Os suportes do Creality Print são projetados para soltar com a mão — a folga de 0,2 mm faz o suporte se desprender com um puxão. A técnica:

1. **Deixe a peça esfriar** antes de tirar os suportes — o PLA quente é flexível e os suportes grudam mais.
2. **Puxe com a mão** os suportes grandes — eles saem em blocos.
3. **Use um alicate de corte** para os suportes pequenos e para os pontos de contato que restaram.
4. **Lixe as marcas** com lixa 220 e depois 400, se a peça for de exposição.

> **Dica:** se o suporte não sai nem com alicate, a distância Z está pequena demais — suba para 0,25 mm na próxima impressão. Se o suporte sai sozinho durante a impressão, a distância Z está grande demais — desça para 0,15 mm. O ajuste é fino e vale a pena: suporte que sai fácil e deixa pouca marca é o suporte certo.

## 7.6 A primeira camada: o diagnóstico visual

A primeira camada diz tudo sobre a impressão. Olhe para ela nos primeiros minutos:

- **Linhas que se tocam, sem buracos e sem sobreposição:** a altura do bico está certa. É assim que tem que ser.
- **Linhas separadas, com buracos entre elas:** o bico está longe demais da mesa — a primeira camada não está "esmagando" o suficiente. Abaixe o Z-offset em 0,05 mm.
- **Linhas transparentes e esmagadas, com rebarbas nas bordas:** o bico está perto demais — suba o Z-offset em 0,05 mm.
- **A peça descola nas bordas (warping):** a mesa está fria demais, ou há corrente de ar. Suba a temperatura da mesa em 5 °C, ligue o brim e feche a porta da impressora.
- **O filamento não sai do bico:** o bico está entupido ou a temperatura está baixa. Faça a purga manual e confira a temperatura.

> **Atenção:** a K2 Plus tem nivelamento automático — mas o nivelamento automático compensa a mesa torta, não substitui a limpeza. Uma mesa com gordura de dedo descola a peça mesmo nivelada. Limpe a mesa com álcool isopropílico antes de cada impressão — é o hábito que mais evita falhas.

## 7.7 Suportes em peças com texto e relevos

Texto em relevo e detalhes finos são os primeiros a sofrer com o suporte: o suporte cobre o detalhe, e ao remover, o detalhe vai junto. A regra é orientar a peça para o detalhe ficar para cima — a última camada tem a melhor resolução e não precisa de suporte.

Se o detalhe precisa ficar para baixo, use o suporte em árvore com distância Z de 0,25 mm — os galhos tocam em poucos pontos e o detalhe sobrevive. E reduza a densidade do suporte na região do detalhe, se o programa permitir — menos suporte, menos marca.

## 7.8 Quando NÃO usar suporte

Nem todo balanço precisa de suporte. Não use quando:

- O balanço for menor que 30° — o perfil já imprime sem suporte.
- A ponte for curta (menos de 15 mm) — o filamento estica e se sustenta.
- A peça for funcional e a queda no balanço não importar — um suporte de prateleira com a ponta um pouco caída continua segurando a prateleira.
- O suporte for cobrir um detalhe importante — às vezes é melhor aceitar a queda do que estragar o detalhe.

> **Exemplo — a peça que não precisa de suporte:** um suporte de parede com um braço inclinado a 45° imprime sem suporte na K2 Plus — a ponta fica um pouco caída, mas a peça funciona. O mesmo braço a 70° precisa de suporte, senão o filamento cai no vazio e o braço não se forma. O ângulo decide — e o teste de balanço (seção 7.1) mostra o ângulo real da sua máquina.

---

## 7.9 Pintar o suporte: o controle manual

O suporte automático coloca suporte em tudo o que passa do ângulo-limite — mas nem sempre é o que você quer. A pintura de suporte (support painting) deixa você marcar onde o suporte vai e onde não vai:

- **Pintar suporte:** marque as regiões que precisam de suporte — os balanços críticos, os tetos.
- **Bloquear suporte:** marque as regiões onde o suporte não pode ir — os detalhes, o texto, as superfícies que têm que ficar lisas.
- **Apagar:** remova a pintura e volte ao automático.

A pintura é feita na vista 3D, com o pincel — clique e arraste sobre a superfície do modelo. O suporte pintado aparece em cor diferente na prévia, e o suporte bloqueado some.

> **Exemplo — o detalhe que o suporte estragaria:** uma miniatura com o rosto virado para baixo — o suporte automático cobriria o rosto inteiro, e ao remover, o rosto iria junto. Pintando o suporte só no queixo e na base, o rosto fica limpo e a peça se sustenta. A pintura é o que separa o suporte "bom o suficiente" do suporte "certo".

## 7.10 O suporte em árvore: quando e como

O suporte em árvore (tree) é feito de galhos que se ramificam a partir da mesa e tocam a peça em poucos pontos. As vantagens sobre o normal:

- **Menos material:** os galhos usam menos filamento que as colunas do suporte normal.
- **Menos marca:** os pontos de contato são poucos e pequenos — a marca é mínima.
- **Mais fácil de remover:** os galhos quebram com a mão, sem alicate.

As desvantagens:

- **Não sustenta tetos planos grandes:** os galhos tocam em pontos, não numa área — um teto plano de 50 mm precisa do suporte normal.
- **Mais lento de fatiar:** a árvore é mais complexa de calcular — o fatiamento leva mais tempo.
- **Pode falhar em peças altas:** os galhos altos vibram e podem quebrar durante a impressão.

A regra: árvore para peças orgânicas (miniaturas, bustos, dragões, peças curvas); normal para peças geométricas com tetos planos (caixas, suportes, peças funcionais).

## 7.11 O suporte e o material: PLA, PETG e ABS

O suporte se comporta diferente em cada material:

- **PLA:** o suporte solta fácil — a folga de 0,2 mm funciona bem. O PLA é o material mais fácil para suportes.
- **PETG:** o suporte gruda mais — suba a folga para 0,25 mm, ou o suporte vai arrancar pedaços da peça ao remover.
- **ABS:** o suporte gruda e a peça contrai — a folga de 0,2 mm funciona, mas a peça precisa da câmara fechada, senão o suporte descola da mesa no meio da impressão.
- **TPU:** o suporte é difícil — o TPU é flexível e o suporte flexível não sustenta. Evite suportes em TPU: oriente a peça para não precisar.

## 7.12 A interface do suporte: o que são as duas camadas

O `support_interface_top_layers` (2 camadas) é a interface — as duas camadas no topo do suporte, que tocam a peça. A interface é impressa com um padrão mais denso que o resto do suporte — ela é a superfície que sustenta a peça.

Duas camadas de interface é o equilíbrio: uma camada deixa a superfície apoiada áspera e com buracos; três camadas deixam o suporte mais grudado e mais difícil de remover. Se a superfície apoiada sair muito áspera, suba para 3 camadas de interface. Se o suporte grudar demais, desça para 1 camada — a superfície fica mais áspera, mas o suporte solta fácil.

---

## 7.13 O suporte e a primeira camada do suporte

A base do suporte (`support_bottom_z_distance`: 0,2 mm) é a folga entre o suporte e a mesa. 0,2 mm parece pouco, mas é o suficiente para o suporte soltar da mesa depois — e para a base do suporte não grudar demais.

Se o suporte descolar da mesa no meio da impressão, a folga está grande demais ou a mesa está suja — desça a distância para 0,1 mm e limpe a mesa. Se o suporte grudar demais na mesa e for difícil de tirar, suba para 0,3 mm.

## 7.14 O suporte em peças com furos

Os furos verticais (furos que atravessam a peça de cima para baixo) não precisam de suporte — o furo é um círculo, e cada camada do círculo se apoia na anterior. Os furos horizontais (furos que atravessam a peça de lado) precisam de suporte no teto do furo — o teto do furo é um balanço de 90°.

A regra prática: furo vertical, sem suporte; furo horizontal, com suporte — ou oriente a peça para o furo ficar vertical. Girar a peça 90° para o furo ficar vertical é mais fácil que colocar suporte no furo.

---

## 7.15 A aderência em mesas diferentes: o resumo

| Mesa | PLA | PETG | ABS | Cola? |
|---|---|---|---|---|
| Textured PEI | Ótima | Boa | Boa | Não |
| Smooth PEI | Ótima | Ótima (gruda demais) | Boa | Sim (PLA e PETG) |
| Cool Plate | Boa | Regular | Ruim | Não |
| Customized Plate | Depende | Depende | Depende | Depende |
| Epoxy Resin Plate | Não usar | Não usar | Não usar | — |

O PETG na Smooth PEI gruda demais — pode arrancar pedaços da mesa ao tirar a peça. Use cola como separador — a cola evita que o PETG grude na mesa lisa. E a Epoxy Resin Plate é para resina, não para FDM — não use para imprimir com filamento.

## 7.16 O suporte e o tempo: quanto o suporte custa

O suporte custa tempo e filamento — e a conta aparece na prévia:

- **O filamento do suporte:** o peso do suporte aparece na tabela de tipos de linha (Capítulo 8.3) — e é filamento que vai para o lixo. Numa peça com muito suporte, o suporte pode pesar mais que a peça.
- **O tempo do suporte:** o tempo de imprimir o suporte aparece na tabela também — e numa peça com suporte grande, o suporte pode levar metade do tempo total.
- **O tempo de remoção:** tirar os suportes leva de 5 minutos (peça pequena, suporte em árvore) a 30 minutos (peça grande, suporte normal com interface densa) — e a remoção conta no tempo total do projeto.

A economia do suporte é a economia da orientação (Capítulo 12.2): girar a peça para o balanço sumir economiza o filamento do suporte, o tempo de imprimir o suporte e o tempo de remover o suporte — três economias de uma vez. Antes de ligar o suporte, gire a peça e veja se o balanço some. Se sumir, o suporte era desnecessário — e a peça sai mais rápida, mais barata e com melhor acabamento.

---

# Capítulo 8 — Fatiar e revisar: a prévia de G-code

## 8.1 O botão Slice plate e a tela de prévia

Clicar em **Slice plate** fatia a placa ativa. O programa mostra o progresso na barra inferior — "Slicing plate 1: Generating G-code." com a porcentagem — e, ao terminar, abre a aba **Preview** sozinho. O fatiamento do cubo de 20 mm leva poucos segundos; um modelo grande e detalhado pode levar minutos.

A tela de prévia tem três regiões:

- **O painel esquerdo (G-code Preview):** o tempo estimado de impressão, o peso de filamento, o comprimento e o custo — e, abaixo, a tabela de tipos de linha (Line Type), com o tempo, a porcentagem, o comprimento e o peso de cada tipo.
- **A área central:** a mesa 3D com a peça fatiada, renderizada camada por camada, nas cores dos tipos de linha.
- **A lateral direita:** o slider de camadas (vertical), com o número da camada e a altura no topo e embaixo, e a barra de Steps na parte inferior, para percorrer o G-code passo a passo.

![A prévia do cubo fatiado, com o tempo, o peso e a tabela de tipos de linha](imagens/cap-05-01.png)

## 8.2 Os números da prévia: tempo, peso, comprimento e custo

Para o cubo de 20 mm com o perfil 0.20mm Standard, a prévia mostra:

| Campo | Valor (1º fatiamento) | Valor (2º fatiamento) |
|---|---|---|
| Printing Time | 13m18s | 13m18s |
| Filament Wt | 4,35 g | 4,35 g |
| Filament Length | 1,46 m | 1,46 m |
| Filament Cost | 0,09 | 0,09 |

Os dois fatiamentos deram os mesmos valores — 13m18s, 4,35 g, 1,46 m e 0,09 nos dois — mesmo com o modelo movido no segundo fatiamento (o cubo saiu de X 175,00 para X 188,41). Uma translação pura muda as coordenadas do G-code, não os comprimentos de extrusão nem o tempo: o fatiamento é determinístico para o mesmo modelo e o mesmo perfil, e mover a peça na mesa não muda o peso nem o comprimento de filamento. O que muda são as coordenadas X e Y das linhas de G-code — a barra de status mostrou X 182,752 no segundo fatiamento, contra X 169,338 no primeiro.

O custo é calculado a partir do `filament_cost` do perfil (20 por quilo, na moeda configurada) — 4,35 g a 20 por quilo dá 0,087, arredondado para 0,09. Se o seu filamento custar mais, ajuste o custo no perfil do filamento e a prévia mostra o custo real.

> **Dica:** o tempo estimado do programa é uma estimativa — o tempo real na impressora costuma ficar 5% a 10% acima, por causa do aquecimento, do nivelamento e das pausas. Para planejar, some 10% ao tempo da prévia. O Capítulo 11.20 explica por que a estimativa difere do real.

## 8.3 A tabela de tipos de linha (Line Type)

A tabela Line Type mostra onde o tempo e o material vão — e é a ferramenta mais útil da prévia para otimizar uma impressão:

| Tipo de linha | Tempo | % | Comprimento | Peso |
|---|---|---|---|---|
| Inner wall (parede interna) | 2m22s | 17,7% | 0,25 m | 0,74 g |
| Outer wall (parede externa) | 2m42s | 20,2% | 0,25 m | 0,74 g |
| Sparse infill (preenchimento) | 4m37s | 34,7% | 0,46 m | 1,38 g |
| Internal solid infill | 36s | 4,6% | 0,13 m | 0,37 g |
| Top surface (superfície superior) | 9s | 1,2% | 0,03 m | 0,09 g |
| Bottom surface (superfície inferior) | 10s | 1,3% | 0,01 m | 0,04 g |
| Bridge (ponte) | 10s | 1,3% | 0,01 m | 0,04 g |
| Internal Bridge | 13s | 1,7% | 0,04 m | 0,12 g |
| Gap infill | 4s | 0,6% | 0,00 m | 0,00 g |
| Custom | 1m22s | 10,2% | 0,27 m | 0,82 g |
| Travel (deslocamento) | 52s | 6,5% | — | — |

No cubo de 20 mm, o preenchimento é o maior custo (34,7% do tempo) — porque o cubo é pequeno e o preenchimento é proporcionalmente grande. Numa peça grande e oca, as paredes dominam. O "Custom" (10,2%) é o G-code personalizado do perfil — a purga, o nivelamento e os comandos de início e fim.

Cada tipo de linha tem uma cor na prévia e uma caixa de seleção na tabela — desmarcar um tipo esconde aquelas linhas da visualização. Desmarcar "Travel" esconde os deslocamentos (que são só linhas de movimento, sem extrusão); desmarcar "Seams" esconde as marcas de costura.

> **Exemplo — onde o tempo vai:** se o preenchimento está levando 50% do tempo, baixar a densidade de 15% para 10% corta o tempo total em 15% — e a peça continua forte o suficiente para a maioria dos usos. Se as paredes estão levando 60% do tempo, a peça é oca e fina — subir a camada de 0,2 mm para 0,28 mm corta o tempo das paredes em 30%. A tabela diz onde mexer; o Capítulo 6 diz como.

## 8.4 Color Show e G-code: as duas vistas da prévia

A prévia tem duas vistas, alternadas pelos botões "Color Show" e "G-code" no painel esquerdo:

- **Color Show:** a peça renderizada nas cores dos tipos de linha — parede interna em amarelo, parede externa em laranja, preenchimento em vermelho escuro, topo em vermelho, base em roxo, ponte em azul escuro, Custom em verde claro. É a vista para conferir a geometria: a peça está completa? Os suportes estão onde deviam? As paredes estão certas?
- **G-code:** o texto do G-code, linha por linha, com o número da linha e o comando — `G1 X172.392 Y172.264 E:0.03933`, `SET_VELOCITY_LIMIT`, `ACCEL=12000`, `;TYPE:Gap infill`, `;WIDTH:0.262078`, `WIPE_START`, `M106 S0`. É a vista para conferir o que a impressora vai executar — e para depurar problemas estranhos.

![A vista G-code da prévia, com o texto do G-code linha por linha](imagens/cap-05-03.png)

A vista G-code mostra que o Creality Print gera G-code estilo Klipper para a K2 Plus: comandos `SET_VELOCITY_LIMIT` com `ACCEL=12000`, marcadores `;EXCLUDE_OBJECT_START` e `;EXCLUDE_OBJECT_END` com o nome do objeto, `;TIME_ELAPSED` para o tempo acumulado, `M141 S0` para a temperatura da câmara e `M73 P100 R0` para o progresso. O `;TYPE:` marca o tipo de cada trecho, e o `;WIDTH:` marca a largura da linha.

> **Dica:** a linha destacada na vista G-code corresponde à posição atual do slider de Steps — a barra na parte inferior da tela. Mover o Steps percorre o G-code passo a passo, e a vista 3D mostra o ponto correspondente. É a ferramenta para achar exatamente onde um problema acontece: se a peça falha na camada 50, vá para a camada 50 no Steps e leia o G-code dali.

## 8.5 O slider de camadas e o Steps

O slider vertical na lateral direita da prévia percorre as camadas: o topo mostra a última camada (100 / 20,00 no cubo) e a base mostra a primeira (1 / 0,20). Arrastar o slider muda a camada exibida na vista 3D — a peça aparece "cortada" naquela altura, mostrando o interior.

A barra de Steps, na parte inferior, percorre o G-code passo a passo — 222 passos no cubo de 20 mm, tanto no primeiro fatiamento quanto no segundo, depois de mover o modelo. Cada passo é um movimento do bico; o painel inferior mostra a posição atual (X, Y, Z) e a velocidade (Speed).

> **Atenção:** na sessão deste guia, o slider de camadas não respondeu a arrastar, a clicar na trilha, à roda do mouse nem às setas do teclado — ficou parado na camada 1 mesmo com todas as tentativas. A roda do mouse sobre o slider deu zoom na câmera em vez de mover o slider. É um comportamento observado na 7.3.3 no Linux. A prévia continua útil — a vista Color Show e a tabela de tipos de linha funcionam — mas percorrer as camadas pelo slider pode não funcionar. Use o Steps, na barra inferior, como alternativa: ele responde aos cliques e às setas.

## 8.6 Revisar antes de exportar: o checklist

Antes de exportar o G-code, passe por este checklist na prévia:

1. **O tempo e o peso fazem sentido?** Um cubo de 20 mm em 13 minutos e 4,35 g está certo. Uma peça pequena em 5 horas ou com 500 g está errada — confira a escala e o preenchimento.
2. **A peça está completa?** Percorra as camadas (ou o Steps) e veja se não há buracos, paredes faltando ou partes flutuando.
3. **Os suportes estão certos?** Se ligou o suporte, confira se ele está onde devia — e se não está cobrindo um detalhe importante.
4. **A primeira camada está completa?** A camada 1 tem que mostrar o contorno inteiro da base, sem falhas. Se a camada 1 estiver incompleta, o modelo está flutuando ou afundado.
5. **A costura está no lugar certo?** A linha de costura (marcada na prévia) tem que estar na parte de trás ou num lugar discreto — não no meio da face principal.
6. **O brim está lá?** Se o perfil usa brim automático, a camada 1 tem que mostrar a aba ao redor da base. Se não houver brim numa peça alta e estreita, ligue manualmente.

Se tudo estiver certo, exporte. Se algo estiver errado, volte ao Prepare, ajuste e fatie de novo — fatiar de novo leva segundos, e reimprimir uma peça errada leva horas.

## 8.7 A prévia em 3D: o que olhar

A vista 3D da prévia mostra a peça fatiada, nas cores dos tipos de linha. O que procurar:

- **As cores certas nos lugares certos:** a parede externa (laranja) por fora, a interna (amarela) por dentro, o preenchimento (vermelho) no meio. Se o preenchimento aparecer na superfície, as paredes estão finas demais.
- **O topo fechado:** a última camada tem que ser sólida, sem o preenchimento aparecendo. Se o topo mostrar a grade do preenchimento, suba o top shell.
- **Os suportes (se houver):** em cor diferente, sustentando os balanços. Se o suporte estiver dentro da peça, o ângulo-limite está baixo demais.
- **As pontes:** as linhas de ponte (azul) esticadas sobre os vãos, sem cair. Se a ponte estiver caída, a velocidade de ponte está alta demais.

> **Exemplo — a peça que parece certa e está errada:** uma peça com a base afundada 0,5 mm na mesa fatia normalmente e a prévia mostra a peça completa — mas a primeira camada sai esmagada e a peça fica 0,5 mm mais baixa. A prévia não mostra o afundamento porque ela mostra o modelo como fatiado, não como posicionado. Confira a posição no Prepare antes de confiar na prévia.

---

## 8.8 Ler o G-code: os comandos que importam

O G-code da K2 Plus tem comandos que vale a pena reconhecer:

| Comando | O que faz |
|---|---|
| `G1 X... Y... E...` | Move o bico para (X, Y) extrudando E milímetros de filamento |
| `G1 X... Y...` (sem E) | Move o bico sem extrudar (travel) |
| `G1 Z...` | Move o bico na altura Z (troca de camada) |
| `M104 S220` | Aquece o bico para 220 °C (sem esperar) |
| `M109 S220` | Aquece o bico para 220 °C (esperando chegar) |
| `M140 S60` | Aquece a mesa para 60 °C (sem esperar) |
| `M190 S60` | Aquece a mesa para 60 °C (esperando chegar) |
| `M106 S255` | Liga a ventoinha no máximo (255 = 100%) |
| `M106 S0` | Desliga a ventoinha |
| `M141 S35` | Aquece a câmara para 35 °C |
| `G92 E0` | Zera o contador de extrusão |
| `M73 P50 R10` | Informa o progresso: 50% feito, 10 minutos restantes |
| `SET_VELOCITY_LIMIT` | Define os limites de velocidade e aceleração (Klipper) |
| `;TYPE:...` | Comentário: o tipo da linha que vem a seguir |
| `;WIDTH:...` | Comentário: a largura da linha que vem a seguir |
| `;TIME_ELAPSED:...` | Comentário: o tempo decorrido em segundos |
| `END_PRINT` | Comentário: o fim da impressão |

> **Dica:** o comando mais útil para depurar é o `M140` — a temperatura da mesa. Se você não achou a temperatura da mesa nos perfis (Capítulo 5.3), ela está no G-code: procure o primeiro `M140` no arquivo e o valor depois do `S` é a temperatura da mesa. O mesmo vale para o bico (`M104`/`M109`) e para a câmara (`M141`).

## 8.9 A estimativa de tempo: por que ela erra

A estimativa do programa é o tempo de impressão puro — o tempo que o bico leva para percorrer todos os caminhos. O tempo real soma:

- **Aquecimento:** 2 a 3 minutos para o bico e a mesa chegarem à temperatura.
- **Nivelamento:** 1 a 2 minutos para a K2 Plus medir a mesa.
- **Purga inicial:** 30 segundos para limpar o bico antes de começar.
- **Aceleração real:** o programa estima com a aceleração do perfil, mas a máquina real acelera e desacelera em cada canto — o tempo real é um pouco maior.

A soma é 2 a 5 minutos de preparo, mais 5% a 10% no tempo de impressão. Para o cubo (13m18s estimado), o real fica em 17 a 19 minutos. Para uma impressão de 5 horas, o real fica em 5h20 — o preparo some no total.

## 8.10 A estimativa de filamento: o que ela não conta

A estimativa de peso (4,35 g no cubo) é o filamento da peça — não inclui:

- **A purga inicial:** o filamento purgado antes de começar (cerca de 1 g).
- **A torre de purga:** se ligada, o filamento da torre (vários gramas em impressão multicolor).
- **O brim e o skirt:** o filamento da aderência (pouco, mas existe).
- **O fim do rolo:** os últimos metros do rolo não dão para usar (Capítulo 12.3).

Some 10% ao peso estimado para planejar — e confira se o rolo tem filamento suficiente antes de começar uma impressão longa. Uma impressão que acaba o filamento no meio é uma impressão perdida.

## 8.11 Comparar dois fatiamentos: o que mudou

Quando você fatia duas vezes e os números mudam, o que mudou foi um parâmetro, a costura ou os caminhos — não a posição do modelo sozinha. Neste guia, o segundo fatiamento do cubo, depois de mover o modelo de X 175,00 para X 188,41, deu os mesmos números do primeiro (13m18s, 4,35 g, 1,46 m, 222 passos): uma translação pura não muda o peso nem o tempo. Para comparar dois fatiamentos:

1. **Anote os números da prévia** (tempo, peso, comprimento) de cada fatiamento.
2. **Veja a tabela de tipos de linha** — qual tipo mudou? Se o preenchimento mudou, a posição mudou; se o Custom mudou, a purga mudou.
3. **Confira a posição do modelo** — mover o modelo muda as coordenadas do G-code, mas não o peso nem o tempo; se os números mudaram, a causa está no perfil, no suporte ou na costura.

Neste guia, a diferença entre os dois fatiamentos do cubo foi de 0% — os números ficaram iguais. Diferenças pequenas (até 2%) são normais e não são erro; diferenças acima de 10% merecem investigação: algo mudou no perfil, no modelo ou no suporte.

---

## 8.12 A prévia e o modelo: o que a prévia não mostra

A prévia mostra o modelo como fatiado — não como posicionado. Três coisas que a prévia não mostra:

- **O modelo flutuando:** se o modelo está 1 mm acima da mesa, a prévia mostra a peça completa — mas a impressão falha (Capítulo 8.7).
- **O modelo afundado:** se o modelo está 0,5 mm abaixo da mesa, a prévia mostra a peça completa — mas a primeira camada sai esmagada.
- **O filamento acabando:** a prévia não sabe quanto filamento tem no rolo — confira antes de imprimir (Capítulo 8.10).

A prévia é a revisão do fatiamento — a revisão da posição é no Prepare, antes de fatiar.

## 8.13 Exportar a prévia: a imagem do fatiamento

A prévia pode ser exportada como imagem — um print da tela com a peça fatiada, as cores dos tipos de linha e os números. É útil para documentar um projeto, para pedir ajuda (Capítulo 1.14) ou para comparar dois fatiamentos.

Para exportar, use a captura de tela do sistema (o `scrot` no Linux, ou a ferramenta de captura do seu sistema) — o programa não tem um botão de exportar imagem da prévia. A captura mostra a peça, os números e a tabela — tudo o que quem for ajudar precisa ver.

---

## 8.14 A prévia de várias placas: como revisar

Com várias placas (Capítulo 2.17), cada placa tem a sua prévia — e o Slice plate fatia a placa ativa. Para revisar todas:

1. **Selecione a placa 1** e fatie — revise a prévia.
2. **Selecione a placa 2** e fatie — revise a prévia.
3. **Repita** para cada placa.

O tempo e o peso da prévia são da placa ativa — não do projeto inteiro. Some os tempos das placas para o tempo total do projeto. E exporte o G-code de cada placa separadamente — cada placa é um arquivo.

## 8.15 A prévia e o suporte: o que conferir

Com o suporte ligado, a prévia tem que mostrar:

- **O suporte onde devia:** nos balanços e nos tetos — e em nenhum outro lugar.
- **O suporte fora dos detalhes:** o suporte não pode cobrir o texto, o relevo ou as superfícies que têm que ficar lisas (Capítulo 7.9).
- **A interface do suporte:** as duas camadas de interface no topo do suporte, tocando a peça com a folga de 0,2 mm.
- **O suporte na mesa:** a base do suporte apoiada na mesa — se o suporte nascer no ar, ele cai durante a impressão.

Se o suporte estiver no lugar errado, volte ao Prepare, ajuste a pintura (Capítulo 7.9) ou o ângulo-limite (Capítulo 7.3), e fatie de novo.

## 8.16 O segundo fatiamento: o que muda nos números

Fatiar o mesmo modelo duas vezes dá os mesmos números quando só a posição muda — e a captura abaixo é o segundo fatiamento do cubo, depois de o modelo ter sido movido de X 175,00 para X 188,41:

![A prévia depois do segundo fatiamento, com os mesmos 4,35 g e 222 passos do primeiro](imagens/cap-05-02.png)

Os números do segundo fatiamento: 13m18s, 4,35 g, 1,46 m, 0,09 — idênticos aos do primeiro (13m18s, 4,35 g, 1,46 m, 0,09). Os passos ficaram em 222 nos dois, e a tabela de tipos de linha não mudou. O que mudou foi só a posição do modelo — e, com ela, as coordenadas do G-code: a barra de status mostrou X 182,752 no segundo fatiamento, contra X 169,338 no primeiro.

A igualdade é o comportamento esperado (Capítulo 8.11): mover a peça na mesa não muda o material nem o tempo, só onde as linhas são desenhadas. O que importa é a ordem de grandeza: um cubo de 20 mm em 13 minutos e 4,35 g está certo nas duas vezes. Se o segundo fatiamento desse 30 minutos ou 10 g, aí sim haveria algo errado — um parâmetro mudado, um modelo movido para fora da mesa ou um suporte ligado sem querer.

## 8.17 A prévia e a realidade: o que a prévia não garante

A prévia garante o G-code — não a impressão. A prévia diz que o G-code está certo: os caminhos, as temperaturas, os tempos. Mas a impressão depende de mais coisas que a prévia não vê:

- **O filamento:** a prévia não sabe se o filamento está úmido, se o rolo está acabando ou se o diâmetro real é 1,72 mm em vez de 1,75 mm.
- **A mesa:** a prévia não sabe se a mesa está suja, se a PEI gastou ou se o Z-offset está errado.
- **A máquina:** a prévia não sabe se a correia está frouxa, se o bico está gasto ou se a ventoinha parou.
- **O ambiente:** a prévia não sabe se há corrente de ar, se está frio ou se a umidade está alta.

A prévia é a revisão do fatiamento — a revisão da máquina, do filamento e do ambiente é antes de imprimir (Capítulo 8.6) e nos primeiros 5 minutos (Capítulo 7.6). As duas revisões juntas são o que faz a impressão dar certo.

## 8.18 O que cada cor da prévia significa

As cores da vista Color Show, para fixar:

| Cor | Tipo de linha | O que é |
|---|---|---|
| Laranja | Outer wall | A parede externa — a que se vê |
| Amarelo | Inner wall | A parede interna — a que não se vê |
| Vermelho escuro | Sparse infill | O preenchimento — o recheio |
| Vermelho | Top surface | A superfície superior — a última camada |
| Roxo | Bottom surface | A superfície inferior — a primeira camada |
| Azul escuro | Bridge | A ponte — o filamento sobre o vão |
| Verde claro | Custom | O G-code personalizado — a purga e os comandos de início e fim |
| Cinza | Travel | O deslocamento — o bico sem extrudar |
| Branco | Seam | A costura — onde a camada começa e termina |

Se uma cor aparecer onde não devia — o preenchimento na superfície, a parede externa no meio da peça — algo está errado no modelo ou no perfil. A prévia colorida é o diagnóstico visual: as cores certas nos lugares certos significam o fatiamento certo.

---

# Capítulo 9 — Exportar e imprimir: do G-code à peça

## 9.1 O botão Send print e as suas cinco opções

O botão **Send print**, no canto inferior direito, é o fim do fluxo — e tem um menu com cinco opções, aberto pela setinha ao lado do botão:

| Opção | O que faz | Precisa de quê |
|---|---|---|
| Send print | Envia a impressão para a impressora conectada | Impressora vinculada e na rede |
| Send to Multi-device | Envia para várias impressoras ao mesmo tempo | Várias impressoras vinculadas |
| Export G-code | Salva o `.gcode` no disco | Nada — é o caminho sem rede |
| Export all sliced file | Exporta todos os arquivos fatiados do projeto | Nada |
| Upload to CrealityCloud | Envia o projeto para a nuvem | Login na Creality Cloud |

Clicar numa opção do menu troca a ação do botão — o botão passa a mostrar o nome da opção escolhida, e o próximo clique no botão executa aquela ação. É um comportamento que confunde: clicar em "Export G-code" no menu não exporta — só seleciona a exportação como a ação do botão. O clique seguinte, no botão, é que exporta.

> **Dica:** para imprimir sem rede — o caso mais comum — escolha "Export G-code" no menu e depois clique no botão. O arquivo sai com o nome do modelo e a extensão `.gcode`. Copie para o pendrive e leve até a impressora.

## 9.2 Export G-code: o arquivo que a impressora lê

O arquivo `.gcode` é o resultado do fatiamento: uma lista de comandos que a impressora executa em ordem. O cabeçalho traz as configurações (temperaturas, velocidades, retração), o meio traz os movimentos camada por camada, e o fim traz os comandos de desligamento.

O G-code da K2 Plus é estilo Klipper, e dá para reconhecer pelos comandos:

- `SET_VELOCITY_LIMIT` com `ACCEL=12000` e `SQUARE_CORNER_VELOCITY=10` — os limites de velocidade e aceleração por trecho.
- `;TYPE:Gap infill`, `;TYPE:Custom` — os marcadores de tipo de linha.
- `;WIDTH:0.262078` — a largura da linha daquele trecho.
- `WIPE_START` e `WIPE_END` — o início e o fim da limpeza do bico.
- `;EXCLUDE_OBJECT_START` e `;EXCLUDE_OBJECT_END NAME=Block20XY.stl_id_0_copy_0` — os marcadores de exclusão de objeto (o recurso do Klipper que permite cancelar um objeto no meio da impressão, sem cancelar os outros).
- `M141 S0` — a temperatura da câmara (0 = desligada no fim).
- `M73 P100 R0` — o progresso (100% no fim).
- `;TIME_ELAPSED:800.166346` — o tempo decorrido em segundos (800 s ≈ 13m20s, batendo com os 13m18s da prévia).
- `END_PRINT` — o fim da impressão.

> **Nota:** o tempo no G-code (`;TIME_ELAPSED:800.166346`) é o tempo de impressão puro — sem o aquecimento e o nivelamento. O tempo real na impressora é maior: some 2 a 5 minutos de preparo. É por isso que a estimativa da prévia (13m18s) e o tempo real (cerca de 18 minutos) diferem — o Capítulo 11.20 explica a conta.

## 9.3 O caminho alternativo: File > Export

Se o botão "Export G-code" não abrir o diálogo de salvar — um comportamento observado na 7.3.3 no Linux, em que o clique só troca o modo do botão sem gerar arquivo — use o caminho alternativo: menu **File > Export**, que abre o diálogo de exportação do projeto. O diálogo permite escolher o lugar e o nome do arquivo, e o arquivo salvo é o projeto completo (modelos, posições e configurações) — para o G-code, o caminho é o botão Send print.

Se nenhum dos dois caminhos gerar o arquivo, confira:

1. **O modelo foi fatiado?** O botão só exporta depois do fatiamento. Se a prévia não foi aberta, clique em Slice plate primeiro.
2. **O diálogo abriu atrás da janela?** O diálogo de salvar pode abrir atrás da janela principal — procure nas janelas abertas (Alt+Tab) antes de concluir que não abriu.
3. **O programa tem permissão de escrita na pasta?** O diálogo salva na pasta de downloads por padrão. Se a pasta não existir ou não tiver permissão, o salvamento falha em silêncio.

> **Atenção:** o arquivo `.gcode` é o único que a impressora lê. O arquivo de projeto (`.3mf`) não imprime — ele só guarda o trabalho para continuar depois. Não confunda os dois na hora de copiar para o pendrive: o pendrive tem que ter o `.gcode`.

## 9.4 A aba Device: gerenciar as impressoras

A aba **Device** gerencia as impressoras: grupos de impressoras, adição por varredura ou manual, e as tarefas de impressão. Sem impressora vinculada, ela mostra o estado vazio: "New Group1" com as colunas Device Name e Device State, a ilustração de caixa aberta com o texto "No Data", os botões "Scan Add" e "Manual Add", e o aviso "Login / Register now to link your device and unlock remote printing".

![A aba Device sem impressora vinculada, com o estado vazio "No Data"](imagens/cap-06-01.png)

Os botões no topo são "Management Groups" (gerenciar os grupos de impressoras) e "View tasks" (ver as tarefas de impressão — o histórico do que foi enviado e o estado atual). Os ícones no canto superior direito alternam a visualização entre grade e lista.

## 9.5 Scan Add: procurar a impressora na rede

O botão **Scan Add** abre o diálogo "Add Device-New Group1", que procura impressoras Creality na rede local. O diálogo tem um filtro ("All Device"), as colunas Device Name, IP Address e Add Status, e mostra o progresso da busca — "Searching for device...(4s)" — com o total encontrado ("Device Total: 0. Device added: 0.") e os botões Add e Rescan.

![O diálogo de adição por varredura, procurando impressoras na rede local](imagens/cap-06-02.png)

A varredura funciona sem login — ela usa a rede local, não a nuvem. Se a impressora estiver ligada e na mesma rede, ela aparece na lista com o nome e o IP; selecione e clique em Add. Se nada aparecer, confira:

- A impressora está ligada e conectada à rede (Wi-Fi ou cabo)?
- O computador e a impressora estão na mesma rede (o mesmo roteador)?
- O firewall do computador não está bloqueando a varredura?

> **Dica:** a adição manual (Manual Add) pede o IP da impressora e o modelo. Use quando a varredura não encontra a impressora mas você sabe o IP — o IP aparece na tela da impressora, nas configurações de rede. A adição manual é o caminho quando a rede tem o isolamento de clientes ligado (o modo que impede os dispositivos de se verem) — comum em redes de coworking e de faculdade.

## 9.6 Imprimir pela rede e monitorar

Com a impressora vinculada, o botão "Send print" envia o G-code pela rede e a aba Device mostra o progresso: a temperatura do bico e da mesa em tempo real, a camada atual, o tempo decorrido e o restante, e a câmera (se a impressora tiver). Dá para pausar, cancelar e acompanhar sem sair do programa.

Sem impressora vinculada, o fluxo é o pendrive: exporte o G-code, copie para o pendrive, coloque na impressora e inicie pela tela da máquina. É o fluxo mais confiável — não depende de rede, de conta nem de nuvem — e é o que este guia recomenda para a primeira impressão.

## 9.7 O nome do arquivo e o pendrive

O arquivo `.gcode` sai com o nome do modelo — `Block20XY.gcode`, por exemplo. Na impressora, o nome aparece na tela de seleção de arquivos. Algumas dicas:

- **Evite caracteres especiais** (acentos, espaços, símbolos) no nome do arquivo — algumas impressoras não mostram nomes com acento, ou mostram errado.
- **Evite nomes muito longos** — a tela da impressora corta nomes com mais de 20 ou 30 caracteres.
- **Use o pendrive que veio com a impressora** na primeira vez — ele já está formatado no formato certo (FAT32). Pendrives formatados em NTFS ou exFAT podem não ser reconhecidos.
- **Ejete o pendrive com segurança** depois de copiar — tirar no meio da cópia corrompe o arquivo, e a impressora lê um G-code incompleto.

> **Atenção:** um G-code incompleto ou corrompido pode fazer a impressora se comportar de forma estranha — mover o bico para fora da mesa, aquecer sem parar, ou imprimir no ar. Se a impressora fizer algo que você não entende nos primeiros segundos, cancele na hora e confira o arquivo: o tamanho tem que bater com o que o programa gerou, e o fim do arquivo tem que ter o `END_PRINT`.

---

## 9.8 Enviar para várias impressoras (Multi-device)

O "Send to Multi-device" envia o mesmo G-code para várias impressoras ao mesmo tempo — útil para quem tem uma fazenda de impressão, ou duas K2 Plus lado a lado imprimindo a mesma peça.

Cada impressora precisa estar vinculada e na rede, e cada uma recebe o mesmo arquivo. O progresso de cada uma aparece na aba Device, separadamente — dá para acompanhar qual já terminou e qual ainda está imprimindo.

> **Exemplo — a produção em série:** você precisa de 20 peças iguais. Com duas impressoras, envie para as duas ao mesmo tempo — 10 peças em cada uma. O tempo cai pela metade, e se uma impressora falhar, a outra continua. O multi-device é o que transforma duas impressoras num sistema de produção.

## 9.9 Subir o projeto para a Creality Cloud

O "Upload to CrealityCloud" envia o projeto (o `.3mf`) para a sua conta na Creality Cloud — para continuar o trabalho noutro computador, ou para compartilhar o projeto com alguém.

Precisa de login na Creality Cloud — sem conta, a opção fica indisponível (como o "Upload (3mf) to CrealityCloud" do menu File, que aparece cinza sem login). O projeto enviado fica na sua conta, e pode ser baixado de qualquer computador com o Creality Print instalado.

> **Atenção:** o projeto na nuvem é o `.3mf` — os modelos, as posições e os perfis. Não é o G-code — o G-code é gerado na hora do fatiamento, em cada computador. Se você baixar o projeto noutro computador, precisa fatiar de novo antes de imprimir.

## 9.10 Imprimir pelo pendrive: o passo a passo

O fluxo do pendrive, para fixar:

1. **Exporte o G-code** (Capítulo 9.2) para a pasta de downloads.
2. **Confira o arquivo:** o nome tem que ser o do modelo, a extensão `.gcode`, e o tamanho tem que ser maior que zero. Abra o fim do arquivo num editor de texto e confira se tem o `END_PRINT`.
3. **Copie para o pendrive** (formatado em FAT32) e ejete com segurança.
4. **Coloque o pendrive na impressora** e selecione o arquivo na tela da máquina.
5. **Observe a primeira camada** — os primeiros 5 minutos decidem se a impressão vai dar certo.
6. **Retire a peça depois que esfriar** — a peça quente gruda na mesa e pode deformar ao puxar.

## 9.11 O que fazer se a impressora não reconhecer o pendrive

- **O pendrive está em FAT32?** Pendrives em NTFS ou exFAT não são reconhecidos por muitas impressoras. Formate em FAT32.
- **O arquivo está na raiz?** Algumas impressoras só listam os arquivos da raiz do pendrive — não os das pastas. Copie o G-code para a raiz.
- **O nome tem acento ou espaço?** Renomeie sem acento e sem espaço — `cubo-20mm.gcode` em vez de `Cubo 20 mm (teste).gcode`.
- **O pendrive é muito grande?** Pendrives acima de 32 GB às vezes não são reconhecidos. Use um pendrive pequeno (8 GB ou 16 GB) para a impressora.
- **O arquivo está corrompido?** Copie de novo, com o pendrive ejetado com segurança (Capítulo 9.7).

---

## 9.12 Imprimir pela rede: o que verificar antes

Antes de enviar pela rede, confira:

- **A impressora está ligada e na rede?** O Scan Add mostra as impressoras encontradas — se a sua não aparecer, a rede é o problema (Capítulo 11.13).
- **O login está feito?** O envio pela nuvem precisa de login — o envio pela rede local (LAN) não precisa.
- **O G-code foi fatiado?** O botão Send print só envia depois do fatiamento — se a prévia não foi aberta, fatie primeiro.
- **A impressora está livre?** Se outra impressão estiver rodando, o envio entra na fila — ou é recusado. Confira as tarefas na aba Device (Capítulo 9.4).

---

## 9.13 O histórico de tarefas: o que foi impresso

O botão "View tasks" na aba Device mostra o histórico das tarefas de impressão — o que foi enviado, quando, para qual impressora, e o estado (concluída, em andamento, cancelada, com erro).

O histórico é útil para três coisas: saber o que já foi impresso (e com que perfil), reimprimir uma peça sem preparar tudo de novo, e diagnosticar — se uma impressão falhou, o histórico mostra quando e em que impressora.

Sem impressora vinculada, o histórico fica vazio — como a aba Device (Capítulo 9.4). O histórico é da nuvem e da rede — não do pendrive. As impressões por pendrive não aparecem no histórico.

## 9.14 A impressão a partir da nuvem

Com login na Creality Cloud e a impressora vinculada, dá para enviar a impressão de qualquer lugar — de outro computador, ou do celular. O fluxo é o mesmo: fatie no Creality Print, clique em Send print, e o G-code vai para a nuvem e de lá para a impressora.

A impressão pela nuvem tem duas vantagens: não precisa estar na mesma rede que a impressora, e dá para acompanhar o progresso de longe (a aba Device mostra o estado em tempo real). A desvantagem é a dependência da nuvem — sem internet, não há envio. Para imprimir sem depender de nada, o pendrive (Capítulo 9.10) continua sendo o caminho mais confiável.

---

## 9.15 O G-code e a impressora: o que a impressora faz com ele

O G-code é uma lista de comandos — e a impressora executa em ordem, sem pensar:

1. **O aquecimento:** o bico e a mesa aquecem até as temperaturas do G-code (M104/M140).
2. **O nivelamento:** a impressora mede a mesa e compensa a inclinação.
3. **A purga:** o bico extruda um pouco de filamento para limpar.
4. **A impressão:** camada por camada, do G-code — movimentos, extrusão, retração, z-hop.
5. **O fim:** o bico e a mesa desligam (M104 S0, M140 S0), o bico volta para a posição de repouso, e a ventoinha esfria o bico.

A impressora não sabe o que está imprimindo — só executa os comandos. Se o G-code estiver errado, a impressora imprime errado — sem avisar. É por isso que a revisão da prévia (Capítulo 8.6) é tão importante: a impressora confia no G-code, e você tem que confiar na prévia.

## 9.16 Cancelar uma impressão: quando e como

Cancele a impressão quando:

- **A primeira camada falhou:** a peça descolou ou o filamento não grudou — não vai melhorar sozinho.
- **A peça descolou no meio:** a peça solta na mesa vai ser arrastada pelo bico e pode danificar a impressora.
- **O bico entupiu:** o filamento parou de sair — a impressão continua no ar, sem material.
- **Algo estranho aconteceu:** barulho diferente, cheiro de queimado, fumaça — cancele na hora e desligue a impressora se precisar.

Como cancelar: pela tela da impressora (o botão de cancelar) ou pela aba Device (se a impressão foi enviada pela rede). Depois de cancelar, espere o bico esfriar antes de tirar a peça — e confira o que falhou antes de imprimir de novo (Capítulo 11).

## 9.17 O menu do botão Send print na tela

A captura abaixo é o menu do botão Send print aberto, com as cinco opções — Send print, Send to Multi-device, Export G-code, Export all sliced file e Upload to CrealityCloud:

![O menu do botão Send print, com as cinco opções](imagens/cap-10-01.png)

O menu abre pela setinha ao lado do botão — e clicar numa opção troca a ação do botão, não executa a ação. O botão passa a mostrar o nome da opção escolhida (na captura, o botão mostra "Export G-code" depois de a opção ter sido escolhida), e o clique seguinte no botão é que executa. É o comportamento que confunde (Capítulo 9.1) — e a captura mostra exatamente o momento da confusão: o menu aberto e o botão já com o novo nome.

## 9.18 O arquivo G-code: o que guardar e por quê

O arquivo `.gcode` é o resultado de todo o trabalho — e vale a pena guardar:

- **Guarde o G-code da peça que deu certo.** Se a peça sair perfeita, o G-code é a receita exata: o mesmo arquivo, na mesma impressora, com o mesmo filamento, imprime a mesma peça. Guarde numa pasta com o nome da peça e a data.
- **Guarde o projeto (`.3mf`) junto.** O G-code não pode ser editado — se quiser mudar um parâmetro, é preciso fatiar de novo a partir do projeto. O `.3mf` é o original; o `.gcode` é o produto.
- **Não guarde o G-code da peça que falhou.** O G-code da peça que falhou é o G-code errado — guardar confunde. Apague e fatie de novo com os ajustes certos.
- **O nome do arquivo importa.** Guarde como `peca-perfil-data.gcode` — por exemplo, `cubo-20mm-0.20mm-pla-2026-12-30.gcode`. Daqui a três meses, o nome diz o que é, com que perfil e de quando — sem abrir o arquivo.

> **Dica:** o G-code é específico da impressora e do filamento — o G-code da K2 Plus com Hyper PLA não serve para a Ender-3 V3 com PETG. Guarde o G-code com o projeto (`.3mf`) e com uma linha no diário (Capítulo 13.16) — os três juntos são o registro completo da impressão que deu certo.

---

# Capítulo 10 — AI Creation e Online Models: a nuvem da Creality

## 10.1 AI Creation (MakeNow): o que é

A aba **AI Creation** abre a página do MakeNow — as ferramentas de criação por IA da Creality Cloud. O título é "MakeNow AI Tools — Imagine it. Make it. Turn your ideas into printable creations with AI." A página tem duas seções: os templates criativos populares e as ferramentas de criação.

![A página do MakeNow, com os templates populares e as ferramentas de IA](imagens/cap-07-03.png)

A página é uma página web embutida no programa — leva cerca de 20 segundos para carregar na primeira vez (o spinner aparece antes do conteúdo), e precisa de internet. Sem internet, a página fica em branco ou no spinner.

## 10.2 Os templates criativos populares

O carrossel "Popular Creative Templates" traz ideias prontas — "Hand-picked ideas. Choose a template and start creating." Os templates que aparecem:

- **Pet Template** — "Upload a pet photo and enter a name to create a pet portrait clicker".
- **Portrait Template** — "Upload a single-person photo and enter text to create a portrait clicker".
- **Pixel Puzzle** — "Describe your own personalised pixel puzzle".
- **Bookmark** — "Describe your own personalised bookmark".
- **Sunset Poster** — "Describe a scene to create a sunset poster".
- **AI 3D Creation** — "Turn ideas into 3D models".
- **Xmas Hunt** — "A new ornament every day".
- **Festive Wreath** — "Create a festive wreath".
- **Christmas Badge** — "Make a Christmas photo badge".

Os templates giram no carrossel — os que aparecem mudam com o tempo e com a data (os de Natal aparecem em dezembro). Clicar num template abre a ferramenta correspondente, com o tema já preenchido.

## 10.3 As ferramentas de criação por IA

A grade "AI Creation Tools" tem 14 ferramentas, cada uma com uma imagem, um nome, um selo (Beta ou New) e uma descrição:

| Ferramenta | Selo | O que faz |
|---|---|---|
| Tada! | Beta | "Turn ideas into 3D models" — texto vira modelo 3D |
| Flexi Buddies | Beta | "Turn ideas into flexi toys" — brinquedos flexíveis |
| Spiral Fidget Toys | Beta | "Twist into fun!" — fidgets em espiral |
| WaveTower | Beta | "Endless Layers, Endless Fun" — torres em camadas |
| MagicRelief | New | "Transform your photos, favorite scenes, or characters into realistic embossed art" — relevo a partir de foto |
| Dragon Maker | Beta | "Style It. Make It Yours." — dragões articulados |
| Lampshade Generator | — | "Turn an image or text prompt into a unique, ready-to-print 3D lampshade" — abajures |
| FrameStudio | — | "Custom frames to keep every precious memory" — molduras |
| ClickerMaker | — | "Turn your ideas into custom clickers you can press, click, and play with" — clickers |
| FlexiToys | — | "Turn pets into personalized articulated toys, made easy" — brinquedos articulados de pets |
| FlexiWeave | — | "With just one image, turn your creative ideas into animated palm-sized toys" — brinquedos animados |
| CubeMe | — | "Generate 3D mini-you figurine models based on your images. Just upload a photo" — miniaturas de pessoas |
| SnapForm | — | "Photos Instantly Turn into Keepsakes: Keychains, Bookmarks, Fridge Magnets" — lembranças a partir de foto |
| SignForge | Beta | "Name plate, badge, sign - anything flat" — placas e letreiros |

> **Atenção:** ver as ferramentas é grátis, mas usar qualquer uma delas pede login. Clicar numa ferramenta abre o diálogo "Tip — Please login first", com os botões Cancel e Sign In. Sem conta na Creality Cloud, não dá para usar nenhuma ferramenta do MakeNow. Este guia não cria conta em lugar nenhum — a descrição acima é a partir do que aparece na tela sem entrar.

![O diálogo "Please login first" ao clicar numa ferramenta de IA](imagens/cap-07-04.png)

## 10.4 Online Models: a biblioteca da Creality Cloud

A aba **Online Models** abre a biblioteca da Creality Cloud — milhares de modelos gratuitos, enviados pela comunidade. O título é "All Categories — Download free 3D printable models and STL files. Explore a wide range of community-created 3D printer models, parts, art, toys, and DIY projects on Creality Cloud."

![A biblioteca de modelos online, com as categorias e os modelos em destaque](imagens/cap-07-05.png)

A página tem:

- **Model Tags:** Christmas, Multicolor on One Plate, SPARK i8, Easy to Print, Moki, Spotlight Model, Fidget, Tech & Digital.
- **Category:** 3D Printers, Art & Design, Toys & Games, Hobbies & DIY, Household, Fashion, Education, Miniatures, Medical & Health, MakeNow.
- **Ordenação:** Trending, Newest, Views, Likes, Favorites, Downloads, Prints, Boosts, Filters.
- **Busca:** o campo "Search..." no topo, para buscar por nome.

Os modelos em destaque na sessão deste guia: Anti-Stress Infinity Cube (25,5K visualizações, 13,3K downloads), IronMan Mark 2 helmet (33,9K, 6,2K), Mini Cat (34,7K, 15,7K), PULSEBLADE Push to Spin Fidget (11,9K), dumpling squishy clicker (63,4K, 29,7K), Super Loud 4 Tone Thunderstorm Whistle (58,4K, 30,7K), OctoTwist – Spinning Octopus (19,7K), Knitted Santa Claus (33,3K, 16,1K), Folding Box Customizable (70K, 28,7K), VIRPO Nova, Knitted Christmas Polar Bear, Spiral Fidget Cone, Cute Ice Crystal Dragon, Christmas Tree Snowflakes, Dumpling Squishy Twist, Flexi Fidget Dragon, 2027 New Year Party Glasses, Cute Flexi Lizard, Santa Claus Flexi, BUTTER CLICKER, Articulated Skeleton Crocodile, Christmas Grinch Flexi, Squishy Dumpling, Flexi Serpent V2.1, TILT PHONE STAND, Snowman Spinning Wand, Flexy Mini Star, Mini Whistle, Mini-Dragon, Snoopy with black ears e Voronoi Christmas Tree with Star.

## 10.5 O detalhe de um modelo: Print Settings prontas

Clicar num modelo abre o detalhe, com as fotos, a descrição, os comentários e — o mais útil — as **Print Settings**: configurações de impressão prontas, enviadas pelo autor e pela comunidade, com o tempo, o número de placas e o peso de filamento.

![O detalhe do modelo IronMan Mark 2 helmet, com as Print Settings prontas](imagens/cap-07-06.png)

O exemplo do IronMan Mark 2 helmet, do autor William Parris: 128 comentários, 1,1K curtidas, 2,2K favoritos, 6,2K downloads, publicado em 2026-10-23. As Print Settings (4):

- **"0.2mm layer, 2 walls, 15% infill"** (Author, ★ 5,0) — 21h 15m, 11 plates, 440,98 g.
- **"Reduced Plates 11-4"** — 23h 57m, 4 plates, 303,24 g.
- **"0.2mm layer, 2 walls, 15% infill"** — 20h 16m, 11 plates, 440,83 g.

A descrição diz: "The Iron Man helmet is an intuitive and creative design for cosplaying, acting, or just to have a showstopper in your bedroom. I strongly recommend using light translucent blue or Clear for the eyepieces. Enjoy!"

O botão **Download and Open** baixa o modelo e abre direto no Prepare, com as Print Settings aplicadas. É o caminho mais rápido para imprimir um modelo da biblioteca: em vez de configurar tudo, use as configurações que o autor já testou.

> **Dica:** as Print Settings são a melhor fonte de valores para um modelo novo — o autor já imprimiu e já sabe o que funciona. Mas confira os valores antes de imprimir: o perfil do autor pode ser para outra impressora ou outro filamento. Se o tempo parecer absurdo (21 horas para um capacete é normal — é uma peça grande), confira o tamanho do modelo antes de clicar em Download and Open.

> **Atenção:** nem todos os modelos da biblioteca são gratuitos para uso comercial. A maioria é para uso pessoal — imprimir para você, para a família e para os amigos. Se for vender a peça impressa, confira a licença do modelo na página de detalhe. E nunca venda um modelo que você baixou — a licença do modelo não é sua.

---

## 10.6 As ferramentas de IA, uma a uma

As 14 ferramentas do MakeNow, em detalhe — a partir do que aparece na tela, sem login:

- **Tada! (Beta):** a ferramenta principal — "Turn ideas into 3D models". Você escreve o que quer ("um dragão articulado", "um vaso geométrico") e a IA gera o modelo 3D. É a ferramenta que mais chama atenção, e a que mais pede login.
- **Flexi Buddies (Beta):** "Turn ideas into flexi toys" — brinquedos flexíveis e articulados, gerados a partir de uma ideia. Os brinquedos flexíveis são os mais populares da biblioteca (Capítulo 10.4) — e esta ferramenta gera um novo a partir de uma descrição.
- **Spiral Fidget Toys (Beta):** "Twist into fun!" — fidgets em espiral, os brinquedos de girar e torcer que são populares entre crianças e adultos.
- **WaveTower (Beta):** "Endless Layers, Endless Fun" — torres em camadas, que se desmontam e remontam.
- **MagicRelief (New):** "Transform your photos, favorite scenes, or characters into realistic embossed art" — transforma uma foto num relevo 3D, para imprimir como placa ou quadro. É a ferramenta mais nova da lista (o selo "New").
- **Dragon Maker (Beta):** "Style It. Make It Yours." — dragões articulados, com estilo personalizável. Os dragões flexíveis são os modelos mais baixados da biblioteca — e esta ferramenta gera um dragão com o estilo que você escolher.
- **Lampshade Generator:** "Turn an image or text prompt into a unique, ready-to-print 3D lampshade" — abajures a partir de uma imagem ou de um texto. O abajur é uma das peças mais impressas em 3D — e o gerador faz um sob medida.
- **FrameStudio:** "Custom frames to keep every precious memory" — molduras personalizadas para fotos.
- **ClickerMaker:** "Turn your ideas into custom clickers you can press, click, and play with" — clickers (os brinquedos de apertar) personalizados.
- **FlexiToys:** "Turn pets into personalized articulated toys, made easy" — brinquedos articulados do seu pet, a partir de uma foto.
- **FlexiWeave:** "With just one image, turn your creative ideas into animated palm-sized toys" — brinquedos animados do tamanho da palma da mão, a partir de uma imagem.
- **CubeMe:** "Generate 3D mini-you figurine models based on your images. Just upload a photo" — uma miniatura de você, a partir de uma foto.
- **SnapForm:** "Photos Instantly Turn into Keepsakes: Keychains, Bookmarks, Fridge Magnets" — lembranças (chaveiros, marcadores, ímãs de geladeira) a partir de uma foto.
- **SignForge (Beta):** "Name plate, badge, sign - anything flat" — placas de nome, distintivos e letreiros — qualquer coisa plana.

> **Nota:** todas as ferramentas pedem login (Capítulo 10.3). A lista acima é a descrição que aparece na tela sem entrar — o que cada ferramenta faz, segundo a própria Creality. O que elas geram de fato, e com que qualidade, só dá para saber usando — e este guia não cria conta para testar.

## 10.7 Os templates: como funcionam

Os templates do carrossel são atalhos para as ferramentas — cada template abre uma ferramenta com o tema já preenchido:

- **Pet Template:** abre o FlexiToys com a foto do pet — "Upload a pet photo and enter a name to create a pet portrait clicker".
- **Portrait Template:** abre o CubeMe ou o SnapForm com a foto de uma pessoa — "Upload a single-person photo and enter text to create a portrait clicker".
- **Pixel Puzzle:** abre uma ferramenta de quebra-cabeça — "Describe your own personalised pixel puzzle".
- **Bookmark:** abre o SnapForm com o tema de marcador — "Describe your own personalised bookmark".
- **Sunset Poster:** abre o MagicRelief com o tema de pôr do sol — "Describe a scene to create a sunset poster".
- **Xmas Hunt:** um template sazonal — "A new ornament every day" — um enfeite novo por dia, no Natal.
- **Festive Wreath:** outro template sazonal — "Create a festive wreath" — uma guirlanda de Natal.
- **Christmas Badge:** "Make a Christmas photo badge" — um distintivo de Natal com foto.

Os templates mudam com a data — os de Natal aparecem em dezembro, e outros temas aparecem noutras épocas. O carrossel gira sozinho, mostrando os templates em sequência.

## 10.8 A biblioteca: como escolher um bom modelo

Nem todo modelo da biblioteca é bom — alguns têm malha ruim, outros têm Print Settings erradas, outros são grandes demais. O checklist antes de baixar:

1. **As avaliações:** o modelo tem estrelas? O IronMan tem ★ 5,0 — é um bom sinal. Modelos sem avaliação são uma aposta.
2. **Os downloads:** muitos downloads (6,2K no IronMan) significam que muita gente já imprimiu — e que o modelo funciona.
3. **Os comentários:** leia os comentários — quem imprimiu conta os problemas (suporte difícil, tamanho errado, peça que não encaixa).
4. **As Print Settings:** o modelo tem Print Settings prontas? Se não tiver, você vai ter que configurar tudo do zero.
5. **O tamanho:** o modelo cabe na sua mesa? Um capacete de 300 mm não cabe numa mesa de 220 mm — confira antes de baixar.
6. **A licença:** o modelo é para uso pessoal ou pode vender a peça? Confira na página de detalhe (Capítulo 10.4).

## 10.9 Baixar e abrir: o que acontece

Clicar em "Download and Open" baixa o modelo e abre direto no Prepare — com as Print Settings do autor aplicadas. O que verificar antes de fatiar:

- **O tamanho do modelo:** confira se cabe na mesa e se a escala está certa (Capítulo 4.8).
- **O filamento:** o perfil do autor pode ser para outro filamento — troque para o seu (Capítulo 5.2).
- **O processo:** o perfil do autor pode ser para outra impressora — troque para o seu (Capítulo 6.1).
- **O suporte:** confira se o modelo precisa de suporte e se o suporte está ligado (Capítulo 7).
- **O tempo e o peso:** confira na prévia — um capacete de 21 horas e 440 g é um compromisso. Tenha certeza antes de começar.

---

## 10.10 A nuvem e a privacidade: o que o programa envia

O Creality Print se conecta à nuvem para três coisas: a biblioteca Online Models, o MakeNow e o envio para a impressora pela nuvem. O que é enviado:

- **A biblioteca e o MakeNow:** as buscas e os downloads — o que você procura e o que você baixa.
- **O envio pela nuvem:** o projeto (`.3mf`) e o G-code, para a impressora vinculada à sua conta.
- **A telemetria:** o programa de melhoria da experiência do usuário (o popup do Capítulo 2) — dados anônimos de uso, se você aceitar. O popup aparece na primeira execução e pode ser recusado com o botão Cancel — sem ele, o programa funciona normalmente, sem enviar telemetria.

O envio pela rede local (LAN) não passa pela nuvem — e o pendrive não passa por rede nenhuma. Para quem prefere não enviar nada, o fluxo do pendrive (Capítulo 9.10) é o mais privado.

---

## 10.11 A conta Creality Cloud: o que ela desbloqueia

A conta Creality Cloud desbloqueia quatro coisas no Creality Print:

- **As ferramentas do MakeNow (AI Creation):** sem login, as ferramentas mostram o diálogo "Please login first" (Capítulo 10.3).
- **O envio pela nuvem:** sem login, só o envio pela rede local e o pendrive funcionam.
- **O upload de projetos:** sem login, o projeto só fica no computador — não vai para a nuvem (Capítulo 9.9).
- **A vinculação da impressora:** sem login, a impressora só é adicionada por varredura ou manual — e o monitoramento remoto não funciona.

O que funciona sem conta: importar, fatiar, revisar a prévia, exportar o G-code, imprimir pelo pendrive e navegar na biblioteca Online Models. Para a maioria dos usuários, isso é o suficiente — a conta só faz falta para a IA, a nuvem e o monitoramento remoto.

> **Nota:** este guia não cria conta em lugar nenhum — e não precisa. Tudo o que este guia ensina funciona sem login. A conta é uma escolha do usuário, não um requisito do programa.

## 10.12 O primeiro carregamento: o que aparece antes das imagens

As páginas do MakeNow e da biblioteca são páginas web embutidas — e levam cerca de 20 segundos para carregar na primeira vez. As capturas abaixo mostram o primeiro carregamento, antes das imagens:

A AI Creation, no primeiro carregamento, mostra o título e os textos — "MakeNow AI Tools — Imagine it. Make it." e os nomes das ferramentas — mas sem as imagens dos templates e das ferramentas, que ainda estão carregando:

![A página do MakeNow no primeiro carregamento, com os textos e sem as imagens](imagens/cap-07-01.png)

A Online Models, no primeiro carregamento, mostra o título e as categorias — "All Categories — Download free 3D printable models" — mas sem as miniaturas dos modelos:

![A biblioteca Online Models no primeiro carregamento, com os textos e sem as miniaturas](imagens/cap-07-02.png)

Se a página ficar nesse estado por mais de 30 segundos, a internet pode estar lenta ou fora — espere um pouco e troque de aba e volte. Quando as imagens carregam, a página fica como nas capturas dos Capítulos 10.1 e 10.4 — com os templates, as ferramentas e as miniaturas.

## 10.13 A biblioteca e os modelos pagos: o que é grátis

A biblioteca Online Models é gratuita para baixar — os modelos da Creality Cloud são gratuitos, enviados pela comunidade. O que pode ser pago:

- **As ferramentas do MakeNow:** ver é grátis, usar pede login — e algumas ferramentas podem ter limites de uso gratuito, com planos pagos para uso ilimitado. Os limites exatos mudam com o tempo — confira na página da ferramenta, depois do login.
- **Os modelos com licença comercial:** o modelo é gratuito para baixar e imprimir para uso pessoal — mas vender a peça impressa pode precisar de uma licença comercial, comprada do autor. A licença está na página de detalhe do modelo (Capítulo 10.8).
- **O filamento e a impressora:** a biblioteca é grátis, mas imprimir custa filamento e energia (Capítulo 12.1) — o modelo gratuito não significa a peça gratuita.

> **Dica:** antes de baixar um modelo, confira a licença na página de detalhe — "para uso pessoal" é o padrão, e "para uso comercial" é a exceção. Se for vender a peça, só baixe modelos com licença comercial (Capítulo 10.4).

---

# Capítulo 11 — Problemas comuns e como resolver

## 11.1 A primeira camada não gruda

**Sintoma:** a peça descola da mesa nos primeiros minutos, ou o filamento sai enrolado no bico em vez de grudar na mesa.

**Causa:** mesa suja, mesa fria, bico longe demais, ou a primeira camada rápida demais.

**Solução:** limpe a mesa com álcool isopropílico; suba a temperatura da mesa em 5 °C; abaixe o Z-offset em 0,05 mm; confira se a primeira camada está a 60 mm/s no perfil; ligue o brim (Capítulo 7.4). Se nada resolver, troque a mesa — a Textured PEI gasta com o tempo e perde a aderência.

## 11.2 A peça descola no meio da impressão (warping)

**Sintoma:** as bordas da peça levantam da mesa durante a impressão, e a peça fica torta.

**Causa:** contração térmica — o material esfria e encolhe, puxando as bordas para cima. Acontece mais com ABS e com peças grandes e planas.

**Solução:** feche a porta da impressora e elimine as correntes de ar; suba a temperatura da mesa em 5 °C; ligue o brim de 10 mm; para ABS, suba a câmara para 50 °C. Se a peça for de PLA e continuar descolando, a mesa está suja ou gasta.

## 11.3 Fios entre as partes (stringing)

**Sintoma:** fios finos como cabelo ligando as partes da peça, que precisam ser queimados ou cortados depois.

**Causa:** retração curta ou lenta, temperatura alta demais, ou filamento úmido.

**Solução:** suba a retração em 0,2 mm (de 0,8 para 1,0 mm); desça a temperatura do bico em 5 °C; seque o filamento. Se os fios persistirem, o problema é a umidade — seque o rolo por 4 horas a 45 °C.

## 11.4 As camadas não grudam (delaminação)

**Sintoma:** a peça se separa em camadas — dá para descolar as camadas com a unha, ou a peça quebra no meio.

**Causa:** temperatura baixa demais, corrente de ar resfriando a peça, ou filamento úmido.

**Solução:** suba a temperatura do bico em 5 °C; feche a porta da impressora; seque o filamento. Para ABS, a câmara tem que estar fechada e quente — sem isso, a delaminação é garantida em peças altas.

## 11.5 O bico entope (clog)

**Sintoma:** o filamento para de sair do bico no meio da impressão, ou sai pouco e falhado.

**Causa:** filamento com impureza, temperatura baixa, retração longa demais, ou o bico gasto.

**Solução:** faça a purga manual (a função de Load/Unload da impressora, ou empurre o filamento à mão com o bico a 220 °C); se não resolver, faça a limpeza com a agulha que veio com a impressora; em último caso, troque o bico — um bico de latão dura cerca de 500 horas de impressão com PLA, menos com filamento abrasivo.

## 11.6 A peça sai com a superfície áspera (over-extrusion)

**Sintoma:** a superfície da peça tem rebarbas, cantos inchados e linhas grossas demais.

**Causa:** fluxo alto demais, ou a temperatura alta demais.

**Solução:** desça o flow ratio em 0,02 (de 0,95 para 0,93); desça a temperatura em 5 °C. Imprima o cubo de 20 mm e meça a parede com o paquímetro — se a parede de 0,42 mm sair com 0,45 mm, o fluxo está 7% alto.

## 11.7 A peça sai com buracos nas paredes (under-extrusion)

**Sintoma:** as paredes têm falhas, buracos e linhas separadas — dá para ver o preenchimento através da parede.

**Causa:** fluxo baixo demais, temperatura baixa, filamento úmido, ou o bico parcialmente entupido.

**Solução:** suba o flow ratio em 0,02; suba a temperatura em 5 °C; seque o filamento; se nada resolver, faça a purga e confira o bico. O sintoma oposto do problema 11.6 — se você corrigiu um e caiu no outro, o fluxo certo está no meio.

## 11.8 A costura aparece na frente da peça

**Sintoma:** uma linha vertical de marcas na face principal da peça, bem visível.

**Causa:** a costura alinhada está na frente — o programa alinhou as costuras no ponto mais próximo da câmera.

**Solução:** mude a costura para "Rear" (traseira) no perfil, ou gire o modelo para a costura ficar atrás. O Capítulo 6.6 explica as opções de costura.

## 11.9 O topo da peça sai com buracos (pillowing)

**Sintoma:** a última camada tem buracos e dá para ver o preenchimento por baixo.

**Causa:** poucas camadas de topo, preenchimento baixo demais, ou a ventoinha fraca no topo.

**Solução:** suba o top shell de 5 para 6 ou 7 camadas; suba o preenchimento de 15% para 20%; confira se a ventoinha está em 100% no topo. O pillowing é comum em peças com topo grande e plano — o topo precisa de apoio, e o apoio é o preenchimento.

## 11.10 A ponte cai (bridging)

**Sintoma:** o filamento sobre um vão cai no meio, formando uma barriga em vez de uma linha reta.

**Causa:** velocidade de ponte alta demais, ou a ponte longa demais.

**Solução:** desça a velocidade de ponte para 30 mm/s; suba a ventoinha para 100% na ponte; se a ponte for longa (mais de 20 mm), coloque suporte. O teste é simples: uma ponte de 10 mm tem que sair reta; se cair, a velocidade está alta.

## 11.11 A impressão para no meio e a impressora congela

**Sintoma:** a impressão para do nada, a impressora não responde, e o G-code não termina.

**Causa:** o arquivo G-code está corrompido (o pendrive foi tirado no meio da cópia), ou o G-code tem um comando que a impressora não reconhece.

**Solução:** copie o G-code de novo, com o pendrive ejetado com segurança; confira o fim do arquivo — tem que ter o `END_PRINT`; se o problema persistir, exporte o G-code de novo e confira o tamanho do arquivo.

## 11.12 O programa não abre no Linux

**Sintoma:** o AppImage não abre, ou abre e fecha na hora, ou mostra um erro de locale.

**Causa:** o sistema não tem FUSE para montar o AppImage, ou não tem os locales que o programa pede.

**Solução:** extraia o AppImage com `--appimage-extract` e rode o `AppRun` da pasta extraída (o Capítulo 1.3 explica); instale os locales `en_GB.UTF-8` e `en_US.UTF-8` com o `locale-gen` e rode com `LANG=en_GB.UTF-8 LC_ALL=en_GB.UTF-8`. O erro de locale é inconfundível: o diálogo diz "Switching CrealityPrint to language en_GB failed" e o programa fecha.

## 11.13 A impressora não aparece na varredura (Scan Add)

**Sintoma:** o Scan Add procura e não encontra nada — "Device Total: 0".

**Causa:** a impressora está desligada, está noutra rede, ou a rede tem isolamento de clientes.

**Solução:** confira se a impressora está ligada e na mesma rede; confira o IP na tela da impressora e use o Manual Add com o IP; se a rede for de coworking ou faculdade, o isolamento de clientes pode impedir a varredura — nesse caso, só o Manual Add resolve, e às vezes nem ele: use o pendrive.

## 11.14 O fatiamento demora muito ou trava

**Sintoma:** o Slice plate leva minutos, ou o programa trava no meio do fatiamento.

**Causa:** o modelo tem muitos triângulos, ou a memória está curta.

**Solução:** simplifique a malha do modelo antes de importar (o programa de origem costuma ter a opção de reduzir os triângulos); feche outros programas para liberar memória; se o modelo tiver milhões de triângulos, ele não precisa — 200 mil triângulos já são mais que o suficiente para a maioria das peças.

## 11.15 O modelo chega minúsculo ou gigante

**Sintoma:** o modelo chega como um ponto na mesa, ou maior que a mesa, em vermelho.

**Causa:** a unidade do arquivo — o modelo estava em polegadas (25,4 vezes maior) ou em metros (1.000 vezes menor).

**Solução:** selecione o modelo, abra o Scale e digite o tamanho certo em milímetros (o Capítulo 4.8 explica). Não delete o modelo e importe de novo — o problema vai se repetir, porque a unidade está no arquivo.

## 11.16 A aba Device não mostra nenhuma impressora

**Sintoma:** a aba Device mostra "No Data" mesmo com a impressora ligada.

**Causa:** nenhuma impressora foi adicionada — a aba só mostra as impressoras vinculadas, e a vinculação é feita pelo Scan Add ou pelo Manual Add.

**Solução:** use o Scan Add (Capítulo 9.5) ou o Manual Add com o IP. Sem impressora vinculada, o fluxo é o pendrive — e a aba Device continua vazia, o que é normal.

## 11.17 O painel "Advanced" não abre

**Sintoma:** clicar no botão "Advanced" do painel de processo não faz nada — o painel não expande.

**Causa:** um comportamento observado na 7.3.3 no Linux — o botão não responde a cliques.

**Solução:** use os valores do perfil de processo nos arquivos JSON (o Apêndice A traz os valores extraídos), ou ajuste os parâmetros diretamente no perfil editando o arquivo JSON e reimportando. Não é um problema da sua instalação — é um comportamento observado na versão.

## 11.18 O slider de camadas não move na prévia

**Sintoma:** arrastar o slider de camadas na prévia não muda a camada — fica parado na camada 1.

**Causa:** um comportamento observado na 7.3.3 no Linux.

**Solução:** use a barra de Steps, na parte inferior da prévia, para percorrer o G-code — ela responde aos cliques e às setas. A vista Color Show e a tabela de tipos de linha continuam funcionando normalmente.

## 11.19 O botão "Export G-code" não gera arquivo

**Sintoma:** clicar em "Export G-code" no menu do botão Send print só troca o nome do botão — nenhum arquivo é gerado e nenhum diálogo abre.

**Causa:** o menu seleciona a ação do botão, e o clique no botão é que executa — mas, na 7.3.3 no Linux, o clique no botão pode não abrir o diálogo.

**Solução:** clique no botão depois de escolher a opção no menu; se o diálogo não abrir, use o caminho alternativo File > Export; e confira se o diálogo não abriu atrás da janela principal (Alt+Tab). O Capítulo 9.3 detalha os três caminhos.

## 11.20 O tempo real é maior que o estimado

**Sintoma:** a prévia diz 13 minutos e a impressão leva 18.

**Causa:** a estimativa é o tempo de impressão puro — não inclui o aquecimento do bico e da mesa, o nivelamento, a purga inicial e as pausas. O G-code confirma: o `;TIME_ELAPSED:800.166346` (13m20s) é o tempo de impressão, e o tempo real soma 2 a 5 minutos de preparo.

**Solução:** some 10% ao tempo da prévia para planejar, e 5 minutos fixos para o preparo. Para impressões longas (mais de 5 horas), o erro relativo some — 10% de 5 horas são 30 minutos, e o preparo é desprezível.

## 11.21 A peça sai com a base alargada (elephant's foot)

**Sintoma:** a base da peça é mais larga que o resto — como um pé de elefante.

**Causa:** a primeira camada está esmagada demais — o bico perto demais da mesa, ou a temperatura da mesa alta demais.

**Solução:** suba o Z-offset em 0,05 mm; desça a temperatura da mesa em 5 °C. Se a peça for funcional e a base alargada atrapalhar o encaixe, lixe a base ou use um chanfro na base do modelo (um chanfro de 0,5 mm na base compensa o alargamento).

## 11.22 As cores não trocam no meio da impressão

**Sintoma:** a impressão em duas cores sai de uma cor só — a troca não aconteceu.

**Causa:** a troca de cor por camada não foi configurada, ou a impressora não tem CFS.

**Solução:** sem CFS, a troca é manual: configure a pausa na camada certa (o comando M600 no G-code) e troque o rolo na hora. Com CFS, confira se os dois filamentos estão nos slots certos e se a torre de purga está ligada — sem a torre, a cor anterior contamina a próxima.

## 11.23 O filamento quebra no extrusor

**Sintoma:** o filamento quebra dentro do tubo ou do extrusor, e a impressão para.

**Causa:** filamento úmido (o PLA úmido fica quebradiço) ou filamento velho.

**Solução:** seque o filamento; se o rolo for muito velho (mais de um ano aberto), descarte — o PLA velho perde resistência e quebra. Guarde os rolos em saco fechado com sílica (Capítulo 5.9).

## 11.24 A impressão em duas cores mancha a peça

**Sintoma:** a cor nova sai misturada com a cor anterior — manchas e listras na transição.

**Causa:** a purga foi curta demais — o bico não limpou a cor anterior antes de começar a nova.

**Solução:** suba a purga mínima na torre (`filament_minimal_purge_on_wipe_tower`, 15 mm³ no perfil) para 25 mm³ ou 30 mm³; confira se a torre de purga está ligada e se o "flush into support" está ativo — a purga no suporte economiza a torre. O Capítulo 6.1 traz os valores da torre.

## 11.25 O programa fecha sozinho no meio do trabalho

**Sintoma:** o Creality Print fecha sem aviso, perdendo o trabalho não salvo.

**Causa:** falta de memória — o programa com um modelo grande e a prévia aberta consome bastante RAM, e o sistema pode matar o processo.

**Solução:** salve o projeto com frequência (Ctrl+S); feche outros programas pesados; se o modelo for muito grande, simplifique a malha antes de importar. O backup automático do programa (`backup_switch` ligado, intervalo de 10 minutos) salva uma cópia do projeto em `/tmp/crealityprint_model/` — confira lá se o programa fechou sem salvar.

---

## 11.26 A peça sai com as camadas visíveis demais

**Sintoma:** as linhas de camada são muito visíveis na lateral da peça — a superfície parece uma escada.

**Causa:** a camada é grossa demais para a peça, ou a temperatura está baixa e as camadas não se fundem bem.

**Solução:** desça a camada de 0,2 mm para 0,12 mm ou 0,16 mm; suba a temperatura do bico em 5 °C. As camadas sempre vão ser visíveis em FDM — a questão é o quanto. Para peças de exposição, 0,12 mm é o mínimo prático com o bico 0,4.

## 11.27 A peça sai torta (leaning)

**Sintoma:** a peça sai inclinada — cada camada deslocada um pouco para o lado, formando uma torre torta.

**Causa:** a correia de um eixo está frouxa, ou o motor de um eixo está perdendo passos.

**Solução:** confira a tensão das correias X e Y — elas têm que estar firmes, sem folga; confira se nada está travando o movimento da mesa ou do bico. Se o problema persistir, é mecânico — leve a impressora para a assistência ou confira o manual de manutenção.

## 11.28 O filamento sai do bico sem parar (oozing)

**Sintoma:** o filamento escorre do bico quando a impressora está parada — formando uma poça no bico.

**Causa:** a temperatura está alta demais, ou a retração não está segurando o filamento.

**Solução:** desça a temperatura em 5 °C; suba a retração em 0,2 mm. O oozing é normal em pequenas quantidades — a purga inicial limpa o bico antes de começar. Se o filamento escorrer muito, a temperatura está alta demais para o material.

## 11.29 A impressão falha sempre na mesma altura

**Sintoma:** a peça falha sempre na mesma camada — por exemplo, sempre na camada 50, não importa o modelo.

**Causa:** um problema mecânico naquela altura — a haste Z está suja ou torta naquele ponto, ou o cabo está puxando.

**Solução:** limpe e lubrifique a haste Z; confira se o cabo do bico não está puxando ou travando naquela altura; imprima um modelo alto e fino (uma torre) e veja se a falha se repete na mesma altura — se sim, é mecânico.

## 11.30 O programa mostra a impressora errada

**Sintoma:** o Prepare mostra outra impressora — não a K2 Plus.

**Causa:** o perfil ativo mudou — talvez você tenha clicado noutra impressora sem querer, ou o programa restaurou o último perfil usado.

**Solução:** clique no seletor de impressora no painel esquerdo e escolha a K2 Plus de novo. Confira também o `Creality.conf` — o campo `presets.machine` diz qual é a impressora ativa. Se o programa sempre abrir com a impressora errada, o perfil salvo está errado — selecione a certa e salve o projeto.

## 11.31 O modelo some da mesa ao importar

**Sintoma:** você importa o modelo e ele não aparece na mesa — a mesa fica vazia.

**Causa:** o modelo está muito pequeno (um ponto invisível) ou muito grande (fora da mesa), por causa da unidade (Capítulo 4.8).

**Solução:** abra a aba Objects e veja se o modelo está na árvore — se estiver, ele foi importado, mas está fora de escala. Selecione-o na árvore e use o Scale para corrigir o tamanho (Capítulo 4.8). Se não estiver na árvore, a importação falhou — confira o formato do arquivo.

## 11.32 A prévia mostra a peça incompleta

**Sintoma:** a prévia mostra a peça com buracos, paredes faltando ou partes sumidas.

**Causa:** o modelo tem problema de malha (buracos, normais invertidas) ou a posição está errada (flutuando ou afundado).

**Solução:** confira a posição no Prepare (Z = 0, sem flutuar); se a posição estiver certa, o modelo tem defeito de malha — repare no programa de origem ou num reparador online (Capítulo 4.9). Não imprima uma peça com a prévia incompleta — o defeito vai para a impressão.

## 11.33 O G-code exportado é muito pequeno

**Sintoma:** o arquivo `.gcode` tem poucos KB, quando devia ter centenas de KB ou alguns MB.

**Causa:** o fatiamento falhou em silêncio, ou o arquivo exportado é o projeto (`.3mf`) e não o G-code.

**Solução:** confira a extensão do arquivo — tem que ser `.gcode`; confira o fim do arquivo — tem que ter o `END_PRINT`; se o arquivo for pequeno demais, fatie de novo e exporte de novo. Um G-code de um cubo de 20 mm tem cerca de 100 KB a 200 KB — se tiver 2 KB, está errado.

## 11.34 A impressora imprime no ar

**Sintoma:** a impressora move o bico e extruda, mas o filamento cai no vazio — nada gruda na mesa.

**Causa:** o modelo está flutuando (Z > 0) ou o Z-offset está alto demais — o bico está longe da mesa.

**Solução:** cancele a impressão na hora; confira a posição do modelo no Prepare (a base tem que estar em Z = 0); confira o Z-offset (Capítulo 7.6). Imprimir no ar por muito tempo entope o bico com filamento derretido sem lugar para ir.

## 11.35 O suporte não sustenta e a peça cai

**Sintoma:** o suporte é impresso, mas a peça cai mesmo assim — o balanço desaba sobre o suporte.

**Causa:** a distância Z do suporte está grande demais (a peça não se apoia no suporte) ou o suporte é fraco demais (pouca densidade).

**Solução:** desça a distância Z de 0,2 mm para 0,15 mm; suba a densidade do suporte; se o balanço for grande, use o suporte normal em vez da árvore — a árvore não sustenta tetos planos (Capítulo 7.10).

---

## 11.36 A mesa Textured PEI perdeu a aderência

**Sintoma:** as peças descolam sem motivo, mesmo com a mesa limpa e a temperatura certa.

**Causa:** a textura da PEI gastou — depois de centenas de impressões, a textura some e a aderência cai.

**Solução:** lave a mesa com água morna e detergente neutro (a gordura acumulada sai com detergente, não só com álcool); se não resolver, lixe levemente a mesa com lixa 1000 para renovar a textura; em último caso, troque a mesa — a PEI é um consumível, e a troca faz parte da manutenção (Capítulo 3.15).

## 11.37 O filamento não alimenta (o extrusor patina)

**Sintoma:** o extrusor gira, mas o filamento não avança — ou avança aos trancos, com estalos.

**Causa:** o filamento está preso no rolo (enrolado errado), o tubo está torto, ou a engrenagem do extrusor está gasta ou suja.

**Solução:** confira se o rolo gira livre — desenrole um pouco de filamento à mão; confira o tubo — ele tem que estar sem dobras; limpe a engrenagem do extrusor com uma escova. Se a engrenagem estiver gasta (os dentes lisos), troque — é uma peça de desgaste.

## 11.38 A peça sai com as dimensões erradas em só um eixo

**Sintoma:** o cubo mede 20,30 mm em X e 20,00 mm em Y — só um eixo está errado.

**Causa:** o fluxo está certo, mas um eixo tem problema mecânico — a correia frouxa, o motor perdendo passos, ou a haste torta.

**Solução:** confira a tensão da correia do eixo errado (Capítulo 11.27); imprima o cubo de novo e meça — se o erro for sempre no mesmo eixo e na mesma direção, é mecânico. Se o erro for igual nos três eixos, é o fluxo (Capítulo 5.4).

## 11.39 O programa trava ao abrir a biblioteca Online Models

**Sintoma:** a aba Online Models fica no spinner para sempre, ou o programa trava ao abrir.

**Causa:** a página web embutida não carregou — sem internet, ou com a internet lenta, a página fica no spinner.

**Solução:** confira a internet; espere 20 segundos — a página leva esse tempo para carregar na primeira vez (Capítulo 10.1); se travar, feche a aba e abra de novo. Sem internet, a biblioteca não funciona — e o resto do programa funciona normalmente.

## 11.40 A impressão sai com cheiro forte

**Sintoma:** a impressão solta um cheiro forte, que irrita o nariz e a garganta.

**Causa:** o material — ABS e ASA soltam fumos; o PLA e o PETG quase não têm cheiro.

**Solução:** se o cheiro for de ABS ou ASA, ventile o ambiente e feche a porta da impressora — ou melhor, use exaustão (Capítulo 5.6). Se o cheiro for de PLA, o filamento pode estar queimando — desça a temperatura em 5 °C. O PLA não devia ter cheiro forte — se tiver, a temperatura está alta demais.

---

## 11.41 A peça sai com a cor errada

**Sintoma:** a peça sai numa cor diferente da do filamento — manchada, ou com a cor anterior misturada.

**Causa:** a purga foi curta demais na troca de filamento, ou o filamento anterior ficou no bico.

**Solução:** purgue mais na troca — extruda até o filamento sair na cor nova, sem mistura (Capítulo 5.15). Se a peça for de uma cor só e sair manchada, o bico tem resíduo do filamento anterior — faça a purga manual antes de começar (Capítulo 11.5).

## 11.42 O texto em relevo sai ilegível

**Sintoma:** o texto na peça sai borrado, sem definição — não dá para ler.

**Causa:** o texto é pequeno demais para a camada e o bico — letras com menos de 2 mm de altura não saem legíveis com camada de 0,2 mm e bico de 0,4 mm.

**Solução:** aumente o texto para pelo menos 3 mm de altura; desça a camada para 0,12 mm; use o bico 0,2 mm para textos muito pequenos. O texto em relevo precisa de camada fina — com 0,2 mm, cada letra tem poucas camadas e o relevo some.

## 11.43 A peça flexível (TPU) sai com falhas

**Sintoma:** a peça de TPU sai com falhas, buracos e under-extrusion — o filamento não alimenta direito.

**Causa:** o TPU é flexível e enrosca no extrusor — a retração longa piora, e a velocidade alta piora mais.

**Solução:** imprima devagar (30 mm/s); desça a retração para 0,5 mm ou desligue; suba a temperatura em 5 °C. O TPU precisa de extrusor direto (a K2 Plus tem) e de paciência — é o material mais difícil de imprimir bem.

## 11.44 A impressão de várias peças falha numa só

**Sintoma:** várias peças na mesma placa, e uma falha — descola, entope ou sai errada — enquanto as outras saem certas.

**Causa:** a peça que falhou tem um problema específico — a orientação, o suporte ou a posição na mesa. As outras peças não têm nada a ver com a falha.

**Solução:** imprima a peça que falhou sozinha, com os ajustes certos — e deixe as outras para depois. No modo por camada (o padrão), uma peça que falha não para as outras — mas o bico continua passando sobre a peça caída, e pode arrastar os restos para as outras peças. Quando uma peça descolar, cancele ou retire a peça caída antes que ela atrapalhe as demais.

## 11.45 O programa não salva o projeto

**Sintoma:** o Ctrl+S não salva, ou o projeto salvo não abre depois.

**Causa:** a pasta de destino não existe ou não tem permissão de escrita — ou o arquivo está aberto noutro programa.

**Solução:** salve numa pasta que existe e que você tem permissão — a pasta de documentos, por exemplo; não salve na pasta do programa nem em pastas do sistema. Se o arquivo salvo não abrir, confira o tamanho — um `.3mf` de 0 KB está corrompido; salve de novo.

## 11.46 A peça sai com cheiro de queimado

**Sintoma:** um cheiro de plástico queimado durante a impressão, diferente do cheiro normal do filamento.

**Causa:** o filamento está queimando no bico — a temperatura está alta demais para o material, ou o filamento ficou parado no bico quente por muito tempo.

**Solução:** desça a temperatura em 10 °C; se o cheiro persistir, cancele a impressão e faça a purga — o filamento queimado dentro do bico entope. O PLA queimado solta um cheiro doce e forte; o ABS queimado solta um cheiro acre. Nenhum dos dois é normal.

## 11.47 A ventoinha faz barulho

**Sintoma:** a ventoinha da impressora (ou do bico) faz um barulho alto, de chiado ou de batida.

**Causa:** a ventoinha está suja, com filamento grudado nas pás, ou o rolamento gastou.

**Solução:** limpe as pás da ventoinha com um pincel; se o barulho persistir, troque a ventoinha — é uma peça de desgaste, e a troca é simples. Uma ventoinha que não gira direito não resfria a peça — e os balanços e as pontes saem piores.

## 11.48 O modelo importado tem as faces escuras

**Sintoma:** o modelo aparece escuro na mesa, como se estivesse "de dentro para fora".

**Causa:** as normais invertidas (Capítulo 4.9) — as faces do modelo apontam para dentro, e o programa renderiza o interior.

**Solução:** corrija no programa de origem (a opção "inverter normais" ou "recalcular normais"); se não der, repare num reparador online. Não imprima um modelo com as normais invertidas — o fatiamento pode gerar paredes invertidas e a peça sai errada.

## 11.49 A impressão demora mais que o dobro do estimado

**Sintoma:** a prévia diz 1 hora e a impressão leva 2h30.

**Causa:** a estimativa não inclui o preparo (Capítulo 8.9) — mas o dobro do tempo é mais que o preparo. O perfil pode ter a aceleração baixa demais, ou a impressora pode estar imprimindo mais devagar que o perfil pede (o limite volumétrico do filamento, Capítulo 5.1).

**Solução:** confira a velocidade volumétrica do filamento — se o perfil pede 300 mm/s mas o filamento só funde 23 mm³/s, a impressora limita sozinha e o tempo real é maior. Suba a temperatura em 5 °C (o filamento funde mais rápido) ou desça as velocidades do perfil. E some 10% ao tempo da prévia para planejar (Capítulo 8.9) — não 100%.

## 11.50 O programa abre com a impressora errada sempre

**Sintoma:** toda vez que o programa abre, a impressora ativa é outra — não a K2 Plus.

**Causa:** o `Creality.conf` guarda a última impressora usada (`presets.machine`) — e a última usada não era a K2 Plus.

**Solução:** selecione a K2 Plus, salve um projeto e feche o programa — o `Creality.conf` guarda a K2 Plus como a última, e na próxima abertura ela é a ativa. Se o problema persistir, edite o `Creality.conf` e confira o campo `presets.machine` — tem que ser "Creality K2 Plus 0.4 nozzle".

---

# Capítulo 12 — Custo e economia: quanto custa imprimir

## 12.1 O cálculo do custo: filamento, energia e tempo

O custo de uma impressão tem três partes:

- **Filamento:** o peso em gramas vezes o preço por grama. O Hyper PLA custa 20 por quilo no perfil — R$ 20,00 por quilo, ou R$ 0,02 por grama. O cubo de 20 mm (4,35 g) custa R$ 0,09 de filamento.
- **Energia:** a impressora consome cerca de 200 W em média — 0,2 kWh por hora. A 13 minutos, o cubo consome 0,04 kWh — menos de R$ 0,05 de energia na maioria das tarifas.
- **Tempo:** a impressora ocupada não imprime outra coisa. Não é um custo em dinheiro, mas é um custo de oportunidade — e é o que decide se vale a pena imprimir uma peça ou comprar pronta.

O custo total do cubo de 20 mm fica em torno de R$ 0,15 — filamento e energia. Uma peça de 100 g fica em torno de R$ 3,50. Uma peça de 500 g, em torno de R$ 15,00. São valores pequenos — e é por isso que a impressão 3D doméstica faz sentido para peças sob medida: o custo é baixo, e a peça é exatamente a que você precisa.

> **Dica:** o custo que o programa mostra na prévia é só o filamento (0,09 no cubo). Para o custo total, some a energia: multiplique o tempo em horas por 0,2 kWh e pela sua tarifa. Uma impressão de 5 horas consome 1 kWh — cerca de R$ 1,00. O filamento continua sendo o maior custo.

## 12.2 Onde o dinheiro vai: o preenchimento e as paredes

A tabela de tipos de linha (Capítulo 8.3) mostra onde o filamento vai — e onde dá para economizar:

- **Preenchimento:** 15% é o padrão e já é suficiente para a maioria das peças. Subir para 30% dobra o filamento do preenchimento sem dobrar a resistência. Para peças decorativas, 10% basta.
- **Paredes:** duas paredes é o padrão. Três paredes adicionam o perímetro inteiro da peça em cada camada — numa peça grande, é muito filamento. Suba as paredes só quando a peça precisa de resistência.
- **Topo e base:** cinco camadas de topo e três de base são o padrão. Subir o topo para 7 camadas adiciona duas camadas sólidas na peça inteira — só vale a pena se o topo estiver com pillowing (Capítulo 11.9).
- **Suportes:** o suporte é filamento jogado fora — ele sustenta a peça e vai para o lixo. Orientar a peça para usar menos suporte é a maior economia que existe: uma peça orientada para imprimir sem suporte economiza 20% a 40% de filamento.

> **Exemplo — a economia da orientação:** uma peça com um balanço grande precisa de 50 g de suporte. Girando a peça 90°, o balanço some e o suporte vai a zero — 50 g economizados, e a impressão fica 30 minutos mais rápida. A orientação é gratuita e a economia é real.

## 12.3 O custo do filamento por marca

O preço do filamento varia muito por marca e por tipo:

| Filamento | Preço típico (kg) | Custo por grama |
|---|---|---|
| PLA comum | R$ 90–130 | R$ 0,09–0,13 |
| Hyper PLA / PLA rápido | R$ 110–150 | R$ 0,11–0,15 |
| PETG | R$ 110–150 | R$ 0,11–0,15 |
| ABS | R$ 110–150 | R$ 0,11–0,15 |
| TPU flexível | R$ 150–250 | R$ 0,15–0,25 |
| PLA com fibra de carbono | R$ 200–350 | R$ 0,20–0,35 |
| Silk PLA | R$ 120–180 | R$ 0,12–0,18 |

O valor 20 do perfil é o preço em dólares por quilo no perfil original — ajuste para o preço real do seu filamento no perfil do filamento (Capítulo 5.1) e a prévia mostra o custo certo. Com o Hyper PLA a R$ 130,00 o quilo, o cubo de 20 mm custa R$ 0,57 de filamento — e não R$ 0,09.

> **Atenção:** o preço do filamento é o preço do rolo dividido pelo peso — mas o rolo nunca rende 1.000 g: há perdas na purga, no início da impressão e no fim do rolo (os últimos metros não dá para usar). Some 10% de perda no cálculo: um rolo de 1 kg rende cerca de 900 g de peças.

## 12.4 Economizar sem perder qualidade

- **Use a camada mais grossa que a peça aceita:** 0,28 mm em vez de 0,2 mm corta o tempo em 30% e o filamento em pouco — a qualidade cai, mas para protótipos não importa.
- **Use 10% de preenchimento em peças decorativas:** o preenchimento é o maior custo de filamento, e 10% já sustenta o topo.
- **Oriente para evitar suporte:** cada grama de suporte é uma grama jogada fora.
- **Imprima várias peças juntas:** o tempo de aquecimento e nivelamento é dividido entre as peças — imprimir 4 peças juntas leva menos que 4 vezes o tempo de uma.
- **Use a torre de purga só quando precisar:** em impressão de uma cor, a torre não faz falta — desligue e economize o filamento da purga.

## 12.5 Quando imprimir e quando comprar

A impressão 3D vale a pena quando a peça é sob medida, é difícil de achar, ou é cara pronta. Não vale a pena quando a peça é barata e padronizada — um parafuso, um conector, uma peça de reposição genérica sai mais barato comprando pronta.

A conta é simples: o custo da peça impressa (filamento + energia + tempo) contra o preço da peça pronta (com frete). Se a peça impressa custar menos da metade da pronta, imprima. Se custar mais, compre. E se a peça não existir pronta — porque é sob medida para o seu projeto — a impressão é a única opção.

> **Exemplo — o suporte de parede:** um suporte de parede para o roteador custa R$ 30,00 pronto, com frete. Impresso, custa R$ 2,00 de filamento e 2 horas. A economia é de R$ 28,00 — e o suporte é exatamente do tamanho do roteador. Vale a pena. Um parafuso M3 custa R$ 0,20 pronto — impresso, custa R$ 0,10 de filamento e 20 minutos de impressora. Não vale a pena — o tempo da impressora vale mais que a economia.

---

## 12.6 Precificar uma peça para vender

Se você vai vender peças impressas, o preço tem três partes:

- **Material:** o filamento (peso × preço por grama) + a energia (tempo × 0,2 kWh × tarifa).
- **Tempo de máquina:** a impressora ocupada tem um custo — o desgaste, a manutenção e o tempo que ela não imprime outra coisa. Um valor comum é R$ 5,00 a R$ 10,00 por hora de impressão.
- **Tempo de trabalho:** o seu tempo — modelar, fatiar, remover suportes, lixar, embalar. Cobre por hora, como qualquer trabalho.

A conta para uma peça de 100 g e 5 horas: material R$ 13,00 (filamento) + R$ 1,00 (energia) + máquina R$ 25,00 a R$ 50,00 (5 horas) + o seu tempo. O preço final fica entre R$ 50,00 e R$ 100,00 — dependendo do acabamento e da complexidade. Não venda pelo custo do filamento — o filamento é a menor parte do preço.

> **Atenção:** vender peças impressas de modelos baixados da biblioteca pode violar a licença do modelo (Capítulo 10.4). Só venda peças de modelos com licença comercial, ou modelos que você mesmo criou. E nunca venda o modelo — venda a peça impressa.

## 12.7 A energia: quanto a impressora consome

A K2 Plus consome cerca de 200 W em média durante a impressão — 0,2 kWh por hora. Os picos são no aquecimento inicial (até 500 W por alguns minutos) e a média cai quando a impressora já está quente.

- **Uma impressão de 1 hora:** 0,2 kWh — cerca de R$ 0,20.
- **Uma impressão de 5 horas:** 1 kWh — cerca de R$ 1,00.
- **Uma impressão de 20 horas:** 4 kWh — cerca de R$ 4,00.

A energia é o menor custo da impressão — o filamento custa 10 vezes mais. Não vale a pena economizar energia desligando a impressora no meio — o custo de uma impressão perdida é muito maior que a energia economizada.

## 12.8 O desgaste: bicos, mesas e correias

A impressora desgasta com o uso — e o desgaste tem custo:

- **Bico de latão:** dura cerca de 500 horas com PLA — troque quando as paredes saírem com falhas (Capítulo 11.5). Custa poucos reais.
- **Mesa PEI:** dura centenas de impressões — troque quando a aderência cair sem motivo (Capítulo 3.15).
- **Correias:** duram milhares de horas — troque quando a peça sair torta (Capítulo 11.27).
- **Ventoinhas:** duram milhares de horas — troque quando fizerem barulho ou pararem.

Some o desgaste no custo: um bico de R$ 10,00 a cada 500 horas é R$ 0,02 por hora — desprezível. O desgaste só pesa quando a peça é grande e a impressora é usada intensivamente — e mesmo assim, é menor que o filamento.

## 12.9 O custo do erro: a impressão perdida

O maior custo da impressão 3D não é o filamento nem a energia — é a impressão perdida. Uma impressão de 5 horas que falha na hora 4 custa 4 horas de máquina, 300 g de filamento e o tempo de preparar tudo de novo.

A prevenção é mais barata que o erro:

- **Observe a primeira camada** (Capítulo 7.6) — 5 minutos de atenção evitam 5 horas perdidas.
- **Revise a prévia** (Capítulo 8.6) — 2 minutos de revisão evitam uma peça errada.
- **Teste o filamento novo** (Capítulo 5.12) — 1 hora de testes evita dias de tentativa e erro.
- **Guarde o filamento seco** (Capítulo 5.9) — o filamento úmido é a causa mais comum de falhas que parecem aleatórias.

---

## 12.10 O custo do tempo: a impressão como hobby

A impressão 3D como hobby tem um custo que não aparece na conta: o tempo. Uma impressão de 5 horas ocupa a impressora por 5 horas — e você por 30 minutos (preparar, observar a primeira camada, remover os suportes, lixar).

O tempo vale a pena quando a peça é o que você quer — sob medida, difícil de achar, ou divertida de fazer. Não vale a pena quando a peça é barata pronta e você só quer economizar — o tempo gasto preparando e acompanhando a impressão custa mais que a economia (Capítulo 12.5).

> **Exemplo — o hobby que se paga:** imprimir peças para a casa (suportes, organizadores, peças de reposição) economiza centenas de reais por ano — e cada peça é exatamente a que você precisa. O investimento é a impressora e o tempo de aprender — e o retorno é a peça sob medida, na hora, sem esperar o frete.

---

## 12.11 O custo de uma fazenda de impressão

Uma fazenda de impressão — várias impressoras imprimindo juntas — tem custos que uma impressora só não tem:

- **As impressoras:** o investimento inicial — cada K2 Plus é uma impressora a mais.
- **A energia:** cada impressora consome 200 W — 10 impressoras consomem 2 kW, e a conta de luz pesa.
- **O filamento:** o consumo multiplica — 10 impressoras usam 10 vezes mais filamento, e o estoque tem que acompanhar.
- **A manutenção:** 10 impressoras quebram 10 vezes mais — bicos, mesas, correias e ventoinhas em escala.
- **O tempo:** acompanhar 10 impressoras leva mais tempo que acompanhar uma — e o multi-device (Capítulo 9.8) ajuda, mas não resolve tudo.

A fazenda só faz sentido quando a demanda justifica — quando há encomendas constantes e o preço da peça cobre os custos. Para começar, uma impressora é o suficiente — e a segunda vem quando a primeira não dá conta.

## 12.12 O custo do aprendizado: as primeiras impressões

As primeiras impressões custam mais que as seguintes — porque falham mais. O cubo de 20 mm é barato (R$ 0,15) — mas as primeiras 10 impressões de um iniciante têm uma taxa de falha alta, e cada falha custa o filamento e o tempo.

O custo do aprendizado é o investimento — e ele se paga rápido: depois do primeiro mês (Capítulo 1.15), a taxa de falha cai para menos de 10%, e cada impressão perdida é a exceção, não a regra. O segredo é começar barato — cubos, Benchys e peças pequenas — e só imprimir peças grandes e caras quando o fluxo já estiver dominado.

---

## 12.13 O custo da primeira impressora: o investimento

O custo de começar na impressão 3D tem três partes:

- **A impressora:** a K2 Plus é a referência deste guia — o preço varia com a loja e a época. A Ender-3 V3 é a alternativa mais barata (Capítulo 3.16).
- **O filamento:** dois ou três rolos para começar — um PLA para aprender, um PETG para peças funcionais, e um de outra cor para as peças de exposição.
- **O kit mínimo:** o paquímetro, o álcool, o alicate, as lixas, os sacos com sílica e o pendrive (Capítulo 1.16) — menos de R$ 200,00 no total.

O investimento se paga com as peças que você deixa de comprar — suportes, organizadores, peças de reposição (Capítulo 12.5). E o retorno não é só financeiro: a peça sob medida, na hora, é o que a impressora entrega — e nenhuma loja entrega isso.

## 12.14 O custo do tempo de aprendizado

O primeiro mês com a impressora (Capítulo 1.15) custa mais que os seguintes — em filamento perdido, em tempo e em frustração. As primeiras 10 impressões têm uma taxa de falha alta, e cada falha custa o filamento e as horas.

O custo do aprendizado é o investimento — e ele se paga rápido. Depois do primeiro mês, a taxa de falha cai para menos de 10%, e cada impressão perdida é a exceção. O segredo é começar barato: cubos, Benchys e peças pequenas (Capítulo 12.12) — e só imprimir peças grandes e caras quando o fluxo já estiver dominado. O filamento gasto aprendendo é o filamento mais bem gasto da impressora.

## 12.15 O custo de não imprimir: a peça que você compra

A conta final não é só o custo de imprimir — é o custo de não imprimir. A peça que você compra pronta custa o preço da loja mais o frete mais o tempo de espera — e pode não ser exatamente a que você precisa. A peça impressa custa o filamento, a energia e o tempo da impressora — e é exatamente a que você precisa, na hora.

O exemplo do suporte de parede (Capítulo 12.5): R$ 30,00 pronto com frete, contra R$ 2,00 impresso em 2 horas. A economia é de R$ 28,00 — e o suporte é do tamanho exato do roteador. Multiplique por dezenas de peças por ano — suportes, organizadores, peças de reposição, adaptadores — e a impressora se paga em meses, não em anos. O custo de não imprimir é pagar mais por uma peça pior — e esperar o frete.

---

# Capítulo 13 — Projetos: 11 peças para dominar o Creality Print

## 13.1 Projeto 1 — O cubo de calibração de 20 mm

O cubo de 20 mm é a primeira peça de qualquer impressora — e a primeira deste guia. Use o `Block20XY.stl` que acompanha o programa.

- **Objetivo:** confirmar que a impressora está calibrada — o cubo tem que medir 20,00 mm nos três eixos.
- **Configuração:** perfil 0.20mm Standard, Hyper PLA, sem suporte, sem brim.
- **Tempo:** 13m18s. **Filamento:** 4,35 g.
- **O que medir:** os três lados com o paquímetro — 20,00 mm é o ideal, 19,90 a 20,10 mm é aceitável. Se um lado medir 20,30 mm, o fluxo está alto; se medir 19,70 mm, o fluxo está baixo. Ajuste o flow ratio (Capítulo 5.4) e imprima de novo.
- **O que aprender:** importar, fatiar, revisar a prévia e exportar o G-code — o fluxo completo do Capítulo 1.4.

## 13.2 Projeto 2 — O cubo inclinado: orientação e suporte

Imprima o cubo de 20 mm girado 45° em X — apoiado numa aresta.

- **Objetivo:** ver o que a orientação faz com a impressão — e quando o suporte é necessário.
- **Configuração:** gire o cubo 45° em X (Rotate, Capítulo 4.3). Imprima primeiro sem suporte, depois com suporte normal.
- **O que observar:** sem suporte, a peça descola ou fica deformada — a base é uma linha. Com suporte, a peça sai certa, mas com as marcas do suporte na lateral.
- **O que aprender:** a orientação decide a qualidade (Capítulo 4.3) e o suporte tem custo — em filamento e em acabamento (Capítulo 7).

## 13.3 Projeto 3 — O Benchy: o teste completo

O `3DBenchy.stl` é o teste mais famoso da impressão 3D — um barquinho com balanços, pontes, texto em relevo e superfícies curvas.

- **Objetivo:** testar tudo de uma vez — balanços, pontes, retração, costura e acabamento.
- **Configuração:** perfil 0.20mm Standard, Hyper PLA, sem suporte, sem brim. O Benchy tem cerca de 60 mm de comprimento.
- **Tempo:** cerca de 1h30. **Filamento:** cerca de 15 g.
- **O que observar:** os balanços da proa (têm que sair lisos), a ponte da cabine (tem que sair reta), o texto na popa (tem que ser legível), os fios entre as partes (não pode haver stringing).
- **O que aprender:** ler a peça como um diagnóstico — cada defeito aponta para um parâmetro (Capítulo 11).

## 13.4 Projeto 4 — O teste de balanço (Overhang)

Imprima o `Overhang.stl` que acompanha o programa, sem suporte.

- **Objetivo:** descobrir o ângulo-limite real da sua impressora com o seu filamento.
- **Configuração:** perfil 0.20mm Standard, Hyper PLA, sem suporte.
- **O que observar:** até que ângulo a peça sai limpa — o limite prático da K2 Plus com Hyper PLA fica entre 45° e 60°. Acima disso, a superfície fica caída e áspera.
- **O que aprender:** o ângulo-limite do perfil (30°) é conservador — o ângulo real é maior, e o teste mostra qual é (Capítulo 7.1).

## 13.5 Projeto 5 — A caixa com tampa: tolerâncias

Modele (ou baixe) uma caixa com tampa — duas peças que têm que encaixar.

- **Objetivo:** aprender tolerância — a folga entre as peças que encaixam.
- **Configuração:** perfil 0.20mm Standard, Hyper PLA, sem suporte. Deixe 0,3 mm de folga entre a tampa e a caixa no modelo.
- **O que observar:** a tampa tem que entrar com um leve atrito — nem folgada, nem presa. Se não entrar, a folga está pequena ou o fluxo está alto. Se entrar folgada, a folga está grande ou o fluxo está baixo.
- **O que aprender:** a tolerância é o ajuste mais importante das peças funcionais — e o fluxo (Capítulo 5.4) é o que mais afeta o encaixe.

## 13.6 Projeto 6 — O suporte de parede: peça funcional

Modele (ou baixe) um suporte de parede para um objeto que você tem — um roteador, um controle, uma chave.

- **Objetivo:** imprimir uma peça útil, com resistência real.
- **Configuração:** perfil 0.20mm Standard, Hyper PLA, 3 paredes, 25% de preenchimento em gyroid, brim de 5 mm.
- **O que observar:** a resistência — a peça tem que segurar o objeto sem flexionar. Se flexionar, suba as paredes para 4 ou o preenchimento para 40%.
- **O que aprender:** as paredes respondem pela resistência (Capítulo 6.3) e o gyroid é o preenchimento mais forte por peso (Capítulo 6.4).

## 13.7 Projeto 7 — O vaso em modo espiral: uma peça decorativa

Imprima um vaso com o modo de vaso em espiral (spiral vase) — uma só parede, em espiral contínua, sem costura.

- **Objetivo:** ver o acabamento mais liso que a FDM consegue — sem costura, sem camadas visíveis.
- **Configuração:** perfil 0.20mm Standard, Hyper PLA, modo spiral vase ligado (na aba Objects, Capítulo 2.11), 1 parede, 0% de preenchimento, sem topo.
- **Tempo:** cerca de 1 hora para um vaso de 100 mm de altura.
- **O que observar:** a superfície lisa, sem costura — e a transparência do PLA se usar filamento translúcido.
- **O que aprender:** o modo espiral é para peças ocas e decorativas — não serve para peças que precisam de resistência, porque só há uma parede.

## 13.8 Projeto 8 — O organizador de mesa: várias peças juntas

Imprima um organizador de mesa com vários compartimentos — ou várias peças pequenas juntas na mesa.

- **Objetivo:** aprender a imprimir várias peças na mesma placa e a usar o Arrange.
- **Configuração:** perfil 0.20mm Standard, Hyper PLA, sem suporte. Importe os modelos, use o Arrange para organizar, e fatie tudo junto.
- **O que observar:** o tempo total — imprimir 4 peças juntas leva menos que 4 vezes o tempo de uma, porque o aquecimento e o nivelamento são divididos (Capítulo 12.4).
- **O que aprender:** o Arrange (Capítulo 4.5) e a impressão por camada (Capítulo 4.7) — o modo padrão para várias peças.

## 13.9 Projeto 9 — A peça em duas cores: troca de filamento por camada

Imprima uma placa com texto em duas cores — a base numa cor, o texto noutra.

- **Objetivo:** aprender a troca de cor por camada sem CFS — com a pausa manual.
- **Configuração:** perfil 0.20mm Standard, Hyper PLA, duas cores. Configure a pausa na camada em que o texto começa (o comando M600 no G-code, Capítulo 5.7).
- **O que observar:** a troca de cor na camada certa — o texto tem que sair na segunda cor, sem manchas da primeira.
- **O que aprender:** a troca de cor é uma pausa na impressão (Capítulo 11.22) — e a purga na troca é o que evita as manchas (Capítulo 11.24).

## 13.10 Projeto 10 — A miniatura: detalhe em camada fina

Imprima uma miniatura — um dragão flexível, um boneco, uma figura — com camada de 0,12 mm.

- **Objetivo:** ver o detalhe que a camada fina consegue — e o preço em tempo.
- **Configuração:** perfil 0.12mm Standard, Hyper PLA, suporte em árvore, sem brim.
- **Tempo:** cerca de 3 a 4 horas para uma miniatura de 80 mm.
- **O que observar:** os detalhes finos (dedos, escamas, relevo) — com 0,12 mm, eles aparecem; com 0,2 mm, eles somem. E o suporte em árvore — que deixa menos marca que o normal (Capítulo 7.2).
- **O que aprender:** a camada fina é para peças de exposição (Capítulo 6.2) — e o suporte em árvore é para peças orgânicas (Capítulo 7.2).

## 13.11 Projeto 11 — O modelo da biblioteca: do download à peça

Baixe um modelo da biblioteca Online Models e imprima com as Print Settings do autor.

- **Objetivo:** usar a biblioteca da Creality Cloud do começo ao fim — e aprender a avaliar um modelo antes de imprimir.
- **Configuração:** escolha um modelo com boas avaliações e Print Settings prontas (o Capítulo 10.5 mostra o exemplo do IronMan Mark 2 helmet). Clique em "Download and Open" e confira os valores antes de fatiar.
- **O que observar:** o tempo e o peso — um capacete leva 21 horas e 440 g. Confira se o modelo cabe na mesa e se você tem filamento suficiente antes de começar.
- **O que aprender:** a biblioteca é o atalho (Capítulo 10.4) — mas as Print Settings do autor precisam ser conferidas (Capítulo 10.5), porque o perfil dele pode ser para outra impressora.

---

## 13.12 Variações dos projetos: para ir além

Cada projeto tem uma variação para quando o básico ficar fácil:

- **Projeto 1 (cubo):** imprima o cubo com camada de 0,12 mm e compare o tempo e o acabamento com o de 0,2 mm. O cubo de 0,12 mm leva o dobro do tempo — e a diferença no acabamento é visível na lateral.
- **Projeto 2 (cubo inclinado):** imprima o cubo inclinado com suporte em árvore em vez do normal, e compare a marca que cada um deixa. A árvore deixa menos marca — mas sustenta pior a base inclinada.
- **Projeto 3 (Benchy):** imprima o Benchy com PETG em vez de PLA, e compare: o PETG precisa de menos ventoinha e mais temperatura — e o Benchy de PETG sai com a superfície mais brilhante.
- **Projeto 4 (balanço):** imprima o teste de balanço com a ventoinha em 50% em vez de 100%, e veja como o ângulo-limite cai — a ventoinha é o que segura o balanço.
- **Projeto 5 (caixa com tampa):** imprima a caixa com folga de 0,2 mm em vez de 0,3 mm, e veja se a tampa ainda entra. A folga certa depende do fluxo — e o teste mostra qual é a sua.
- **Projeto 6 (suporte de parede):** imprima o suporte com 100% de preenchimento e compare a resistência com o de 25% de gyroid. O de 100% é mais pesado e mais lento — e nem sempre mais forte.
- **Projeto 7 (vaso espiral):** imprima o vaso com filamento translúcido e coloque uma luz dentro — o vaso vira uma luminária. O modo espiral com filamento translúcido é o acabamento mais bonito da FDM.
- **Projeto 8 (organizador):** imprima o organizador com cada compartimento numa cor diferente, trocando o filamento entre as placas. O organizador colorido é o projeto que mais impressiona quem vê.
- **Projeto 9 (duas cores):** imprima a placa com três cores, com duas pausas — a base numa cor, o texto noutra, e a borda numa terceira. A pausa manual funciona para quantas cores você quiser.
- **Projeto 10 (miniatura):** imprima a miniatura com camada de 0,08 mm (o perfil 0.08mm Standard) e compare com a de 0,12 mm. A de 0,08 mm leva o dobro do tempo — e o detalhe é visivelmente melhor.
- **Projeto 11 (biblioteca):** baixe um modelo grande (mais de 200 mm) e imprima em duas partes, cortando no programa (Capítulo 4.6) e colando depois. Cortar e colar é a técnica que permite imprimir peças maiores que a mesa.

## 13.13 O que fazer depois dos 11 projetos

Depois dos 11 projetos, você domina o fluxo completo — importar, orientar, fatiar, revisar, exportar e imprimir. O próximo passo é um dos três:

- **Modelar as suas peças:** aprenda um programa de modelagem (o Tinkercad para começar, o Fusion 360 ou o FreeCAD para peças funcionais, o Blender para peças orgânicas) e imprima o que você desenhar. Modelar é o que transforma a impressora de brinquedo em ferramenta.
- **Aprofundar a calibração:** faça a torre de temperatura, o teste de retração e o cubo de parede única para cada filamento novo (Capítulo 5.12), e crie os seus perfis. A calibração é o que separa a peça "boa" da peça "perfeita".
- **Imprimir para os outros:** imprima peças para a família, para os amigos e para a comunidade — e, se quiser, venda (Capítulo 12.6). Ensinar alguém a imprimir é o melhor jeito de aprender o que você ainda não sabe.

---

## 13.14 O projeto final: a peça que você precisa

O projeto final deste guia não tem modelo pronto — é a peça que você precisa. Pense num problema da sua casa, do seu trabalho ou do seu hobby que uma peça impressa resolveria: um suporte, um organizador, uma peça de reposição, um adaptador.

O fluxo é o mesmo dos 11 projetos:

1. **Meça** o lugar onde a peça vai — com o paquímetro e a régua.
2. **Modele** a peça — no Tinkercad, no Fusion 360 ou no FreeCAD.
3. **Importe** no Creality Print e oriente para a melhor posição.
4. **Fatite** com o perfil 0.20mm Standard e revise a prévia.
5. **Imprima** e teste — a peça encaixa? Segura o que devia? Se não, ajuste o modelo e imprima de novo.

A primeira versão raramente fica perfeita — e não precisa. A impressão 3D é iterativa: imprima, teste, ajuste, imprima de novo. Cada iteração leva minutos de preparo e uma impressão — e a terceira versão costuma ser a certa. É assim que a impressora vira ferramenta: não imprimindo modelos prontos, mas resolvendo os seus problemas.

---

## 13.15 A manutenção da impressora: o plano mensal

A impressora precisa de manutenção — e o plano mensal é simples:

- **Toda impressão:** limpe a mesa com álcool isopropílico.
- **Toda semana:** confira as correias (tensão) e limpe o bico (purga).
- **Todo mês:** lubrifique a haste Z e os eixos, limpe as ventoinhas e confira os cabos.
- **A cada 500 horas:** troque o bico (Capítulo 12.8).
- **Quando a aderência cair:** lave a mesa com detergente ou troque a PEI (Capítulo 11.36).
- **Quando a peça sair torta:** confira as correias e os motores (Capítulo 11.27).

A manutenção é o que mantém a impressora imprimindo bem por anos — e o que evita as falhas que parecem aleatórias. Uma impressora bem cuidada imprime como nova; uma impressora negligenciada falha sem motivo aparente.

---

## 13.16 O diário de impressão: o hábito que economiza tempo

O diário de impressão é um caderno (ou um arquivo) com uma linha por impressão: a data, o modelo, o filamento, o perfil, o tempo, o peso e o resultado. Uma linha por impressão — 30 segundos por peça.

O diário economiza tempo de três jeitos:

- **Repetir o que funcionou:** a peça saiu perfeita? O diário diz com que perfil, que filamento e que temperatura — é só repetir.
- **Não repetir o que falhou:** a peça falhou? O diário diz o que foi tentado — e o que não tentar de novo.
- **Calibrar por filamento:** cada filamento tem a sua linha no diário — a temperatura, a retração e o fluxo que funcionaram. Quando o filamento voltar, os valores estão lá.

> **Exemplo — a linha do diário:** "30/12/2026 — Cubo 20 mm — Hyper PLA — 0.20mm Standard — 13m18s — 4,35 g — 20,00 × 20,00 × 20,00 mm — perfeito." Uma linha, e daqui a três meses você sabe exatamente como imprimir o cubo de novo.

## 13.17 O guia de bolso: o checklist de uma página

O checklist completo, numa página — para colar do lado da impressora:

1. **Mesa limpa?** Álcool isopropílico, pano sem fiapos.
2. **Filamento certo?** O chip do painel direito é o filamento que está na impressora?
3. **Processo certo?** 0.20mm Standard para o dia a dia; 0.12mm para exposição; 0.28mm para protótipo.
4. **Modelo na mesa?** Base em Z = 0, sem flutuar, sem afundar, sem sobrepor outro modelo.
5. **Orientação certa?** Faces planas para baixo, detalhes para cima, costura atrás.
6. **Suporte ligado?** Só se houver balanços acima de 30° ou tetos.
7. **Brim ligado?** Só se a peça for alta e estreita.
8. **Fatiado?** Slice plate — e a prévia revisada: tempo, peso, primeira camada, costura.
9. **G-code exportado?** O arquivo `.gcode`, com o `END_PRINT` no fim, no pendrive FAT32.
10. **Primeira camada observada?** Os primeiros 5 minutos decidem a impressão — linhas que se tocam, sem buracos e sem rebarbas.
11. **Peça fria antes de tirar?** A peça quente deforma ao puxar — espere esfriar.
12. **Suportes removidos?** Depois que a peça esfriar — com a mão, e o alicate para os pontos de contato.
13. **Diário atualizado?** Uma linha por impressão (Capítulo 13.16).

Treze itens, dois minutos de verificação — e a diferença entre a impressão que dá certo e a que falha.

---

# Apêndice A — Parâmetros, um a um

Este apêndice lista os parâmetros do Creality Print 7.3.3 para a K2 Plus com bico 0,4, com os valores reais extraídos dos arquivos de perfil do programa. Os valores vêm de três arquivos: o perfil da máquina (`Creality K2 Plus 0.4 nozzle.json`), o perfil de processo (`0.20mm Standard @Creality K2 Plus 0.4 nozzle.json`) e o perfil de filamento (`Hyper PLA @Creality K2 Plus 0.4 nozzle.json`). Quando um valor não está nos arquivos, o apêndice diz — não inventa.

> **Nota:** o botão "Advanced" do painel de processo não respondeu a cliques na sessão deste guia (Capítulo 11.17). Os valores abaixo foram extraídos dos arquivos de perfil — são os valores reais que o programa usa ao fatiar, mesmo sem abrir o painel.

## A.1 A máquina: Creality K2 Plus

### Área de impressão

**Valor:** 350 × 350 × 350 mm (`printable_area`: 0x0, 350x0, 350x350, 0x350; `printable_height`: 350).

A área de impressão é o volume útil da impressora — o maior objeto que cabe. 350 mm nos três eixos é uma das maiores áreas entre as impressoras de mesa. O modelo tem que caber dentro desse volume; se passar, o programa marca em vermelho e não fatia.

### Diâmetro do bico

**Valor:** 0,4 mm (`nozzle_diameter`: ['0.4']).

O bico é a ponta por onde o filamento sai. 0,4 mm é o padrão — o equilíbrio entre detalhe e velocidade. Bicos menores (0,2 mm) dão mais detalhe e são mais lentos; bicos maiores (0,6 e 0,8 mm) são mais rápidos e dão menos detalhe. A K2 Plus tem bicos de 0,2, 0,4, 0,6 e 0,8 mm.

### Aceleração máxima

**Valor:** 30.000 mm/s² nos eixos X e Y (`machine_max_acceleration_x`, `machine_max_acceleration_y`).

A aceleração máxima é o limite físico da máquina — o quanto ela consegue mudar de velocidade. O perfil de processo usa 5.000 mm/s², bem abaixo do máximo, para evitar as ondulações nos cantos (ringing). Subir a aceleração deixa a impressão mais rápida, mas com mais ringing.

### Velocidade máxima

**Valor:** 800 mm/s nos eixos X e Y (`machine_max_speed_x`, `machine_max_speed_y`).

A velocidade máxima é o limite físico — o bico não vai mais rápido que isso. O perfil usa 500 mm/s no deslocamento e 300 mm/s na parede interna, bem abaixo do máximo. A velocidade real é limitada pelo volume de filamento que o bico consegue fundir (23 mm³/s para o Hyper PLA) — não pela velocidade da máquina.

### Retração

**Valor:** 0,8 mm de comprimento, 40 mm/s de velocidade, 40 mm/s de retorno (`retraction_length`, `retraction_speed`, `deretraction_speed`).

A retração é o recuo do filamento no travel. 0,8 mm é pouco porque a K2 Plus tem extrusor direto — o motor fica logo acima do bico. Numa impressora Bowden, a retração seria de 4 a 6 mm. Se houver stringing, suba em 0,2 mm de cada vez (Capítulo 5.5).

### Z-hop

**Valor:** 0,4 mm (`z_hop`).

O z-hop é a elevação do bico durante o deslocamento — para não raspar na peça. 0,4 mm é o padrão. Se o bico raspar na peça durante o travel, suba para 0,6 mm; se o z-hop deixar marcas, desça para 0,2 mm.

### Altura de camada mínima e máxima

**Valor:** 0,08 mm (mínima) e 0,32 mm (máxima) (`min_layer_height`, `max_layer_height`).

A camada não pode ser mais fina que 0,08 mm nem mais grossa que 0,32 mm com o bico 0,4. Abaixo de 0,08 mm, o bico esmaga a camada; acima de 0,32 mm, as camadas não grudam. O perfil usa 0,2 mm — no meio do intervalo.

### Folga do extrusor

**Valor:** 64 mm (`extruder_clearance_radius`).

A folga do extrusor é o espaço que o bico precisa ao redor de uma peça já impressa, no modo de impressão por objeto. 64 mm é muito — é por isso que o modo por objeto precisa de tanto espaçamento entre as peças (Capítulo 4.7).

## A.2 O processo: 0.20mm Standard

### Altura de camada (layer_height)

**Valor:** 0,2 mm.

A espessura de cada fatia. 0,2 mm é o padrão — o equilíbrio entre qualidade e velocidade. Para mais detalhe, 0,12 mm; para mais velocidade, 0,28 mm. O Capítulo 6.2 explica a escolha.

### Altura da primeira camada (initial_layer_print_height)

**Valor:** 0,2 mm.

A espessura da primeira camada. Igual à altura normal no perfil — a primeira camada não é mais grossa. Se a primeira camada não grudar, o problema não é a altura — é a limpeza da mesa ou o Z-offset (Capítulo 11.1).

### Largura de linha (line_width)

**Valor:** 0,42 mm.

A largura do fio depositado. Um pouco mais que o diâmetro do bico (0,4 mm), porque o filamento se espalha ao sair. A primeira camada usa 0,5 mm (`initial_layer_line_width`) para grudar melhor.

### Paredes (wall_loops)

**Valor:** 2.

O número de linhas da parede. Duas é o padrão. Para peças que precisam de resistência, 3 ou 4. As paredes respondem por quase toda a resistência da peça (Capítulo 6.3).

### Camadas de topo (top_shell_layers)

**Valor:** 5 (0,8 mm de espessura, `top_shell_thickness`).

As camadas sólidas que fecham a peça por cima. Cinco camadas garantem que o preenchimento não apareça no topo. Se o topo sair com buracos (pillowing), suba para 6 ou 7.

### Camadas de base (bottom_shell_layers)

**Valor:** 3.

As camadas sólidas que fecham a peça por baixo. Três é o padrão — a base já é sustentada pela mesa, então precisa de menos camadas que o topo. A espessura da base (`bottom_shell_thickness`) é 0 no perfil — o programa calcula a partir do número de camadas.

### Densidade do preenchimento (sparse_infill_density)

**Valor:** 15%.

A densidade do recheio. 15% é o padrão — leve e suficiente. Para peças funcionais, 25%; para decorativas, 10%. O Capítulo 6.4 explica as densidades e os padrões.

### Padrão do preenchimento (sparse_infill_pattern)

**Valor:** grid (grade).

O padrão do recheio. A grade é o padrão — rápida e leve. Para mais resistência, gyroid ou triangles. O Capítulo 6.4 lista os padrões.

### Padrão do preenchimento sólido interno (internal_solid_infill_pattern)

**Valor:** monotonic.

O padrão das camadas sólidas internas. Monotonic é o padrão — as linhas vão sempre na mesma direção, o que dá o acabamento mais liso. É o padrão do topo também (`top_surface_pattern`: monotonicline).

### Costura (seam_position)

**Valor:** aligned (alinhada).

O lugar onde cada camada começa e termina. Alinhada forma uma linha vertical discreta na lateral. As outras opções são rear, random e nearest (Capítulo 6.6).

### Suporte (enable_support)

**Valor:** 0 (desligado).

O suporte vem desligado no perfil padrão. Ligue quando a peça tiver balanços acima de 30° ou partes flutuando (Capítulo 7). O tipo configurado é o normal automático, com ângulo-limite de 30°.

### Ângulo-limite do suporte (support_threshold_angle)

**Valor:** 30°.

Acima de 30°, o programa coloca suporte — quando o suporte estiver ligado. O ângulo real da impressora é maior (45° a 60°), e o teste de balanço (Capítulo 7.1) mostra qual é.

### Tipo de suporte (support_type)

**Valor:** normal (auto).

O suporte normal — colunas verticais com interface no topo. A alternativa é a árvore (tree), melhor para peças orgânicas (Capítulo 7.2).

### Distância Z do suporte (support_top_z_distance)

**Valor:** 0,2 mm.

A folga entre o topo do suporte e a peça. 0,2 mm solta fácil e deixa pouca marca. Para PETG, 0,25 mm. A distância da base (`support_bottom_z_distance`) também é 0,2 mm, e a distância lateral (`support_object_xy_distance`) é 0,35 mm.

### Brim (brim_type, brim_width)

**Valor:** auto_brim (automático), 5 mm de largura.

O brim automático coloca a aba só quando a peça precisa. Para peças altas e estreitas, 10 mm; para desligar, 0 mm. O skirt está desligado (`skirt_loops`: 0). O Capítulo 7.4 explica a aderência.

### Velocidade da parede externa (outer_wall_speed)

**Valor:** 200 mm/s.

A velocidade da parede que se vê. Mais devagar que a interna, porque a qualidade da superfície importa. O Capítulo 6.5 lista todas as velocidades.

### Velocidade da parede interna (inner_wall_speed)

**Valor:** 300 mm/s.

A velocidade da parede que não se vê. Vai rápido porque ninguém vai olhar para ela. O limite real é o volume de filamento (23 mm³/s).

### Velocidade do preenchimento (sparse_infill_speed)

**Valor:** 270 mm/s.

A velocidade do recheio. Vai rápido porque fica escondido. O preenchimento sólido interno vai a 250 mm/s (`internal_solid_infill_speed`).

### Velocidade da superfície superior (top_surface_speed)

**Valor:** 200 mm/s.

A velocidade da última camada. Devagar, como a parede externa, porque é a face que se vê.

### Velocidade de deslocamento (travel_speed)

**Valor:** 500 mm/s.

A velocidade do bico sem extrudar. Vai no máximo que o perfil permite — quanto mais rápido, menos tempo perdido.

### Velocidade da primeira camada (initial_layer_speed)

**Valor:** 60 mm/s.

A velocidade da primeira camada. Devagar, para grudar bem na mesa. É o número mais importante da lista — subir a primeira camada é o jeito mais rápido de descolar a peça.

### Velocidade de ponte (bridge_speed)

**Valor:** 50 mm/s.

A velocidade sobre os vãos. Devagar, para o filamento esticar sem cair. Se a ponte cair, desça para 30 mm/s.

### Torre de purga (enable_prime_tower)

**Valor:** 1 (ligada).

A torre de purga está ligada no perfil — para limpar o bico nas trocas de filamento. Em impressão de uma cor, ela não faz falta e pode ser desligada. A purga mínima é 15 mm³ (`filament_minimal_purge_on_wipe_tower`); a purga no suporte está ligada (`flush_into_support`: 1) e no preenchimento está desligada (`flush_into_infill`: 0).

### Aceleração das paredes (outer_wall_acceleration, inner_wall_acceleration)

**Valor:** 5.000 mm/s².

A aceleração das paredes. Bem abaixo do máximo da máquina (30.000 mm/s²). Se a peça sair com ringing (ondulações ao lado dos cantos), desça para 3.000 mm/s².

### Gerador de paredes (wall_generator)

**Valor:** classic (clássico).

O algoritmo que gera as paredes. O clássico é o padrão — o mais testado. A alternativa é o Arachne, que ajusta a largura da linha para preencher melhor as paredes finas. O clássico é mais previsível; o Arachne é melhor para peças com paredes de espessura variada.

### Ironing (ironing_type)

**Valor:** no ironing (desligado).

O ironing (alisamento) passa o bico quente sobre a última camada para alisá-la. Está desligado no perfil — ele deixa o topo mais liso, mas dobra o tempo da última camada. Ligue para peças de exposição em que o topo tem que ficar perfeito.

### Direção do preenchimento (infill_direction)

**Valor:** 45°.

O ângulo das linhas do preenchimento. 45° é o padrão — as linhas cruzam em diagonal, o que distribui a força. Mudar para 0° ou 90° alinha o preenchimento com os eixos, o que pode ser útil em peças com carga numa direção só.

## A.3 O filamento: Hyper PLA

### Temperatura do bico (nozzle_temperature)

**Valor:** 220 °C.

A temperatura do bico para o Hyper PLA. A primeira camada usa a mesma temperatura (`nozzle_temperature_initial_layer`: 220 °C). O PLA comum vai de 190 °C a 220 °C; o Hyper PLA foi feito para 220 °C.

### Temperatura da mesa (bed_temperature)

**Valor:** não está nos arquivos de perfil.

A temperatura da mesa não está no arquivo do filamento, nem no do processo, nem no do filamento base — ela é calculada pelo programa a partir do tipo de mesa e do material. Para PLA na Textured PEI, a mesa fica entre 55 °C e 65 °C. O valor exato aparece no G-code gerado (o comando M140) e na tela da impressora durante a impressão. O Capítulo 5.3 explica por que o valor não está nos arquivos.

### Temperatura da câmara (chamber_temperature)

**Valor:** 35 °C.

A temperatura da câmara para o Hyper PLA na K2 Plus, que é uma impressora fechada. Para ABS, a câmara precisa de 50 °C ou mais.

### Densidade (filament_density)

**Valor:** 1,24 g/cm³.

A densidade do filamento, usada no cálculo de peso. O peso da prévia (4,35 g no cubo) vem da densidade vezes o volume.

### Diâmetro (filament_diameter)

**Valor:** 1,75 mm.

O diâmetro do filamento. O padrão para quase todas as impressoras de mesa. O diâmetro real varia — se o fluxo estiver errado, meça o filamento com o paquímetro em três pontos e use a média no perfil.

### Custo (filament_cost)

**Valor:** 20 por quilo.

O custo do filamento, na moeda configurada — usado no cálculo de custo da prévia. Ajuste para o preço real do seu filamento (Capítulo 12.3).

### Ventoinha (fan_min_speed, fan_max_speed)

**Valor:** 100% / 100%.

A ventoinha sempre no máximo para o PLA. O resfriamento rápido é o que permite as velocidades altas do Hyper PLA. Para PETG, a ventoinha fica em 50%; para ABS, em 0% a 20%.

### Velocidade volumétrica máxima (filament_max_volumetric_speed)

**Valor:** 23 mm³/s.

O volume máximo que o bico consegue fundir por segundo. É o gargalo da velocidade — por mais que o perfil peça 300 mm/s, se a linha for larga demais, o volume passa de 23 mm³/s e o programa limita a velocidade sozinho (Capítulo 5.1).

### Fluxo (filament_flow_ratio)

**Valor:** 0,95.

A correção de fluxo — o programa extruda 95% do volume calculado. Se as paredes saírem com falhas, suba para 0,97; se saírem com excesso, desça para 0,93 (Capítulo 5.4).

### Purga mínima na torre (filament_minimal_purge_on_wipe_tower)

**Valor:** 15 mm³.

A purga mínima na torre de purga a cada troca de filamento. Para trocas de cor com muito contraste (preto para branco), suba para 25 mm³ ou 30 mm³ (Capítulo 11.24).

### Resfriamento do filamento (filament_cooling_final_speed, filament_cooling_initial_speed, filament_cooling_moves)

**Valor:** 3,4 mm/s (final), 2,2 mm/s (inicial), 4 movimentos.

Os parâmetros de resfriamento do filamento no fim da extrusão — o quanto o filamento recua e a que velocidade, para evitar o vazamento do bico parado. São valores internos do perfil, que quase nunca precisam de ajuste.

### Solúvel (filament_soluble)

**Valor:** 0 (não).

O filamento não é solúvel — é o PLA normal, que não dissolve em água. O suporte solúvel (PVA, BVOH) é outro material, para impressoras com dois bicos ou CFS (Capítulo 7.3).

---

## A.4 Outros parâmetros do processo

### Padrão da base do suporte (support_base_pattern)

**Valor:** rectilinear.

O padrão da base do suporte — as linhas retas que formam a base. Rectilinear é o padrão — simples e rápido. A base do suporte não precisa ser bonita — precisa sustentar.

### Camadas de interface do suporte (support_interface_top_layers)

**Valor:** 2.

As camadas de interface no topo do suporte — a superfície que toca a peça. Duas é o equilíbrio entre a superfície lisa e o suporte que solta fácil (Capítulo 7.12).

### Suporte só na mesa (support_on_build_plate_only)

**Valor:** 0 (desligado).

O suporte pode nascer sobre a peça, não só na mesa. Ligado (1), o suporte só nasce na mesa — e os balanços sobre a peça ficam sem suporte. Para peças com balanços sobre outras partes, deixe desligado.

### Estilo do suporte (support_style)

**Valor:** default (padrão).

O estilo do suporte — o padrão é o suporte normal com a interface. Outros estilos mudam a forma das colunas e da interface — e são raramente necessários.

### Gerador de paredes (wall_generator)

**Valor:** classic (clássico).

O algoritmo de geração de paredes. O clássico usa largura fixa (0,42 mm); o Arachne ajusta a largura para preencher os vãos (Capítulo 6.9).

### Ironing (ironing_type)

**Valor:** no ironing (desligado).

O alisamento do topo. Desligado no perfil — ligue para peças de exposição com topo grande e plano (Capítulo 6.10).

### Direção do preenchimento (infill_direction)

**Valor:** 45°.

O ângulo das linhas do preenchimento. 45° distribui a força em diagonal. Mudar para 0° ou 90° alinha o preenchimento com os eixos.

### Aceleração da parede externa (outer_wall_acceleration)

**Valor:** 5.000 mm/s².

A aceleração da parede externa. Bem abaixo do máximo da máquina (30.000 mm/s²). Desça para 3.000 mm/s² se a peça sair com ringing.

### Aceleração da parede interna (inner_wall_acceleration)

**Valor:** 5.000 mm/s².

A aceleração da parede interna. Igual à da externa no perfil — a parede interna pode ir mais rápido, porque ninguém vê as marcas dela.

### Purga na torre (enable_prime_tower)

**Valor:** 1 (ligada).

A torre de purga está ligada — para limpar o bico nas trocas de filamento. Em impressão de uma cor, desligue e economize o filamento da purga.

### Purga no suporte (flush_into_support)

**Valor:** 1 (ligado).

A purga do filamento anterior vai para dentro do suporte, em vez de para a torre — economiza a torre. Ligado no perfil.

### Purga no preenchimento (flush_into_infill)

**Valor:** 0 (desligado).

A purga do filamento anterior vai para dentro do preenchimento, em vez de para a torre. Desligado no perfil — a purga no preenchimento pode aparecer na superfície se o preenchimento ficar exposto.

### Espessura do topo (top_shell_thickness)

**Valor:** 0,8 mm.

A espessura do topo — 5 camadas de 0,2 mm. A espessura é calculada a partir do número de camadas, não o contrário.

### Espessura da base (bottom_shell_thickness)

**Valor:** 0 mm.

A espessura da base é 0 no perfil — o programa calcula a partir do número de camadas (3 camadas de 0,2 mm = 0,6 mm). O valor 0 significa "calcular automaticamente".

## A.5 Outros parâmetros do filamento

### Fluxo mínimo de purga na torre (filament_minimal_purge_on_wipe_tower)

**Valor:** 15 mm³.

A purga mínima na torre de purga a cada troca de filamento. Para trocas com muito contraste, suba para 25 mm³ ou 30 mm³ (Capítulo 11.24).

### Velocidade de resfriamento final (filament_cooling_final_speed)

**Valor:** 3,4 mm/s.

A velocidade de resfriamento do filamento no fim da extrusão — o quanto o filamento recua ao parar. Valor interno do perfil, que quase nunca precisa de ajuste.

### Velocidade de resfriamento inicial (filament_cooling_initial_speed)

**Valor:** 2,2 mm/s.

A velocidade de resfriamento no início da extrusão. Valor interno do perfil.

### Movimentos de resfriamento (filament_cooling_moves)

**Valor:** 4.

O número de movimentos de resfriamento do filamento. Valor interno do perfil.

### Solúvel (filament_soluble)

**Valor:** 0 (não).

O Hyper PLA não é solúvel — não dissolve em água. O suporte solúvel é outro material (PVA, BVOH).

### Retração do filamento (filament_retraction_length)

**Valor:** não está no arquivo do filamento.

A retração do filamento não está no arquivo do filamento — está no perfil da máquina (0,8 mm, Capítulo A.1). A retração é uma característica da máquina (extrusor direto ou Bowden), não do filamento.

### Temperatura mínima e máxima do bico

**Valor:** não está no arquivo do filamento.

O arquivo do filamento traz a temperatura de impressão (220 °C), mas não a faixa mínima e máxima — a faixa vem da embalagem do filamento e da torre de temperatura (Capítulo 5.12). Para o Hyper PLA, a faixa prática é 200 °C a 230 °C.

---

## A.6 A máquina em detalhe: os valores herdados

O perfil da K2 Plus herda valores de dois arquivos comuns — o `fdm_creality_common.json` (comum a todas as impressoras Creality) e o `fdm_machine_common.json` (comum a todas as máquinas do programa). Os valores herdados que importam:

- **A área de impressão:** definida no arquivo da K2 Plus (350×350×350 mm) — não herdada.
- **A retração:** definida no arquivo da K2 Plus (0,8 mm) — a retração é da máquina, não do material.
- **O z-hop:** definido no arquivo da K2 Plus (0,4 mm).
- **As temperaturas:** definidas no perfil do filamento (220 °C) e no perfil de processo — não no perfil da máquina.
- **As velocidades máximas:** definidas no arquivo da K2 Plus (800 mm/s, 30.000 mm/s²) — os limites físicos da máquina.

Se um valor não estiver no arquivo da K2 Plus, ele está num dos arquivos herdados — e o programa resolve a herança ao carregar o perfil. Para achar um valor, procure primeiro no arquivo da máquina, depois no `fdm_creality_common.json` e depois no `fdm_machine_common.json`.

## A.7 O processo em detalhe: os valores herdados

O perfil 0.20mm Standard herda do `fdm_process_creality_common.json` — o arquivo comum a todos os processos Creality. Os 239 campos do perfil incluem os valores do arquivo herdado e os valores próprios do 0.20mm Standard. Os valores que o 0.20mm Standard define por conta própria são os da tabela do Capítulo 6.1 — altura de camada, velocidades, preenchimento, suporte e torre. Os demais valores (como a aceleração e o gerador de paredes) vêm do arquivo herdado — e são os mesmos para todos os perfis de processo da Creality.

Para mudar um valor herdado, mude no perfil do processo e salve como um novo perfil (Capítulo 6.8) — o valor salvo vai para o arquivo do perfil novo, e o arquivo herdado não é tocado.

## A.8 O filamento em detalhe: os valores herdados

O perfil Hyper PLA herda do `fdm_filament_pla.json` — o arquivo comum a todos os PLAs. Os 94 campos do perfil incluem os valores herdados (como a densidade e o diâmetro, que são do PLA em geral) e os valores próprios do Hyper PLA (como a temperatura de 220 °C e a velocidade volumétrica de 23 mm³/s, que são do Hyper PLA).

A temperatura da mesa não está em nenhum dos dois arquivos — nem no Hyper PLA, nem no `fdm_filament_pla.json` (Capítulo 5.3). Ela é calculada pelo programa a partir do tipo de mesa e do material — e aparece no G-code (o comando M140, Capítulo 8.8).

---

# Apêndice B — Glossário

**Aderência:** a capacidade da primeira camada de grudar na mesa. Depende da limpeza da mesa, da temperatura e do brim.

**AppImage:** o formato de aplicativo portátil do Linux — um só arquivo que roda sem instalar. O Creality Print para Linux é distribuído como AppImage.

**Balanço (overhang):** a parte da peça que se projeta para fora sem apoio embaixo. Balanços acima de 30° precisam de suporte.

**Bed (mesa):** a plataforma onde a peça é impressa. A K2 Plus usa a Textured PEI Plate como padrão.

**Bico (nozzle):** a ponta metálica por onde o filamento derretido sai. O padrão é 0,4 mm.

**Brim:** a aba de material ao redor da base da peça, que aumenta a área de contato com a mesa.

**CFS (Creality Filament System):** o sistema de troca automática de filamento da K2 Plus — alimenta até quatro rolos e troca de cor no meio da impressão.

**Costura (seam):** o ponto onde cada camada começa e termina — deixa uma pequena marca na lateral da peça.

**Fatiamento (slicing):** o processo de cortar o modelo 3D em camadas e gerar o G-code.

**Filamento:** o material de impressão — um fio de plástico (PLA, PETG, ABS, TPU) enrolado num rolo.

**Flow ratio (fluxo):** a correção de quanto filamento o programa extruda — 0,95 significa 95% do calculado.

**FDM (Fused Deposition Modeling):** a tecnologia de impressão 3D por deposição de filamento derretido — a tecnologia do Creality Print.

**G-code:** a linguagem de comandos que a impressora executa — movimentos, temperaturas e extrusão.

**Infill (preenchimento):** a estrutura interna da peça — o recheio entre as paredes.

**Layer height (altura de camada):** a espessura de cada fatia — 0,2 mm no perfil padrão.

**MakeNow:** a plataforma de criação por IA da Creality Cloud, embutida no Creality Print.

**PEI:** o material da mesa de impressão — uma folha de polieterimida com textura, que gruda bem no PLA.

**Pillowing:** o defeito em que o topo da peça sai com buracos e o preenchimento aparece por baixo.

**Preenchimento (infill):** ver Infill.

**Prime tower (torre de purga):** a torre impressa ao lado da peça para limpar o bico nas trocas de filamento.

**Retração (retraction):** o recuo do filamento quando o bico viaja sem imprimir — evita os fios (stringing).

**Ringing:** as ondulações na superfície ao lado dos cantos, causadas por vibração — a aceleração alta demais piora.

**Skirt:** o contorno impresso ao redor da peça antes de começar, para purgar o bico.

**Slicing:** ver Fatiamento.

**Stringing:** os fios finos de filamento entre as partes da peça — causados por retração curta ou temperatura alta.

**Suporte (support):** a estrutura temporária que sustenta os balanços e tetos durante a impressão — removida depois.

**Top shell (camadas de topo):** as camadas sólidas que fecham a peça por cima.

**Travel (deslocamento):** o movimento do bico sem extrudar — entre uma parte e outra da peça.

**Wall (parede):** as linhas externas da peça — duas no perfil padrão.

**Warping:** o defeito em que as bordas da peça levantam da mesa durante a impressão — causado por contração térmica.

**Z-hop:** a elevação do bico durante o deslocamento — para não raspar na peça.

**Z-offset:** a distância entre o bico e a mesa no ponto zero — ajusta o quanto a primeira camada é esmagada.

---

## B.2 Glossário — continuação

**Arachne:** o gerador de paredes que ajusta a largura da linha para preencher os vãos — a alternativa ao gerador clássico.

**Balanço:** ver Overhang.

**Bambu Lab:** outra marca de impressoras 3D — o Bambu Studio é o fatiador dela, também baseado no OrcaSlicer.

**Cura:** o fatiador da Ultimaker — um dos fatiadores FDM mais usados, com outro conjunto de perfis e de interface.

**Delaminação:** o defeito em que as camadas se separam — causado por temperatura baixa, corrente de ar ou filamento úmido.

**Elephant's foot (pé de elefante):** o defeito em que a base da peça sai mais larga que o resto — causado pela primeira camada esmagada demais.

**Extrusor:** o mecanismo que empurra o filamento para o bico. O extrusor direto fica logo acima do bico; o Bowden fica longe, ligado por um tubo.

**Extrusor direto (direct drive):** o extrusor que fica logo acima do bico — responde rápido e usa retração curta (0,8 mm na K2 Plus).

**Bowden:** o extrusor que fica longe do bico, ligado por um tubo — usa retração longa (4 a 6 mm).

**Furo (hole):** a abertura circular numa peça — os furos verticais não precisam de suporte; os horizontais precisam.

**Gap infill:** o preenchimento dos vãos entre as paredes — quando a espessura da parede não é múltiplo da largura de linha.

**Gizmo:** o controle visual sobre o modelo — as setas do Move, os anéis do Rotate e as alças do Scale.

**Gyroid (giroide):** o padrão de preenchimento mais forte por peso — a estrutura curva distribui a força em todas as direções.

**Klipper:** o firmware que a K2 Plus usa — o G-code do Creality Print é estilo Klipper, com comandos como `SET_VELOCITY_LIMIT`.

**Litofane (lithophane):** a peça que revela uma imagem quando a luz passa por ela — impressa com espessura variada, e o perfil 0.08mm HueForge é para litofanes.

**OrcaSlicer:** o fatiador de código aberto em que o Creality Print é baseado — os perfis e a interface são parecidos.

**Overhang (balanço):** a parte da peça que se projeta para fora sem apoio embaixo — balanços acima de 30° precisam de suporte.

**Placa (plate):** a mesa virtual — um conjunto de modelos fatiados e impressos juntos. Um projeto pode ter várias placas.

**PVA / BVOH:** os materiais de suporte solúvel — dissolvem em água e precisam de impressora com dois bicos ou CFS.

**Spiral vase (vaso em espiral):** o modo que imprime uma peça oca com uma só parede, em espiral contínua, sem costura.

**STL:** o formato de modelo 3D mais comum — só guarda a geometria, sem unidade, sem cor e sem material.

**3MF:** o formato de projeto do Creality Print — guarda os modelos, as posições, os filamentos, os processos e as placas num só arquivo.

**TPU:** o filamento flexível — borracha imprimível, para peças que precisam dobrar.

**Z-offset:** a distância entre o bico e a mesa no ponto zero — ajusta o quanto a primeira camada é esmagada.

## B.3 Glossário — continuação

**Aderência entre camadas:** a força com que uma camada gruda na anterior — depende da temperatura e do resfriamento. Aderência fraca causa delaminação.

**Calibração:** o ajuste da impressora e dos perfis — o nivelamento, o Z-offset, o fluxo, a temperatura e a retração.

**Câmara (chamber):** o compartimento fechado da impressora — a K2 Plus é fechada, e a câmara aquecida (35 °C para PLA, 50 °C ou mais para ABS) evita o choque térmico.

**Clearance (folga):** o espaço livre ao redor do bico ou da peça — a folga do extrusor (64 mm) é o espaço para o modo por objeto; a folga do suporte (0,2 mm) é o espaço entre o suporte e a peça.

**Diâmetro do filamento:** a espessura do fio — 1,75 mm no padrão. O diâmetro real varia e deve ser medido (Capítulo 5.18).

**Elephant's foot compensation:** a compensação do pé de elefante — encolhe a primeira camada para compensar o alargamento (Capítulo 6.12).

**Fluxo volumétrico:** o volume de filamento fundido por segundo — o limite é 23 mm³/s para o Hyper PLA na K2 Plus.

**HueForge:** o programa que gera litofanes — e o perfil 0.08mm HueForge é o perfil de impressão para os litofanes gerados nele.

**M600:** o comando G-code de troca de filamento — pausa a impressão para a troca manual do rolo, na impressão multicolor sem CFS.

**Nivelamento:** o ajuste da mesa para ficar paralela ao bico — a K2 Plus tem nivelamento automático, com sensor.

**Purge (purga):** a extrusão de filamento para limpar o bico — antes de começar, na troca de cor e na torre de purga.

**Raft:** a jangada de material sob a peça inteira — o último recurso de aderência, para peças que não grudam de jeito nenhum.

**Temperatura ambiente:** a temperatura do cômodo onde a impressora está — afeta o aquecimento, a aderência entre camadas e a umidade do filamento (Capítulo 5.17).

**Wipe tower (torre de purga):** ver Prime tower.

---

# Apêndice C — Menus e atalhos

## C.1 Menu File

| Item | Atalho | O que faz |
|---|---|---|
| New Project | Ctrl+N | Cria um projeto novo, vazio |
| Open Project... | Ctrl+O | Abre um projeto salvo (.3mf) |
| Recent Projects | — | A lista de projetos recentes |
| Save Project | Ctrl+S | Salva o projeto |
| Save Project as... | Shift+Ctrl+S | Salva o projeto com outro nome |
| Import > Import 3MF/STL/STEP/SVG/OBJ/AMF... | Ctrl+I | Importa um modelo |
| Import > Import Configs... | — | Importa configurações de outro programa |
| Import > Import 5.x Presets... | — | Importa os perfis do Creality Print 5.x |
| Export | — | Exporta o projeto |
| Upload (3mf) to CrealityCloud | — | Envia o projeto para a nuvem (precisa de login) |
| Quit | Ctrl+Q | Fecha o programa |

## C.2 As abas do topo

| Aba | O que faz |
|---|---|
| AI Creation | A página do MakeNow — as ferramentas de criação por IA |
| Online Models | A biblioteca da Creality Cloud — modelos gratuitos |
| Prepare | A mesa 3D — importar, posicionar, fatiar |
| Preview | A prévia do G-code — tempo, peso, tipos de linha |
| Device | As impressoras — grupos, adição, tarefas |

## C.3 As ferramentas da barra

| Ferramenta | Atalho | O que faz |
|---|---|---|
| Add | Ctrl+I | Adiciona um modelo (abre o seletor de arquivos) |
| Move | M | Move o modelo na mesa |
| Rotate | R | Gira o modelo |
| Scale | S | Escala o modelo |
| Mirror | — | Espelha o modelo num eixo |
| Cut | — | Corta o modelo num plano |
| Arrange | — | Organiza todos os modelos na mesa |
| Place on Face | — | Deita o modelo sobre uma face |
| Slice plate | — | Fatia a placa ativa |
| Send print | — | Envia, exporta ou imprime |

## C.4 Atalhos de teclado

| Atalho | O que faz |
|---|---|
| Ctrl+N | Novo projeto |
| Ctrl+O | Abrir projeto |
| Ctrl+S | Salvar projeto |
| Shift+Ctrl+S | Salvar projeto como |
| Ctrl+I | Importar modelo |
| Ctrl+Q | Sair |
| Ctrl+A | Selecionar tudo na placa |
| M | Ferramenta Move |
| R | Ferramenta Rotate |
| S | Ferramenta Scale |
| Ctrl+P | Não faz nada no Creality Print 7.3.3 (não há tela de Preferências por este atalho) |

> **Nota:** o `Ctrl+P` não abre nenhuma tela de Preferências na 7.3.3 no Linux — e nenhuma tela de Preferências foi encontrada no menu File, no ícone de engrenagem nem no ícone de fone de ouvido. A configuração do programa fica nos arquivos de `~/.config/Creality/` (Capítulo 2.14) e nos perfis JSON (Apêndice A).

---

## C.5 Os botões da mesa (lateral direita)

| Botão | O que faz |
|---|---|
| X (excluir placa) | Apaga a placa atual e os modelos dela |
| Duplicar | Copia a placa inteira, com os modelos e as posições |
| AUTO | Organiza os modelos da placa (auto-arrange) |
| Cadeado | Trava a placa — os modelos não podem ser movidos nem apagados |
| Engrenagem | As configurações da placa |

## C.6 Os botões da prévia

| Botão | O que faz |
|---|---|
| Color Show | A peça nas cores dos tipos de linha |
| G-code | O texto do G-code, linha por linha |
| Slider de camadas | Percorre as camadas (vertical, na lateral direita) |
| Steps | Percorre o G-code passo a passo (barra inferior) |
| Line Type | A tabela de tipos de linha — desmarcar esconde um tipo |

## C.7 Os diálogos e as telas

| Tela | Como abrir | O que faz |
|---|---|---|
| Assistente de primeira execução | Na primeira abertura do programa | Modo, região, boas-vindas e seleção de impressora |
| Seletor de impressoras | No assistente, ou no seletor da esquerda | Escolher a impressora e o bico |
| Seletor de arquivos | Ctrl+I, ou o botão Add | Importar um modelo |
| Scan Add | Aba Device > Scan Add | Procurar impressoras na rede local |
| MakeNow | Aba AI Creation | As ferramentas de criação por IA |
| Online Models | Aba Online Models | A biblioteca da Creality Cloud |
| Detalhe do modelo | Clicar num modelo na biblioteca | As fotos, a descrição, os comentários e as Print Settings |

---
