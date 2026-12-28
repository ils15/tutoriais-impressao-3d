---
title: "Bambu Studio — Guia Completo"
subtitle: "Do primeiro fatiamento ao domínio das configurações"
lang: pt-BR
date: 2026-12-28
---

---


# Sobre este guia

Este guia ensina o Bambu Studio do zero ao domínio das configurações. Ele
foi escrito a partir das dúvidas mais frequentes do grupo Impressão 3D
Brasil, com linguagem direta e exemplos práticos — não é cópia de nenhum
material pago.

**Versão coberta: Bambu Studio 02.09.02.65.** Se a sua versão for outra,
quase tudo aqui continua valendo, mas os nomes de menu e os valores padrão
podem diferir em detalhes.

Você não precisa ter uma impressora Bambu Lab para acompanhar: o Bambu
Studio é gratuito e também fatia para impressoras de outras marcas, como
veremos neste capítulo. O que muda é o tanto de automação disponível —
impressoras Bambu aproveitam mais recursos do programa, mas os conceitos
de fatiamento são os mesmos para todas. A impressora de referência usada
em todo o guia é a **Bambu Lab X1 Carbon, bico 0,4 mm**, com filamento
**PLA Basic** e o perfil de processo **0.20mm Standard @BBL X1C** — a
combinação que o próprio assistente de primeiro uso sugere.

Este guia foi escrito com o programa rodando e os valores lidos na tela,
não decorados de memória: se você repetir os passos com a mesma
impressora, vai ver os mesmos números. Cada ajuste importante aparece no
mesmo formato de ficha de consulta — *o que é*, *quando mexer*, *valor
inicial* e *exemplo concreto* — para que você consiga responder, em
segundos, "mexo nisso ou deixo quieto?".

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi
pensada para quem está começando. Se você já imprime há um tempo, pule
direto para o capítulo do assunto que precisa. O Apêndice A explica os
parâmetros do programa um a um, para consulta rápida. O Apêndice B é um
glossário dos termos do guia, e o Apêndice C reúne os menus principais e
os atalhos de teclado.

**Identidade visual:** este guia usa sempre a mesma identidade visual do
Impressão 3D Brasil, igual à de todos os tutoriais da série — a mesma do
guia do OrcaSlicer e do Anycubic Next Slicer, sem variação por guia. Cores
oficiais: navy #101D40, vermelho #DC2626, verde de dica #087A2B, âmbar de
atenção #92400E e azul de exemplo #1D4ED8; ícones Font Awesome 5; caixas
de Dica, Atenção e Exemplo; fichas como cartões; fonte Inter. A capa traz
o logotipo oficial da série (marca 3D em quadro de impressora, com selo
"BR" no canto superior direito), o mesmo em todos os guias. O que muda de
um guia para outro é só o conteúdo — a cara é sempre a mesma, para você
reconhecer qualquer tutorial da série de relance.

**Licença:** este guia é gratuito, sob licença CC BY-NC-SA 4.0. Você pode
baixar, compartilhar e adaptar, desde que dê os créditos, não use para fins
comerciais e compartilhe adaptações sob a mesma licença.

**Onde encontrar o projeto:** este guia faz parte da série "Tutoriais para
todos os fatiadores", publicada gratuitamente em impressao3dbr.com.br. O
Bambu Studio é o primeiro guia da série. Os próximos cobrem OrcaSlicer,
Anycubic Next Slicer, PrusaSlicer, Cura e, depois, os fatiadores de resina.

---

# Capítulo 1 — Começando

## 1.1 O que é o Bambu Studio

O Bambu Studio é o fatiador oficial da Bambu Lab: transforma um modelo 3D (`.stl`, `.3mf`) em G-code — as instruções que a impressora executa (caminho do bico, filamento, velocidade, temperaturas, suportes).

Ele nasceu do PrusaSlicer — quem já usou PrusaSlicer ou OrcaSlicer vai reconhecer a interface. A Bambu Lab adicionou integração com suas impressoras: envio pela nuvem, câmera, AMS, calibrações automáticas e a MakerWorld.

### O que ele faz — e o que ele não faz

O Bambu Studio **faz**:

- preparar modelos (posicionar, girar, escalar, duplicar);
- fatiar: gerar o G-code com base nos perfis de impressora, filamento e processo;
- mostrar a prévia, camada por camada;
- enviar a impressão (nuvem, rede local ou cartão microSD) e acompanhar o progresso, incluindo a câmera;
- gerenciar filamentos, incluindo o AMS.

O Bambu Studio **não faz**:

- modelagem 3D — para criar peças, use Fusion 360, FreeCAD, Blender ou Tinkercad;
- conserto automático de modelos quebrados — ele avisa o problema, mas o conserto é feito em outro programa;
- milagres com filamento ruim ou impressora desregulada.

## 1.2 Baixando e instalando

O Bambu Studio é gratuito e não tem versão paga.

1. Baixe **sempre do site oficial** da Bambu Lab. Instaladores de outros lugares podem vir adulterados.
2. Escolha a versão do seu sistema:
   - **Windows:** instalador `.exe`, Windows 10 ou superior (64 bits).
   - **macOS:** instalador `.dmg`, macOS 10.15 ou superior.
   - **Linux:** AppImage — baixe, marque como executável e rode. Não há pacote oficial para todas as distribuições.
3. Na instalação, o programa pergunta o idioma e as impressoras que você tem — dá para mudar tudo depois.
4. Na primeira abertura, aceite os componentes extras (drivers de rede e de câmera). São necessários para a comunicação com a impressora.

**Requisitos:** qualquer computador atual fatia normalmente; só a prévia 3D de modelos muito grandes e a câmera pesam.

**Atualizações:** o programa avisa quando há versão nova — vale manter atualizado (correções e perfis novos). Antes de atualizar no meio de um projeto importante, anote a versão atual.

## 1.3 Conta Bambu: nuvem ou só rede local?

Na primeira abertura, o programa oferece login com uma conta Bambu (gratuita). A decisão é **como a impressora vai se comunicar com o programa**:

### Com conta, pela nuvem (o padrão)

- Imprima de qualquer lugar, acompanhe pelo celular e use a câmera remotamente.
- A impressora precisa de internet, e os arquivos passam pelos servidores da Bambu Lab.
- É o modo mais cômodo.

### Sem nuvem, só pela rede local (modo LAN)

- O computador e a impressora conversam direto pela sua rede Wi-Fi, sem passar pela nuvem.
- Você perde o acompanhamento remoto, mas nada sai da sua casa.
- Para ativar, procure a opção de modo LAN nas configurações da impressora e anote o código de acesso exibido na tela — ele será pedido no programa.

**O que recomendamos:** privacidade → modo LAN; praticidade e imprimir de fora → nuvem. Dá para trocar depois.

> **Atenção:** no modo nuvem, evite enviar arquivos com informações sensíveis (peças com dados pessoais, projetos sob sigilo). No modo LAN, esse risco não existe.

## 1.4 Adicionando sua impressora

### Se você tem uma Bambu Lab

1. Ligue a impressora e conecte-a ao Wi-Fi (pela tela dela, em *Configurações → Rede*).
2. No Bambu Studio, vá em *Configuração → Impressora* (ou use o assistente da primeira abertura) e escolha o modelo: X1, X1C, P1P, P1S, A1, A1 mini ou outro.

![Lista de impressoras no cartão da impressora: escolha o modelo exato — aqui, a Bambu Lab X1 Carbon está selecionada](imagens/cap-01-02.png)

3. Logado na conta Bambu, a impressora aparece sozinha na lista. No modo LAN, informe o código de acesso.
4. Escolha o bico instalado (0,4 mm é o padrão) e, se tiver AMS, informe quantas unidades estão conectadas.

### Se você tem impressora de outra marca

O Bambu Studio aceita impressoras de terceiros — Creality, Prusa, Elegoo, Anycubic, entre outras — com perfis genéricos:

1. No assistente de impressora, escolha a opção de impressora de outro fabricante (ou *Outro / Genérica*).
2. Informe o tamanho da mesa (por exemplo, 220 × 220 mm), a altura máxima e o diâmetro do bico.
3. O programa cria um perfil genérico — sem os recursos automáticos das Bambu: envio por cartão microSD ou rede local, e calibração manual.

**Não achou o modelo exato?** Comece pelo perfil genérico mais próximo (mesmo tamanho de mesa e mesmo bico) e ajuste depois (Capítulo 3).

## 1.5 A primeira calibração

Antes da primeira impressão, vale calibrar — nas Bambu Lab, boa parte é automática; em outras, manual. São três calibrações que fazem a maior diferença:

### Nivelamento da mesa

**O que é:** a mesa precisa estar a uma distância uniforme do bico — se um canto está mais alto, a primeira camada fica apertada de um lado e solta do outro.

**Quando mexer:** antes da primeira impressão e sempre que a primeira camada sair irregular.

- **Bambu Lab:** automático antes de cada impressão (ou quando você pede, na aba *Dispositivo*).
- **Outras impressoras:** use o nivelamento da própria máquina — manual (parafusos e folha de papel) ou automático (sensor) — com mesa e bico aquecidos, na temperatura de impressão.

### Fluxo (flow rate)

**O que é:** quanto de filamento sai para cada milímetro de movimento. Filamento demais entope os detalhes e cria bolhas; de menos, deixa falhas e peças fracas.

**Quando mexer:** ao trocar de filamento — marcas variam. Faça uma vez para cada filamento novo.

O menu *Calibração* tem uma rotina de fluxo: imprime pequenos padrões e pede para você escolher o melhor.

### Pressão avançada (pressure advance / flow dynamics)

**O que é:** a compensação do atraso entre o comando de extrusão e a saída real do filamento. Desajustada, os cantos ficam inchados e as trocas de direção deixam falhas.

**Quando mexer:** quando os cantos saírem inchados ou as curvas, com falhas — depois que o fluxo já estiver certo.

Nas Bambu Lab, é automática. Em outras, use a rotina de calibração com padrões de teste (Capítulo 8).

> **Não precisa calibrar tudo no primeiro dia.** Com uma Bambu Lab, deixe a calibração automática ligada e imprima. Com outra impressora, faça o nivelamento com calma e deixe fluxo e pressão avançada para depois das primeiras peças.

## 1.6 Conhecendo a primeira tela (visão geral)

Ao abrir o programa, você vê quatro abas no topo (o Capítulo 2 destrincha cada uma):

- **Preparar:** é onde o trabalho acontece — importar o modelo, posicionar na mesa, escolher perfis e fatiar. É a aba que você vai usar em 90% do tempo.
- **Pré-visualizar:** depois de fatiar, mostra a impressão camada por camada. Sempre confira aqui antes de imprimir.
- **Dispositivo:** a impressora — temperaturas, progresso, câmera, AMS e ventiladores.
- **Projetos:** acesso rápido aos modelos prontos da MakerWorld, a biblioteca de modelos da Bambu Lab.

Na lateral da aba *Preparar* ficam os três perfis que governam tudo: **impressora**, **filamento** e **processo** (Capítulo 3). O programa já traz valores prontos para começar.

![Tela inicial (Library) do Bambu Studio: projetos abertos recentemente e a busca de modelos online](imagens/cap-01-01.png)

## 1.7 Seu primeiro modelo: onde baixar e como abrir

Você não precisa modelar nada para a primeira impressão. Bibliotecas gratuitas:

- **MakerWorld** (makerworld.com): a biblioteca oficial da Bambu Lab; muitos modelos já vêm com perfil pronto.
- **Printables** (printables.com): a biblioteca da Prusa, com modelos gratuitos e avaliações da comunidade.
- **Thingiverse** (thingiverse.com): a mais antiga, com acervo imenso — a qualidade varia, então leia os comentários antes de baixar.

Para a primeira impressão, escolha algo simples e pequeno: um cubo de calibração, um suporte de celular, um chaveiro. Evite modelos com muitas partes ou suportes complicados.

**Abrindo o modelo:**

1. Na aba *Preparar*, clique em *Adicionar* (ou arraste o arquivo para dentro da janela). O Bambu Studio aceita `.stl`, `.3mf`, `.obj` e `.step`, entre outros.
2. O modelo aparece na mesa virtual. Se estiver fora da mesa ou flutuando, clique nele e use mover e girar para colocá-lo sobre a mesa.
3. `.3mf` pode trazer vários objetos e até cores; `.stl` traz um objeto só. Se o arquivo vier com vários objetos empilhados, use *Dividir* no menu do botão direito.

## 1.8 Fatiar e imprimir, passo a passo

Com o modelo na mesa e a impressora adicionada, o fluxo é sempre o mesmo:

### Passo 1 — Escolher os perfis

Na lateral esquerda da aba *Preparar*, confirme os três perfis: **Impressora** (o modelo adicionado), **Filamento** (o material carregado — para começar, PLA) e **Processo** (*Standard*, 0,20 mm).

### Passo 2 — Fatiar

Clique em *Fatiar* (ou *Fatiar a placa*). O programa calcula o caminho do bico para cada camada — segundos numa peça pequena, minutos numa peça grande.

### Passo 3 — Conferir a prévia

Mude para a aba *Pré-visualizar* e arraste o controle de camada. Confira três coisas:

1. **Primeira camada:** linhas contínuas, sem falhas nem sobreposição exagerada.
2. **Suportes:** partes flutuando no ar precisam de suporte (o Capítulo 6 explica quando).
3. **Tempo e gasto de filamento:** uma peça pequena não deve levar 8 horas nem gastar meio rolo.

Se algo parecer errado, volte em *Preparar*, ajuste e fatie de novo. Fatiar é grátis — imprimir errado, não.

### Passo 4 — Enviar para a impressora

Clique em *Imprimir*. Opções: **Enviar e imprimir** (a impressão começa); **Enviar apenas** (o arquivo fica na impressora, para depois); **Exportar G-code / cartão microSD** (para impressoras sem rede).

Antes de confirmar, confira se o filamento selecionado no programa é o mesmo que está carregado na impressora. É o erro mais comum de iniciante — e o mais fácil de evitar.

### Passo 5 — Acompanhar

Na aba *Dispositivo*, acompanhe a primeira camada com atenção: é nela que a maioria dos problemas aparece. Se ela estiver boa, o resto costuma ir bem. A câmera ajuda a acompanhar de longe — mas nada substitui olhar a primeira camada de perto na primeira vez.

**Exemplo — sua primeira impressão:** baixe um cubo de calibração de 25 mm na MakerWorld e abra-o na aba *Prepare*. Perfis: sua impressora, PLA, *Standard 0.20mm*. Clique em *Slice*: na prévia, 125 camadas (25 mm ÷ 0,2 mm), cerca de 20 minutos, poucos gramas de filamento. Clique em *Print* e observe a primeira camada: linhas contínuas, sem falhas. Pronto.

## 1.9 O primeiro filamento: comece pelo PLA

Se você nunca imprimiu, comece pelo **PLA**. É o filamento mais fácil: funde em temperatura baixa (200–220 °C no bico, 55–60 °C na mesa), não solta cheiro forte, não empena com facilidade e não exige mesa fechada nem ambiente controlado.

**Carregando o filamento:**

- **Com AMS:** coloque o rolo no compartimento, empurre a ponta do filamento até o alimentador puxar e confirme no programa qual cor e material está em cada posição.
- **Sem AMS (rolo externo):** aqueça o bico na temperatura do material e empurre o filamento pelo tubo até sair pelo bico, com extrusão contínua.

**Guardando o filamento:** PLA absorve umidade do ar. Um rolo úmido imprime com bolhas, estalos e acabamento ruim. Guarde os rolos em sacos fechados com sílica. Se um rolo começar a estalar durante a impressão, seque-o antes de continuar (o Capítulo 8 explica como identificar filamento úmido).

Outros materiais — PETG, ABS, ASA, TPU — têm seus próprios cuidados e aparecem ao longo do guia.

## 1.10 Checklist do primeiro dia

Antes de apertar *Imprimir* pela primeira vez, passe por esta lista:

- [ ] Bambu Studio instalado a partir do site oficial.
- [ ] Impressora adicionada (modelo certo, bico certo).
- [ ] Mesa limpa — sem poeira nem resíduo de impressão anterior. Uma mesa suja é a causa número um de peças que descolam no meio da impressão.
- [ ] Filamento PLA carregado, e o perfil no programa corresponde ao filamento real.
- [ ] Modelo simples, posicionado sobre a mesa, dentro da área de impressão.
- [ ] Perfil de processo *Standard* (0,20 mm).
- [ ] Prévia conferida: primeira camada, suportes, tempo e consumo.
- [ ] Primeiros minutos acompanhados de perto.

## 1.11 Erros comuns de iniciante (e como evitar)

**"Minha peça descolou da mesa no meio da impressão."** Quase sempre é mesa suja ou primeira camada mal ajustada. Limpe a mesa com água e detergente neutro (ou álcool isopropílico, conforme o tipo de mesa), seque bem e refaça o nivelamento (Capítulo 4).

**"A impressão começou, mas nada sai do bico."** O filamento pode não estar carregado até o fim, ou o bico pode estar entupido. Empurre o filamento com o bico aquecido e veja se sai material. Se não sair, limpe o bico (Capítulo 11).

**"Escolhi o filamento errado no programa."** Cancele, corrija o perfil e reenvie — PLA com perfil de ABS (ou o contrário) dá errado em temperatura e aderência.

**"O modelo veio gigante (ou minúsculo)."** Alguns `.stl` vêm em unidade diferente (polegadas em vez de milímetros). Use *Escala* e ajuste para o tamanho desejado — ou marque a opção de converter unidades ao importar.

**"Fatiei, mas o tempo estimado é absurdo."** Confira a altura de camada e o preenchimento: 0,08 mm com 100% de preenchimento numa peça grande leva horas. Para começar, 0,20 mm e 15–20% de preenchimento resolvem quase tudo.

## 1.12 Avaliando sua primeira peça

Quando a impressão terminar, espere a mesa esfriar um pouco antes de retirar a peça — em mesas flexíveis, uma leve flexão solta a peça. Depois, olhe a peça com calma:

- **Primeira camada:** o fundo deve estar liso, com as linhas bem unidas. Falhas ou linhas separadas indicam problema de nivelamento ou de altura da primeira camada (Capítulo 4).
- **Laterais:** as camadas devem estar uniformes, sem degraus exagerados — degraus grandes indicam camada muito alta para o detalhe.
- **Fios finos entre partes (stringing):** fiozinhos de plástico ligando uma parte à outra. Um pouco é normal; muito indica retração desajustada (Capítulo 8).
- **Cantos levantados (warping):** cantos da base subiram — mesa fria demais ou suja, ou material que pede mesa fechada (Capítulo 11).

Guarde essa primeira peça — mesmo com defeitos. Ela é a sua referência: comparar com ela ajuda a descobrir o que mudou quando algo der errado.

## 1.13 Glossário rápido do capítulo

- **Fatiar:** transformar o modelo 3D em camadas e gerar o G-code.
- **G-code:** o arquivo de instruções que a impressora executa.
- **Perfil:** um conjunto de configurações — de impressora, de filamento ou de processo.
- **Processo:** o perfil que define altura de camada, velocidades, suportes e preenchimento.
- **AMS:** o sistema da Bambu Lab que troca filamentos automaticamente durante a impressão.
- **Primeira camada:** a camada em contato com a mesa. Dela depende a aderência de toda a peça.
- **Suporte:** estrutura temporária que sustenta partes que ficariam no ar; é removida depois.
- **Preenchimento (infill):** a estrutura interna da peça, em porcentagem. Peças ocas são mais leves e gastam menos filamento.
- **STL / 3MF:** formatos de modelo 3D. O 3MF guarda mais informações (cores, vários objetos, configurações); o STL, só a geometria.

## 1.14 O que vem a seguir

Você já sabe instalar o programa, adicionar a impressora, carregar o filamento e fazer a primeira impressão. No **Capítulo 2**, vamos abrir cada tela do Bambu Studio: os painéis da aba *Preparar*, as ferramentas de manipulação do modelo, os atalhos que economizam tempo e as configurações que você só precisa mexer uma vez.

## 1.15 Salvando o projeto: o arquivo .3mf guarda tudo

Quando você importa um modelo e ajusta perfis, o trabalho existe só na memória do programa — se ele fechar, tudo se perde. Salvar o projeto é o que transforma esse trabalho em arquivo. O atalho é *Ctrl + S* (ou *File → Save Project*).

O arquivo salvo é um **.3mf**: ele guarda o modelo, a posição e a rotação na mesa, as placas, os perfis de impressora, filamento e processo escolhidos, as pinturas e os suportes manuais. Reabrir o .3mf devolve o trabalho exatamente como estava — diferente de reabrir o .stl original, que traz só a geometria, sem nenhum ajuste.

Alguns hábitos que valem a pena desde o primeiro dia:

- **Salve antes de fatiar.** Fatiar não salva nada. Se o programa fechar depois de uma hora de ajustes, o .3mf é o que separa "reabrir e continuar" de "começar do zero".
- **Um .3mf por projeto.** Dê um nome que diga o que é — `suporte-celular-pla-v1.3mf` — e guarde numa pasta de projetos, não na pasta de downloads misturada com os modelos.
- **Versões quando o ajuste importa.** Antes de uma mudança arriscada (um perfil novo, uma orientação diferente), salve uma cópia com outro nome (*File → Save Project As*). Se a mudança piorar, você volta para a versão anterior sem refazer nada.
- **O .3mf não é o G-code.** O projeto guardado ainda precisa ser fatiado e enviado para a impressora. O G-code (ou .bgcode) é o arquivo final, gerado pelo fatiamento — e é ele que a impressora executa. Guarde o .3mf para continuar editando; o G-code, só se precisar reimprimir exatamente a mesma coisa sem abrir o programa.

> **Dica:** ao fechar o programa com um projeto não salvo, ele pergunta se você quer salvar. Não confie nesse aviso como rotina — ele só aparece se o programa fechar normalmente. Uma queda de energia ou um travamento não pergunta nada.

## 1.16 Formatos de arquivo que o Bambu Studio abre

O Bambu Studio não abre só .stl. Ele aceita vários formatos de modelo 3D — e cada um guarda uma quantidade diferente de informação. A tabela resume os principais:

| Formato | O que guarda | Quando usar |
|---|---|---|
| .stl | Só a geometria (a malha de triângulos) | O formato mais comum nas bibliotecas; funciona em tudo, mas não guarda cor, escala nem configurações |
| .3mf | Geometria, cores, vários objetos, escala, configurações do projeto | O formato do próprio Bambu Studio: use-o para salvar projetos e para baixar modelos que já vêm configurados |
| .obj | Geometria e, às vezes, cores e textura | Modelos vindos de programas de modelagem 3D; útil quando o .stl perde a cor |
| .step / .stp | Geometria exata (CAD), sem malha | Modelos de engenharia vindos de programas CAD; o programa converte para malha ao importar |
| .amf | Geometria, cores e materiais | Formato aberto parecido com o .3mf, menos comum nas bibliotecas |

Na prática, a regra é simples: **baixe .3mf quando houver, .stl quando não houver**. O .3mf evita dois problemas clássicos do .stl — a escala errada (o modelo chega gigante ou minúsculo, porque o .stl não diz em que unidade foi feito) e a perda de informação (cores e objetos separados somem).

> **Atenção:** ao importar um .stl, confira o tamanho do modelo na mesa antes de fatiar. Se um chaveiro de 5 cm aparecer com 50 cm ou com 0,5 cm, o problema é a unidade do arquivo — ajuste a escala na ferramenta *Scale* e não confie no "parece certo" da vista.

O Bambu Studio também **exporta** G-code: depois de fatiar, *File → Export G-code* grava o arquivo que a impressora executa (nas impressoras Bambu, o formato é o .bgcode, uma versão compactada do G-code). Exportar o G-code serve para imprimir pelo cartão microSD ou para guardar a versão exata que foi impressa — mas, para continuar editando, o arquivo certo é sempre o .3mf.

## 1.17 Os modos Simple e Advanced: ver pouco ou ver tudo

As configurações de processo do Bambu Studio têm dois modos de exibição: *Simple* (simples) e *Advanced* (avançado). O seletor fica no topo do painel de configurações de processo, na aba *Prepare*.

- **Simple:** mostra só os ajustes essenciais — altura de camada, paredes, preenchimento, suporte, *brim* e velocidade, entre poucos outros. É o modo certo para os primeiros meses: tudo o que um iniciante precisa está ali, e nada do que pode estragar uma impressão por acidente.
- **Advanced:** mostra todas as configurações — centenas de parâmetros, organizados por categoria (*Quality*, *Strength*, *Speed*, *Support*, *Others* e as do filamento). É o modo deste guia: todos os capítulos a partir do 4 pressupõem que você está vendo a lista completa.

Trocar de modo não muda nenhum valor — só o que aparece na tela. Se um parâmetro citado no guia não aparece no seu painel, você provavelmente está no modo *Simple*: mude para *Advanced* e ele vai estar lá.

> **Dica:** comece no *Simple* e mude para *Advanced* quando sentir falta de algum ajuste. A transição é o momento certo para ler o Apêndice A: ele explica os parâmetros um a um, na mesma ordem em que aparecem no painel avançado.

## 1.18 O que fazer quando o programa não abre

De vez em quando, o Bambu Studio não abre — clica no ícone e nada acontece, ou abre e fecha em segundos. Antes de reinstalar, passe por esta lista, na ordem:

1. **Espere e tente de novo.** Depois de uma atualização do sistema ou do próprio programa, a primeira abertura pode demorar. Se nada aparecer em 30 segundos, tente novamente antes de concluir que quebrou.
2. **Atualize o driver de vídeo.** O Bambu Studio usa aceleração de vídeo (OpenGL) para desenhar a mesa 3D. Driver de vídeo desatualizado é a causa mais comum de o programa fechar ao abrir, principalmente em notebooks. Baixe o driver no site do fabricante da placa (NVIDIA, AMD ou Intel), não no gerenciador automático do sistema.
3. **Rode como administrador (Windows).** Clique com o botão direito no ícone e escolha "Executar como administrador". Se funcionar assim, o problema era permissão de pasta — e vale reinstalar o programa numa pasta sem restrição.
4. **Apague a pasta de configuração.** Configuração corrompida (depois de uma atualização mal concluída, por exemplo) impede a abertura e sobrevive à reinstalação — porque a reinstalação não apaga essa pasta. Feche o programa e apague (ou renomeie, por segurança) a pasta de configuração: no Windows, `%APPDATA%\BambuStudio`; no macOS, `~/Library/Application Support/BambuStudio`; no Linux, `~/.config/BambuStudio`. Ao abrir de novo, o programa recria tudo com os padrões — você vai precisar adicionar a impressora novamente, mas os perfis da nuvem voltam ao sincronizar.
5. **Reinstale a versão atual.** Baixe o instalador no site oficial (bambulab.com) e instale por cima da versão existente. Só desinstale antes se a instalação por cima falhar.
6. **Confira o antivírus.** Alguns antivírus bloqueiam o programa na primeira execução depois de uma atualização, por não reconhecerem a nova versão. Se o programa sumiu logo depois de atualizar, olhe a quarentena do antivírus antes de qualquer outra coisa.

> **Atenção:** antes de apagar a pasta de configuração (passo 4), salve os seus projetos .3mf e exporte os perfis personalizados (*File → Export → Export Config Bundle*, se conseguir abrir o programa). A pasta de configuração guarda os seus perfis — apagá-la sem backup apaga também os perfis que você criou.

Se nada disso resolver, o lugar certo para pedir ajuda é o fórum oficial da Bambu Lab ou o grupo Impressão 3D Brasil: leve a versão do programa, o sistema operacional e o que acontece exatamente ao tentar abrir (mensagem de erro, se houver).

## 1.19 Recursos oficiais: onde tirar dúvidas e baixar modelos

O Bambu Studio tem documentação oficial e uma comunidade grande. Estes são os recursos que valem guardar nos favoritos:

- **Wiki da Bambu Lab (wiki.bambulab.com):** a documentação oficial — guias de cada impressora, solução de problemas, manutenção e as notas de cada versão do programa. É o primeiro lugar para procurar quando algo da impressora (e não do fatiamento) der errado.
- **MakerWorld (makerworld.com):** a biblioteca oficial de modelos da Bambu Lab, integrada à aba *Projects* do programa. Os modelos trazem perfis prontos e avaliações de quem já imprimiu — e dá para enviar o modelo direto para a impressora sem baixar arquivo nenhum.
- **Printables (printables.com) e Thingiverse (thingiverse.com):** as duas maiores bibliotecas gratuitas de modelos 3D, independentes de marca. Quase todo modelo destas bibliotecas abre no Bambu Studio; leia os comentários antes de baixar — eles avisam se o modelo precisa de suporte ou tem erro de malha.
- **Fórum da Bambu Lab (forum.bambulab.com):** o fórum oficial, em inglês, onde a equipe da Bambu responde dúvidas e anuncia novidades.
- **Código-fonte (github.com/bambulab/BambuStudio):** o programa é de código aberto. O repositório é útil para acompanhar as notas de cada versão e para confirmar o comportamento exato de um parâmetro — mas não é lugar para tirar dúvida de uso.
- **Grupo Impressão 3D Brasil:** a comunidade brasileira onde as dúvidas deste guia nasceram. Ao pedir ajuda lá, leve sempre três informações: o modelo da impressora, o filamento e o perfil usado — e, se possível, uma foto da peça com o defeito.

> **Exemplo:** a primeira camada não grudou e você não sabe por quê. Antes de perguntar, anote: impressora (X1 Carbon), filamento (PLA Basic, rolo novo ou aberto há meses?), perfil (0.20mm Standard @BBL X1C, sem mudanças?) e o que a mesa tinha (limpa com água e detergente? com resíduo de cola?). Com essas quatro informações, a resposta chega em minutos — sem elas, a primeira resposta é sempre uma pergunta.

## 1.20 Como este guia foi feito

Este guia foi escrito com o Bambu Studio aberto, ao lado da impressora, e não a partir de lembranças do programa. Cada valor padrão citado foi lido na tela — na aba *Prepare*, com a impressora de referência selecionada — e cada passo foi executado antes de ser escrito. Quando um ajuste é recomendado, é porque ele foi testado numa impressão real; quando um valor é dado como ponto de partida, é o valor que o próprio programa sugere para aquela impressora e aquele filamento.

A ordem dos capítulos segue a ordem em que as dúvidas aparecem na prática: primeiro instalar e imprimir, depois entender a interface, depois os perfis, e só então os ajustes finos — qualidade, resistência, suportes, velocidade, temperatura e acabamento. Os capítulos de solução de problemas (11) e economia (12) vêm depois de todos os conceitos, porque diagnosticar um defeito exige saber o que cada parâmetro faz. O Capítulo 13 junta tudo em projetos completos, para praticar com um objetivo.

As dúvidas que originaram o guia vieram do grupo Impressão 3D Brasil: as perguntas que se repetiam semana após semana viraram seções; as respostas que funcionavam viraram os valores recomendados. Se um conceito parece explicado com detalhe demais, é porque alguém já tropeçou nele — e o detalhe é o que faltava para não tropeçar de novo.

# Capítulo 2 — Interface do Bambu Studio: telas, painéis e atalhos

O Capítulo 1 ensinou a instalar o programa, adicionar a impressora e fazer a primeira impressão. Agora vamos conhecer a interface, tela por tela.

> **Sobre os nomes:** neste guia, menus, botões e abas aparecem em inglês, como no programa (*Prepare*, *Preview*, *Slice*). Conforme o idioma configurado, podem aparecer traduzidos — *Prepare* vira *Preparar*, *Preview* vira *Pré-visualizar*. O lugar e a função são os mesmos; só muda o rótulo.

## 2.1 As quatro abas: o mapa da interface

Tudo acontece em quatro abas, sempre visíveis no topo: *Prepare*, *Preview*, *Device* e *Projects*.

- **Prepare** — a oficina: importa o modelo, posiciona na mesa, escolhe os perfis e fatia. Onde você passa a maior parte do tempo.
- **Preview** — a conferência: depois de fatiar, mostra a impressão camada por camada, o caminho do bico, os suportes e o tempo estimado.
- **Device** — o controle: a impressora em tempo real — temperaturas, progresso, câmera, AMS e ventiladores.
- **Projects** — a porta para a MakerWorld: modelos prontos, muitos já com perfil de impressão.

A ordem das abas acompanha o fluxo do trabalho: preparar, conferir, imprimir, buscar o próximo modelo.

![Janela principal do Bambu Studio, com as abas Prepare, Preview, Device e Project no topo](imagens/cap-02-01.png)

### Como a janela é organizada

Independentemente da aba, a janela tem sempre a mesma estrutura:

- **No topo:** as quatro abas e os botões de ação principais (*Slice*, *Print* na aba *Prepare*).
- **No centro:** a área de trabalho — a mesa virtual em *Prepare*, a prévia em *Preview*, o painel da impressora em *Device*.
- **Nas laterais:** painéis com configurações, listas e informações.
- **Embaixo:** a barra de status, com mensagens, avisos e o progresso do fatiamento.

Com tela pequena, os painéis laterais podem ser recolhidos, redimensionados e, em alguns casos, destacados (seção 2.12).

## 2.2 A aba Prepare: onde o trabalho acontece

A aba *Prepare* é a primeira que aparece ao abrir o programa.

> **Dica:** fatiou, moveu o modelo e não fatiou de novo? A prévia na aba *Preview* é sempre do último fatiamento. Qualquer mudança na mesa depois do fatiamento só aparece na prévia quando você fatia novamente.


### O painel esquerdo: os três perfis

Na lateral esquerda ficam os três seletores que governam toda a impressão — **impressora**, **filamento** e **processo** — três caixas empilhadas com um menu suspenso cada (o Capítulo 3 detalha cada um):

- **Impressora** — para qual máquina você fatia. Trocar a impressora muda a mesa virtual, a área de impressão e os perfis disponíveis.
- **Filamento** — o material. O programa mostra um quadradinho com a cor escolhida, para conferir de relance.
- **Processo** — qualidade e velocidade: altura de camada, preenchimento, suportes. O padrão *Standard 0.20mm* serve para quase tudo.

Abaixo ficam os parâmetros do processo, agrupados por tema (qualidade, paredes, preenchimento, suportes, velocidade). Não é preciso entender tudo agora: o programa já traz valores sensatos, e a maioria só precisa ser tocada quando um problema específico aparece (o Apêndice A explica cada parâmetro).

> **Dica:** clique na engrenagem ao lado de um seletor de perfil para abrir as configurações completas daquele perfil — é assim que se criam perfis próprios (Capítulo 3).

### A mesa virtual: o centro da tela

O centro da aba *Prepare* é a mesa virtual: a mesa da sua impressora em 3D, com grade, medidas e os modelos sobre ela.

A mesa é uma ferramenta de verificação: fora da área cinza, o modelo não cabe; flutuando, a impressão começa no ar; sobrepostos, o fatiador reclama. Antes de fatiar, olhe a mesa.

**Vista:** girar (botão esquerdo + arraste), zoom (rodinha), mover a vista (botão do meio ou *Shift*), vista padrão (ícone de casa ou atalho). Girou sem querer e se perdeu? A vista padrão traz tudo de volta.

### A barra superior: importar e fatiar

- **Add** — importa um modelo (`.stl`, `.3mf`, `.obj`, `.step` e outros). Arrastar o arquivo para a janela também funciona.
- **Add Plate** — nova placa (seção 2.5).
- **Slice** (ou *Slice Plate*) — fatia a placa atual: transforma o modelo em G-code.
- **Print** — envia a impressão (só ativa depois do fatiamento).
- **Export** — exporta o G-code ou o projeto.

Regra de ouro: importe, posicione, escolha os perfis, fatie, confira.

## 2.3 Os painéis laterais: o que cada um mostra

Além do painel de perfis, a aba *Prepare* tem outros painéis.

> **Atenção:** trocar o perfil de processo depois de fatiar não atualiza a prévia sozinho. O botão *Slice* precisa ser clicado de novo — senão você imprime com os ajustes antigos achando que são os novos.


### O painel de objetos (Object list)

Mostra tudo o que está na mesa, em árvore: cada objeto, suas partes e, quando houver, cores ou materiais:

- **Selecionar um objeto** pelo nome, sem clicar no modelo 3D — útil com várias peças pequenas juntas.
- **Mostrar ou ocultar** um objeto (ícone de olho).
- **Renomear** objetos ("tampa", "base", "engrenagem") — ajuda em projetos com muitas peças parecidas.
- **Ajustar configurações por objeto**: altura de camada, preenchimento ou material só daquele objeto, sem afetar os outros. Recurso avançado, mas bom saber que existe.

Um `.3mf` com vários objetos mostra todos aqui; um objeto com várias partes pode ser dividido (*Split*) ou reagrupado (*Assemble*).

### O painel de filamentos

Abaixo dos seletores, lista os filamentos da impressão atual: cor, material e, com AMS, a posição do rolo. Serve para **adicionar um filamento** à placa, **trocar a cor** (clique no quadradinho) e **sincronizar com o AMS**.

Com uma cor só, quase não precisa de atenção. Ganha importância com várias cores ou materiais na mesma peça.

### O painel de configurações do processo

A lista longa de parâmetros abaixo dos seletores, em grupos que expandem e recolhem:

- **Quality** — altura de camada, largura de linha, primeira camada.
- **Strength** — paredes, preenchimento, topo e base.
- **Support** — se há suporte, de que tipo e com quais ajustes.
- **Speed** — velocidades por tipo de movimento.
- **Others** — costura, retração, resfriamento.

No modo simples, só os mais usados; no avançado, todos — são centenas (seção 2.11; comece pelo simples).

> **Não se assuste com a quantidade de parâmetros.** Os perfis padrão da Bambu Lab já foram ajustados para funcionar. Aprenda os parâmetros aos poucos, quando um problema concreto pedir um ajuste (Apêndice A).

Painel sumiu? A ferramenta que o abre foi fechada — clique nela de novo.

## 2.4 A barra de ferramentas de manipulação do modelo

Na parte superior da mesa virtual (ou na lateral, conforme a versão) fica a barra que manipula o modelo selecionado.

> **Atenção:** com vários objetos na mesa, confira qual está selecionado antes de mover, girar ou escalar. A ferramenta age sobre a seleção — e mover o objeto errado é o erro mais comum quando a mesa está cheia.


### Move — mover

**O que é:** move o modelo pela mesa. Ao clicar, aparecem setas coloridas nos três eixos — arraste uma seta para mover só naquele eixo — e dá para digitar a posição exata.

**Quando usar:** centralizar uma peça, encostar duas peças ou afastar uma peça da borda. Ou clique no modelo e arraste com o mouse.

> **Cuidado:** peça fora da área da mesa fica em vermelho, e o fatiador recusa.

### Rotate — girar

**O que é:** gira o modelo nos três eixos. Ao clicar, aparecem anéis coloridos: arraste um anel para girar naquele eixo. O painel mostra os ângulos exatos, com botões de 90°.

**Quando usar:** quase sempre — a orientação decide onde vão os suportes, qual face fica lisa e onde fica a costura. Regra básica: a maior face plana para baixo, detalhes importantes para cima (Capítulo 4).

**Exemplo:** um suporte de celular deitado precisa de suporte embaixo da tela. Gire-o 90° para deixá-lo em pé — os suportes somem e a frente fica lisa.

### Scale — escalar

**O que é:** aumenta ou diminui o modelo — por porcentagem (150%) ou medida exata em milímetros (80 mm de largura). Nos três eixos juntos (mantendo a proporção) ou em um eixo só (esticando a peça).

**Valor inicial:** 100%, com a proporção travada — salvo se você precisa de um tamanho específico.

**Cuidado:** escalar sem manter a proporção deforma a peça; escalar para baixo demais cria paredes mais finas que o bico consegue imprimir, e o fatiador ignora esses detalhes.

**Exemplo:** um cubo de 25 mm com *Scale* de 150% vira 37,5 mm. Uma parede de 0,8 mm reduzida a 50% vira 0,4 mm — no limite do bico de 0,4 mm — e pode sumir na prévia.

### Mirror — espelhar

**O que é:** a versão espelhada do modelo — a peça "ao contrário", como num espelho.

**Quando usar:** pares — pé esquerdo e direito, dobradiças espelhadas, peças simétricas. Modele uma e espelhe a outra.

### Cut — cortar

**O que é:** divide o modelo em duas (ou mais) partes ao longo de um plano.

**Quando usar:** a peça não cabe na mesa (corte, imprima separadamente e cole depois); a peça precisa de menos suporte (cortar e imprimir as partes na orientação ideal pode eliminar suportes); a peça é grande demais para o tempo disponível (imprimir em partes aproveita melhor a mesa).

O painel de corte permite escolher a altura do corte, girar o plano e adicionar pinos de encaixe (*connectors*), que ajudam a alinhar as partes na hora de colar. Depois de cortar, cada parte vira um objeto separado.

### Clone, Add e Split

- **Clone** (*Ctrl+D*) duplica o objeto selecionado, com as mesmas configurações. Jeito rápido de imprimir várias cópias — dez chaveiros, quatro pés de mesa, um lote de peças pequenas.
- **Add** importa um novo modelo para a mesa, sem apagar o que já está lá.
- **Split** divide um objeto em partes separadas (útil quando um `.3mf` ou `.stl` vem com várias peças grudadas) ou separa as partes de um objeto em objetos independentes.

### Assemble e outras ferramentas do menu de contexto

O botão direito sobre um modelo abre um menu com mais ferramentas: *Assemble* (agrupa partes em um objeto só), *Split*, *Clone*, *Delete*, *Place on Face* (coloca uma face específica do modelo para baixo — muito útil para assentar peças tortas) e *Lay on Face* (variação da mesma ideia). Abra esse menu uma vez e leia tudo: ele reúne o que não cabe na barra principal.

## 2.5 A mesa virtual e as placas (plates)

Uma das ideias mais úteis do Bambu Studio é a de **placas** (*plates*): cada placa é uma mesa virtual independente, dentro do mesmo projeto — uma para cada peça, ou uma para cada lote.

> **Dica:** use uma placa por versão de teste: placa 1 com 0,20 mm, placa 2 com 0,12 mm. Fatie as duas e compare tempo e consumo na prévia, sem imprimir nenhuma — a decisão sai do número, não do palpite.


### Para que servem as placas

Um conjunto com dez peças — base, tampa, quatro pés, duas engrenagens e dois botões — sem placas ficaria todo na mesma mesa, e você fatiaria tudo junto, mesmo querendo imprimir só a base hoje. Com placas: placa 1 com a base, placa 2 com a tampa, placa 3 com os pés — cada uma fatiada e enviada separadamente.

As placas também servem para **separar materiais** (PLA numa, PETG na outra), **separar qualidades** (camada fina numa, rápido na outra) e **organizar lotes** (dez chaveiros por placa, repetindo o lote sem remontar a mesa).

### Trabalhando com placas

As placas aparecem como abas na parte inferior da mesa virtual (ou lista lateral). *Add Plate* cria uma nova; clique no nome para trocar; botão direito → *Rename* para renomear — nomes claros ("base", "tampa", "lote 1") evitam confusão.

**Operações úteis:** **Duplicar uma placa** (*Clone Plate*) copia a placa inteira, com modelos e configurações — perfeito para repetir um lote. **Mover objetos entre placas:** arraste o objeto na lista ou use o menu de contexto. **Fatiar uma placa só:** *Slice Plate* fatia só a atual; *Slice All* (quando disponível) fatia todas. **Excluir:** botão direito → *Delete* — apaga os modelos que estavam na placa.

![Aba Prepare com três placas: cubo, cilindro e esfera](imagens/cap-02-02.png)

### Organizando várias peças numa mesma placa

- **Espaço entre peças:** deixe pelo menos alguns milímetros entre elas — peças grudadas podem se fundir, e o fatiador pode reclamar de sobreposição.
- **Arrange:** distribui os modelos na mesa sozinho, com espaçamento adequado. Primeiro recurso quando a mesa está bagunçada — um clique e tudo se ajeita.
- **Peças pequenas juntas:** agrupe-as no centro da mesa, onde a aderência costuma ser melhor; deixe as bordas para peças maiores.
- **Altura parecida:** peças com alturas muito diferentes fazem o bico viajar muito entre elas — mais tempo e mais risco de fios.

## 2.6 A aba Preview: conferindo antes de imprimir

Depois de clicar em *Slice*, a aba *Preview* fica disponível (antes disso, ela só pede para fatiar). É aqui que você vê o que a impressora realmente vai fazer.

> **Atenção:** confira a prévia por camada antes de imprimir, principalmente a primeira camada e as áreas de suporte. Um erro visto na prévia é grátis; o mesmo erro na mesa custa filamento e horas.


### O que a prévia mostra

A prévia desenha o caminho do bico, camada por camada:

- **Controle de camadas** (régua vertical): arraste para subir e descer pelas camadas.

![Régua vertical de camadas na aba Preview: arraste o controle para subir e descer — aqui, na camada 22 (4,40 mm)](imagens/cap-13-05.png)

- **Tipo de cada linha**: cores por função — parede externa, interna, preenchimento, suporte, primeira camada, costura (legenda na lateral).
- **Modo de visualização**: além do caminho (*Line Type*), por *Filament* (cor) e por *Speed* (velocidade) — o modo de velocidade mostra por que uma peça demora tanto.
- **Tempo e consumo**: tempo estimado, filamento (gramas e metros) e custo estimado, com o preço do filamento configurado (Capítulo 3, seção 3.8).

### O que conferir, sempre

Antes de cada impressão, confira na prévia:

1. **Primeira camada:** desça até a camada 1: as linhas devem cobrir a base de forma contínua, sem buracos grandes nem sobreposição exagerada. Se parece falha, o problema pode ser nivelamento, altura da primeira camada ou aderência (Capítulo 4).
2. **Suportes:** suba as camadas procurando partes que flutuam no ar — toda parte sem nada embaixo precisa de suporte ou de outra orientação. Suporte onde não devia? Ajuste o suporte no processo.
3. **Paredes finas e detalhes:** se um detalhe sumiu na prévia, ele não vai aparecer na peça — provavelmente é mais fino que o bico consegue imprimir.
4. **Tempo e consumo:** uma peça pequena não deve levar horas nem gastar meio rolo — confira a altura de camada e o preenchimento.
5. **A costura (seam):** o ponto onde cada camada começa e termina — na prévia, uma linha de marquinhas. Se está no meio de uma face visível, dá para mudá-la de lugar nas configurações (Capítulo 5).

> **Regra de ouro: fatiar é grátis, imprimir errado não.** Cinco minutos olhando a prévia economizam horas de impressão e filamento. Confira sempre — um perfil trocado sem querer muda tudo.

### Quando a prévia mostra um problema

A prévia também é a ferramenta de diagnóstico:

- **Buracos na primeira camada:** nivelamento, altura da primeira camada ou mesa suja.
- **Suporte dentro de um furo:** o suporte automático preencheu um lugar que devia ficar vazio — use suporte manual ou bloqueador.
- **Preenchimento aparecendo na superfície:** a peça pode ter poucas paredes ou poucas camadas de topo.
- **Tempo estimado muito maior que o esperado:** camada muito fina, preenchimento muito alto ou velocidade muito baixa.

Em todos os casos: volte para *Prepare*, ajuste o parâmetro, fatie de novo e confira.

## 2.7 A aba Device: a impressora em tempo real

A aba *Device* é o painel de controle da impressora. Só mostra informações com uma impressora conectada (nuvem ou rede local); sem impressora, mostra a lista de impressoras disponíveis.

> **Exemplo:** na aba *Device*, a temperatura do bico caindo no meio da impressão, com o progresso parado, é sinal de entupimento ou de filamento acabando — pause e confira antes que a peça esfrie e descole.


### O que você vê em Device

- **Estado da impressora:** pronta, imprimindo, pausada, aquecendo ou com erro — em destaque no topo.
- **Temperaturas:** bico e mesa, atual e alvo. Dá para ajustar manualmente daqui, mas mudar a temperatura no meio de uma impressão afeta a peça.
- **Progresso:** porcentagem, camada atual, tempo decorrido e tempo restante estimado — uma estimativa, que fica mais precisa conforme a impressão avança.
- **Câmera:** nas impressoras que têm, a imagem aparece aqui, com opção de tirar foto e, em alguns modelos, gravar timelapse. Não substitui olhar a primeira camada de perto na primeira vez.
- **AMS:** as posições, com material e cor de cada rolo, e o filamento em uso. Dá para trocar o filamento ativo daqui e ver o nível aproximado de cada rolo.
- **Ventiladores e controles manuais:** ventilador da peça, auxiliar, velocidade de impressão (%) e controles para mover os eixos, aquecer o bico e extrudar manualmente.
- **Histórico e arquivos:** impressões anteriores e arquivos enviados para a impressora.

[ILUSTRAÇÃO: captura da aba Device durante uma impressão, com temperaturas, progresso, câmera e posições do AMS visíveis]

### Controles que pedem cuidado

- **Pausar e cancelar:** pausar é seguro — a impressão retoma do mesmo ponto. Cancelar é definitivo: a peça é perdida.
- **Mover os eixos manualmente:** mover o bico ou a mesa durante uma impressão pode estragar a peça. Use os controles manuais só com a impressora parada.

### Quando a impressora não aparece

Causas mais comuns: impressora desligada ou fora do Wi-Fi, conta Bambu diferente no programa e na impressora, ou modo LAN sem o código de acesso correto (Capítulo 1, seção 1.3).

## 2.8 A aba Projects: a porta da MakerWorld

A aba *Projects* é a mais simples das quatro: abre a MakerWorld dentro do próprio programa. Você navega pelos modelos, abre um que gostou e ele já vem com o perfil de impressão sugerido pelo autor — muitas vezes, é só clicar em *Print*.

Um aviso: nem todo modelo da MakerWorld tem um bom perfil. Leia as avaliações e os comentários — um modelo com muitas impressões bem-sucedidas é mais confiável que um modelo novo sem avaliação. E mesmo com perfil pronto, confira a prévia: o perfil do autor foi feito para a impressora e o filamento dele.

## 2.9 A barra de status e o que significam os avisos

A barra de status, na parte inferior da janela, é discreta — e é por isso que muita gente ignora os avisos dela. Ela mostra três tipos de informação:

- **Mensagens:** "Fatiando...", "Enviando...", "Modelo importado" — informativas, somem sozinhas.
- **Avisos (warnings):** em amarelo ou laranja, indicam algo que pode dar problema, mas não impedem o fatiamento. Exemplos: modelo fora da mesa, peça flutuando, parede muito fina, filamento sem perfil correspondente. Um aviso ignorado é a causa mais comum de impressão que começa bem e termina mal.
- **Erros:** em vermelho, impedem o fatiamento ou o envio. Exemplos: modelo com geometria inválida, placa vazia, impressora sem filamento selecionado.

Avisos também aparecem em outros lugares: um ícone de alerta sobre o modelo na mesa, uma mensagem ao tentar fatiar, um triângulo amarelo no painel de objetos. Sinal amarelo ou vermelho: pare e leia antes de clicar em *Print*.

### Os avisos mais comuns e o que fazer

- **"O modelo está fora da área de impressão":** arraste o modelo para dentro da mesa ou diminua a escala.
- **"O modelo está flutuando":** use *Place on Face* ou arraste o modelo para baixo até encostar na mesa. Peças flutuando imprimem no ar.
- **"A peça tem paredes muito finas":** aumente a escala ou aceite que o detalhe não vai sair.
- **"O perfil de filamento não corresponde ao AMS":** confira se o filamento selecionado no programa é o mesmo que está carregado na impressora.
- **"É preciso fatiar antes de imprimir":** clique em *Slice* — o botão *Print* só funciona depois do fatiamento.

## 2.10 Atalhos de teclado mais úteis

Atalhos economizam mais tempo do que qualquer outra coisa neste capítulo. Comece pelos cinco primeiros e vá somando os outros.

| Atalho | O que faz |
|---|---|
| *Ctrl + Z* | Desfazer a última ação |
| *Ctrl + Y* (ou *Ctrl + Shift + Z*) | Refazer a ação desfeita |
| *Ctrl + A* | Selecionar todos os objetos da placa |
| *Delete* (ou *Backspace*) | Excluir o objeto selecionado |
| *Ctrl + D* | Duplicar (clonar) o objeto selecionado |
| *Ctrl + S* | Salvar o projeto |
| *Ctrl + O* | Abrir um projeto ou modelo |
| *Ctrl + R* | Fatiar (em algumas versões, é o atalho de *Slice*) |
| *Setas do teclado* | Mover o objeto selecionado em passos pequenos |
| *Shift + setas* | Mover o objeto em passos maiores |
| *Espaço* | Alternar entre as ferramentas de manipulação, em algumas versões |
| *F* | Centralizar a vista na seleção |
| *1, 2, 3...* | Trocar a vista (frontal, superior, lateral), em algumas versões |

> **Atenção:** os atalhos podem variar um pouco entre versões do programa e entre Windows, macOS e Linux (no macOS, *Cmd* substitui o *Ctrl* na maioria dos casos). Se um atalho não funcionar, confira o menu correspondente — o atalho certo aparece ao lado do nome do comando.

**Os três atalhos que mais valem ouro:** *Ctrl + Z* (todo mundo move a peça errada alguma vez), *Ctrl + D* (duplicar é mais rápido que importar de novo) e *Delete* (limpar a mesa rápido evita fatiar a peça errada junto). Depois deles, *Ctrl + S* — salvar com frequência evita perder o trabalho se o programa fechar.

## 2.11 Preferências que valem a pena ajustar uma vez

O menu *Preferences* (*File → Preferences* ou *Configuração → Preferências*) guarda as configurações do programa — não da impressão. Ajustes que você faz uma vez e esquece.

> **Dica:** se um tutorial cita um nome de menu em inglês e o seu programa está em português, não procure o nome — procure o lugar. *Prepare* vira *Preparar*, *Preview* vira *Pré-visualizar*, mas a função e o lugar na tela são os mesmos.


### Idioma

O Bambu Studio vem em vários idiomas, incluindo português. Troque aqui se preferir. Este guia usa os nomes em inglês, então, se trocar para português, os rótulos mudam — a posição de cada botão continua a mesma.

### Unidade de medida

Milímetros é o padrão da impressão 3D e o que este guia usa. Se o seu programa estiver em polegadas, troque para milímetros aqui.

### Modo simples vs. avançado

O painel de configurações do processo tem dois modos: o simples, que mostra só os parâmetros mais usados, e o avançado, que mostra todos. No começo, fique no modo simples. Quando sentir falta de um parâmetro, mude para o avançado — dá para alternar a qualquer momento, sem perder nada.

Também há o modo de desenvolvimento, que expõe configurações internas do programa. Deixe desligado: é para quem desenvolve o fatiador, não para quem imprime.

### Mostrar e ocultar parâmetros

Você também pode escolher quais parâmetros aparecem no painel. Depois de algumas semanas, deixe visíveis só os dez ou doze que ajusta com frequência (altura de camada, preenchimento, suportes, velocidade).

### Outras preferências úteis

- **Lembrar a última pasta de modelos:** evita navegar até os downloads toda vez.
- **Verificar atualizações automaticamente:** deixe ligado — chegam perfis novos e correções.
- **Modo de envio padrão:** deixe escolhido se você sempre envia pela nuvem ou sempre usa o cartão.
- **Avisos de modelo fora da mesa e de sobreposição:** deixe ligados. São os avisos que mais salvam impressões.

> **Não mexa em tudo de uma vez.** Ajuste idioma, unidade e modo simples/avançado agora. O resto, quando sentir falta. Se não sabe para que serve uma opção, deixe como está.

## 2.12 Como organizar o espaço de trabalho

Depois de conhecer cada parte, falta juntar tudo num fluxo de trabalho. Não existe uma organização certa — existe a que te faz errar menos.

### Um fluxo padrão para cada impressão

1. **Abra o projeto ou importe o modelo** na aba *Prepare*.
2. **Posicione e organize** as peças na placa (gire, escale, *Arrange*).
3. **Confira os três perfis** — impressora, filamento e processo certos.
4. **Fatie** e vá para *Preview*.
5. **Confira a prévia** (primeira camada, suportes, tempo).
6. **Imprima** e acompanhe a primeira camada em *Device*.
7. **Salve o projeto** (*Ctrl + S*) com um nome claro, para reutilizar depois.

Seguir sempre a mesma ordem evita os dois erros mais comuns: imprimir com o perfil errado e esquecer de conferir a prévia.

**Exemplo:** você baixou um conjunto de 10 peças na MakerWorld. Em vez de jogar tudo numa placa só, crie 3 placas: "base" (1 peça), "tampa" (1 peça) e "lote" (os 4 pés + 2 botões, com *Arrange*). Fatie só a placa "base", confira a prévia, imprima. Amanhã, repita na placa "lote" — sem remontar nada.

### Organizando os projetos no computador

O Bambu Studio salva projetos em arquivos `.3mf` — modelos, placas, perfis e configurações, tudo junto. Crie uma pasta só para projetos e use nomes claros: `suporte-celular-pla-0.2mm.3mf` diz muito mais que `projeto-final-2.3mf`. Se você imprime o mesmo modelo com variações (cores, tamanhos), salve cada uma como um projeto separado — é mais rápido reabrir do que remontar.

### Um lugar para cada coisa

Com o tempo, crie seus hábitos: um perfil de processo favorito para peças funcionais, outro para peças decorativas; uma pasta de modelos testados; um caderno com os ajustes que funcionaram para cada filamento. O Capítulo 3 volta a isso com os perfis próprios — organize uma vez, reaproveite sempre.

## 2.13 Resumo: o que você deve conseguir fazer

Se você leu este capítulo com atenção (melhor ainda, com o programa aberto ao lado), agora deve conseguir:

- **Navegar entre as quatro abas**: *Prepare* (preparar e fatiar), *Preview* (conferir), *Device* (acompanhar a impressora), *Projects* (buscar modelos).
- **Usar os painéis da aba *Prepare***: escolher os três perfis, encontrar um objeto na lista, trocar a cor de um filamento e abrir as configurações do processo.
- **Manipular modelos** com *Move*, *Rotate*, *Scale*, *Mirror* e *Cut*, além de clonar, dividir e agrupar pelo menu de contexto.
- **Trabalhar com placas**: criar, renomear, duplicar e organizar várias peças, usando o *Arrange* para distribuir tudo na mesa.
- **Conferir a prévia** antes de imprimir: primeira camada, suportes, detalhes finos, tempo e consumo — e saber o que cada problema na prévia indica.
- **Acompanhar a impressora** na aba *Device*: temperaturas, progresso, câmera e AMS, sabendo o que pode ser mexido durante uma impressão.
- **Ler a barra de status** e reagir aos avisos antes de imprimir.
- **Usar os atalhos essenciais** (*Ctrl + Z*, *Ctrl + D*, *Delete*, *Ctrl + S*) e encontrar os outros nos menus.
- **Ajustar as preferências uma vez** — idioma, unidade, modo simples/avançado — e organizar o espaço de trabalho num fluxo fixo.

No próximo capítulo, vamos abrir a caixa-preta dos três perfis: impressora, filamento e processo — o que cada um controla, como eles se combinam, quando criar um perfil próprio e como guardar seus filamentos com marca, cor e preço, para o programa estimar até o custo de cada impressão.

---

# Capítulo 3 — Impressora, perfis e filamento: o que cada perfil controla

Toda impressão combina três perfis: **impressora**, **filamento** e **processo**. Entender o que cada um controla é o que separa quem só aperta *Print* de quem resolve o problema quando a peça sai errada.

> **Uma nota sobre os nomes:** os nomes de menus, botões e abas aparecem aqui em inglês, como vêm no Bambu Studio (por exemplo, *Printer*, *Filament*, *Process*, *Save*). Dependendo do idioma configurado, eles podem aparecer traduzidos para o português. O lugar e a função são os mesmos; só muda o rótulo.

## 3.1 Os três perfis e como eles se combinam

Toda vez que você fatia, o Bambu Studio combina três conjuntos de configurações:

1. **Perfil de impressora** (*Printer*): o que a máquina é — tamanho da mesa, bico, limites de temperatura e velocidade.
2. **Perfil de filamento** (*Filament*): o que o material precisa — temperaturas, resfriamento, retração e fluxo.
3. **Perfil de processo** (*Process*): como a peça será construída — altura de camada, velocidades, paredes, preenchimento e suportes.

### A ordem de decisão

Escolha sempre nesta ordem: **1. impressora** (ela define mesa, bico e limites); **2. filamento** (o material carregado na máquina — o perfil precisa corresponder ao rolo real); **3. processo** (qualidade e velocidade para esta peça: camada fina para uma peça decorativa, camada grossa para um protótipo rápido).

| Perfil | O que controla | Exemplos do que está nele | Quando trocar |
|---|---|---|---|
| Impressora (*Printer*) | O que a máquina é | Tamanho da mesa, diâmetro do bico, temperaturas e velocidades máximas | Ao trocar de impressora ou de bico |
| Filamento (*Filament*) | O que o material precisa | Temperaturas de bico e mesa, resfriamento, retração, fluxo | Ao trocar de rolo, marca ou material |
| Processo (*Process*) | Como a peça é construída | Altura de camada, paredes, preenchimento, velocidades, suportes | A cada peça, conforme detalhe e uso |


### Onde os perfis aparecem

Os três perfis ficam nos seletores da lateral esquerda da aba *Prepare*, empilhados nessa mesma ordem: impressora em cima, filamento no meio, processo embaixo. Ao lado de cada um há um botão de edição (ícone de engrenagem ou de lápis) que abre as configurações completas daquele perfil — é por ali que se criam perfis próprios (seção 3.5).

> **O erro mais comum de iniciante:** fatiar com o filamento errado selecionado. O programa não sabe o que está carregado na impressora — só sabe o que você selecionou. Antes de cada impressão, confira: o filamento do seletor é o mesmo que está no rolo? Se não for, troque o seletor ou troque o rolo.

**Exemplo — cubo de 25 mm em PLA:** *Printer* = sua impressora (por exemplo, P1S); *Filament* = o PLA do rolo (por exemplo, *Generic PLA*); *Process* = *0.20mm Standard*. Fatie, confira a prévia e imprima.

## 3.2 O perfil de impressora: o que a máquina é

O perfil de impressora descreve a sua máquina para o fatiador. Ele é criado quando você adiciona a impressora (Capítulo 1, seção 1.4). Na maioria dos casos, você nunca precisa editá-lo.

> **Atenção:** o perfil de impressora errado muda tudo: bico de 0,4 mm com perfil de 0,6 mm gera larguras de linha e alturas de camada que a sua máquina não consegue imprimir direito. Confira o bico selecionado antes de fatiar.


### Área de impressão e altura máxima

O perfil define o tamanho da mesa (por exemplo, em torno de 250 × 250 mm numa X1 ou P1, ou 180 × 180 mm numa A1 mini) e a altura máxima. É por isso que a mesa virtual tem o tamanho certo e que o programa avisa quando o modelo não cabe.

### O bico (nozzle)

O perfil registra o diâmetro do bico instalado — **0,4 mm** na maioria das máquinas. Também existem bicos de 0,2 mm (detalhes finos), 0,6 mm e 0,8 mm (impressões rápidas e peças grandes). O diâmetro do bico limita a altura de camada máxima (em geral, até cerca de 75–80% do diâmetro do bico) e a largura mínima das paredes.

**Troque o bico no perfil sempre que trocar o bico na máquina.** Fatiar para 0,4 mm com um bico de 0,6 mm instalado (ou o contrário) bagunça todas as medidas: altura de camada, largura de linha e quantidade de filamento saem erradas.

![Cartão da impressora com a X1 Carbon, o bico de 0,4 mm e o fluxo padrão](imagens/cap-03-02.png)

### Retração da máquina e limites

Algumas características de retração e de movimento pertencem à máquina, não ao filamento — por exemplo, a capacidade do extrusor e os limites de aceleração. O fatiador não deixa o processo pedir mais do que a máquina consegue entregar. Na prática, você raramente mexe nesses valores.

### Outras informações do perfil de impressora

O perfil também guarda: se a impressora tem AMS e quantas unidades, o tipo de mesa, a presença de câmera e de sensores, e os comandos de início e fim de impressão (o G-code personalizado — aquece a mesa, faz o nivelamento e limpa o bico antes de começar). **Não edite o G-code de início e fim sem saber exatamente o que cada linha faz.** Nos perfis da Bambu Lab, ele já vem certo.

## 3.3 O perfil de filamento: o que o material precisa

O perfil de filamento diz o que o material precisa para imprimir bem. Cada material — PLA, PETG, ABS, ASA, TPU — tem seu próprio perfil, e dentro de cada material há variações por marca. É o perfil que você mais vai trocar no dia a dia, porque ele muda a cada rolo.

> **Dica:** comece pelo perfil de filamento da marca do rolo, quando existir. O perfil *Generic* é o plano B — funciona, mas os perfis de marca trazem temperaturas e fluxos medidos para aquele filamento específico.


![Filamentos do projeto: cada posição tem material e cor; o botão + adiciona outro filamento (para o AMS)](imagens/cap-03-03.png)

### Temperaturas: bico e mesa

Os dois valores mais importantes são as temperaturas. Cada marca tem sua faixa ideal — o rótulo do rolo geralmente informa, e o perfil padrão já vem dentro dela.

| Material | Bico | Mesa |
|---|---|---|
| PLA | 200–220 °C | 55–60 °C |
| PETG | 230–250 °C | 70–80 °C |
| ABS / ASA | 240–260 °C | 90–100 °C ou mais |
| TPU | 210–230 °C | — |

Mesa fria demais é uma das causas mais comuns de peça que descola. A primeira camada pode ser um pouco mais quente que as outras — gruda melhor na mesa.

> **Nunca invente uma temperatura fora da faixa do fabricante.** Se o rótulo do rolo diz 200–220 °C e você imprimir a 260 °C, o material degrada, solta fumaça e pode entupir o bico. Se imprimir a 180 °C, o filamento não funde direito e a peça fica fraca. A faixa do rótulo é o ponto de partida; o ajuste fino vem da calibração (Capítulo 8).

**Exemplo — PLA com rótulo de 200–220 °C:** comece com bico a 210 °C e mesa a 60 °C. Com *stringing* (fiozinhos), baixe o bico para 205 °C e teste de novo. Com camadas que não grudam, suba para 215 °C. Um ajuste por vez, uma peça de teste por ajuste.

### Resfriamento (cooling)

O perfil de filamento define quanto o ventilador da peça trabalha — e quando. O PLA gosta de bastante resfriamento (o ventilador em torno de 80–100% depois das primeiras camadas): ele solidifica rápido, e o resfriamento melhora os detalhes e as pontes. O ABS e o ASA preferem pouco resfriamento (em torno de 0–30%): resfriar rápido demais faz a peça contrair e empenar. O PETG fica no meio do caminho. As primeiras camadas quase sempre vão sem ventilador, para a peça grudar bem na mesa — o ventilador só entra depois da terceira ou quarta camada.

### Retração (retraction)

A retração é o extrusor puxando o filamento para trás quando o bico viaja de um ponto a outro sem imprimir — é ela que evita aqueles fiozinhos de plástico (*stringing*) entre as partes da peça. O perfil de filamento define a distância e a velocidade da retração:

- **Extrusão direta** (como as Bambu Lab): retração curta — em torno de 0,5–1,5 mm.
- **Bowden** (tubo longo entre o extrusor e o bico): retração bem maior — em torno de 4–6 mm.
- **TPU** (flexível): retração menor e mais lenta, para não engasgar no extrusor.

Se a sua peça sai cheia de fiozinhos, a retração é o primeiro lugar a olhar — mas não o único: temperatura alta demais também causa *stringing*, porque o material fica fluido demais.

### Fluxo (flow ratio) e velocidade volumétrica máxima

- **Fluxo (*flow ratio*):** o multiplicador da quantidade de filamento extrudado. O padrão fica em torno de 1,0 (ou 0,95–1,05, conforme o material). Se as paredes saem com falhas ou com excesso de material, o fluxo é um dos culpados — e a calibração de fluxo do Capítulo 1, seção 1.5, existe para ajustar exatamente isso, rolo por rolo.
- **Velocidade volumétrica máxima:** o quanto de filamento (em mm³ por segundo) o material consegue fundir sem falhar. O PLA comum fica em torno de 15–20 mm³/s; filamentos de alta velocidade chegam a 25–30 mm³/s ou mais. Se o processo pede mais do que o filamento entrega, a extrusão falha no meio da peça. É por isso que trocar de marca de PLA pode mudar o resultado mesmo com o mesmo perfil de processo: o limite está no filamento, não no processo.

## 3.4 O perfil de processo: todo o resto

O perfil de processo — chamado simplesmente de *Process* no programa — é o maior dos três: ele define como a peça será construída, camada por camada. É também o perfil que você mais vai ajustar, porque ele muda conforme a peça: uma miniatura pede camada fina, um protótipo pede rapidez, uma peça funcional pede paredes grossas.

> **Exemplo:** o ponto de partida deste guia inteiro é *0.20mm Standard @BBL X1C*: camada de 0,20 mm, 2 paredes, 15% de preenchimento. Se um capítulo não disser outro perfil, é este que está valendo.


![Painel do perfil de processo: o campo do perfil, o seletor Global/Objects, o Advanced e as abas Quality, Strength, Speed, Support e Others](imagens/cap-03-04.png)

### Altura de camada (layer height)

É o parâmetro mais famoso do fatiamento: a espessura de cada camada. Os perfis padrão da Bambu Lab oferecem, em geral, quatro alturas para o bico de 0,4 mm:

- **0,08 mm (*Fine*):** detalhe máximo, tempo máximo — miniaturas e peças decorativas com muito detalhe.
- **0,12 mm (*Extra Fine* ou *High Quality*):** muito detalhe, ainda lento — peças que serão vistas de perto.
- **0,20 mm (*Standard*):** o equilíbrio, bom para quase tudo — é o ponto de partida recomendado neste guia.
- **0,28 mm (*Draft* ou *Fast*):** rápido, com camadas visíveis — protótipos e peças funcionais onde o acabamento não importa.

Quanto menor a camada, mais lisa a peça e mais tempo a impressão: uma peça com 0,08 mm leva cerca de duas vezes e meia o tempo da mesma peça com 0,20 mm.

### Velocidades

O perfil de processo define a velocidade de cada tipo de movimento: paredes externas, paredes internas, preenchimento, suportes, primeira camada, viagens. A parede externa é a mais lenta — é ela que define o acabamento visível — e o preenchimento é o mais rápido. As velocidades padrão ficam em torno de 100–300 mm/s nas Bambu Lab. Mas velocidade no papel não é velocidade real: o limite prático é a velocidade volumétrica do filamento (seção 3.3). Se o filamento não funde rápido o bastante, o bico pode se mover a 300 mm/s que a extrusão não acompanha.

### Paredes, topo, base e preenchimento (strength)

O grupo de resistência define a estrutura da peça:

- **Paredes (*walls*):** quantas linhas formam a casca. Duas ou três resolvem a maioria dos casos; peças funcionais que sofrem esforço pedem quatro ou mais. Mais paredes = peça mais forte e mais lenta.
- **Topo e base (*top/bottom layers*):** quantas camadas fecham a peça em cima e embaixo. Poucas camadas de topo deixam o preenchimento aparecer na superfície — o famoso "teto furado".
- **Preenchimento (*infill*):** a estrutura interna, em porcentagem e em padrão. 15–20% com *gyroid* ou *grid* resolve quase tudo; 100% só faz sentido em peças pequenas que precisam de peso ou de resistência máxima. O padrão importa: o *gyroid* é forte em todas as direções, o *grid* é rápido, o *honeycomb* é bonito mas lento.

### Suportes (support)

O perfil de processo define se há suporte, de que tipo e com quais ajustes — assunto do Capítulo 6. O processo guarda: suporte ligado ou desligado, o tipo (*normal* ou *tree*, em árvore), o ângulo a partir do qual o suporte aparece (em geral, em torno de 30–45°) e a distância entre o suporte e a peça.

### Costura, primeira camada e o resto

O processo ainda guarda dezenas de outros ajustes: a posição da costura (*seam*), a altura e a velocidade da primeira camada, a ordem das paredes e do preenchimento, a compensação de retração, o *ironing* (alisamento da camada superior) e por aí vai (o Apêndice A explica cada um). O importante é o princípio: **o processo é onde mora o "como" da impressão**.

![Painel de configurações do processo, com as abas Quality, Strength, Speed, Support e Others](imagens/cap-03-01.png)

## 3.5 Como criar, duplicar, renomear e exportar/importar perfis

Os perfis padrão já resolvem a maioria das impressões. Mas chega uma hora em que você quer guardar um ajuste que funcionou — uma altura de camada diferente, uma velocidade menor, um suporte que finalmente saiu certo.

> **Dica:** duplique o perfil pronto antes de editar. O original continua intacto para voltar atrás, e o seu perfil guarda só o que você mudou — com um nome que diga o que é, como `PLA-preto-0.16-fino`.


### Criar um perfil a partir de um existente

O jeito certo é **duplicar um perfil que já funciona** e ajustar a cópia — nunca editar o perfil padrão diretamente:

1. No seletor do perfil, clique no botão de edição ao lado do nome.
2. Procure a opção de duplicar ou salvar como novo (*Duplicate* ou *Save as New*).
3. Dê um nome claro ao novo perfil (veja abaixo).
4. Ajuste os parâmetros que quiser e clique em *Save*.

O perfil original continua intacto: se o novo der errado, volte ao original e tente de novo.

### Duplicar, renomear e excluir

- **Duplicar (*Duplicate*):** cópia exata do perfil, com outro nome. É o ponto de partida para qualquer perfil próprio.
- **Renomear (*Rename*):** muda o nome de um perfil que você criou. Perfis padrão e do sistema geralmente não podem ser renomeados.
- **Excluir (*Delete*):** apaga um perfil que você criou. Perfis do sistema não podem ser apagados. Antes de excluir, confira se nenhum projeto depende dele — um projeto salvo com um perfil excluído perde as configurações e volta para o padrão.

### Como dar bons nomes aos perfis

Um nome bom diz o que o perfil é e para que serve, sem precisar abrir:

- **Filamento:** marca + material + cor — "PLA Preto — Marca X". Se dois rolos da mesma marca e cor se comportam diferente, acrescente o lote: "PLA Preto — Marca X — lote 2".
- **Processo:** qualidade + uso — "0.12mm — Miniaturas", "0.20mm — Peças funcionais", "0.28mm — Protótipos rápidos".
- **Impressora:** modelo + bico + particularidade — "P1S — bico 0.6mm", "A1 mini — sem AMS".

Evite "teste 1" ou "final-final-2": daqui a um mês, você não vai lembrar o que cada um era.

### Exportar e importar perfis

Na janela de edição do perfil, use *Export* para gerar um arquivo com todas as configurações, e *Import* para trazer um arquivo de volta. Serve para trocar de computador, mandar um perfil para um amigo e, principalmente, como backup: exporte seus perfis próprios de vez em quando e guarde numa pasta segura.

> **Cuidado com perfis baixados da internet.** Um perfil que funciona na impressora de outra pessoa pode não funcionar na sua. Use como ponto de partida, nunca como verdade absoluta: importe, confira os valores principais (temperaturas, velocidades, retração) e faça uma peça de teste antes de confiar.

## 3.6 Perfis genéricos vs. perfis da Bambu

> **Dica:** filamento Bambu Lab com perfil Bambu Lab, filamento de outra marca com perfil genérico ou da marca, quando houver. O perfil certo já traz temperatura, retração e fluxo próximos do ideal — o genérico é o ponto de partida, não o destino.


### Perfis da Bambu Lab

São os perfis feitos pela Bambu Lab para as suas impressoras e para os filamentos da sua marca (e de marcas parceiras): temperaturas testadas, retrações calibradas, velocidades compatíveis com a máquina, G-code de início e fim correto. Com impressora Bambu e filamento Bambu, são o melhor ponto de partida. Eles também são atualizados junto com o programa: quando sai uma versão nova do Bambu Studio, novos perfis de filamento chegam junto.

### Perfis genéricos

São os perfis para materiais e impressoras sem perfil específico — por exemplo, "Generic PLA", "Generic PETG" ou o perfil genérico de uma impressora de outra marca. Trazem valores médios, seguros para a maioria dos casos, mas não otimizados para nenhum rolo específico. Use o genérico quando: comprou um filamento de uma marca sem perfil próprio; usa uma impressora de outra marca; está testando um material novo. A partir do genérico, você calibra e cria o seu próprio perfil.

### Perfis de terceiros e da comunidade

Além dos perfis da Bambu e dos genéricos, há perfis criados por fabricantes de filamento e pela comunidade (fóruns, grupos e repositórios). Perfis oficiais de fabricantes valem a pena testar, porque o fabricante conhece o material. Perfis da comunidade variam em qualidade: use-os como referência, confira os valores e teste antes de confiar.

## 3.7 Quando criar um perfil próprio e quando usar o padrão

> **Atenção:** crie um perfil próprio só quando o perfil padrão falhar duas vezes no mesmo ponto. Um ajuste por vez, com peça de teste: mudar cinco parâmetros juntos e acertar não ensina qual deles resolveu.


### Use o padrão quando...

- Você está começando e ainda não sabe o que cada parâmetro faz.
- O material é da Bambu Lab (ou tem perfil oficial) e a peça é comum.
- Você está imprimindo um modelo da MakerWorld com o perfil sugerido pelo autor.
- A impressão anterior com o mesmo perfil saiu boa e nada mudou.

O perfil padrão foi testado em milhares de impressões. A maioria dos problemas de iniciante não está no perfil, e sim na mesa suja, no nivelamento, no filamento úmido ou na orientação da peça.

### Crie um perfil próprio quando...

- **Um ajuste funcionou e você quer repeti-lo.** Baixou a temperatura em 5 °C e o *stringing* sumiu? Salve num perfil com o nome do filamento.
- **Um material se comporta diferente do padrão.** Um PLA que pede mais temperatura, um PETG que só imprime bem com menos resfriamento, um TPU que engasga com a retração padrão.
- **Uma peça pede uma combinação fixa.** Miniaturas sempre em 0,12 mm com paredes extras, protótipos sempre em 0,28 mm com preenchimento baixo, peças funcionais sempre com quatro paredes.
- **Você calibrou o filamento.** Depois da calibração de fluxo e de pressão avançada (Capítulo 8), guarde os valores calibrados no perfil daquele rolo.

### A regra dos pequenos passos

Mude **uma coisa de cada vez** e teste. Se você mudar temperatura, velocidade, retração e preenchimento ao mesmo tempo, não vai saber o que fez a diferença. Um ajuste por vez, uma peça de teste por ajuste, e anote o que mudou — no nome do perfil, nas notas do projeto ou num caderno.

**Exemplo — guardar um ajuste que funcionou:** seu PLA preto sai com fiozinhos a 210 °C. Baixe para 205 °C, imprima um cubo de 25 mm e confira: sem fiozinhos? Duplique o perfil (*Duplicate*), nomeie "PLA Preto — Marca X — 205C", ajuste só o bico para 205 °C e clique em *Save*.

## 3.8 Como salvar filamentos personalizados: marca, cor e preço

O Bambu Studio permite criar filamentos personalizados na lista de filamentos — vale a pena para cada rolo que você usa com frequência. Não é só organização: o programa usa essas informações para estimar o custo de cada impressão.

> **Dica:** registre o preço do rolo no perfil do filamento. Com o preço preenchido, a prévia mostra o custo de cada peça — e a economia do Capítulo 12 vira número, não sensação.


### Criando um filamento personalizado

Na área de filamentos (na aba *Prepare*, abaixo dos seletores, ou no gerenciador de filamentos), procure *Add Custom Filament* (ou similar). O formulário pede: **material** (PLA, PETG, ABS, ASA, TPU ou outro); **marca (*brand*)**; **cor** (a exata, ou a mais próxima — ela aparece na prévia e na lista, e permite imprimir em várias cores com o AMS); **diâmetro** (1,75 mm é o padrão; confira no rótulo); **preço por kg** (quanto custou o rolo, dividido pelo peso).

Depois de criar, o programa pergunta de qual perfil existente você quer partir — escolha o genérico do mesmo material (por exemplo, *Generic PLA* para um PLA novo). Ajuste as temperaturas conforme o rótulo do rolo e os seus testes, e salve.

### O preço por kg e a estimativa de custo

Com o preço por kg preenchido, o Bambu Studio mostra, na prévia de cada impressão, o custo estimado de filamento daquela peça. É uma estimativa — não inclui energia elétrica, desgaste da máquina nem o seu tempo — mas já resolve as perguntas mais comuns: quanto custa imprimir este chaveiro? Vale a pena imprimir esta peça em 100% de preenchimento? Atualize o valor quando comprar um novo rolo da mesma marca. Se você vende peças impressas, a estimativa de custo é o ponto de partida do preço de venda — some a ela a energia, o tempo e a sua margem.

### Organizando a lista de filamentos

- **Um registro por rolo (ou por marca + cor):** não crie dez registros iguais para dez rolos idênticos — um por combinação marca + material + cor basta.
- **Exclua os que você não usa mais:** só poluem a lista e aumentam o risco de escolher o errado.
- **Sincronize com o AMS:** confira no programa qual rolo está em cada posição.

## 3.9 Sincronização de perfis e o que acontece ao trocar de impressora

### Onde os perfis ficam guardados

Os perfis que você cria ficam guardados no seu computador — e, se você usa conta Bambu, parte deles também é sincronizada pela nuvem:

- **No mesmo computador,** seus perfis estão sempre lá, mesmo que você feche e reabra o programa.
- **Em outro computador,** com a mesma conta Bambu logada, os perfis sincronizados aparecem — mas nem tudo sincroniza: perfis muito personalizados e filamentos criados localmente podem ficar só na máquina onde foram criados (por isso o backup por exportação da seção 3.5 continua valendo).
- **No modo LAN (sem conta),** não há sincronização pela nuvem: os perfis vivem só no computador. Trocar de máquina sem exportar é perder os perfis.

> **Faça backup dos seus perfis.** Exporte os perfis próprios de vez em quando e guarde os arquivos numa pasta de backup (ou na nuvem, num serviço de arquivos comum). É um arquivo pequeno, leva segundos para exportar, e evita refazer semanas de calibração depois de uma formatação.

### O que acontece ao trocar de impressora

Trocar a impressora no seletor muda mais coisa do que parece:

- **A mesa virtual muda** para o tamanho da nova máquina.
- **Os perfis de filamento e processo disponíveis mudam:** cada impressora tem seus próprios perfis. Um perfil de processo criado para a P1S não aparece (ou não funciona igual) na A1 mini.
- **Os projetos salvos guardam a impressora original:** se você abrir um projeto feito para uma impressora e trocar para outra, o programa adapta o que consegue — mas confira os três perfis antes de fatiar, porque nem tudo é transferido automaticamente.

Se você tem duas impressoras, trate os perfis de cada uma como conjuntos separados. Um perfil bom para uma máquina não é automaticamente bom para a outra — as velocidades máximas, o resfriamento e o comportamento do extrusor mudam.

### Perfis e o arquivo .3mf

Quando você salva um projeto em `.3mf`, os perfis usados vão junto com o arquivo — é por isso que dá para abrir um projeto em outro computador e fatiar igual. Mas o `.3mf` guarda uma cópia dos perfis naquele momento: se você depois mudar o perfil no programa, o projeto salvo continua com a versão antiga, até você salvar de novo.

### Quando o programa atualiza e os perfis mudam

Atualizações do Bambu Studio podem trazer perfis novos e, às vezes, mudar valores de perfis existentes — geralmente para melhor, com base em testes da fabricante. Se uma peça que sempre saiu bem mudar de resultado depois de uma atualização, confira se o perfil mudou: compare com o seu perfil próprio salvo. E, como diz o Capítulo 1: antes de atualizar no meio de um projeto importante, anote a versão que estava usando.

## 3.10 Resumo: o que você deve conseguir fazer

- **Explicar os três perfis**: impressora (a máquina e seus limites), filamento (o que o material precisa), processo (como a peça é construída).
- **Escolher os perfis na ordem certa** — impressora, filamento, processo — e conferir se o filamento selecionado é o carregado na máquina.
- **Dizer o que o perfil de impressora controla**: área e altura, bico, limites, AMS e G-code de início e fim.
- **Dizer o que o perfil de filamento controla**: temperaturas, resfriamento, retração, fluxo e velocidade volumétrica máxima.
- **Dizer o que o perfil de processo controla**: camada, velocidades, paredes, preenchimento, suportes, costura e primeira camada.
- **Criar um perfil próprio**: duplicar um perfil que funciona, ajustar uma coisa de cada vez, dar um nome claro e guardar um backup.
- **Distinguir perfis da Bambu, genéricos e de terceiros**, e saber quando usar cada um.
- **Salvar filamentos personalizados** com marca, cor e preço por kg, e usar a estimativa de custo da prévia.
- **Prever o que acontece ao trocar de impressora** — mesa, perfis e projetos salvos — e manter backup dos perfis.

No próximo capítulo, vamos usar tudo isso na prática: primeira camada, aderência à mesa e os ajustes que fazem uma impressão começar bem — ou que explicam por que ela descolou no meio.

---

# Capítulo 4 — Qualidade: altura de camada, paredes, topo e base

> **Sobre os nomes dos menus:** neste guia, os nomes de menus, botões e abas do programa aparecem em inglês, como eles vêm no Bambu Studio original — *Prepare*, *Preview*, *Slice*, *Quality*, *Strength* e assim por diante. Dependendo do idioma configurado no seu programa, eles podem aparecer traduzidos para o português. O lugar de cada configuração é o mesmo; só o rótulo muda.

A qualidade de uma impressão é a soma de quatro decisões: a altura de cada camada, a largura das linhas, quantas paredes a peça tem e quantas camadas sólidas fecham o topo e a base.

Os ajustes deste capítulo ficam no perfil de processo, na lateral da aba *Prepare* — a altura de camada fica na aba *Quality*; paredes, topo e base ficam na aba *Strength* (Capítulo 1, seção 1.8). Os perfis prontos — *Standard*, *Fine*, *Extra Fine* — já são combinações prontas desses mesmos parâmetros.

## 4.1 O que "qualidade" quer dizer na impressão 3D

"Qualidade" mistura três coisas — e vale separá-las, porque cada uma é resolvida por um ajuste diferente:

- **Acabamento da superfície:** dá para ver as camadas? A lateral está lisa ou parece uma escada? O topo está fechado, sem furinhos?
- **Fidelidade ao modelo:** os detalhes pequenos apareceram? Os cantos estão afiados ou arredondados? Os furos ficaram no tamanho certo?
- **Integridade da peça:** as camadas grudaram bem umas nas outras? A peça quebrou ao tirar da mesa ou ao apertar um parafuso?

A altura de camada manda no acabamento e na fidelidade; as paredes e o topo/base, na integridade; a largura de linha afeta os três. E nenhum parâmetro trabalha sozinho: camada fina com paredes finas demais dá uma peça bonita por fora e frágil por dentro.

Regra do capítulo inteiro: **qualidade custa tempo**. Não existe configuração "melhor" em abstrato: existe a configuração certa para cada peça (a seção 4.8 traz uma tabela pronta).

Último aviso: todos os valores deste capítulo são **faixas aproximadas**, para bico de 0,4 mm e filamentos comuns como PLA e PETG. Imprima uma peça de teste e ajuste a partir do que você vir — nenhum número deste guia substitui olhar a peça impressa.

![Aba Strength do perfil de processo: Wall loops, Top shell layers e Bottom shell layers — é aqui que ficam esses campos; a altura de camada está na aba Quality](imagens/cap-04-01.png)

## 4.2 Altura de camada: o ajuste que mais muda a peça

A altura de camada — *Layer height* — é a espessura de cada fatia que a impressora deposita. É o parâmetro de qualidade mais famoso, e com razão: ele é o que mais muda a aparência da peça e o tempo de impressão, ao mesmo tempo. Com bico de 0,4 mm, o Bambu Studio trabalha normalmente entre 0,08 mm e 0,28 mm.

> **Dica:** 0,20 mm é o equilíbrio do guia: 0,12 mm para peça de exposição, 0,28 mm para protótipo rápido. Antes de trocar a camada, pergunte o que a peça precisa — detalhe ou velocidade — e escolha por isso.


### O que a altura de camada muda na prática

Uma peça de 20 mm de altura tem 100 camadas a 0,20 mm, 200 camadas a 0,10 mm (tempo ~70% a 100% maior) e só cerca de 71 camadas a 0,28 mm (bem mais rápida).

A outra metade da história é o **efeito escada**: a impressora empilha fatias retangulares para construir formas curvas, e qualquer superfície inclinada ou arredondada sai com degraus. Quanto mais alta a camada, maiores os degraus. Uma esfera a 0,28 mm parece feita de anéis empilhados; a mesma esfera a 0,12 mm parece quase lisa ao toque. Em superfícies verticais, a altura de camada quase não aparece: uma parede reta é uma parede reta, com camada de 0,08 ou de 0,28 mm.

Efeito menos comentado: **camadas mais finas grudam melhor umas nas outras**, porque cada camada é "amassada" contra a anterior com mais área de contato proporcional. Uma peça a 0,12 mm costuma resistir melhor a esforço entre camadas do que a mesma peça a 0,28 mm — diferença pequena, mas real.

### A faixa útil, de ponta a ponta

- **0,08 mm — ultra fino.** O menor valor prático para bico de 0,4 mm. Miniaturas, detalhes muito pequenos (textos em relevo, rostos, engrenagens minúsculas), peças de exposição. Custo alto: uma peça de 2 horas a 0,20 mm pode levar de 4 a 5 horas a 0,08 mm.
- **0,12 mm — fino.** O ponto doce para peças de exposição e presentes. Acabamento muito bom, degraus somem na maior parte das curvas, tempo em torno de 50% a 70% maior que o padrão.
- **0,20 mm — o padrão.** O perfil *Standard* do Bambu Studio. Equilíbrio entre tempo e acabamento para a imensa maioria das peças: utilitários, suportes, caixas, peças funcionais, brinquedos. Se você não sabe qual altura usar, use 0,20 mm.
- **0,24 mm — grosso-médio.** Peças grandes e simples, em que o acabamento fino não importa: organizador de gaveta, base de vaso, protótipo rápido. Economiza em torno de 15% a 25% de tempo em relação a 0,20 mm.
- **0,28 mm — o teto prático.** O maior valor recomendado para bico de 0,4 mm. Rascunhos, protótipos e peças grandes e simples. Detalhes menores que 0,28 mm de altura podem sumir ou sair deformados.

### A regra dos 75% do diâmetro do bico

A altura de camada não deve passar de cerca de 75% do diâmetro do bico. Para o bico de 0,4 mm, isso dá 0,30 mm — por isso 0,28 mm é o teto recomendado. Acima disso, o filamento sai quase redondo em vez de achatado em fita: a adesão entre camadas cai e a peça fica fraca. Com bico de 0,6 mm, o teto sobe para cerca de 0,45 mm; com bico de 0,8 mm, para cerca de 0,60 mm. Camadas abaixo de 25% do diâmetro do bico (0,10 mm no bico de 0,4 mm) trazem mais risco do que benefício — por isso 0,08 mm é um valor de exceção, não de rotina.

> **Na prática:** se a sua peça tem curvas suaves e vai ficar à vista, baixe a camada. Se a peça é reta, grande e funcional, suba a camada sem medo. A altura de camada aparece nas curvas; nas paredes verticais ela é quase invisível.

**Exemplo — o mesmo cubo de 25 mm em três alturas:** a 0,20 mm, são 125 camadas; a 0,12 mm, são cerca de 208 camadas (mais liso, ~50–70% mais tempo); a 0,28 mm, são cerca de 89 camadas (mais rápido, degraus visíveis nas quinas arredondadas).

[ILUSTRAÇÃO: mesma esfera impressa em três alturas de camada, lado a lado, mostrando o efeito escada em 0,28 mm, 0,20 mm e 0,12 mm]

## 4.3 Altura da primeira camada: por que ela é diferente

A primeira camada — *Initial layer height* — é a camada em contato com a mesa, e ela tem um trabalho diferente de todas as outras: segurar a peça inteira no lugar durante horas de impressão. Por isso o Bambu Studio trata ela separadamente, com sua própria altura, sua própria velocidade e sua própria largura de linha.

O valor padrão costuma ser **0,20 mm** mesmo quando o resto da peça usa 0,12 mm ou 0,08 mm, e isso é proposital. Uma primeira camada mais grossa é mais tolerante a pequenas imperfeições do nivelamento: uma variação de 0,05 mm na mesa é um quarto de uma camada de 0,20 mm, mas mais da metade de uma camada de 0,08 mm.

A primeira camada é impressa devagar, com o bico bem perto da mesa, e o filamento precisa ser achatado contra a superfície para grudar. Com camada muito fina, a janela de acerto fica estreita demais — um nivelamento um pouco alto demais e o filamento não gruda; um pouco baixo demais e o bico raspa.

### Quando mexer na primeira camada

Na imensa maioria dos casos, **não mexa**: deixe 0,20 mm. Mexa só nestes três casos:

- **Peça com base muito pequena ou detalhes finos no fundo.** Se a primeira camada é a própria base visível da peça — por exemplo, um chaveiro com texto em relevo no verso — use 0,16 mm ou 0,12 mm. Só faça isso com a mesa bem nivelada e limpa.
- **Peça grande com risco de descolar (warping).** Uma primeira camada um pouco mais alta, em torno de 0,24 mm, com largura de linha maior, aumenta a área de contato com a mesa e ajuda a segurar as bordas — ajuda em peças grandes de PETG e ABS (o Capítulo 11 trata do warping a fundo).
- **Mesa levemente desnivelada.** Se a mesa tem uma variação pequena de nivelamento que você ainda não conseguiu eliminar, uma primeira camada mais grossa, entre 0,24 mm e 0,28 mm, é mais tolerante a essa variação: o erro de nivelamento representa uma fração menor da camada, e o filamento continua achatando e grudando por toda a base. É um paliativo, não um conserto — o nivelamento correto continua sendo o ideal (Capítulo 1) — mas salva a impressão enquanto você resolve a causa.
> **Erro comum:** baixar a primeira camada para 0,08 mm ou 0,10 mm achando que a base vai ficar "mais lisa". Na prática, acontece o oposto: a camada fica tão sensível ao nivelamento que qualquer variação vira falha de aderência. Base lisa se consegue com mesa limpa, nivelamento certo e camada de 0,20 mm — não com camada fina.

## 4.4 Largura de linha: o filamento achatado

Cada camada é feita de linhas de filamento depositadas lado a lado. A largura de linha — *Line width* — é a largura de cada uma dessas linhas depois de achatada contra a camada anterior. Para o bico de 0,4 mm, o valor padrão do Bambu Studio é **0,42 mm** para a maioria das linhas — um pouco acima do diâmetro do bico, porque o filamento sai redondo e é pressionado até virar uma fita levemente mais larga que o orifício.

> **Atenção:** largura de linha abaixo de 0,30 mm no bico de 0,4 mm deixa a extrusão instável. Linha fina demais não é detalhe — é falha esperando acontecer.


A largura de linha aparece em vários lugares do perfil: parede externa, paredes internas, topo, base, preenchimento e primeira camada — cada uma com seu campo na aba *Quality*.

![Largura de linha na aba Quality: 0,42 mm para o bico de 0,4 mm é o padrão — um pouco acima do diâmetro do bico](imagens/cap-04-07.png)

Na maioria dos casos, elas já vêm com valores sensatos, e a regra é simples: **mude todas juntas, ou não mude nenhuma**. Desequilíbrio entre larguras (por exemplo, parede externa fina e preenchimento grosso) cria falhas de encaixe entre as regiões da peça.

### Largura maior ou menor: o que muda

- **Largura maior (em torno de 0,50 a 0,60 mm no bico de 0,4 mm):** menos linhas por camada, então a impressão fica mais rápida — cada passada cobre mais área. O preço é a perda de detalhe: letras pequenas, paredes finas e detalhes menores que a largura da linha saem borrados ou somem. Boa escolha para peças grandes, funcionais e sem detalhes.
- **Largura menor (em torno de 0,30 a 0,38 mm):** mais linhas por camada, mais tempo, mas detalhes mais nítidos. Textos pequenos, logotipos em relevo e paredes finas saem melhor. O risco é a fragilidade: linhas muito finas têm menos contato entre si, e a peça pode ficar mais fraca. Abaixo de cerca de 0,30 mm no bico de 0,4 mm, a extrusão fica instável.

### A relação com o diâmetro do bico

A faixa útil da largura de linha gira em torno de **75% a 150% do diâmetro do bico** — de 0,30 mm a 0,60 mm no bico de 0,4 mm. Fora dessa faixa, o fatiador até aceita o número, mas a impressora não entrega o que foi pedido: linha fina demais vira fio solto, linha grossa demais entope o bico e transborda.

### Largura de linha e paredes finas

Aqui está o uso mais prático da largura de linha: ela decide a espessura mínima que uma parede pode ter. Uma parede de 0,8 mm, com linha de 0,42 mm, cabe em duas linhas. Com linha de 0,60 mm, a mesma parede não cabe em uma linha só (0,60 mm) nem em duas (1,20 mm), e o fatiador improvisa — ou deixa a parede mais fina que o modelo, ou ignora o detalhe. Quando paredes finas somem na prévia, teste baixar a largura de linha — ou ativar o *Arachne* (seção 4.5).

![Gerador de paredes (Wall generator) na aba Quality: Arachne é o padrão — ele ajusta a largura das linhas para caber em paredes finas](imagens/cap-04-10.png)

![Diagrama em corte: o bico de 0,4 mm deposita a linha de 0,42 mm achatada contra a camada anterior; à direita, linhas de 0,60 mm (mais larga e achatada — mais rápida, menos detalhe) e de 0,30 mm (mais estreita e arredondada — mais lenta, mais detalhe), na mesma altura de camada](imagens/cap-04-03.png)

## 4.5 Paredes: o contorno que sustenta a peça

Se a altura de camada é o ajuste mais famoso, o número de paredes é o mais subestimado — e, para peças funcionais, o mais importante. As paredes são os contornos sólidos que o fatiador desenha ao redor de cada camada: a casca da peça. Por dentro fica o preenchimento (Capítulo 5); por fora, a superfície que você vê e toca.

> **Exemplo:** o perfil *Standard* usa 2 paredes. Para uma peça funcional que segura peso, 3 paredes custam poucos gramas e mudam completamente a rigidez — é o ajuste do Projeto 2, o suporte de celular.


O parâmetro que controla isso é o *Wall loops* — o número de linhas de parede. O padrão do Bambu Studio é **2 paredes** no perfil *Standard*, o que dá uma espessura total em torno de 0,84 mm (duas linhas de 0,42 mm). Duas paredes bastam para peças decorativas e utilitários leves, mas são a primeira coisa a aumentar quando a peça precisa aguentar esforço.

### Quantas paredes usar

- **2 paredes (padrão):** peças decorativas, miniaturas, organizadores leves, protótipos.
- **3 paredes:** o ponto doce para peças de uso diário — suportes, ganchos leves, caixas, peças manuseadas com frequência. A terceira parede quase dobra a rigidez da casca em relação a duas.
- **4 a 5 paredes:** peças funcionais que sofrem esforço — suportes de monitor, peças de reposição, engrenagens, conectores. A partir de 4 paredes, a casca é a principal estrutura da peça.
- **6 ou mais paredes:** peças pequenas e muito solicitadas, ou peças em que a parede *é* a peça — um tubo, um gancho fino, um encaixe.

Cada parede a mais custa em torno de 10% a 20% de tempo e filamento — mas o ganho não é linear: de 2 para 3 paredes, um salto grande; de 5 para 6, um salto bem menor. Para a maioria das peças funcionais, 3 ou 4 paredes é o ponto em que o custo-benefício para de melhorar.

**Exemplo — cubo de 25 mm, camada 0,2 mm, 2 paredes:** a casca tem 0,84 mm de espessura e o cubo fica leve, bom para teste. O mesmo cubo com 4 paredes tem a casca com 1,68 mm — bem mais rígido, por só ~20–40% a mais de tempo e filamento.

### Parede externa vs. paredes internas

A **parede externa** (*Outer wall*) é a linha mais de fora — a superfície visível. As **paredes internas** (*Inner walls*) ficam entre a externa e o preenchimento. O Bambu Studio permite larguras e velocidades diferentes para cada uma:

- A parede externa é impressa **mais devagar** que as internas. Devagar, o filamento deposita com mais precisão e a superfície fica mais lisa. Se a sua peça está saindo com a lateral áspera, a primeira suspeita é a velocidade da parede externa — não a altura de camada.
- As paredes internas são impressas **mais rápido**, porque ninguém vê elas. É aí que o programa ganha tempo sem perder qualidade visível.
- A largura da parede externa também pode ser um pouco menor que a das internas (por exemplo, 0,40 mm fora e 0,45 mm dentro), para ganhar detalhe na superfície sem perder velocidade no miolo.

Na prática, você raramente vai mexer nessas larguras separadamente — os perfis prontos já fazem isso bem. Não acelere tudo igual "para imprimir mais rápido" e depois estranhe o acabamento.

### A ordem de impressão das paredes

O campo *Order of walls* — ou *Wall printing order*, conforme a versão — decide em que sequência as paredes de cada camada são impressas:

- **Inner/Outer (interna, depois externa):** o padrão e o recomendado na maioria dos casos. As internas são impressas primeiro e servem de apoio para a externa, que sai mais precisa — principalmente em balanços (overhangs) e cantos.
- **Outer/Inner (externa, depois interna):** a externa sai primeiro, sem apoio por dentro. Em balanços e detalhes a qualidade cai, e há mais risco de a parede externa descolar da interna. Use só em peças simples, verticais, sem balanços.
- **Inner/Outer/Inner:** um meio-termo — uma interna, depois a externa, depois as demais internas. Ajuda em peças com balanços moderados.

Para quem está começando: **deixe em Inner/Outer**. Só experimente as outras ordens quando tiver um problema concreto para resolver — e teste numa peça pequena antes de comprometer uma impressão longa.

### Classic vs. Arachne: como as paredes são geradas

O campo *Wall generator* escolhe o algoritmo que transforma o modelo em linhas de parede:

- **Classic:** cada parede tem largura fixa (0,42 mm, por exemplo). Em paredes finas demais para caber um número inteiro de linhas sobra vazio — uma parede de 1,0 mm cabe em duas linhas (0,84 mm) e sobram 0,16 mm. O resultado são paredes ocas por dentro ou detalhes que somem.
- **Arachne:** o gerador moderno, padrão nas versões recentes do Bambu Studio. Ele varia a largura de cada linha para preencher exatamente a espessura da parede. Uma parede de 1,0 mm vira duas linhas de 0,50 mm — sem vazio. É ele que faz paredes finas, textos em relevo e detalhes pequenos saírem corretamente.

**Deixe o Arachne ligado.** Ele só perde para o Classic quando você precisa de largura de linha *exatamente* constante, por exemplo em peças de precisão dimensional extrema. Se um modelo antigo estiver com paredes finas sumindo na prévia, confira se o gerador está em Arachne antes de mexer em qualquer outra coisa.

![Prévia do fatiador com 2, 3 e 4 linhas de parede lado a lado — repare como a borda da peça engrossa a cada parede a mais](imagens/cap-04-04.png)

## 4.6 Topo e base: fechando a peça

Toda peça impressa tem um "chão" e um "teto": as camadas sólidas da base (*Bottom shell layers*) e do topo (*Top shell layers*). Nelas, o fatiador ignora o preenchimento e deposita filamento em toda a área — formando superfícies fechadas, lisas e resistentes. O padrão do Bambu Studio é em torno de **3 a 5 camadas** para o topo e **3 a 4 camadas** para a base, dependendo do perfil. É aqui que nasce o topo com furinhos (o famoso "efeito travesseiro").

> **Dica:** topo com falhas entre as linhas? Suba as camadas de topo antes de subir o preenchimento. O topo é fechado pelas camadas sólidas — mais preenchimento embaixo não fecha buraco em cima.


### Quantas camadas sólidas usar

Pense em **espessura**, não em número de camadas. O topo precisa de em torno de **0,8 mm a 1,2 mm** de material sólido para ficar bem fechado — com camada de 0,20 mm, isso significa de 4 a 6 camadas de topo; com camada de 0,12 mm, o mesmo 1,0 mm exige de 8 a 9 camadas. Os perfis prontos já seguem essa lógica — mas se você mudar a altura de camada manualmente e deixar o número de camadas de topo fixo, pode acabar com um topo fino demais sem perceber.

- **3 camadas de topo (em torno de 0,6 mm a 0,20 mm):** o mínimo aceitável para peças decorativas e protótipos. Em superfícies planas e grandes, o preenchimento pode ficar "marcado" por baixo.
- **4 a 5 camadas:** o padrão recomendado para a maioria das peças. Fecha bem o topo na maioria dos casos, sem custo exagerado de tempo.
- **6 a 8 camadas:** peças com topo grande e plano (tampas, caixas, bases) ou com preenchimento muito baixo (abaixo de 10%), em que o topo precisa "fazer ponte" sobre vazios grandes.
- **Base — 3 a 4 camadas:** a base sofre menos que o topo, porque a primeira camada já está apoiada na mesa e as camadas seguintes têm apoio total. De 3 a 4 camadas bastam na maioria dos casos. Aumente para 5 ou 6 quando a base recebe esforço — por exemplo, a base de um suporte parafusado na parede.

### O "efeito travesseiro" e como resolver

O defeito mais típico de topo fino se chama *pillowing*, o "efeito travesseiro": o topo sai com ondulações e furinhos, como se o filamento tivesse afundado entre as linhas do preenchimento. As primeiras camadas sólidas do topo são depositadas sobre o preenchimento oco — sem apoio suficiente, elas afundam nos vazios e esfriam deformadas, e cada camada seguinte copia um pouco da deformação da anterior.

A correção é quase sempre a mesma, nesta ordem:

1. **Aumente o número de camadas de topo** — de 3 para 5 ou 6.
2. **Aumente a densidade do preenchimento** — de 15% para 20% ou 25%. Com menos vazios por baixo, o topo tem mais apoio.
3. **Confira o resfriamento.** Com ventilação fraca, o filamento fica mole por mais tempo e afunda mais. Em PLA, o ventilador deve estar ligado nas camadas de topo.
4. **Baixe um pouco a velocidade das camadas de topo.**

> **Atenção:** aumentar as camadas de topo sem aumentar o preenchimento resolve o sintoma, mas a peça continua oca por dentro. Se o topo vai receber peso, aumente os dois — topo e preenchimento trabalham juntos.

### Padrões de topo e base: quando cada um ajuda

O Bambu Studio oferece vários padrões para as camadas sólidas — *Top surface pattern* e *Bottom surface pattern*:

- **Monotonic (padrão):** as linhas seguem sempre a mesma direção. O mais uniforme; use como padrão.
- **Monotonic line:** parecido com o monotonic, mas evita pequenos deslocamentos. Na prática, o resultado visual é quase igual.
- **Concentric:** as linhas seguem o contorno da peça, em anéis concêntricos. Fica bonito em peças redondas — um botão, uma tampa circular, uma base de vaso. Em peças retangulares, o centro pode ficar com um pequeno vazio ou sobreposição.
- **Hilbert curve, Archimedean chords e Octagram spiral:** padrões decorativos — curvas contínuas, espirais, efeito de estrela. Deixam o topo bonito e escondem pequenas imperfeições, mas são mais lentos que o monotonic. Use quando o topo é parte do visual da peça, não como padrão de trabalho.

A regra é simples: **monotonic para tudo, concentric para peças redondas, e os padrões decorativos quando o topo é vitrine**. Nenhum deles muda a resistência de forma relevante. O padrão da **base** quase nunca é visto (é o fundo da peça), então deixe-o no monotonic.

[ILUSTRAÇÃO: topo de uma caixa impressa com o padrão monotonic à esquerda e com o padrão concentric à direita, mostrando a diferença visual entre os dois acabamentos]

## 4.7 Camadas adaptativas: fino onde precisa, grosso onde dá

Até aqui, a altura de camada era um valor único para a peça inteira. Mas nem toda parte da peça precisa da mesma resolução: as curvas suaves de uma miniatura pedem camada fina, enquanto as paredes verticais e retas da mesma peça aceitam camada grossa sem nenhuma perda visível. É para isso que existe a altura de camada adaptativa — *Adaptive layer height*.

> **Atenção:** camadas adaptativas afinam onde precisa e engrossam onde dá, mas não salvam um detalhe que a camada grossa já apagou na base. O detalhe precisa existir no modelo e na camada que o imprime.


O fatiador analisa a geometria da peça e usa camadas finas onde a superfície é inclinada ou curva, e camadas grossas onde a superfície é vertical ou plana. O resultado é um acabamento próximo ao de uma impressão toda em camada fina, com um tempo bem mais próximo ao de uma impressão em camada grossa. Em peças que misturam muita curva e muita parte reta, a economia de tempo fica em torno de 20% a 40% em relação a imprimir tudo fino.

### Como ativar no Bambu Studio

A altura adaptativa não é um campo do perfil de processo — ela é aplicada **depois do fatiamento**, na aba *Preview*:

1. Fatie a peça normalmente, com a altura de camada base (por exemplo, 0,20 mm).
2. Vá para a aba *Preview* e procure o botão *Adaptive layer height*.
3. O programa mostra um gráfico da altura de cada camada. Ajuste a força da adaptação e suavize as transições.
4. Clique para aplicar e fatie novamente. A prévia passa a mostrar camadas de alturas diferentes ao longo da peça.

Dois controles principais: a **altura mínima** (em torno de 0,08 mm a 0,12 mm, nas curvas) e a **altura máxima** (em torno de 0,24 mm a 0,28 mm, nas partes retas). A altura base vira o meio-termo. O controle de suavização (*smoothing*) evita saltos bruscos entre uma camada e a seguinte — sem ele, a transição de 0,12 mm para 0,28 mm pode deixar uma marca visível na lateral.

### Quando usar — e quando não usar

**Use camadas adaptativas quando:** a peça mistura curvas suaves e partes retas — miniatura, busto, vaso ou qualquer modelo orgânico (é onde a economia de tempo é maior); você quer acabamento fino, mas não pode pagar o tempo de imprimir tudo a 0,12 mm (uma peça de 6 horas pode cair para 4 horas com adaptação); a peça tem detalhes inclinados em ângulos suaves, como textos em superfícies curvas ou filetes decorativos.

**Não use quando:** a peça é toda reta e vertical — caixa, suporte, prateleira; a peça é pequena e a impressão já é rápida; a peça é funcional e precisa de resistência uniforme entre camadas; você está calibrando a impressora ou testando um filamento novo (na calibração, camada fixa, sempre).

> **Na prática:** camadas adaptativas são uma ferramenta de acabamento, não de resistência. Use em peças de exposição; deixe desligada em peças funcionais e em protótipos rápidos.

## 4.8 Qualidade vs. tempo: tabela prática de combinações

A tabela resume as combinações recomendadas para os quatro cenários mais comuns. Valores de partida para bico de 0,4 mm, PLA e PETG. O tempo relativo usa o perfil padrão (0,20 mm, 2 paredes, 15% de preenchimento) como referência: 100%.

> **Dica:** use a tabela de combinações desta seção para decidir antes de fatiar: compare o tempo relativo de 0,12 mm com o de 0,28 mm numa peça grande — a diferença costuma decidir sozinha.


| Perfil | Camada | Paredes | Topo / Base | Linha | Tempo rel. | Use para |
|---|---|---|---|---|---|---|
| Rascunho | 0,28 mm | 2 | 3 / 3 | 0,50 mm | ~65–75% | Protótipos, testes de encaixe, peças grandes e simples |
| Padrão | 0,20 mm | 2–3 | 4 / 3 | 0,42 mm | 100% | Uso geral: utilitários, suportes, caixas, brinquedos |
| Fino | 0,12–0,16 mm | 3 | 5 / 4 | 0,42 mm | ~140–170% | Peças à vista, presentes, miniaturas simples |
| Ultra | 0,08–0,12 mm | 3 | 6 / 4 | 0,38–0,40 mm | ~200–280% | Miniaturas detalhadas, peças de exposição, textos pequenos |

- **Rascunho não é "qualidade ruim".** É qualidade *suficiente* para o objetivo: testar se uma peça encaixa, se o tamanho está certo, se o modelo tem erro. Rascunho existe para você errar barato.
- **O perfil padrão resolve 80% dos casos.** Se você está em dúvida entre dois perfis, escolha o padrão.
- **O perfil ultra é exceção, não rotina.** Reserve para peças em que o detalhe é o produto.

**Exemplo — suporte de celular em PLA:** perfil Padrão: camada 0,20 mm, 3 paredes, topo 4 / base 3, linha 0,42 mm. Se for só um teste de encaixe, use o Rascunho: 0,28 mm, 2 paredes — pronto em ~70% do tempo.

### Como montar o seu próprio perfil

Salve qualquer combinação com um nome seu:

1. Escolha um perfil pronto próximo do que você quer e clique no ícone de edição ao lado do nome.
2. Ajuste os valores na aba *Quality*.
3. Clique em *Save* e dê um nome descritivo — por exemplo, "0,16 mm — 3 paredes — uso diário".
4. O perfil salvo aparece na lista de processos e pode ser reutilizado em qualquer peça.

Dê nomes que digam o que o perfil faz, não nomes genéricos como "Meu perfil 1". Anote qual perfil usou em cada peça importante: quando uma peça sair perfeita, você vai querer repetir a combinação exata.

![Lista de perfis de processo do Bambu Studio: o perfil atual (0.20mm Standard) e as opções do sistema, de 0.08mm Extra Fine a 0.28mm Extra Draft](imagens/cap-04-06.png)

## 4.9 Defeitos típicos de qualidade — e qual parâmetro ajustar primeiro

Quando uma peça sai com defeito, a tentação é mexer em tudo ao mesmo tempo. Não faça isso: mude **um parâmetro por vez**, imprima uma peça de teste pequena, e só então decida o próximo passo. O ajuste listado primeiro é o que resolve o problema na maioria dos casos.

### Degraus visíveis nas curvas (efeito escada)

**O que você vê:** superfícies inclinadas ou arredondadas com degraus marcados, como uma escada em miniatura. **Ajuste primeiro:** baixe a altura de camada (de 0,20 mm para 0,12 mm ou 0,16 mm) ou ative as camadas adaptativas (seção 4.7). Se a peça é toda curva, a camada fina resolve. Se só parte dela é curva, a adaptação resolve com menos tempo. **Se não resolver:** gire o modelo para a curva ficar mais vertical — isso reduz o efeito escada sem mudar nenhum parâmetro (Capítulo 5, seção 5.4).

### Linhas visíveis na lateral (banding)

**O que você vê:** listras horizontais regulares ao longo das paredes verticais, como anéis num tronco de árvore. **Ajuste primeiro:** confira se o problema é de fatiamento ou de mecânica. Linhas regulares em todas as peças indicam problema mecânico (fuso sujo, correia frouxa) — nenhum parâmetro do fatiador resolve. Se aparecem só em algumas peças, teste baixar a altura de camada e reduzir a velocidade da parede externa. Não confunda com o efeito escada: banding é em parede vertical e regular; efeito escada é em curva.

### Topo com furinhos ou ondulado (pillowing)

**O que você vê:** o topo da peça com pequenos buracos e ondulações, como um travesseiro mal costurado. **Ajuste primeiro:** aumente as camadas de topo (de 3 para 5 ou 6) — seção 4.6. **Depois:** suba o preenchimento (de 15% para 20% ou 25%) para dar mais apoio ao topo. **Por último:** confira o resfriamento das camadas de topo.

### Paredes finas sumindo ou ocas por dentro

**O que você vê:** na prévia, uma parede do modelo aparece vazia, com uma única linha, ou simplesmente não aparece. Na peça pronta, a parede é frágil ou tem buracos. **Ajuste primeiro:** confira se o gerador de paredes está em *Arachne* (seção 4.5). **Depois:** baixe a largura de linha (de 0,42 mm para 0,36 mm ou 0,38 mm) para caber mais linhas na espessura da parede. **Se nada resolver:** o problema está no modelo — a parede é fina demais para o bico de 0,4 mm. Engrosse a parede na modelagem ou escale a peça.

### Superfície do topo áspera ou com marcas de bico

**O que você vê:** o topo com riscos, marcas de arraste do bico ou textura áspera, mesmo com camadas suficientes. **Ajuste primeiro:** troque o padrão de topo para *Monotonic* (seção 4.6) — padrões como *Concentric* e *Hilbert* deixam marcas de mudança de direção mais visíveis. **Depois:** baixe a velocidade das camadas de topo e confira se o *ironing* (alisamento — passar o bico quente sobre o topo já impresso, sem extrudir) está disponível no seu perfil. Custa tempo, mas deixa o topo visivelmente mais liso; use em peças de exposição.

### Costura visível (seam)

**O que você vê:** uma linha vertical de pequenas marcas ao longo da lateral da peça, onde cada camada começa e termina. **Ajuste primeiro:** a costura é inevitável — toda camada começa em algum lugar — mas dá para escondê-la. O campo *Seam position* controla onde ela fica: *Aligned* (num só lugar), *Rear* (atrás da peça) ou *Random* (espalhada pela peça). Para peças de exposição, *Rear* ou *Aligned* num canto escondido é o melhor. Para peças funcionais, *Random* distribui o defeito e evita um ponto fraco alinhado.

> **Regra de ouro da correção de defeitos:** um parâmetro por vez, uma peça de teste pequena por vez. Quem muda cinco coisas de uma vez nunca sabe qual delas resolveu — e quando o defeito volta, não sabe o que desfazer.

## 4.10 Checklist de qualidade antes de imprimir

Antes de apertar *Slice* e enviar uma peça importante, passe por esta lista:

- [ ] Altura de camada: fina para curvas e exposição; grossa para peças retas e funcionais.
- [ ] Primeira camada em 0,20 mm (ou no valor que você testou e aprovou)?
- [ ] Paredes: 2 para decorativo, 3 para uso diário, 4 ou mais para esforço.
- [ ] Gerador de paredes em *Arachne*?
- [ ] Ordem das paredes em *Inner/Outer* (o padrão)?
- [ ] Topo com espessura suficiente (em torno de 0,8 mm a 1,0 mm de material sólido)?
- [ ] Padrão de topo *Monotonic* — ou outro, por decisão consciente?
- [ ] Costura (*Seam position*) num lugar escondido?
- [ ] Prévia conferida — primeira camada, paredes finas, topo fechado?
- [ ] Camadas adaptativas consideradas, se a peça mistura curvas e retas e vai ficar à vista?

Se alguma for "não", volte na seção correspondente antes de imprimir — é mais barato que reimprimir.

## 4.11 Erros comuns (e como evitar)

**"Baixei a camada para 0,08 mm e a peça ficou igual."** Em paredes verticais e superfícies planas, a diferença entre 0,20 mm e 0,08 mm é quase invisível — a camada fina só aparece nas curvas. Se a sua peça é reta, você pagou o tempo extra sem ganhar nada.

**"Aumentei as paredes para 6 e a peça continua quebrando."** Paredes resolvem fragilidade de casca, não fragilidade entre camadas. Se a peça quebra sempre no mesmo lugar, entre duas camadas, o problema é adesão entre camadas — ou orientação (Capítulo 5, seção 5.4). Mais paredes não colam camadas.

**"Copiei os parâmetros de um vídeo e ficou pior."** Os parâmetros de outra pessoa foram calibrados para a impressora, o filamento e a peça dela. Use-os como ponto de partida, nunca como verdade final.

**"Mudei cinco coisas e agora não sei o que deu certo."** Volte ao perfil *Standard*, imprima uma peça de teste e recomece os ajustes um a um (seção 4.9).

## 4.12 Glossário rápido do capítulo

- **Altura de camada (Layer height):** espessura de cada fatia. Controla acabamento e tempo.
- **Primeira camada (Initial layer height):** a camada em contato com a mesa — mais grossa que as demais.
- **Largura de linha (Line width):** largura de cada linha de filamento. Em torno de 0,42 mm para bico de 0,4 mm.
- **Parede (Wall loop):** cada contorno sólido ao redor da camada.
- **Parede externa (Outer wall):** a linha mais de fora, a superfície visível. É impressa mais devagar.
- **Arachne:** gerador de paredes que varia a largura da linha para preencher a espessura da parede.
- **Topo e base (Top/Bottom shell):** as camadas sólidas que fecham a peça por cima e por baixo.
- **Pillowing:** defeito do topo fino — ondulações e furinhos porque o topo afundou sobre o preenchimento.
- **Monotonic:** padrão de topo/base em que as linhas seguem sempre a mesma direção.
- **Camadas adaptativas (Adaptive layer height):** altura de camada que varia ao longo da peça — fina nas curvas, grossa nas retas.
- **Costura (Seam):** o ponto onde cada camada começa e termina.
- **Efeito escada:** degraus visíveis em superfícies curvas.

## 4.13 O que vem a seguir

Você já sabe controlar o acabamento: altura de camada, paredes, topo e base. Mas uma peça bonita por fora pode ser fraca por dentro — e é disso que trata o **Capítulo 5**: preenchimento, paredes como estrutura e, principalmente, a orientação da peça na mesa — o ajuste que mais muda a resistência de uma peça funcional, e que não custa um minuto a mais de impressão.

---

# Capítulo 5 — Resistência: preenchimento, paredes e orientação da peça

> **Sobre os nomes dos menus:** como no capítulo anterior, os nomes de
> menus, botões e abas do programa aparecem em inglês, como eles vêm
> no Bambu Studio original — *Prepare*, *Preview*, *Slice*, *Strength*,
> *Quality* e assim por diante. Dependendo do idioma configurado no
> seu programa, eles podem aparecer traduzidos para o português. O
> lugar de cada configuração é o mesmo; só o rótulo muda.

No Capítulo 4, você deixou a peça bonita por fora. Agora é a hora de deixá-la forte por dentro — forte onde precisa ser. Resistência não é "encher tudo de filamento": uma peça com 100% de preenchimento e 2 paredes pode ser mais fraca que a mesma peça com 20% de preenchimento e 5 paredes. E a mesma peça, deitada ou em pé, pode aguentar o dobro — ou a metade — do esforço.

Três fatores decidem a resistência: **o preenchimento** (a estrutura interna), **as paredes** (a casca) e **a orientação** (a direção das camadas em relação ao esforço). A orientação é o mais poderoso e o mais barato: não custa tempo nem filamento, só um giro do modelo.

Os ajustes deste capítulo ficam na aba *Strength* do perfil de processo (na lateral da aba *Prepare*) — exceto a orientação, feita nas ferramentas de mover e girar o modelo. Todos os valores aqui são **faixas aproximadas**, para bico de 0,4 mm e PLA/PETG. Teste com peças reais.

## 5.1 Preenchimento: o que é, e o que a densidade muda

**O que é:** o preenchimento — *infill*, ou *sparse infill* no Bambu Studio — é a estrutura interna da peça: o padrão que o fatiador desenha dentro da casca de paredes, para sustentar o topo sem enchê-la de filamento. A densidade (*Infill density*) é a porcentagem do volume interno ocupada por material: 0% é oca, 100% é maciça.

> **Exemplo:** 15% de preenchimento com *Gyroid* para peça decorativa; 20% a 30% para peça funcional. Acima de 30%, o ganho de resistência por grama cai muito — e o tempo e o gasto sobem.


**Valor inicial:** **15%**, o padrão do Bambu Studio. Basta para a imensa maioria das peças — decorativas, utilitários leves, protótipos. Nessa faixa, o preenchimento serve principalmente para sustentar o topo: sem ele, as camadas de topo afundam nos vazios (*pillowing*, Capítulo 4, seção 4.6).

![Preenchimento (Sparse infill) na aba Strength: densidade de 15% e padrão Grid — os dois campos que mais mudam a resistência e o gasto](imagens/cap-05-04.png)

### O que muda quando a densidade sobe

A relação entre densidade e resistência **não é linear**. De 0% para 15%, o salto de rigidez é grande. De 15% para 30%, o ganho é visível, mas menor. De 50% para 100%, o gasto de filamento e o tempo quase dobram, por um ganho pequeno — em torno de 10% a 20%, e às vezes nada, porque o ponto fraco já não é o miolo, e sim a adesão entre as camadas.

A regra prática: **o preenchimento sustenta; as paredes resistem**. As paredes — linhas contínuas de filamento — são o que realmente aguenta tração e flexão. Para deixar uma peça mais forte, aumente primeiro as paredes (seção 5.3) — e só depois o preenchimento.

### Densidade recomendada por uso

- **0% — peça oca.** Só para peças que são pura casca: vaso, tubo, decorativa. Com 0%, o topo precisa de mais camadas sólidas para não afundar — e peças ocas são frágeis a impacto.
- **10% a 15% — o padrão.** Decorativas, organizadores, protótipos, brinquedos. Melhor custo-benefício.
- **20% a 30% — uso diário com esforço moderado.** Suportes, ganchos, peças manuseadas com frequência, caixas que levam peso.
- **40% a 60% — peças funcionais.** Esforço real: suportes de monitor, peças de reposição, conectores, engrenagens sob carga. Aqui o padrão (seção 5.2) passa a fazer diferença.
- **80% a 100% — casos especiais.** Quase nunca é a resposta certa (seção 5.7). Reserve para peças muito pequenas e muito solicitadas, sem espaço para paredes suficientes, ou para furar ou rosquear depois.

> **Na prática:** em dúvida entre 15% e 30%, escolha 20% e aumente uma parede. Na maioria das peças, isso entrega mais resistência que 30% com 2 paredes — e gasta menos filamento.

**Exemplo:** um cubo de 25 mm, camada de 0,2 mm, 2 paredes e 15% de preenchimento — um organizador leve, pronto em pouco tempo. O mesmo cubo com 4 paredes e 30% vira uma peça de uso diário: bem mais rígido, com pouca diferença de tempo.

![Prévia com preenchimento Grid a 15% (padrão), 30% e 60% — a grade interna fica visivelmente mais densa](imagens/cap-05-01.png)

## 5.2 Padrões de preenchimento: quando cada um é o certo

A densidade diz *quanto* material há por dentro; o padrão (*Infill pattern*) diz *como* ele está organizado. O Bambu Studio oferece mais de uma dezena de padrões — na prática, quatro ou cinco.

> **Atenção:** *Lightning* é só para peça decorativa: ele sustenta o topo e nada mais. Peça que sofre esforço com *Lightning* quebra por dentro, sem avisar.


### Grid — o padrão de trabalho

- **O que é:** linhas retas cruzadas em duas direções, formando quadrados. O padrão padrão do Bambu Studio.
- **Quando usar:** para quase tudo. Rápido e forte em compressão vertical (o esforço "de cima para baixo", o mais comum).
- **Ponto fraco:** flexão lateral.

### Gyroid — o mais resistente em todas as direções

- **O que é:** curvas contínuas e onduladas, sem linhas retas. O mais isotrópico dos padrões comuns — resiste quase igual em todas as direções — e o mais resistente a impactos, porque as curvas distribuem o esforço.
- **Quando usar:** peças funcionais sob esforço em direções variadas.
- **Preço:** a impressão fica em torno de 10% a 20% mais lenta no preenchimento.

### Honeycomb — forte, bonito e lento

- **O que é:** hexágonos inspirados nas abelhas. Muito resistente para o peso, especialmente em compressão, e bonito quando a peça é translúcida.
- **Quando usar:** quando quiser o visual de colmeia.
- **Ponto fraco:** a impressão fica visivelmente mais lenta — para resistência, o gyroid costuma ser melhor pelo mesmo tempo.

### Lightning — o mínimo para sustentar o topo

- **O que é:** em vez de preencher o volume inteiro, desenha apenas as ramificações necessárias para sustentar o topo. Usa muito pouco filamento (o equivalente a 5% a 10% de densidade, mesmo com a densidade configurada mais alta) e imprime muito rápido.
- **Quando usar:** peças decorativas grandes, em que o único trabalho do preenchimento é segurar o topo.
- **Nunca use em peças funcionais:** por dentro, a peça é praticamente oca — a resistência lateral é quase nula.

### Cubic, Triangles e os demais

- **Cubic:** cubos empilhados em três dimensões. Bom em compressão e melhor que o grid em esforços laterais — meio-termo entre grid e gyroid.
- **Triangles:** triângulos que se repetem. Forte em compressão e em cisalhamento (esforço de "tesoura"). Um pouco mais lento que o grid.
- **Concentric e Rectilinear:** linhas paralelas ou concêntricas. Rápidos, mas fracos — as linhas não se cruzam, então a estrutura não se sustenta sozinha. Servem para rascunhos rápidos.
- **Support cubic e Adaptive cubic:** a densidade varia ao longo da altura — mais densa onde há mais esforço (perto da base ou sob o topo) e mais leve no meio. Vale testar em peças grandes e altas.

### Tabela rápida de padrões

| Padrão | Velocidade | Resistência | Melhor uso |
|---|---|---|---|
| Grid | Rápido | Boa (vertical) | Padrão para quase tudo |
| Gyroid | Médio | Melhor (todas as direções) | Peças funcionais sob esforço |
| Honeycomb | Lento | Boa (compressão) | Visual de colmeia, compressão |
| Lightning | Muito rápido | Mínima | Peças decorativas grandes |
| Cubic | Médio | Boa | Meio-termo entre grid e gyroid |
| Triangles | Médio | Boa (cisalhamento) | Esforço lateral e de tesoura |
| Adaptive cubic | Médio | Boa onde importa | Peças grandes e altas |

> **Atenção:** nenhum padrão de preenchimento compensa uma orientação ruim (seção 5.4). Um gyroid a 40% na direção errada continua mais fraco que um grid a 15% na direção certa. Escolha a orientação primeiro; o padrão vem depois.

**Exemplo:** uma caixa de 60 × 60 × 40 mm, camada de 0,2 mm: com grid a 15%, imprime rápido e aguenta o uso do dia a dia. Como suporte de um objeto pesado, pede gyroid a 30% — mais lenta, mas resistente em todas as direções.

## 5.3 Paredes: a principal fonte de resistência

**O que são:** cada parede é uma linha contínua de filamento, depositada sem interrupção ao redor da peça. O preenchimento é uma rede de linhas curtas que se cruzam — e cada cruzamento é um ponto de fraqueza. **As paredes são a estrutura principal da peça**: quando você dobra uma peça, o que resiste são as paredes externas, em tração de um lado e compressão do outro. O preenchimento só impede que essas faces afundem uma em direção à outra.

> **Dica:** uma parede a mais vale mais que 10% de preenchimento a mais. A resistência vem principalmente das paredes — é por isso que o Capítulo 12 corta preenchimento antes de cortar parede.


**Os números:** numa peça típica, passar de 2 para 4 paredes aumenta a resistência à flexão em torno de 50% a 80%, enquanto dobrar o preenchimento de 15% para 30% aumenta em torno de 10% a 20%. E o custo é parecido — as paredes extras gastam menos filamento que o preenchimento extra numa peça grande, porque as paredes só existem no contorno.

### A regra de ouro: paredes primeiro, preenchimento depois

Quando uma peça funcional quebra ou flexiona demais, siga esta ordem:

1. **Aumente as paredes** — de 2 para 3, de 3 para 4, de 4 para 5. Cada parede a mais é o ajuste de resistência com melhor custo-benefício do fatiador.
2. **Só então aumente o preenchimento** — de 15% para 25% ou 30%, de preferência com gyroid ou cubic.
3. **Se ainda não bastar, mude a orientação** (seção 5.4) ou o material (Capítulo 7) — ou redesenhe a peça com mais espessura.

Inverter a ordem — subir o preenchimento para 60% mantendo 2 paredes — é o erro mais comum de quem está começando: a peça fica pesada, cara e lenta, e continua quebrando no mesmo lugar, porque o ponto fraco era a casca fina, não o miolo oco.

### Quantas paredes para cada uso

- **2 paredes:** decorativo e protótipos. Não serve para peça funcional.
- **3 paredes:** mínimo para uso diário.
- **4 paredes:** ponto de partida para esforço real: suportes, ganchos, dobradiças, peças de reposição.
- **5 a 6 paredes:** peças pequenas e muito solicitadas, ou peças em que a parede é quase toda a peça — tubo fino, gancho, encaixe de precisão. Nessa faixa, a peça pode ficar praticamente sólida só de paredes.
- **Acima de 6 paredes:** raramente vale a pena. Se 6 paredes não bastam, o problema provavelmente é a orientação ou o projeto da peça — não o número de paredes.

### Paredes e a espessura da peça

Com bico de 0,4 mm, cada parede tem em torno de 0,42 mm. Uma peça com 4 paredes tem uma casca de em torno de 1,7 mm de cada lado. Se a peça inteira tem só 3 mm de espessura, as paredes dos dois lados se encontram no meio — e a peça sai praticamente sólida, não importa o preenchimento configurado. Em peças finas, aumentar o preenchimento não muda nada: não há volume interno para preencher.

**Exemplo:** uma presilha de 3 mm de espessura, camada de 0,2 mm: com 2 paredes e 30% de preenchimento, o miolo é quase inexistente e a peça quebra na base. Com 4 paredes e 15%, a casca ocupa quase toda a espessura — e a presilha aguenta o uso diário.

## 5.4 Orientação da peça e anisotropia: o ajuste grátis mais poderoso

**O que é:** uma peça impressa em 3D **não tem a mesma resistência em todas as direções** — ela é forte ao longo das camadas e fraca entre as camadas. Esse comportamento tem nome: **anisotropia**.

> **Dica:** a orientação é o ajuste grátis mais poderoso do guia: girar a peça não custa filamento nem tempo, e pode dobrar a resistência ou eliminar o suporte. Gire antes de subir parede ou preenchimento.


**Por quê:** dentro de uma camada, o filamento é uma linha contínua e fundida. Entre duas camadas, há apenas uma interface — uma "cola" entre o filamento quente que acabou de sair do bico e a camada já fria de baixo. Essa interface é sempre o ponto mais fraco da peça. Na prática, uma peça de PLA pode ser de 30% a 50% mais fraca quando puxada perpendicularmente às camadas do que quando puxada ao longo delas. Em ABS e PETG, a diferença pode ser maior.

### O que isso significa na prática

Um gancho impresso em pé tem as camadas horizontais, e o esforço de puxar o gancho para baixo age exatamente na direção que separa as camadas — a direção fraca. O mesmo gancho deitado tem as camadas na vertical, e o esforço age ao longo das linhas de filamento — a direção forte. A diferença pode ser o gancho quebrar com 5 kg ou aguentar 15 kg. Só mudou a orientação.

A regra é simples: **o esforço principal deve agir ao longo das camadas, nunca atravessando elas**. Imagine a peça quebrando — ela vai quebrar entre duas camadas. Oriente a peça de forma que a linha de quebra não seja a linha do esforço.

### Como decidir a orientação

Antes de fatiar uma peça funcional, pergunte:

1. **De onde vem o esforço?** Um gancho é puxado para baixo; um suporte de prateleira, empurrado para baixo e para fora; uma dobradiça, torcida.
2. **Onde a peça pode quebrar?** Procure a seção mais fina, o "pescoço" da peça — é ali que ela vai falhar. Se a linha de quebra passa entre duas camadas, gire a peça.
3. **O que a orientação custa?** Girar a peça pode exigir suportes (Capítulo 6) ou piorar o acabamento de uma face visível. Em peças funcionais, a resistência geralmente vale mais que o acabamento.

### Casos típicos

- **Peças longas e finas (barras, hastes, alavancas):** imprima deitadas, com o comprimento na horizontal. Em pé, a peça é uma pilha de camadas finas esperando para ser partida ao meio.
- **Peças com furo para parafuso:** o furo deve ficar com o eixo na horizontal (o parafuso entra de lado), para que o esforço do parafuso não separe as camadas ao redor do furo. Furo vertical concentra o esforço entre camadas.
- **Peças que vão ser apertadas (porcas, braçadeiras):** a força de aperto comprime as camadas umas contra as outras — e compressão entre camadas é o esforço que a impressão 3D aguenta melhor. Peças de aperto funcionam bem em quase qualquer orientação.
- **Peças com dobradiça:** o eixo da dobradiça deve ficar paralelo às camadas, nunca perpendicular a elas. Com o pino na vertical, as camadas atravessam o pino — e ele parte no primeiro uso.

> **Na prática:** antes de imprimir uma peça funcional, segure o modelo na tela e pergunte: "se eu puxar aqui, onde ela quebra?" Se a resposta for "entre duas camadas", gire o modelo. Esse teste de cinco segundos vale mais que qualquer tabela de preenchimento.

[ILUSTRAÇÃO: mesmo gancho impresso em duas orientações — em pé, com as camadas horizontais atravessando o pescoço do gancho, e deitado, com as camadas na vertical — e uma seta indicando a direção do esforço em cada caso]

## 5.5 Como orientar peças com esforço mecânico

A regra da seção anterior aplicada aos quatro casos que mais aparecem no grupo Impressão 3D Brasil: parafusos, ganchos, dobradiças e flexão repetida. Em todos, o princípio é o mesmo — o esforço ao longo das camadas.

### Parafusos e furações

O furo concentra o esforço ao redor dele, e o parafuso, ao ser apertado, empurra as paredes do furo para fora.

- **Imprima o furo com o eixo na horizontal** sempre que possível. O esforço do parafuso age ao longo das camadas, e as paredes ao redor do furo trabalham em conjunto.
- **Deixe material ao redor do furo:** pelo menos em torno de 3 mm a 4 mm de material sólido — menos que isso, e o parafuso rasga a peça ao ser apertado. Se o modelo não tem essa espessura, aumente as paredes na região (seção 5.8) ou redesenhe o modelo.
- **Furos pequenos saem menores que o modelo.** Um furo de 3 mm pode sair com 2,7 mm a 2,8 mm, porque o filamento contrai e o bico arredonda as bordas. Modele o furo em torno de 0,2 mm a 0,3 mm maior que o parafuso — ou fure a peça depois, com uma broca.
- **Roscas impressas funcionam — com limites.** Acima de M8 imprimem bem e aguentam uso leve; M3 e M4 saem frágeis e com folga. Para uso sério, use inserto metálico (cilindro de latão com rosca interna, instalado a quente com ferro de solda): aceita parafuso de verdade, apertado e desapertado muitas vezes.

### Ganchos

Imprima o gancho **deitado**, com a abertura para cima e as camadas na vertical. O peso pendurado puxa ao longo das linhas de filamento, e o pescoço trabalha em tração ao longo da camada, não entre camadas. Use 4 a 5 paredes e 30% a 40% gyroid. Um gancho assim, em PLA, aguenta alguns quilos; o mesmo gancho em pé, com 2 paredes, quebra com menos de 1 kg. Se o gancho precisa ser impresso em pé (parte de uma peça maior que não pode ser girada), reforce o pescoço no modelo ou com um modificador (seção 5.8).

### Dobradiças

O pino é o ponto crítico.

- **O eixo do pino deve ficar paralelo às camadas.** Se o pino fica na horizontal, é uma pilha de discos empilhados — e parte no primeiro movimento. Gire a peça para que o pino fique na vertical, ou imprima o pino separado, deitado, e monte depois.
- **Deixe folga** entre o pino e o furo — em torno de 0,2 mm a 0,3 mm de cada lado — ou a dobradiça sai grudada e não gira.
- **Para uso frequente, prefira pino metálico.** Um pedaço de arame ou um parafuso no lugar do pino impresso dura muito mais.

### Peças que flexionam repetidamente (presilhas, travas, clips)

Presilhas e clips flexionam toda vez que são usados — e cada flexão abre um pouquinho a interface entre as camadas.

- **A direção da flexão deve ser paralela às camadas.** Uma presilha que flexiona para os lados deve ser impressa com as camadas na vertical, para que a flexão dobre as linhas de filamento em vez de separar as camadas.
- **Use material tenaz.** PLA é rígido e quebra com flexão repetida. PETG flexiona mais antes de quebrar e é a escolha usual para presilhas. TPU, quando a peça pode ser flexível, é ainda melhor.
- **Modele a presilha mais grossa na base e mais fina na ponta.** A flexão se concentra na base; é ali que precisa de material.

**Exemplo:** uma presilha de PETG, camada de 0,2 mm, 4 paredes, 25% gyroid, impressa com as camadas na vertical — a flexão dobra o filamento, não separa as camadas. A mesma presilha em PLA, impressa em pé, quebra na base depois de poucos usos.

## 5.6 Espessura mínima para peças funcionais

Uma peça funcional precisa de uma espessura mínima para ter onde colocar paredes e preenchimento. Abaixo dessa espessura, não há ajuste de fatiador que salve — o problema está no modelo.

> **Exemplo:** peça funcional fina precisa de pelo menos 3 paredes para ter corpo. Com 2 paredes e 1 mm de espessura, a peça é quase só casca — e casca fina dobra.


A conta é simples: com bico de 0,4 mm, cada parede tem em torno de 0,42 mm. Uma parede de peça com 2 paredes de cada lado tem em torno de 1,7 mm de material sólido (0,84 mm de cada lado) e o resto é preenchimento.

| Parte da peça | Espessura mínima | Recomendado |
|---|---|---|
| Parede de peça decorativa | ~0,8 mm (2 linhas) | 1,2 mm |
| Parede de peça de uso diário | ~1,2 mm | 1,6–2,0 mm |
| Parede de peça funcional | ~2,0 mm | 2,4–3,2 mm |
| Base que recebe parafuso | ~3,0 mm | 4,0–5,0 mm |
| Pescoço de gancho ou presilha | ~3,0 mm | 4,0–6,0 mm |
| Pino de dobradiça | ~4,0 mm de diâmetro | 5,0–6,0 mm |

Se você modela suas próprias peças, desenhe já com essas espessuras — é mais fácil engrossar no modelo do que tentar compensar no fatiador. Se baixou um modelo com paredes finas demais, as opções são: escalar a peça, engrossar a parede na modelagem, ou aceitar que a peça é decorativa e não funcional.

> **Atenção:** espessura mínima não é espessura ideal. Uma parede de 2,0 mm aguenta uso funcional — mas uma parede de 3,2 mm aguenta o mesmo uso com uma margem de segurança muito maior, por um custo pequeno de filamento. Em peças funcionais, prefira sobrar a faltar.

## 5.7 Quando usar 100% de preenchimento — e quando é desperdício

Uma peça com 100% de preenchimento é, de fato, mais resistente que a mesma peça com 30% ou 50% — mas o ganho é pequeno comparado ao custo: 100% usa em torno de 3 a 5 vezes mais filamento que 20%, leva muito mais tempo, e o ganho de resistência fica em torno de 10% a 30%. Como vimos na seção 5.3, o que limita a resistência geralmente não é o miolo, e sim as paredes e a adesão entre camadas: uma peça maciça com 2 paredes continua quebrando na casca.

> **Atenção:** 100% de preenchimento quase nunca vale: pesa, demora, gasta filamento e pode empenar a peça. Os casos em que vale estão nesta seção — fora deles, é desperdício.


Segundo problema: peças com 100% **sofrem mais com empenamento e tensões internas**. Cada camada maciça contrai ao esfriar e puxa as camadas de baixo — com muito material, essa força empena a peça, levanta os cantos da mesa e pode até trincá-la depois de pronta. Peças grandes com 100% às vezes saem piores que as mesmas peças com 40%.

### Quando 100% vale a pena

- **Peças muito pequenas e muito solicitadas** — um conector, um encaixe de precisão — em que não há espaço físico para 4 ou 5 paredes, e o preenchimento é a única estrutura que cabe.
- **Peças que serão furadas ou rosqueadas depois:** a broca ou o macho precisa de material maciço onde vai passar — com preenchimento parcial, a ferramenta encontra vazios.
- **Peças que precisam de peso** (um peso de porta, um contrapeso): aqui o objetivo nem é resistência — é massa.
- **Peças que vão ser lixadas ou cortadas:** com preenchimento parcial, o lixamento pode abrir os vazios internos.

### Quando 100% é desperdício

- **Peças grandes:** o custo de filamento e tempo explode, e o ganho é mínimo. Uma peça grande com 40% de gyroid e 4 paredes é mais resistente, na prática, que a mesma peça com 100% e 2 paredes — e usa menos da metade do filamento.
- **Peças decorativas.** Não há esforço para resistir; 100% só gasta filamento.
- **Peças que quebram entre camadas:** se o modo de falha é a separação entre camadas, mais preenchimento não ajuda em nada — o que ajuda é a orientação (seção 5.4).

> **Regra prática:** antes de subir para 100%, pergunte: "o que vai falhar primeiro nesta peça — o miolo ou a casca?" Se a resposta for a casca (o que acontece na maioria dos casos), aumente as paredes e deixe o preenchimento em 30% a 40%. Só vá para 100% quando a resposta for claramente o miolo.

## 5.8 Reforços localizados: mais paredes só onde precisa

Nem toda a peça precisa da mesma resistência: um suporte de monitor precisa ser forte na base e no braço, mas a parte decorativa do meio pode ser leve. Imprimir a peça inteira com 5 paredes e 40% de preenchimento resolve a resistência — e desperdiça filamento e tempo nas partes que não precisam.

A solução são os **reforços localizados**: dizer ao fatiador que só uma parte da peça recebe mais paredes ou mais preenchimento.

### Modificadores (Modifier)

**O que é:** um volume — um cubo, um cilindro ou qualquer forma — que você coloca sobre a peça. Tudo o que estiver dentro desse volume usa configurações diferentes do resto.

**Como usar:**

1. Clique com o botão direito sobre o modelo e escolha *Add Modifier* (ou use o menu de modificadores na barra de ferramentas).
2. Escolha a forma — *Cube*, *Cylinder* ou outra — e posicione o volume sobre a região que precisa de reforço, ajustando o tamanho com as ferramentas de mover e escalar.
3. Com o modificador selecionado, mude os parâmetros dele: mais paredes (*Wall loops*), mais preenchimento (*Infill density*) ou outro padrão.

![Aba Objects com o cubo selecionado: embaixo, as configurações por objeto — é aqui que se ajusta o modificador selecionado, sem tocar no perfil global](imagens/cap-05-05.png)

4. Fatie e confira na aba *Preview*: a região do modificador aparece com a estrutura reforçada, e o resto da peça, normal.

**Exemplo:** a base de um suporte que será parafusada — um modificador em forma de cubo cobrindo só a base, com 5 paredes e 40% de preenchimento, enquanto o resto fica com 3 paredes e 15%. Peça forte onde importa, leve onde não importa — e com um tempo de impressão bem menor que o da peça toda reforçada.

### Altura de camada e paredes por faixa de altura (Height range modifier)

Uma variação do mesmo conceito é o modificador por faixa de altura: em vez de um volume 3D, você define uma faixa de altura (por exemplo, de 0 mm a 10 mm) e aplica configurações diferentes só naquela faixa. É útil quando o reforço é uma camada horizontal da peça — a base, por exemplo, ou a região onde um furo atravessa a peça. A lógica é a mesma; muda só a forma de selecionar a região.

### Quando o reforço localizado não basta

Os modificadores resolvem a resistência local, mas não um projeto fraco. Se a peça quebra sempre no mesmo lugar mesmo com o reforço, o problema pode ser o projeto: a seção é fina demais, o esforço está na direção errada ou o material não é o adequado. A solução é redesenhar — engrossar a seção crítica, mudar a orientação ou adicionar um filete (um arredondamento) no canto onde a trinca começa. Um filete de 1 mm a 2 mm num canto interno distribui o esforço e pode dobrar a vida útil da peça.

![Prévia do cubo com o modificador na base (40% e 5 paredes) e do topo sem ele (15% e 2 paredes) — o reforço aparece só onde o modificador cobre](imagens/cap-05-03.png)

## 5.9 Exemplos comparativos: a mesma peça, três configurações

A mesma peça — um suporte de prateleira em L, com cerca de 80 mm de altura, impresso em PLA, bico de 0,4 mm e camada de 0,20 mm — em três configurações diferentes. Os números de tempo e peso são aproximados: o que importa é a ordem de grandeza e a direção das diferenças, não o valor exato, que varia com o modelo e a impressora.

### Configuração A — leve e rápida (padrão)

- **Paredes:** 2 · **Preenchimento:** 15% grid · **Topo/base:** 4/3
- **Orientação:** em pé, como o modelo veio
- **Tempo:** em torno de 1 h 30 min · **Peso:** em torno de 35 g
- **Comportamento:** aguenta livros leves e objetos decorativos. Flexiona com carga moderada e quebra com facilidade se puxado para fora — a casca fina e as camadas atravessando o braço do L são o ponto fraco.
- **Use para:** protótipo, teste de encaixe, prateleira decorativa com carga leve.

### Configuração B — uso diário (recomendada)

- **Paredes:** 4 · **Preenchimento:** 25% gyroid · **Topo/base:** 5/4
- **Orientação:** deitado, com o braço do L na horizontal
- **Tempo:** em torno de 2 h 15 min · **Peso:** em torno de 55 g
- **Comportamento:** aguenta livros e objetos de uso diário sem flexionar. A orientação deitada coloca o esforço ao longo das camadas, as 4 paredes dão rigidez ao braço e o gyroid distribui o esforço. É o melhor custo-benefício: em torno de 50% mais tempo que a configuração A, para uma resistência várias vezes maior.
- **Use para:** prateleira de uso real, suporte de objetos do dia a dia, peças funcionais em geral.

### Configuração C — máxima resistência (força bruta)

- **Paredes:** 5 · **Preenchimento:** 60% gyroid · **Topo/base:** 6/5
- **Orientação:** deitado, com o braço do L na horizontal
- **Tempo:** em torno de 3 h 30 min · **Peso:** em torno de 95 g
- **Comportamento:** aguenta cargas pesadas e impactos moderados. A diferença em relação à configuração B é real, mas modesta — em torno de 20% a 30% a mais de resistência, por mais que o dobro do tempo e quase o dobro do peso.
- **Use para:** peças que sustentam peso de verdade, suportes de equipamentos, peças de reposição sob carga.

### O que os três exemplos ensinam

- **A orientação vale mais que o preenchimento.** A diferença entre A e B vem tanto da orientação quanto das paredes — e a orientação não custou um minuto a mais.
- **O salto de A para B é maior que o salto de B para C.** Dobrar o preenchimento de 25% para 60% e subir uma parede dá um ganho pequeno, por um custo grande (a lei dos retornos decrescentes da seção 5.1, na prática).
- **A configuração certa depende do uso, não da peça.** O mesmo suporte, para três usos diferentes, pede três configurações diferentes. Pergunte sempre: o que essa peça vai aguentar, e por quanto tempo?

## 5.10 Checklist de resistência antes de imprimir

Antes de fatiar uma peça funcional, passe por esta lista:

- [ ] Qual é o esforço principal — e em que direção ele age?
- [ ] A orientação coloca o esforço ao longo das camadas, não atravessando elas?
- [ ] A peça tem paredes suficientes para o uso — 3 para uso diário, 4 ou mais para esforço real?
- [ ] O preenchimento combina com o uso — 15% decorativo, 20% a 30% uso diário, 40% a 60% funcional?
- [ ] O padrão de preenchimento é o certo — grid para o geral, gyroid para esforço em várias direções, lightning só para decorativo?
- [ ] As regiões críticas (furos, pescoços, bases) têm material suficiente ao redor — em torno de 3 mm a 4 mm no mínimo?
- [ ] Se só uma parte precisa de reforço, um modificador foi usado em vez de reforçar a peça inteira?
- [ ] A prévia na aba *Preview* foi conferida — paredes, furos e regiões de reforço?
- [ ] O material é o adequado para o esforço — PLA para peças rígidas e sem impacto, PETG para flexão e uso externo (Capítulo 7)?

Se todas as respostas forem "sim", fatie com confiança. Se alguma for "não", volte na seção correspondente — é mais barato que reimprimir uma peça quebrada.

## 5.11 Erros comuns (e como evitar)

**"Subi o preenchimento para 80% e a peça continua quebrando."**

O ponto fraco quase nunca é o miolo. Volte à sequência da seção 5.3: paredes primeiro, preenchimento depois, orientação sempre. Uma peça com 80% de preenchimento e 2 paredes quebra na casca — e a casca continua com 2 paredes.

**"Imprimi o gancho em pé porque era mais rápido, e ele quebrou."**

Em pé, o esforço atravessa as camadas — a direção fraca. Gire o modelo (seção 5.4): a orientação é grátis, e a resistência que ela dá não se compra com filamento.

**"A presilha quebrou na base depois de uma semana de uso."**

Flexão repetida é o pior esforço para a impressão 3D. Confira a orientação (a flexão deve ser paralela às camadas), o material (PLA quebra com flexão repetida; PETG aguenta mais) e o projeto (a base da presilha precisa ser mais grossa que a ponta).

**"O parafuso rasgou o furo ao apertar."**

Faltou material ao redor do furo (seção 5.5): menos de 3 mm a 4 mm não segura o aperto. Reforce a região com um modificador ou redesenhe o modelo — e considere um inserto metálico.

## 5.12 Glossário rápido do capítulo

- **Preenchimento (Infill / Sparse infill):** a estrutura interna da peça, definida em densidade (porcentagem) e padrão.
- **Densidade (Infill density):** a porcentagem do volume interno ocupada por material. Padrão: 15%.
- **Grid:** padrão de preenchimento em grade de linhas cruzadas. Rápido e forte em compressão vertical.
- **Gyroid:** padrão de curvas contínuas, resistente quase igual em todas as direções. O melhor para peças funcionais.
- **Honeycomb:** padrão de hexágonos (colmeia). Forte em compressão, lento de imprimir.
- **Lightning:** padrão que só sustenta o topo, com o mínimo de material. Só para peças decorativas.
- **Anisotropia:** a peça é mais forte ao longo das camadas e mais fraca entre elas.
- **Modificador (Modifier):** um volume colocado sobre a peça para aplicar configurações diferentes só naquela região.
- **Inserto metálico:** cilindro de latão com rosca interna, instalado a quente, para parafusos em peças impressas.
- **Filete:** arredondamento num canto interno, que distribui o esforço e evita trincas.

## 5.13 O que vem a seguir

Há peças que não podem ser impressas de uma vez: partes que ficam no ar e balanços que desafiam a gravidade. É disso que trata o **Capítulo 6**: suportes — quando usar, qual tipo escolher e como remover sem estragar a peça.

---

# Capítulo 6 — Suportes: normal, árvore e orgânico — quando usar cada um

> **Uma nota sobre os nomes:** neste capítulo, os menus, botões e abas do
> programa aparecem em inglês, exatamente como vêm no Bambu Studio
> (*Support*, *Tree*, *Normal*, *Organic*, *Speed* e assim por diante).
> Se o seu Bambu Studio estiver configurado em português, esses nomes
> podem aparecer traduzidos — a posição na tela e o funcionamento são os
> mesmos.

Toda peça impressa em 3D é construída camada por camada, de baixo para cima. O plástico derretido precisa de alguma coisa embaixo dele para se apoiar enquanto esfria. Quando uma parte da peça avança para o lado sem nada embaixo — um braço estendido, o teto de uma cavidade, a barriga de uma esfera — o filamento é depositado no ar: e filamento no ar cai, deforma ou vira uma bagunça de fios soltos.

É para isso que existem os suportes: estruturas temporárias, impressas junto com a peça, que sustentam essas partes durante a impressão e são removidas depois.

## 6.1 Por que suportes existem: o ângulo de balanço

Cada camada nova precisa estar apoiada em pelo menos parte da camada de baixo — como tijolos empilhados: cada tijolo pode avançar um pouquinho para o lado, mas se o avanço for grande demais, ele cai. Quando a parede da peça inclina para fora, cada camada avança um pouco em relação à anterior — e isso tem limite.

### A regra dos 45° (mais ou menos)

**A regra:** paredes inclinadas até cerca de 45° em relação à vertical costumam imprimir bem sem suporte, porque cada camada ainda se apoia em mais da metade da camada anterior. Acima disso, o balanço — em inglês, *overhang* — fica grande demais e o filamento começa a ceder.

**Na prática, o limite real varia entre 45° e 60°:**

- com camadas finas (em torno de 0,12 mm), cada avanço lateral é menor, então a peça aguenta inclinações maiores;
- o PLA esfria rápido e segura bem o balanço, enquanto o PETG fica mole por mais tempo e cede mais;
- ventilação forte ajuda o filamento a endurecer antes de ceder.

Ou seja: 45° não é uma lei da física, é uma referência segura. Entre 45° e 60°, vale testar com a sua impressora e o seu filamento — muita gente imprime paredes a 55° sem suporte nenhum e sem problema. Acima de 60°, quase sempre é preciso suporte, a não ser em balanços muito curtos.

### O que é um balanço, na prática

Nem todo avanço lateral é um problema. Há três situações bem diferentes:

- **Parede inclinada:** a superfície avança aos poucos, camada por camada. Até o limite do ângulo, imprime sem suporte.
- **Ponte (bridge):** o filamento atravessa um vão entre dois pontos de apoio, como uma ponte. Pontes curtas — até cerca de 10 a 20 mm, dependendo do material — imprimem bem sem suporte, porque o filamento é esticado entre os dois apoios e esfria no ar. Pontes longas caem no meio e precisam de suporte embaixo.
- **Ilha flutuante:** uma parte da peça que começa no ar, sem nenhuma ligação com o resto nas camadas de baixo. É o caso mais grave: sem suporte, o filamento é depositado sobre o nada e a impressão falha logo no começo. O teto de uma cavidade fechada, o queixo de uma miniatura, a ponta de um braço estendido — tudo isso é ilha flutuante.

O Bambu Studio detecta essas situações quando você ativa o suporte e mostra, na prévia, exatamente onde ele vai colocar material de apoio. Antes de imprimir, olhe as camadas na aba *Preview* e procure partes da peça flutuando sem nada embaixo.

> **Dica:** nem toda marca de suporte é defeito de configuração: uma superfície apoiada sobre suporte nunca fica tão lisa quanto uma superfície impressa sobre a mesa ou sobre a própria peça. Às vezes vale girar a peça para que a face mais visível fique para cima (sem suporte) e a face escondida fique para baixo (com suporte).

**Exemplo:** uma caixa de 60 × 60 × 40 mm, camada de 0,2 mm, com a tampa inclinada a 50° — imprime sem suporte, porque o avanço por camada é pequeno. A mesma caixa com uma saliência horizontal de 25 mm pede suporte: é uma ponte longa demais para se sustentar sozinha.

![Configurações de suporte na aba Support: suporte desligado, tipo Tree (auto) e ângulo de 30° — o suporte só aparece onde o balanço passa desse ângulo](imagens/cap-06-03.png)

## 6.2 Suporte normal: o clássico, para bases planas

**O que é:** o suporte *Normal* — chamado de *Grid* em alguns fatiadores e identificado no Bambu Studio pela opção *Normal (auto)* ou *Normal (manual)* — é o tipo mais antigo e mais previsível. Ele constrói uma espécie de andaime: colunas verticais com um padrão interno em grade (*grid*) ou em linhas (*lines*), subindo da mesa (ou da própria peça) até a superfície que precisa de apoio.

> **Dica:** suporte normal é o certo para base plana grande — uma saliência larga e reta. Para miniatura e detalhe, o árvore quase sempre ganha: menos material, menos pontos de contato, remoção mais limpa.


### Quando usar

O suporte normal brilha quando a área a sustentar é grande e plana:

- o teto de uma caixa ou de um compartimento interno;
- a base plana de uma peça que foi girada e ficou flutuando;
- superfícies horizontais extensas que precisam de apoio uniforme;
- peças técnicas, onde a precisão do apoio importa mais que o acabamento — porque o suporte normal sustenta a superfície inteira, sem deixar pontos sem apoio.

Ele também é a escolha certa quando a peça é pesada ou alta: as colunas são retas e o padrão interno é denso e regular, então o suporte normal aguenta peso sem entortar — coisa que um suporte fino em árvore pode não conseguir.

### Prós

- **Apoio uniforme:** a grade cobre toda a área sustentada, então a superfície apoiada sai mais plana e regular.
- **Estabilidade:** colunas retas e padrão em grade aguentam peças altas e pesadas sem balançar durante a impressão.
- **Previsível:** o que você vê na prévia é o que vai sair.

### Contras

- **Marca na peça:** o suporte normal deixa a marca mais visível dos três tipos — a superfície apoiada fica rugosa, com o desenho da grade impresso nela.
- **Gasto de material e tempo:** ele preenche a área inteira com colunas e grade, então consome mais filamento que o suporte em árvore na maioria dos casos.
- **Remoção trabalhosa:** em áreas grandes, o suporte gruda em muitos pontos ao mesmo tempo, e o risco de arrancar um pedaço da peça junto é maior.

### O padrão da grade (Support pattern)

Para a maioria das peças, *Grid* com densidade moderada resolve. Mude para *Snug* quando o suporte estiver marcando áreas vizinhas à superfície apoiada, e para *Lines* quando a prioridade for remover o suporte com facilidade e a área não for muito grande.

![Suporte Normal sob a esfera: a grade larga apoia a base da peça](imagens/cap-06-01.png)

## 6.3 Suporte em árvore: menos material, remoção fácil

**O que é:** o suporte em árvore — *Tree* no Bambu Studio — ergue um tronco fino a partir da mesa (ou da peça) e vai ramificando até tocar a superfície a sustentar em poucos pontos, como os galhos de uma árvore. Em vez de um andaime que preenche toda a área, só o caminho do tronco até os pontos de contato.

> **Exemplo:** miniatura com braço estendido é o caso clássico do suporte em árvore: ele cresce a partir de poucos pontos na mesa e ramifica até tocar a peça, como galhos — e solta em pedaços grandes na remoção.


### Quando é melhor que o normal

- **Peça orgânica ou arredondada** (miniaturas, bustos, estátuas, personagens): superfícies que não são planas, onde o suporte normal marcaria uma área enorme.
- **Apoio pontual** — um queixo, a ponta de um braço, a orelha de um animal: pontos pequenos que precisam de apoio, mas não de uma grade inteira embaixo.
- **Remoção fácil:** os galhos tocam a peça em poucos pontos, então o suporte costuma sair com um puxão, quase sem ferramenta.
- **Contornar a peça:** os galhos se curvam e passam por fora de partes já impressas, sem tocar nelas — algo que o suporte normal, sempre vertical, não faz.

Para a maioria das peças decorativas e miniaturas, o suporte em árvore é o ponto de partida. Para peças técnicas com bases planas grandes, o normal ainda ganha.

### Como ele economiza material

O suporte normal preenche o volume inteiro embaixo da área sustentada; o suporte em árvore preenche só o caminho do tronco até os pontos de contato. Em peças com balanços pequenos e espalhados, a diferença de filamento pode passar de 50% — e o tempo acompanha. Porém: se a área a sustentar for muito grande e plana, os galhos precisam se multiplicar tanto que a economia some — e a superfície apoiada fica com pontos sem apoio entre um galho e outro, deixando a face ondulada. Ele é ótimo para pontos, ruim para lajes.

### Prós e contras

**Prós:** menos filamento e impressão mais rápida na maioria das peças orgânicas; sai com muito mais facilidade (pontos de contato poucos e pequenos); deixa menos marca; contorna partes da peça sem encostar nelas.

**Contras:** sustenta mal superfícies planas e grandes (a face apoiada pode ficar ondulada entre os galhos); troncos muito altos e finos podem balançar ou vibrar; em peças pesadas, um único tronco pode não aguentar o peso e entortar — nesse caso, aumente a espessura do tronco ou volte ao suporte normal.

### Ajustes que importam no suporte em árvore

Dois ajustes fazem a maior diferença: o diâmetro do tronco (mais grosso = mais estável, mas gasta mais material) e o ângulo dos galhos (o padrão, em torno de 40° a 50°, funciona para a maioria dos casos). Para peças pequenas, o tronco padrão (em torno de 2 a 3 mm de diâmetro) costuma bastar; para peças altas, aumente um pouco.

> **Cuidado com tronco na peça:** por padrão, o suporte em árvore pode nascer sobre a própria peça, não só sobre a mesa — útil quando não há mesa embaixo do ponto de apoio, mas deixa marca onde o tronco nasceu. Se a peça tem uma face bonita que seria atingida, ative *Support on build plate only* e confira na prévia se todos os pontos continuam apoiados — se algum ficar sem apoio, é melhor aceitar o tronco na peça do que imprimir no ar.

## 6.4 Suporte orgânico: o árvore mais fino e preciso

**O que é:** o suporte *Organic* — também chamado de *Tree Slim* em outros fatiadores — é uma evolução do suporte em árvore: a mesma ideia (tronco que ramifica até os pontos de apoio), mas os galhos são mais finos, mais numerosos e se ramificam mais perto da superfície, tocando a peça em pontos ainda menores e mais distribuídos.

### Diferenças para o suporte em árvore

- **Pontos de contato menores:** onde o *Tree* toca com um galho de alguns milímetros, o *Organic* toca com pontas finas, quase como agulhas — a marca é menor e mais fácil de lixar.
- **Mais ramificações:** em vez de poucos galhos grossos, muitos galhinhos finos — o apoio se distribui por mais pontos e a face apoiada fica menos ondulada que no *Tree* comum.
- **Menos material ainda:** galhos finos significam menos filamento — em miniaturas, a economia em relação ao *Tree* aparece no tempo estimado.
- **Remoção ainda mais fácil:** os pontos de contato finos se rompem com pouca força — em muitos casos, o suporte orgânico sai com os dedos, sem ferramenta.

### Quando usar cada um

- **Normal:** base plana e grande, peça técnica, peso alto.
- **Tree:** peça orgânica de tamanho médio, pontos de apoio espaçados, quando você quer equilíbrio entre estabilidade e remoção fácil.
- **Organic:** miniaturas, detalhes pequenos, peças onde o acabamento da superfície apoiada é o mais importante e a remoção precisa ser a mais suave possível.

Na dúvida entre *Tree* e *Organic*, comece pelo *Organic* em peças pequenas e detalhadas (o padrão recomendado pela Bambu Lab para miniaturas) e use o *Tree* quando a peça for maior ou mais pesada e os galhos finos puderem não aguentar.

### Limites do orgânico

Galhos muito finos são frágeis: em peças altas, podem vibrar e até quebrar no meio da impressão — e o ponto que sustentavam fica sem apoio. Se isso acontecer, aumente a espessura dos galhos ou troque para o *Tree*. Segundo limite: ele não foi feito para superfícies planas grandes — como o *Tree*, deixa a face apoiada ondulada quando a área é extensa.

![O mesmo modelo com suporte Normal, Tree e Organic lado a lado — o Normal usa uma base larga em grade; o Tree e o Organic, uma base compacta junto à peça](imagens/cap-06-02.png)

**Exemplo:** uma miniatura de 80 mm de altura, camada de 0,2 mm, com queixo e braços no ar — use *Organic*: os galhos finos tocam só os pontos críticos e saem com os dedos. A mesma miniatura com 200 mm de altura pede *Tree*: os galhos finos do *Organic* vibrariam e poderiam quebrar no meio da impressão.

## 6.5 Distância Z e densidade: o equilíbrio entre sustentar e soltar

Dois ajustes decidem se a sua experiência vai ser "saiu com um puxão" ou "tive que lixar por meia hora": a distância Z do suporte (*Support Z distance*) e a densidade do suporte (*Support density*).

> **Atenção:** a distância Z do suporte é o equilíbrio entre sustentar e soltar: sem folga, o suporte gruda na peça e não sai; com folga demais, a superfície da peça afunda sobre o suporte e fica áspera.


### Distância Z: o vão entre o suporte e a peça

**O que é:** o espaço vazio entre o topo do suporte e a primeira camada da peça que ele sustenta. Sem esse vão, o suporte grudaria totalmente na peça e viraria parte dela — impossível de remover sem cortar. Com ele, a camada da peça se apoia sobre o suporte sem se fundir.

- **Vão pequeno demais (em torno de 0,05 a 0,1 mm):** a peça gruda no suporte. A superfície apoiada fica mais lisa e mais bem sustentada, mas a remoção vira luta — e o risco de arrancar pedaços da peça junto é alto. Só vale quando o acabamento da face apoiada é crítico e você aceita trabalhar na remoção.
- **Vão padrão (em torno de 0,15 a 0,2 mm):** o equilíbrio usual: a camada da peça se apoia bem, com uma leve cedência, e o suporte sai com força moderada. É o ponto de partida para quase tudo.
- **Vão grande demais (em torno de 0,3 mm ou mais):** o suporte sai com muita facilidade — mas a camada da peça praticamente não tem apoio: ela cede no vão, fica flácida e a superfície apoiada sai ondulada, com fios soltos.

**Valor inicial:** em geral, a distância Z fica em torno de uma altura de camada (por exemplo, cerca de 0,2 mm quando se imprime com camada de 0,2 mm).

![Configurações avançadas de suporte: densidade da primeira camada, distâncias Z (0,2 mm em cima e embaixo) e camadas de interface](imagens/cap-06-04.png)

Com camadas mais finas, o vão pode ser um pouco menor; com camadas grossas, um pouco maior.

> **Regra de bolso:** suporte saindo fácil demais e superfície feia → diminua a distância Z. Superfície bonita mas suporte que não sai nem com alicate → aumente a distância Z. Mude de 0,05 mm por vez — é um ajuste sensível.

### Densidade do suporte: quanto material de apoio

**O que é:** a densidade (*Support density*) é a porcentagem de preenchimento do suporte — quanto material existe dentro da estrutura de apoio.

- **Baixa (em torno de 10% a 15%):** menos material, menos tempo, remoção mais fácil. Para balanços leves e peças pequenas.
- **Média (em torno de 15% a 25%):** o padrão para a maioria das peças. Sustenta bem sem gastar material demais.
- **Alta (em torno de 30% ou mais):** apoio firme para superfícies pesadas ou planas, onde qualquer cedência aparece no acabamento. Custa mais material e mais tempo, e a remoção fica mais difícil.

Aumentar a densidade além de cerca de 25% raramente melhora o acabamento — o que melhora é a interface do suporte, assunto da próxima seção. Se a superfície apoiada está ruim, antes de subir a densidade, confira a distância Z e a interface.

**Exemplo:** suporte *Normal* sob o teto de uma caixa de 60 × 60 mm, camada de 0,2 mm, distância Z de 0,2 mm e densidade de 20% — sustenta o teto e sai com força moderada. Se o teto sair ondulado, não suba a densidade para 40%: diminua a distância Z para 0,15 mm e confira a interface (seção 6.6).

## 6.6 Interface do suporte: o que define a qualidade da superfície

**O que é:** a interface do suporte (*Support interface*) é o teto do suporte — as últimas camadas, imediatamente abaixo da peça, impressas com um padrão mais fechado e denso que o resto da estrutura. É ela — não a grade interna — que a peça realmente "sente" embaixo de si. Por isso, a interface é o ajuste que mais influencia a qualidade da superfície apoiada.

> **Atenção:** a camada de interface do suporte densa demais gruda na peça e marca; rala demais deixa a superfície afundar. O padrão do programa funciona na maioria dos casos — mexa só se a remoção estiver difícil.


### Como funciona

Sem interface, a camada da peça é depositada sobre os vãos da grade — ela cede nos buracos e fica com o desenho da grade marcado. Com uma interface bem feita, a camada da peça encontra uma superfície quase contínua para se apoiar, e o acabamento melhora muito.

**Ajustes principais:**

- **Espessura da interface:** quantas camadas fechadas existem no topo do suporte. Em geral, entre 2 e 4 camadas (em torno de 0,4 a 0,8 mm de espessura total) já fazem diferença visível. Mais que isso, o ganho é pequeno e a remoção fica mais difícil.
- **Densidade da interface:** impressa com densidade alta — em torno de 80% a 100% — justamente para formar uma superfície quase sólida.

### O equilíbrio certo

Uma interface grossa e densa sustenta melhor e deixa a superfície mais lisa — mas gruda mais e é mais difícil de remover. Uma interface fina e aberta sai fácil — mas deixa a superfície ondulada.

**Ponto de partida (PLA):**

- interface com 2 a 3 camadas;
- densidade da interface em torno de 90% a 100%;
- distância Z em torno de 0,15 a 0,2 mm.

Face apoiada é a parte mais visível da peça? Aumente a interface para 3 ou 4 camadas e diminua a distância Z um pouco. Face escondida? Diminua a interface e aumente a distância Z — o suporte sai mais fácil e ninguém vai ver a diferença.

## 6.7 Suportes manuais: pintar onde precisa, bloquear onde não precisa

O suporte automático do Bambu Studio é bom, mas não sabe o que é importante na sua peça: ele coloca suporte em todo balanço acima do ângulo limite — inclusive onde o suporte vai marcar uma face bonita, ou onde um balanço pequeno imprimiria bem sem ajuda. É aí que entram os suportes manuais: você decide exatamente onde há suporte e onde não há.

> **Dica:** pintar o suporte manualmente — bloquear onde não precisa, forçar onde precisa — economiza mais filamento que qualquer ajuste de densidade. Cinco minutos de pintura valem mais que 20% de suporte a menos.


### Support painting: pintar as áreas com suporte

**O que é:** a ferramenta de pintura de suporte (*Support painting*, na barra de ferramentas da aba *Prepare*, ícone de pincel) permite pintar diretamente sobre o modelo as regiões que devem ter suporte.

**Como usar:**

1. Selecione o modelo e clique na ferramenta de pintura de suporte.
2. Escolha o tamanho do pincel e pinte as áreas que precisam de apoio.
3. Nas configurações de suporte, escolha o tipo *Manual* (ou *Normal (manual)* / *Tree (manual)*) em vez de *Auto*.
4. Fatie e confira na prévia: o suporte aparece só onde você pintou.

**Quando usar:** quando o suporte automático está exagerando — colocando suporte dentro de um detalhe que imprimiria bem sozinho, ou marcando uma face visível que você prefere deixar com um pequeno defeito de balanço a ter marca de suporte. Também quando você conhece a peça: um balanço curto de 50° numa parede grossa imprime sem suporte, e pintar só os pontos realmente críticos economiza material e tempo.

### Support blocker: bloquear o suporte onde não precisa

**O que é:** o bloqueador de suporte (*Support blocker*) faz o contrário — você coloca um volume (um cubo, um cilindro ou uma esfera) sobre a região onde não quer suporte, e o fatiador ignora aquela área ao gerar os suportes.

**Como usar:**

1. Clique com o botão direito no modelo e escolha *Adicionar bloqueador de suporte* (ou a opção equivalente no menu).
2. Posicione e dimensione o volume sobre a área a proteger.
3. Fatie e confira na prévia: o suporte some de dentro do volume.

**Quando usar:** quando a área a proteger é grande e bem delimitada — por exemplo, a parte de dentro de uma peça onde o suporte ficaria preso para sempre e seria impossível remover. Também serve para proteger um detalhe delicado que o suporte automático insiste em tocar.

## 6.8 Material de suporte dedicado e interface solúvel

Até aqui, falamos de suporte feito com o mesmo filamento da peça. Mas há casos em que isso não basta — e é aí que entram os materiais de suporte dedicados.

### PLA para PETG (e vice-versa): o truque da não-aderência

- **O truque:** PLA e PETG quase não grudam um no outro: peça de PETG + interface de PLA (ou o contrário) = interface que se apoia na peça sem se fundir com ela.
- **Resultado:** superfície apoiada muito mais lisa, com distância Z praticamente zero (não há risco de grudar) e uma remoção que muitas vezes é só puxar o suporte com os dedos.
- **O que precisa:** impressora com troca de filamento (como o AMS) ou troca manual no meio da impressão.
- **Onde configurar:** no Bambu Studio, em *Support / raft interface* ou *Support interface filament* — PLA se a peça for PETG, PETG se a peça for PLA. O resto do suporte continua com o filamento da peça; só as camadas de interface usam o material diferente.
- **Quando vale a pena:** peças onde a face apoiada é visível e precisa ficar bonita — por exemplo, a parte de baixo de uma peça decorativa em PETG, ou um encaixe técnico em PLA cuja face apoiada precisa ficar lisa para encaixar direito.
- **Quando não vale:** peças simples, onde a face apoiada fica escondida, ou quando você não tem AMS — a troca manual de filamento no meio da impressão para poucas camadas de interface é trabalhosa e sujeita a erro.

### Interface solúvel: o suporte que some na água

- **O que é:** material de suporte solúvel — filamentos como PVA (solúvel em água) e BVOH (também solúvel em água), feitos para serem impressos como interface do suporte e depois dissolvidos.
- **Como funciona:** imprime-se a peça com a interface em PVA, depois mergulha-se a peça em água (morna, em torno de 40° a 50° C, acelera o processo) e o suporte se dissolve, deixando a superfície apoiada praticamente perfeita — sem marca, sem lixa, sem risco de quebrar a peça na remoção.
- **É a melhor qualidade de superfície apoiada que existe.** Também é a opção mais cara e mais trabalhosa: o filamento solúvel custa bem mais que PLA ou PETG; o PVA absorve umidade do ar muito rápido e precisa ser guardado seco; a dissolução leva de dezenas de minutos a algumas horas; e nem toda impressora com AMS aceita PVA sem ajustes, porque ele é mais frágil e pode quebrar no tubo.
- **Quando vale a pena:** peças complexas com cavidades internas onde o suporte ficaria preso para sempre, peças com muitos detalhes em que qualquer marca de suporte estragaria o resultado, ou peças técnicas com tolerâncias apertadas na face apoiada. Para o dia a dia, o truque PLA/PETG resolve a maioria dos casos com muito menos custo e trabalho.

> **Detalhe prático:** use o material diferente só nas camadas de interface — não no suporte inteiro — e evite combinar materiais com temperaturas muito distantes (como PLA com ABS) para essa função.

## 6.9 Como orientar a peça para precisar de menos suporte

O melhor suporte é o que você não precisa imprimir. Antes de mexer em qualquer ajuste de suporte, gaste dois minutos girando a peça na mesa: a orientação certa pode eliminar o suporte por completo — ou reduzir drasticamente a área que precisa dele.

### As três perguntas antes de fatiar

1. **Qual face vai ficar visível?** Essa face deve ficar para cima ou para o lado, sem suporte embaixo — faces apoiadas sobre suporte nunca ficam tão lisas quanto faces impressas no ar livre ou sobre a mesa.
2. **Qual é a maior face plana?** Colocar a maior face plana sobre a mesa dá aderência, estabilidade e elimina o suporte daquela área inteira. Uma peça deitada sobre a maior face quase sempre imprime melhor que a mesma peça em pé.
3. **Onde estão os balanços?** Gire a peça de modo que os balanços fiquem dentro do limite de 45° a 60°, ou que sumam. Um balanço de 70° numa orientação vira uma parede de 20° na outra — sem suporte nenhum.

### Exemplos que aparecem toda hora

- **Uma peça com um braço para o lado:** deitada, o braço vira uma ponte curta ou some; em pé, o braço precisa de suporte do início ao fim.
- **Uma tampa ou caixa aberta:** com a abertura para cima, o interior não precisa de suporte; com a abertura para baixo, o teto interno precisa de suporte em toda a área.
- **Uma miniatura em pé:** o queixo, o nariz e os braços precisam de suporte; deitada de costas, quase tudo some — mas as costas ficam com marca de suporte. Se a miniatura vai ficar exposta de frente, deitar de costas é a escolha certa.

### Dividir a peça em partes

Quando nenhuma orientação resolve — porque a peça tem balanços para todos os lados — considere dividir o modelo em duas ou mais partes, imprimir cada uma na sua melhor orientação e colar depois. Muitos modelos já vêm divididos pelos próprios autores, justamente por isso. A cola para PLA (cianoacrilato, a famosa supercola) faz uniões fortes, e a linha da junção pode ser lixada e disfarçada.

> **Cuidado com a resistência:** uma peça impressa em pé é mais fraca na direção das camadas — ela quebra mais fácil entre uma camada e outra. Se a peça vai sofrer esforço (um gancho, um suporte de peso, uma peça funcional), a orientação também precisa levar em conta a direção do esforço: as camadas devem ficar perpendiculares à força, não paralelas a ela. "Menos suporte" e "mais resistente" nem sempre apontam para a mesma orientação — e a resistência vem primeiro quando a peça é funcional.

## 6.10 Remoção e acabamento depois de tirar o suporte

O suporte saiu — e agora? A remoção é metade do trabalho: feita com pressa ou com a ferramenta errada, ela estraga uma impressão que estava perfeita. Feita com calma, deixa no máximo uma marquinha que some com um pouco de lixa.

> **Exemplo:** a superfície que ficou sob o suporte nunca sai tão lisa quanto o resto — fica levemente áspera, com as marcas dos pontos de contato. Uma lixa fina, grão 200 a 400, suaviza bastante.


### Remoção passo a passo

1. **Espere a peça esfriar.** Suporte removido com a peça ainda quente é mais difícil de soltar com limpeza, porque o plástico ainda está mole e deforma. Espere a mesa esfriar até a peça soltar sozinha.
2. **Comece pelas bordas.** Procure a ponta do suporte mais afastada da peça e puxe devagar, em direção à peça, não para longe dela. Puxar para longe arranca lascas; puxar em direção à peça descola a interface aos poucos.
3. **Use as mãos primeiro.** Suporte em árvore e orgânico, com distância Z adequada, costumam sair com os dedos. Só passe para as ferramentas quando as mãos não resolverem.
4. **Alicate de bico fino** para puxar pedaços teimosos em cantos apertados — segure o suporte, não a peça, e torça devagar em vez de puxar com força.
5. **Espátula ou estilete** para descolar a interface que ficou grudada na superfície: enfie a lâmina rente à peça, paralela à superfície, e faça movimentos curtos. Nunca empurre a lâmina em direção aos dedos.
6. **Suporte preso em cavidade:** quebre-o em pedaços com o alicate e tire pedaço por pedaço. Na próxima vez, considere o suporte solúvel ou dividir a peça (seções 6.8 e 6.9).

### Acabamento da superfície apoiada

Depois de remover o suporte, a superfície apoiada quase sempre tem alguma marca: pontinhos onde os galhos tocaram, uma leve rugosidade onde estava a interface, ou uma linha onde a grade encostou. O acabamento segue esta ordem, do mais suave para o mais agressivo:

- **Lixa fina (em torno de 220 a 400):** resolve a maioria das marcas leves. Lixe com movimentos circulares e pouca pressão, e limpe o pó com um pano seco.
- **Lixa mais grossa (em torno de 120 a 180):** só para marcas profundas ou restos de interface grudados. Depois, volte para a lixa fina para uniformizar.
- **Estilete ou lâmina:** para aparar rebarbas e pontinhos altos antes de lixar — raspe de leve, sempre afastando a lâmina de você.
- **Massa de acabamento:** para peças que vão ser pintadas, uma camada fina de massa para modelagem cobre as marcas restantes. Lixe depois de seca.

> **Não lixe PLA com a peça quente:** o atrito da lixa esquenta o plástico e ele amolece, grudando na lixa e piorando o acabamento. Lixe devagar, com pausas — e se a lixa começar a grudar, pare e deixe a peça esfriar.

### O que fazer quando a remoção danificou a peça

Acontece com todo mundo: um pedaço da peça sai junto com o suporte, ou a superfície fica com um buraco. Lascas pequenas se resolvem com cola de cianoacrilato — cole o pedaço de volta, lixe a junção e, se for pintar, a marca some. Buracos podem ser preenchidos com massa de acabamento, lixada depois de seca. Se a peça rachou de forma estrutural, imprima de novo com distância Z maior ou com material de interface diferente — forçar uma peça rachada a funcionar é pedir para ela quebrar no uso.

**Exemplo:** uma peça com suporte *Organic* e distância Z de 0,2 mm, camada de 0,2 mm — o suporte sai com os dedos e sobram só pontinhos de contato. Lixa 220 em movimentos circulares resolve em poucos minutos. Se sobrar um pedaço de interface grudado, passe a espátula rente à superfície antes de lixar.

## 6.11 Checklist de suportes

Antes de enviar a impressão, passe por esta lista:

- [ ] Olhei a prévia camada por camada e confirmei onde vai ter suporte — e onde não vai.
- [ ] A orientação da peça é a melhor possível? A face visível está livre de suporte?
- [ ] O tipo de suporte combina com a peça: *Normal* para base plana e grande, *Tree* para peça orgânica média, *Organic* para miniatura e detalhe.
- [ ] A distância Z está no ponto de partida (em torno de 0,15 a 0,2 mm) — ou ajustada com base no último teste.
- [ ] A interface tem 2 a 3 camadas, com densidade alta.
- [ ] Se a face apoiada é visível e crítica, considerei interface de material diferente (PLA para PETG ou vice-versa).
- [ ] Bloqueei ou pintei manualmente as áreas que o automático tratou errado.
- [ ] O suporte nasce só da mesa, se a peça tem face bonita que o tronco marcaria — e conferi que nenhum ponto ficou sem apoio.

## 6.12 Erros comuns (e como evitar)

**"O suporte não sai nem com alicate."**

Distância Z pequena demais ou interface grossa demais: aumente a distância Z em 0,05 mm e diminua a interface para 2 camadas. Se persistir, troque a interface para material diferente (seção 6.8).

**"O suporte sai fácil, mas a superfície apoiada fica horrível."**

Distância Z grande demais ou interface fina demais: diminua a distância Z e aumente a interface para 3 ou 4 camadas. Confira também a densidade do suporte: abaixo de 10%, a interface pode não ter apoio suficiente por baixo.

**"O suporte em árvore quebrou no meio da impressão."**

Tronco fino demais para a altura, ou peça alta demais para galhos finos: aumente a espessura do tronco, ou troque para *Tree* comum se estava usando *Organic*, ou para *Normal* se a peça for pesada.

**"O suporte nasceu no meio da peça e marcou uma face bonita."**

Ative os suportes só a partir da mesa (*Support on build plate only*) e confira na prévia se todos os pontos críticos continuam apoiados. Se algum ficar sem apoio, pinte suporte manual só naquele ponto.

**"Imprimi sem suporte e a peça falhou no balanço."**

O ângulo estava acima do limite do seu material e da sua altura de camada: ative o suporte automático e olhe a prévia — ou gire a peça para uma orientação com balanços menores (seção 6.9).

## 6.13 Glossário rápido do capítulo

- **Suporte:** estrutura temporária que sustenta partes da peça durante a impressão; é removida depois.
- **Balanço (overhang):** parte da peça que avança para o lado sem apoio embaixo; acima de certo ângulo, precisa de suporte.
- **Ponte (bridge):** trecho de filamento esticado entre dois pontos de apoio, sem suporte embaixo.
- **Suporte normal:** suporte em forma de andaime, com colunas e grade; melhor para bases planas e grandes.
- **Suporte em árvore (Tree):** suporte com tronco e galhos que tocam a peça em poucos pontos; melhor para peças orgânicas.
- **Suporte orgânico (Organic):** versão mais fina e ramificada do suporte em árvore, com pontos de contato menores.
- **Distância Z (Support Z distance):** o vão entre o topo do suporte e a peça; decide se o suporte gruda ou solta fácil.
- **Interface do suporte (Support interface):** as camadas densas no topo do suporte, logo abaixo da peça; definem a qualidade da superfície apoiada.
- **Support painting:** ferramenta para pintar sobre o modelo as áreas que devem ter suporte.
- **Support blocker:** volume que impede a geração de suporte dentro dele.
- **AMS:** o sistema da Bambu Lab que troca filamentos automaticamente durante a impressão.

## 6.14 O que vem a seguir

Você já sabe quando o suporte é necessário, como escolher entre *Normal*, *Tree* e *Organic*, e como ajustar distância Z, densidade e interface para equilibrar sustentação e remoção. No **Capítulo 7**, velocidade e aceleração: onde dá para ganhar tempo sem perder qualidade — e por que dobrar a velocidade quase nunca corta o tempo da impressão pela metade.

---

# Capítulo 7 — Velocidade e aceleração: onde ganhar tempo sem perder qualidade

> **Uma nota sobre os nomes:** neste capítulo, menus, botões e abas
> aparecem em inglês, como no Bambu Studio (*Speed*, *Outer wall*,
> *Infill*, *Travel*, *Silent*, *Ludicrous*). Se o seu programa
> estiver em português, os nomes podem aparecer traduzidos — a posição
> e o funcionamento são os mesmos.

Dá para imprimir mais rápido sem estragar a peça? Sim — mas não é só
subir o número da velocidade. Dobrar a velocidade não corta o tempo
pela metade, e a impressora quase nunca anda na velocidade máxima.
Velocidade é um sistema: cada parte da peça tem a sua, a aceleração
limita os trechos curtos, e o bico só derrete uma certa quantidade de
plástico por segundo.

Aqui: quais velocidades importam, o que a aceleração muda, o limite
físico da velocidade e onde acelerar — e onde não.

## 7.1 As velocidades que importam

Não existe uma velocidade só: há uma para cada tipo de movimento, em
*Process → Speed*. Cada uma protege uma parte da peça.

![Velocidades na aba Speed: parede externa, preenchimento, pontes e suportes, cada um com seu valor — a parede externa é a mais lenta](imagens/cap-07-03.png)

### Outer wall (perímetro externo)

A parede mais externa, a face que você vê. Rápido demais: ondula,
falha nos cantos, brilha irregular. PLA: 100 a 200 mm/s. Peça exposta:
mantenha baixo.

### Inner wall (perímetro interno)

Paredes escondidas, entre o perímetro externo e o preenchimento.
Ninguém vê: 200 a 300 mm/s. Acelerar aqui é um dos ganhos mais
seguros de tempo.

### Infill (preenchimento)

Estrutura interna, escondida: 250 a 400 mm/s. Em peças grandes, é aqui
que está boa parte do tempo. São trechos curtos: a impressora
raramente chega ao máximo (seção 7.2).

### Top surface (topo)

A última camada, a face de cima. Visível como o perímetro externo:
100 a 200 mm/s. Rápido demais: falhas, linhas separadas, superfície
áspera.

### Support (suporte)

Sem acabamento: 200 a 300 mm/s. Rápido demais, vibra — cuidado com o
suporte em árvore de tronco fino (Capítulo 6).

### Travel (deslocamento)

O bico se movendo sem extrudar: 400 a 500 mm/s. Economiza tempo sem
afetar a qualidade.

### First layer (primeira camada)

A mais importante para a aderência: 20 a 50 mm/s, devagar de propósito.
O ganho é de segundos; o prejuízo é a impressão inteira.

### A hierarquia em resumo

Visível vai devagar. Interno pode ir rápido. Sem plástico, mais rápido
ainda. Primeira camada: devagar sempre.

| Movimento | Velocidade típica (PLA) | Por que esse valor |
|---|---|---|
| Parede externa (*Outer wall*) | 100 a 200 mm/s | É a face visível: devagar para não ondular nem falhar nos cantos |
| Parede interna (*Inner wall*) | 200 a 300 mm/s | Fica escondida: pode ir rápido sem prejudicar o acabamento |
| Preenchimento (*Infill*) | 250 a 400 mm/s | Estrutura interna, escondida: a mais rápida da peça |
| Topo (*Top surface*) | 100 a 200 mm/s | Face visível como a parede externa: devagar para sair liso |
| Suporte (*Support*) | 200 a 300 mm/s | Sem acabamento, mas rápido demais vibra — cuidado com árvore de tronco fino |
| Deslocamento (*Travel*) | 400 a 500 mm/s | Bico sem extrudar: economiza tempo sem afetar a qualidade |
| Primeira camada (*First layer*) | 20 a 50 mm/s | A mais importante para a aderência: devagar de propósito |


![Aba Speed do perfil de processo, com as velocidades da primeira camada, das paredes e do preenchimento](imagens/cap-07-01.png)

## 7.2 Aceleração: o que ela muda no tempo real

A velocidade é o teto; a aceleração é o tempo para chegar lá. Nenhuma
impressora vai de 0 a 300 mm/s num instante: acelera, mantém, freia.
Em peças de trechos curtos — a maioria — ela passa mais tempo
acelerando e freando do que no máximo.

### Por que o tempo estimado nem sempre cai quando você sobe a velocidade

Num trajeto de 10 mm a 300 mm/s e 5.000 mm/s² de aceleração, a
impressora mal chega ao máximo antes de frear. Com 10.000 mm/s², chega
mais cedo: a média sobe, o tempo cai. Em peças pequenas, subir a
aceleração economiza mais que subir a velocidade — a velocidade só
aparece em trechos longos e retos.

### Os valores de aceleração no Bambu Studio

Fica em *Acceleration*, por tipo de movimento, como as velocidades.
Padrão Bambu: 5.000 a 10.000 mm/s² para perímetros e preenchimento;
menos no perímetro externo.

![Velocidade de viagem (Travel, 500 mm/s) e acelerações por tipo de movimento na aba Speed](imagens/cap-07-04.png)

### Aceleração alta demais tem preço

Acelerar e frear com força sacode a máquina: vibração e *ringing* —
ondulações perto de cantos (seção 7.8). Suba a aceleração em peças
grandes e simples; mantenha o padrão em peças pequenas ou decorativas.

> **Teste:** fatie a mesma peça com a aceleração padrão e com o dobro,
> e compare o tempo estimado. Diferença pequena: a peça é feita de
> trechos curtos, e a aceleração não é o gargalo. Diferença grande: a
> peça tem trechos longos, e a aceleração limitava o tempo.

## 7.3 Velocidade volumétrica máxima: o limite que manda em tudo

Um limite pouco conhecido manda mais na velocidade real que qualquer
número de *Speed*: a velocidade volumétrica máxima (*Max volumetric
speed*), em mm³/s — quanto plástico derretido o bico entrega por
segundo.

> **Atenção:** a velocidade volumétrica máxima manda em tudo: se o filamento não funde rápido o bastante, subir *Speed* não acelera nada — o fatiador corta sozinho na prévia. O limite está no filamento, não no perfil.


### O que ela significa na prática

O aquecedor tem potência limitada. Pedir plástico mais rápido do que
ele derrete: filamento frio, mal fundido, peça fraca, camadas sem
aderência. Acima do limite, o Bambu Studio reduz a velocidade sozinho,
não importa o *Speed*.

Exemplo: bico de 0,4 mm, camada de 0,2 mm, linha de 0,45 mm — cada
milímetro deposita ~0,09 mm³. Com PLA de 20 mm³/s, o máximo real é
~220 mm/s, mesmo com 300 mm/s no perfil. O fatiador corta sozinho.

### Os valores por material

Cada material tem a sua, no perfil do filamento (*Filament → Max
volumetric speed*):

- **PLA:** 15 a 25 mm³/s, conforme a marca — o mais permissivo.
- **PETG:** 10 a 18 mm³/s.
- **ABS/ASA:** 12 a 20 mm³/s.
- **TPU:** 3 a 8 mm³/s — o flexível é difícil de empurrar rápido.

Bicos de alto fluxo (*high flow*) e bicos maiores (0,6 mm, 0,8 mm)
derretem mais e aceitam valores maiores.

### Como saber se é ela que está limitando

Depois de fatiar, a aba *Preview* mostra a velocidade real de cada
trecho (por *Speed*). Colocou 300 mm/s no preenchimento e a prévia
mostra 200 mm/s? O limite está atuando. Subir *Speed* não adianta:
aceite o limite, troque de filamento ou use um bico de alto fluxo.

## 7.4 Quando acelerar — e quando não acelerar

Acelerar é uma decisão por peça. O mesmo perfil que imprime um suporte
em tempo recorde pode estragar uma miniatura.

> **Dica:** para ganhar tempo sem perder qualidade, acelere primeiro o preenchimento e as paredes internas — ninguém vê. A parede externa e o topo vão por último, porque são o acabamento que você olha todos os dias.


### Quando acelerar

- **Peças grandes e simples:** caixas, suportes, paredes retas, poucos
  detalhes. Trechos longos: a impressora chega ao máximo e o ganho é
  real.
- **Rascunhos e protótipos:** a primeira versão, para testar encaixe e
  tamanho, dispensa acabamento perfeito.
- **Preenchimento e suporte:** invisíveis — subir a velocidade deles
  quase nunca aparece no acabamento, e é onde está a maior parte do
  tempo em peças grandes.

### Quando não acelerar

- **Detalhes pequenos:** texto em relevo, miniaturas, engrenagens,
  paredes finas — em velocidade alta, os detalhes arredondam e o
  texto fica ilegível.
- **Primeira camada:** nunca. A primeira camada devagar garante a
  aderência (seção 7.1).
- **Perímetro externo e topo:** faces visíveis — subir a velocidade
  aparece na hora: ondulações, brilho irregular, falhas no topo.
- **Peças altas e finas:** torres, vasos e peças esbeltas vibram mais,
  e a vibração se acumula com a altura.
- **Materiais difíceis:** TPU e filamentos de limite volumétrico baixo
  não aceitam pressa — acelerar TPU é o jeito mais rápido de entupir
  o bico.

### A regra de ouro

Acelere o que é invisível e estrutural; preserve o que é visível e
detalhado. O tempo está no preenchimento e no perímetro interno; a
qualidade, no perímetro externo e no topo.

## 7.5 O mito da "impressora rápida"

Toda impressora nova promete 500 mm/s, 600 mm/s, até mais. São
velocidades máximas teóricas, em condições ideais e trechos longos e
retos. Na impressão real, a média é bem menor.

### Por que dobrar a velocidade não corta o tempo pela metade

O tempo de uma impressão tem três partes:

1. **Extrudando:** o bico depositando plástico. Cai quando a velocidade
   sobe — mas só até o limite volumétrico (seção 7.3).
2. **Acelerando e freando:** em peças de trechos curtos, essa parte
   domina — e cai com a aceleração, não com a velocidade máxima.
3. **Parado ou quase:** deslocamentos, retrações, trocas de camada
   (*Z hop*), trocas de filamento, aquecimento. Não cai quando você
   sobe a velocidade de impressão.

Se extrudar é metade do tempo, dobrar a velocidade corta essa metade
pela metade — e o total cai só 25%, no melhor cenário. Na prática,
subir de 200 para 400 mm/s numa peça comum corta o tempo em 15% a
30% — nunca 50%. Em peças pequenas e detalhadas, menos de 10%.

### O que realmente corta o tempo

As medidas com maior retorno, em ordem:

1. **Altura de camada:** 0,28 mm em vez de 0,20 mm reduz as camadas em
   ~30% — e o tempo acompanha, quase na mesma proporção. O maior
   ganho que existe; o custo é uma superfície com degraus mais
   visíveis.
2. **Preenchimento:** de 20% para 10% corta o tempo do interior quase
   pela metade — e em muitas peças funcionais, 10% a 15% já basta.
3. **Largura de linha:** linhas mais largas depositam mais plástico
   por passada. Com bico de 0,4 mm, use 0,5 a 0,6 mm em paredes
   internas e preenchimento.
4. **Preenchimento e perímetro interno mais rápidos:** o tempo grátis
   da seção 7.1.
5. **Só então, a velocidade máxima:** depois que todo o resto já foi
   otimizado.

![Tempo estimado da mesma peça em quatro configurações: perfil padrão (0,20 mm, 15%), velocidade dobrada, camada de 0,28 mm e camada de 0,28 mm com preenchimento de 10% — a camada e o preenchimento cortam mais tempo que a velocidade (estimativas ilustrativas)](imagens/cap-07-02.png)

## 7.6 Modo Silent e Ludicrous — e os perfis de velocidade prontos

Os modos de velocidade — na tela da impressora e na aba *Device* —
multiplicam as velocidades do perfil durante a impressão, sem fatiar
de novo: *Silent*, *Standard*, *Sport* e *Ludicrous*.

> **Exemplo:** o modo *Silent* é para impressão noturna — mais devagar e mais silencioso. O *Ludicrous* é o oposto: velocidade máxima para protótipo rápido, aceitando perder acabamento.


### O que cada modo faz

- **Silent:** metade do perfil. Mais silenciosa, vibra menos,
  acabamento melhor — ideal à noite ou para peças delicadas. O preço:
  a impressão pode levar quase o dobro.
- **Standard:** as velocidades do perfil, sem mudança. O modo do dia
  a dia.
- **Sport:** +20% a 30%. Ganho moderado, pouco risco em peças simples.
- **Ludicrous:** +60% a 70%, o máximo que a impressora aceita. Para
  rascunhos e peças simples, onde a qualidade pode cair.

A vantagem é a flexibilidade: comece em *Standard* e mude para
*Silent* na hora de dormir, ou para *Sport* quando a peça é simples e
está indo bem. A desvantagem: multiplicam tudo junto — inclusive o
perímetro externo e o topo, que você talvez quisesse preservar.

### Perfis de velocidade prontos

O Bambu Studio já traz perfis de processo prontos que variam
principalmente a velocidade e a altura de camada:

- **Standard (0,20 mm):** o equilíbrio entre qualidade e tempo. O
  ponto de partida.
- **0,28 mm (Extra Draft / Rascunho):** camadas grossas, bem mais
  rápida, degraus visíveis. Para peças funcionais e rascunhos.
- **0,12 mm ou 0,16 mm (Fine / Fino):** camadas finas, mais lenta,
  acabamento suave. Para peças decorativas e miniaturas.
- **0,08 mm (Extra Fine):** o máximo de detalhe e de tempo. Só para
  peças muito pequenas e detalhadas.

Na dúvida, comece pelo *Standard* e mude só a altura de camada: é o
ajuste de velocidade com melhor retorno (seção 7.5).

## 7.7 Como medir o ganho real

Ajustar velocidade sem medir é como fazer dieta sem pesar. O Bambu
Studio dá o número — o tempo estimado — mas é preciso compará-lo do
jeito certo.

### O método: compare antes e depois, no mesmo arquivo

1. **Fatie com o perfil atual** e anote o tempo estimado e o consumo
   de filamento na aba *Preview*.
2. **Mude uma coisa por vez:** só o preenchimento, só a altura de
   camada, ou só a aceleração. Nunca mude três coisas juntas — se o
   tempo cair, você não saberá qual causou o ganho; se a qualidade
   piorar, não saberá qual causou o defeito.
3. **Fatie de novo** e anote o novo tempo.
4. **Compare:** a diferença é o ganho real daquela mudança, naquela
   peça.

**Exemplo:** um cubo de 25 mm, camada de 0,2 mm, 2 paredes,
preenchimento de 15%, em PLA. Fatie com o *Standard* e anote o tempo.
Suba só o *Infill* de 250 para 350 mm/s e fatie de novo. Caiu pouco?
O cubo é pequeno demais para o preenchimento mandar no tempo — teste
numa peça maior. Caiu bastante? Ganho real, sem tocar no visível.
Repita com a camada de 0,28 mm: em geral, a camada ganha mais que a
velocidade.

### O tempo estimado é confiável?

Sim, para comparar duas configurações. O estimado é bem preciso — o
tempo real fica dentro de poucos por cento dele. O erro é o mesmo nos
dois lados, então a diferença é real.

### Quanto ganho vale a pena?

Nem todo ganho vale o risco. Acima de 20% vale quase sempre, se a
qualidade não piorar visivelmente — é o caso de subir a altura de
camada ou reduzir o preenchimento. Entre 5% e 20% vale quando a peça é
simples e o acabamento não é crítico. Abaixo de 5% raramente vale
mexer na qualidade — é o caso típico de subir a velocidade máxima numa
peça pequena e detalhada, onde o número na tela sobe, o tempo quase
não muda e o acabamento piora.

Anote os ganhos por peça e por ajuste, num caderno ou planilha. Em
poucas semanas você tem um mapa pessoal do que funciona na sua
impressora.

## 7.8 Vibração e ringing em velocidades altas

O limite final da velocidade não é o bico nem o filamento: é a
estrutura da impressora. O cabeçote muda de direção rápido demais, a
máquina vibra — e a vibração aparece na peça.

> **Atenção:** ringing — aquelas ondulações perto dos cantos — não se resolve só baixando a velocidade. Reduza a aceleração em 20% a 30% primeiro: vibração é aceleração, não velocidade.


### Ringing (ondulação fantasma)

O defeito mais característico da velocidade alta é o *ringing* (ou
*ghosting*): ondulações na superfície logo depois de um canto ou
detalhe, como ondas na água depois de jogar uma pedra. Ao frear
bruscamente num canto, a estrutura continua vibrando por alguns
milímetros — e o bico deposita o filamento acompanhando a vibração.

É mais visível em superfícies lisas e brilhantes, e pior em peças
altas. Para identificar: imprima um cubo de calibração — ondulações
regulares saindo dos cantos são *ringing*.

### Como reduzir

- **Baixe a aceleração do perímetro externo:** o ajuste com maior
  efeito — é a aceleração que provoca a vibração. Ir para 2.000 a
  3.000 mm/s² já suaviza muito as ondulações.
- **Baixe a velocidade do perímetro externo:** menos velocidade,
  menos energia na mudança de direção.
- **Firme a base:** impressora sobre mesa bamba vibra mais. Uma base
  pesada e estável — pedra de granito ou tábua grossa — absorve parte
  da vibração.
- **Evite cantos vivos em velocidade alta:** cantos de 90° exigem
  frenagem brusca. Um pequeno arredondamento reduz o *ringing* sem
  mudar a função da peça.
- **Use o modo Silent em peças críticas:** a redução de velocidade
  corta a vibração na raiz.

### Vibração geral e barulho

Velocidade alta também é mais barulho e desgaste: a impressora treme,
os parafusos afrouxam e as correias esticam mais rápido. As Bambu
foram projetadas para isso — mas não deixe o *Ludicrous* ligado
sempre. Velocidade máxima é ferramenta de rascunho, não configuração
do dia a dia.

## 7.9 Checklist de velocidade

Antes de enviar uma impressão rápida, passe por esta lista:

- [ ] Altura de camada e preenchimento otimizados? (Os maiores
      ganhos — seção 7.5.)
- [ ] Perímetro externo e topo em velocidade moderada?
- [ ] Primeira camada devagar (20 a 50 mm/s)?
- [ ] A velocidade volumétrica máxima permite a velocidade pedida?
      (Confira a prévia por *Speed*.)
- [ ] Aceleração do perímetro externo moderada, sem *ringing*?
- [ ] Peça grande e simples (pode acelerar) ou pequena e detalhada
      (devagar)?
- [ ] Tempo estimado anotado antes e depois da mudança?

## 7.10 Erros comuns (e como evitar)

**"Dobrei a velocidade e o tempo quase não mudou."**

O gargalo não é a velocidade máxima: é a aceleração, o limite
volumétrico ou os trechos curtos. Confira a prévia por *Speed* e
otimize camada e preenchimento antes de subir a velocidade (seção
7.5).

**"A peça saiu com ondulações depois dos cantos."**

É *ringing* (seção 7.8). Baixe a aceleração e a velocidade do
perímetro externo, e confira se a impressora está sobre uma base firme.

**"A peça ficou fraca e separa fácil entre as camadas."**

Você passou do limite volumétrico — o plástico saiu frio e mal
fundido. Baixe a velocidade volumétrica máxima no perfil do filamento
para o valor recomendado, ou reduza as velocidades.

**"A primeira camada descolou no meio da impressão."**

A primeira camada estava rápida demais, ou a mesa estava suja. Volte
a primeira camada para 20 a 50 mm/s, limpe a mesa e refaça o
nivelamento (Capítulo 4).

## 7.11 Glossário rápido do capítulo

- **Outer wall (perímetro externo):** a parede mais externa, a face
  visível. Vai devagar para proteger o acabamento.
- **Inner wall (perímetro interno):** as paredes internas, escondidas;
  podem ser mais rápidas.
- **Infill (preenchimento):** a estrutura interna da peça, definida
  em porcentagem.
- **Top surface (topo):** a última camada da peça, a face de cima.
- **Travel (deslocamento):** o movimento do bico sem extrudar.
- **First layer (primeira camada):** a camada em contato com a mesa;
  vai devagar para garantir a aderência.
- **Aceleração:** o quanto a impressora demora para chegar à
  velocidade máxima — e para frear.
- **Velocidade volumétrica máxima (Max volumetric speed):** quanto
  plástico derretido o bico entrega por segundo, em mm³/s.
- **Ringing (ghosting):** ondulações na superfície depois de cantos e
  detalhes, causadas pela vibração da impressora.
- **Silent / Sport / Ludicrous:** modos de velocidade da impressora,
  que multiplicam as velocidades do perfil durante a impressão.
- **Z hop:** a elevação do bico ao se deslocar, para não bater na peça.

## 7.12 O que vem a seguir

Você já sabe quais velocidades importam, por que a aceleração e o
limite volumétrico mandam mais no tempo real que o número da tela, e
onde acelerar sem perder qualidade. No **Capítulo 8**: temperatura,
retração e fluxo — o trio do acabamento.



---

# Capítulo 8 — Temperatura, retração e fluxo: o trio do acabamento

> **Nota sobre os nomes:** neste capítulo, menus, botões e abas
> aparecem em inglês, como no Bambu Studio original — por exemplo,
> *Retraction*, *Flow Dynamics* e *Calibration*. Dependendo do idioma
> configurado, eles podem aparecer traduzidos. O conteúdo é o mesmo;
> só muda o rótulo.

Os capítulos anteriores ensinaram a montar a peça — camada, parede,
preenchimento, suporte. Este ensina a fazer a peça sair **bonita**.
Temperatura, retração e fluxo são os três ajustes que mais afetam o
acabamento: decidem se a superfície fica lisa ou cheia de falhas, se
aparecem fios, se os cantos ficam certos ou inchados. Nenhum trabalha
sozinho.

Os perfis prontos já trazem valores razoáveis para os filamentos mais
comuns. Este capítulo é para quando a peça **não** sai bem: como ler
o defeito e descobrir qual ajuste está errado.

A regra de ouro: **mude uma coisa por vez**. Se mudar os três juntos e
a peça melhorar, você não saberá o que resolveu — e na próxima peça o
problema volta. Um ajuste por vez, uma peça de teste por ajuste, e
anote o que mudou.

## 8.1 Temperatura do bico: cada material tem a sua faixa

Quente demais: o filamento escorre, cria fios, perde detalhe. Frio
demais: não funde, as camadas não grudam, a peça fica fraca. Entre os
extremos há uma faixa, com um ponto ideal que depende do filamento, da
marca e do lote.

> **Dica:** cada filamento novo merece uma torre de temperatura. Cinco graus para cima ou para baixo mudam o brilho, a aderência entre camadas e os fios — e a torre mostra isso em 20 minutos, sem adivinhação.


### As faixas típicas por material

Valores aproximados, como ponto de partida. O rótulo do rolo quase
sempre traz a faixa do fabricante — comece pelo meio dela.

- **PLA:** 190 a 220 °C. O mais tolerante. Branco e preto pedem um
  pouco mais de calor; o silk gosta da parte mais quente. PLA bom em
  200–210 °C: não mude.
- **PETG:** 230 a 250 °C. Mais calor que o PLA. Frio demais, delamina
  — as camadas separam e a peça quebra na mão. Quente demais, vira um
  pesadelo de fios: é mais "grudento" e escorre fácil.
- **ABS e ASA:** 240 a 260 °C. Temperatura alta e ambiente quente —
  melhor em impressora fechada. Frio demais, empena e racha entre
  camadas; quente demais, solta mais cheiro e pode amarelar. ASA é
  parecido, mais resistente ao sol e à chuva.
- **TPU (flexível):** 210 a 230 °C. Faixa parecida com a do PLA, mas o
  desafio é a alimentação: flexível, ele dobra no tubo se for
  empurrado rápido demais. O que manda é a velocidade baixa — o
  Capítulo 11 volta a ele.

### A torre de temperatura: o teste que escolhe por você

Em vez de adivinhar, imprima uma **torre de temperatura**: uma peça de
teste pequena, com vários andares, cada um numa temperatura diferente.
No final, escolha o andar mais bonito: superfície mais lisa, pontes
mais firmes, cantos mais definidos, nenhum fio.

Como fazer:

1. Baixe um modelo de torre de temperatura de uma biblioteca gratuita
   (MakerWorld e Printables têm vários).
2. Fatie a torre com a temperatura inicial no topo da faixa — por
   exemplo, 220 °C para um PLA.
3. Use a mudança de temperatura por altura (*Change temperature* por
   camada, ou os modelos que já trazem o G-code com as trocas): cada
   andar baixa alguns graus — por exemplo, 5 °C por andar.
4. Imprima e compare os andares com boa luz: **stringing** (andares
   quentes têm mais fios); **brilho** (quentes, mais brilhantes;
   frios, mais foscos); **pontes** (o andar de pontes mais retas está
   na temperatura certa); **aderência** (quebre um andar frio com a
   mão — se separar fácil, está frio demais).

[ILUSTRAÇÃO: torre de temperatura impressa em PLA, com os andares numerados e as temperaturas anotadas ao lado de cada um, mostrando a diferença de brilho e de fios entre o andar mais quente e o mais frio]

Use a temperatura do andar mais bonito como base e guarde a torre
— é a referência daquele filamento. Outro rolo da mesma marca e cor tem
temperatura parecida, mas não idêntica.

**Velocidade e temperatura andam juntas.** Imprimir mais rápido exige
mais calor, porque o filamento passa menos tempo no bico. Subir muito
a velocidade sem subir a temperatura: o filamento sai "meio cru" —
*under-extrusion* por falta de fusão. Os perfis prontos já equilibram
as duas; num perfil próprio, teste as duas juntas.

## 8.2 Temperatura da mesa e aderência

A mesa aquecida só precisa segurar a primeira camada no lugar. Fria
demais: a peça descola no meio da impressão. Quente demais: a base
fica "mole" — as primeiras camadas escorrem para os lados, o
*elephant's foot* (pé de elefante).

> **Atenção:** mesa suja é a causa número um de descolamento. Antes de subir a temperatura da mesa ou ativar *brim*, lave a mesa com água e detergente e seque bem — gordura de dedo anula qualquer ajuste.


### As faixas típicas por material

- **PLA:** 55 a 65 °C. Muitos perfis usam 55–60 °C. Acima disso, o
  ganho é pequeno e o risco de pé de elefante aumenta.
- **PETG:** 70 a 85 °C. Mais quente que o PLA — e gruda até demais:
  em mesa lisa, pode arrancar pedaços do revestimento ao soltar a
  peça. Prefira a mesa texturizada ou cola bastão como separador.
- **ABS e ASA:** 90 a 110 °C. Sem mesa bem quente, o ABS empena: os
  cantos da base sobem e a peça descola.
- **TPU:** 50 a 60 °C. Gruda bem sem muito calor. Fique na parte
  baixa da faixa.

### Quando a peça descola: o que verificar, em ordem

1. **Mesa limpa?** Poeira, gordura dos dedos e resíduo de impressão
   anterior são a causa número um. Lave com água e detergente neutro,
   enxágue e seque — ou limpe com álcool isopropílico. Não toque na
   área de impressão depois de limpar.
2. **Primeira camada certa?** Bico longe demais: o filamento não é
   "apertado" contra a mesa e não gruda. Perto demais: é esmagado e
   a primeira camada fica falhada.
3. **Temperatura da mesa na faixa?** Confira o perfil do filamento:
   ABS com perfil de PLA deixa a mesa em ~55 °C, e o ABS descola.
4. **Corrente de ar?** Janela aberta ou ventilador apontado para a
   impressora esfria a peça e provoca descolamento, principalmente em
   ABS e ASA.

Se tudo estiver certo e a peça ainda descolar, use *brim* (aba fina em
volta da base) ou *raft* (base completa sob a peça) — como remédio,
não como rotina.

### Pé de elefante: mesa quente demais

Se a base sai mais larga que o resto, com uma "saia" de plástico
escorrido, a mesa está quente demais — ou a primeira camada está
apertada demais. Baixe a mesa ~5 °C. O Bambu Studio também tem o
*Elephant foot compensation*, que recua levemente as primeiras
camadas; ele ajuda, mas não substitui a temperatura certa.

## 8.3 Resfriamento (cooling): vento na medida certa

O *part cooling fan* sopra ar sobre o filamento recém-depositado para
endurecê-lo rápido — é ele que permite pontes, balanços (*overhangs*)
e detalhes pequenos sem que o plástico mole escorra. Mas vento demais
enfraquece a aderência entre camadas e pode empenar a peça. A lógica é
simples: **quem precisa de detalhe gosta de vento; quem precisa de
aderência entre camadas e ambiente quente odeia vento.**

> **Exemplo:** PLA gosta de ventilador alto — ele precisa esfriar rápido para manter o detalhe. PETG é o oposto: vento demais deixa as camadas fracas e a peça delamina. O perfil de cada filamento já traz o resfriamento certo.


### Por material

- **PLA:** ventilador forte, 80 a 100% na maior parte da peça. O PLA
  endurece rápido e fica bonito com bastante vento — é o que permite
  pontes longas e balanços acentuados. Só a primeira camada foge à
  regra: ventilador desligado ou bem baixo.
- **PETG:** ventilador moderado, 30 a 60%. Algum vento para os
  detalhes não escorrerem; demais, e as camadas ficam fracas.
  Quebrando entre camadas? Baixe o ventilador antes de mexer em
  qualquer outra coisa.
- **ABS e ASA:** quase sem vento — 0 a 20%, muitas vezes desligado.
  Precisa esfriar devagar, com o ambiente quente da impressora
  fechada. Ventilador forte é receita para rachadura entre camadas e
  empenamento. Use vento só em detalhes muito pequenos.
- **TPU:** ventilador moderado, 50 a 80%. Flexível, demora a
  endurecer; um vento moderado ajuda os detalhes sem prejudicar a
  aderência.

### Onde o resfriamento mora no programa

Fica nas configurações de filamento (aba *Filament*, seção de
*Cooling*) e nas de processo: velocidade do ventilador por fase,
camadas iniciais sem vento e redução de velocidade em camadas rápidas
(*Slow down for better layer cooling*).

> **Peças pequenas derretem:** uma peça minúscula deformada ou com a
> ponta derretida é quase sempre falta de tempo de resfriamento, não
> temperatura: o bico volta à mesma região antes do plástico
> endurecer. Imprima duas peças iguais ao mesmo tempo ou ative a
> redução de velocidade por camada. Não baixe a temperatura do bico —
> o defeito é de tempo, não de calor.

### O ventilador auxiliar e a câmara

Nas Bambu fechadas (X1C, P1S), há o ventilador auxiliar e o controle
da câmara. Para PLA, câmara muito quente é ruim: a câmara fechada e
quente deixa os balanços moles — imprima com a porta ou a tampa
entreaberta. Para ABS e ASA, é o contrário: câmara quente, ~40 a 50 °C,
e a porta fechada.

## 8.4 Retração (retraction): o fim dos fios

*Stringing* são os fiozinhos finos de plástico que ligam uma parte da
peça à outra, como teias de aranha entre duas torres. Aparecem quando
o bico se move sem imprimir: o filamento derretido continua escorrendo
pela ponta. A **retração** resolve isso: antes do deslocamento, o
extrusor puxa o filamento um pouco para trás, tirando a pressão do
bico; no destino, empurra de volta e a impressão continua.

> **Dica:** stringing com filamento novo? Seque o rolo antes de mexer na retração. Filamento úmido faz fio mesmo com a retração certa — e a retração certa com filamento úmido continua fazendo fio.


### Distância e velocidade

- **Retraction length (distância):** o quanto o filamento é puxado
  para trás. Pouco, e o fio continua escorrendo; demais, e o filamento
  demora a voltar, deixando falhas onde a impressão recomeça — e
  aumenta o risco de entupimento.
- **Retraction speed (velocidade):** a rapidez do puxão. Rápida
  demais, tritura o filamento ou puxa ar para dentro; devagar demais,
  o filamento continua escorrendo antes de ser puxado.

Nas Bambu, de extrusão direta (extrusor logo acima do bico), as
distâncias são curtas: 0,5 a 1,0 mm para PLA e PETG. Com tubo Bowden
(extrusor longe do bico), são bem maiores, 4 a 6 mm. Não copie os
valores de uma Bambu para outra marca: use os do perfil da sua
impressora. A velocidade fica em torno de 30 a 45 mm/s — mexa na
distância primeiro.

### Por material

- **PLA:** retrai bem e perdoa erros. PLA com muito stringing: o
  culpado geralmente é temperatura alta ou filamento úmido, não a
  retração.
- **PETG:** o campeão do stringing. Grudento por natureza: mesmo com
  a retração certa, pode deixar alguns fios finos. O que mais ajuda:
  temperatura na parte baixa da faixa + retração um pouco maior +
  deslocamento rápido.
- **ABS e ASA:** retraem bem, com pouco stringing. Quase não usam
  ventilador, então o filamento fica mole por mais tempo — mas o ABS
  escorre menos que o PETG.
- **TPU:** o mais difícil de retrair. Flexível, o filamento comprime
  em vez de recuar quando puxado — a retração quase não funciona.
  Imprima devagar, com deslocamentos rápidos, e remova os fios depois
  com lixa fina.

### O teste de retração

Existe uma peça de teste para retração: duas torres pequenas
separadas por um vão, impressas várias vezes com distâncias
diferentes. Imprima, compare e escolha o valor com menos fios e sem
falhas no recomeço.

[ILUSTRAÇÃO: peça de teste de retração com duas torres e o vão entre elas, comparando uma versão com muitos fios e uma versão limpa]

Antes de culpar a retração, verifique a **temperatura** (filamento
quente demais escorre mesmo com a retração perfeita) e o **filamento
úmido** (estala e cria fios e bolhas que nenhuma retração resolve —
seção 8.7).

### Outros ajustes que ajudam contra o stringing

- **Z-hop:** o bico levanta (0,2 a 0,4 mm) durante os
  deslocamentos, para não arrastar sobre a peça. Ajuda contra fios,
  mas aumenta o tempo.
- **Wipe:** ao terminar um perímetro, o bico faz um movimento de
  "limpeza" sobre a peça já impressa, tirando o resto de filamento da
  ponta. Ajuda bastante em PETG.
- **Travel speed:** quanto mais rápido o bico cruza o vão, menos tempo
  o filamento tem para escorrer: 150 a 250 mm/s nas Bambu.

## 8.5 Fluxo (flow rate): nem demais, nem de menos

O **fluxo** — *flow rate* ou *extrusion multiplier* — diz quanto
filamento sai por milímetro de movimento do bico. O padrão é 1,0
(100%): o programa calcula a quantidade teórica certa. Na prática,
cada filamento é um pouco diferente, e o fluxo real fica um pouco
acima ou abaixo do ideal. Calibrar o fluxo é corrigir essa diferença.

> **Exemplo:** meça a parede com paquímetro: o fatiador pediu 0,42 mm e a parede mediu 0,46 mm? O fluxo está alto — reduza para cerca de 0,91 (0,42 ÷ 0,46). Mediu 0,38 mm? O fluxo está baixo — aumente para cerca de 1,10.


### Sinais de fluxo alto (extrusão demais)

- Superfície áspera, com excesso acumulado, principalmente no topo.
- Cantos e detalhes "estufados", com rebarbas nas bordas.
- Paredes mais grossas que o modelo: uma parede de 0,8 mm sai com
  0,9 mm.
- O bico arrasta sobre o excesso, deixando marcas e, às vezes,
  derrubando a peça.

### Sinais de fluxo baixo (extrusão de menos)

- Falhas e buracos na superfície, principalmente no topo da peça.
- Linhas da primeira camada separadas, com vãos entre elas.
- Paredes fracas, que se separam com a unha.
- Peça leve e quebradiça, com preenchimento falhado por dentro.

### Calibração por medição: o método do cubo de parede única

Imprima um cubo pequeno com uma única parede, sem topo e sem
preenchimento. Meça a espessura da parede com um paquímetro e compare
com o valor que o fatiador pediu:

- Se o fatiador pediu 0,42 mm (bico de 0,4 mm) e a parede mediu
  0,46 mm, o fluxo está alto: reduza para cerca de 0,91 (0,42 ÷ 0,46).
- Se mediu 0,38 mm, o fluxo está baixo: aumente para cerca de 1,10
  (0,42 ÷ 0,38).

Ajuste no perfil do filamento, imprima de novo e confirme. Duas
rodadas costumam bastar.

### Calibração pelo teste do programa

O Bambu Studio tem uma rotina própria, no menu *Calibration*:
imprime uma série de padrões com fluxos diferentes — por exemplo, de
0,90 a 1,10 — e pede para você escolher o mais uniforme, sem falhas e
sem excesso. É o método mais prático para quem não tem paquímetro.

![Cartão de calibração de fluxo (Flow Rate) do Bambu Studio, com o padrão antes e depois do ajuste](imagens/cap-08-03.png)

Nas Bambu, a calibração pode ser automática: a máquina mede o fluxo
sozinha antes de imprimir (sensor de fluxo, nas X1C por exemplo).
Deixe a automática ligada. A manual vale para impressoras sem esse
recurso.

**Fluxo é por filamento, não por impressora.** Guarde o valor no perfil
do filamento: trocar de PLA para PETG troca o fluxo junto.

## 8.6 Pressure advance / flow dynamics: o atraso invisível

O ajuste mais sutil do capítulo. Pense no filamento derretido no bico
como uma mola: o extrusor empurra, a pressão sobe, mas o filamento não
sai na hora — há um pequeno atraso. Ao parar, a pressão continua
empurrando filamento por um instante. O **pressure advance** (no Bambu
Studio, *Flow Dynamics*) compensa isso: adianta ou atrasa a extrusão
conforme a velocidade. Com o valor certo, sai a mesma quantidade de
filamento em qualquer velocidade.

### Cantos inchados

Quando o bico desacelera para um canto, a pressão acumulada continua
empurrando filamento — e o canto sai com um "caroço". É o defeito mais
comum de pressure advance baixo demais: cantos estufados, dimensões
externas maiores que o modelo.

### Falhas no início e no fim das linhas

Quando o bico acelera depois de um canto ou no início de uma linha, o
filamento demora a chegar — e o começo da linha sai falhado, fino ou
ausente. Com pressure advance alto demais, o programa "puxa" filamento
demais nas desacelerações, e aparecem falhas nos cantos. Pouco incha
os cantos; demais, fura os cantos. O ponto certo fica no meio.

### Calibração automática (Bambu)

Nas Bambu Lab, a calibração de *Flow Dynamics* é automática: na aba
*Calibration* (ou antes da impressão), a máquina imprime um padrão de
teste, mede com o sensor e grava o valor no perfil do filamento. Se
a sua impressora tem esse recurso, use-o.

### Calibração manual

Sem calibração automática, há a rotina manual: uma peça de teste com
vários segmentos, cada um com um valor diferente — escolha o de cantos
mais retos e uniformes. Imprima, compare, escolha.

[ILUSTRAÇÃO: peça de teste de pressure advance com vários cantos lado a lado, mostrando um canto inchado, um canto reto e um canto com falha]

Valores típicos: 0,02 a 0,05 para filamentos rígidos em extrusão
direta — mas não decore números: o valor certo depende do filamento,
da temperatura e do bico.

### Quando mexer — e quando não mexer

- **Mexa** quando os cantos estão inchados ou falhados e o fluxo já
  está calibrado — pressure advance errado imita defeito de fluxo.
- **Não mexa** só porque leu um número na internet: o valor de outra
  pessoa não é o seu.
- **Repita a calibração** ao trocar de filamento, de marca ou de bico.

## 8.7 Filamento úmido: o vilão silencioso

Quase todo filamento absorve umidade do ar. O PLA absorve devagar; o
PETG, o Nylon e o TPU, rápido. Um rolo aberto por semanas,
principalmente em lugar úmido, vira um rolo problemático — e os
sintomas aparecem na peça antes de você perceber a causa.

> **Atenção:** filamento úmido estala no bico e deixa bolhas na peça. Seque o PLA a 45–55 °C por algumas horas (60–65 °C para PETG) e guarde o rolo fechado com sílica — rolo aberto há mais de um ou dois meses em clima úmido quase sempre precisa de secagem.


### Como identificar

- **Estalos durante a impressão:** o sintoma mais característico. A
  água vira vapor no bico quente e explode em microbolhas — você ouve
  pequenos estalos enquanto a peça imprime. Se a impressão estala, o
  filamento está úmido. Não é defeito da impressora.
- **Bolhas e crateras na superfície:** a peça sai com furinhos e
  bolhas, como se o plástico tivesse fervido.
- **Acabamento fosco e áspero:** filamento úmido perde o brilho. Um
  PLA que sempre saiu brilhante e de repente sai fosco provavelmente
  pegou umidade.
- **Stringing que não some:** filamento úmido cria fios que nenhuma
  retração resolve: o vapor empurra o plástico para fora do bico.
- **Filamento quebradiço:** rolos muito úmidos — principalmente PLA
  velho — partem com facilidade ao desenrolar.

### Como secar

- **Secador de filamento:** o método mais prático. Coloque o rolo,
  ajuste a temperatura (~45–50 °C para PLA, 60–65 °C para PETG) e
  deixe por 4 a 6 horas. Alguns secadores permitem imprimir direto da
  caixa, mantendo o filamento seco durante a impressão.
- **Forno elétrico comum:** funciona, mas exige cuidado: a temperatura
  precisa ser baixa e estável, e muitos fornos passam do ponto no
  ajuste mínimo. Use um termômetro separado e nunca deixe sem
  supervisão. Forno a gás não serve: a chama gera umidade.

> **Atenção:** secar demais também faz mal. Temperatura alta demais
> deforma o rolo e gruda as voltas umas nas outras.

### Como guardar

Depois de seco, o filamento precisa ficar seco: guarde os rolos em
sacos plásticos bem fechados, com saquinhos de sílica dentro. Troque a
sílica quando ela mudar de cor. Rolos abertos sobre a mesa, em
ambiente úmido, duram semanas antes de começar a estalar.

## 8.8 O trio trabalhando junto: um diagnóstico completo

Um exemplo que junta tudo: um suporte de celular em PETG, com o
perfil padrão, sai ruim de três jeitos ao mesmo tempo — fios, cantos
inchados e o topo cheio de falhas. Três defeitos, três causas. Não
mexa em tudo ao mesmo tempo:

### Passo 1 — Olhe a superfície e pergunte pelo fluxo

As falhas no topo são o sintoma mais "estrutural": não está saindo
filamento suficiente, ou ele sai com bolhas. Verifique o filamento:
estala durante a impressão? Superfície fosca e com furinhos? Se sim,
seque o rolo primeiro — nenhum ajuste de fluxo resolve filamento
úmido. Depois de seco, faça o teste de fluxo do menu *Calibration*.
Só avance com o fluxo certo e o filamento seco.

### Passo 2 — Olhe os fios e pergunte pela temperatura e pela retração

Com o fluxo resolvido, os fios que sobrarem são problema de
temperatura e retração. Imprima a torre de temperatura para esse PETG
e escolha o andar mais limpo — provavelmente na parte baixa da faixa,
~230–235 °C. Depois, faça o teste de retração e suba a distância um
pouco, se preciso. PETG sempre deixa alguns fios: o objetivo é poucos
fios, finos e fáceis de remover.

### Passo 3 — Olhe os cantos e pergunte pelo pressure advance

Com o resto resolvido, os cantos inchados que sobrarem são problema de
*Flow Dynamics*. Rode a calibração — automática ou manual — e guarde o
valor no perfil do filamento. Imprima de novo e compare os cantos:
retos, sem caroço e sem falha.

### Passo 4 — Imprima a peça final e compare

Guarde a primeira peça ruim e coloque ao lado da final: superfície
lisa, poucos fios, cantos retos. Anote os valores que funcionaram —
bico, mesa, retração, fluxo e *Flow Dynamics* — no perfil do
filamento, com o nome da marca.

![Calibração de Flow Dynamics (pressure advance): o antes e o depois no padrão de teste](imagens/cap-08-06.png)

## 8.9 Checklist do capítulo

- [ ] Sei a faixa de temperatura do bico do meu material e já testei
      a torre de temperatura.
- [ ] Sei a temperatura da mesa do meu material e sei limpar a mesa
      antes de imprimir.
- [ ] Sei quando usar ventilador forte (PLA) e quando desligar
      (ABS/ASA).
- [ ] Sei o que é retração e já testei um material que dá fio
      (PETG, por exemplo).
- [ ] Calibrei o fluxo de pelo menos um filamento — por medição ou
      pelo teste do programa.
- [ ] Sei o que é *Flow Dynamics* e quando calibrar (cantos inchados
      ou falhados, fluxo já certo).
- [ ] Sei identificar filamento úmido (estalos, bolhas, fosco) e sei
      como secar e guardar.
- [ ] Anoto os valores que funcionam, por filamento, em vez de
      confiar na memória.

## 8.10 Glossário rápido do capítulo

- **Stringing:** fios finos de plástico entre partes da peça.
- **Retração (retraction):** puxar o filamento para trás antes de um
  deslocamento, para tirar a pressão do bico.
- **Fluxo (flow rate / extrusion multiplier):** o quanto de filamento
  sai por milímetro de movimento; 1,0 é o valor teórico ideal.
- **Pressure advance / Flow Dynamics:** a compensação do atraso entre
  o comando de extrusão e a saída do filamento.
- **Torre de temperatura:** peça de teste com cada andar impresso numa
  temperatura diferente, para escolher a melhor.
- **Warping:** quando os cantos da base da peça sobem e descolam da
  mesa.
- **Elephant's foot:** base mais larga que o resto, por mesa quente
  demais ou primeira camada apertada demais.
- **Overhang:** parte da peça que avança sobre o vazio, sem apoio
  embaixo.
- **Bridge (ponte):** trecho de filamento impresso no ar, entre dois
  apoios.
- **Z-hop:** levantamento do bico durante deslocamentos, para não
  arrastar sobre a peça.

## 8.11 O que vem a seguir

Com temperatura, retração e fluxo dominados, a peça já sai estruturalmente
boa. Falta o acabamento fino: a linha da costura, o topo liso, as
paredes externas sem marcas. É disso que trata o **Capítulo 9** —
costura, *ironing* e superfícies.

---

# Capítulo 9 — Acabamento: costura, ironing e superfícies

> **Nota sobre os nomes:** neste capítulo, menus, botões e abas
> aparecem em inglês, como no Bambu Studio original — por exemplo,
> *Seam*, *Ironing* e *Top surface pattern*. Dependendo do idioma
> configurado, eles podem aparecer traduzidos. O conteúdo é o mesmo;
> só muda o rótulo.

No capítulo anterior, a peça saiu estruturalmente boa: temperatura,
retração e fluxo no lugar. Agora falta o acabamento fino — a diferença
entre uma peça que "funciona" e uma que parece comprada pronta. O
acabamento se decide em poucos ajustes: onde fica a costura, se o topo
é alisado (*ironing*), em que ordem as superfícies são impressas e
como as paredes externas são feitas.

Nada aqui é obrigatório: uma peça funcional não precisa de topo
espelhado. Mas quando a peça vai ficar à vista, estes ajustes valem o
tempo extra — e quase todos são gratuitos ou custam poucos minutos. O
único caro é o *ironing*, e este capítulo explica quando ele vale a
pena.

## 9.1 Costura (seam): a cicatriz que toda impressão tem

Toda camada tem um começo e um fim: o bico deposita o perímetro, dá a
volta completa e volta ao ponto de partida — e ali fica uma pequena
marca: um pontinho de excesso, uma leve falha, uma mudança sutil de
textura. Essa marca é a **costura** (*seam*). Ela existe em toda
impressão FDM e não há como eliminá-la. O que dá para fazer é
**escolher onde ela fica** — e deixá-la quase invisível.

> **Dica:** costura *Aligned* num canto vivo some no ângulo da peça — é quase sempre a melhor escolha para peças com canto. *Random* esconde a linha, mas espalha pequenas marcas pela peça inteira.


### Por que a costura aparece

Quando o perímetro termina, o extrusor para (e a pressão residual
empurra um pouco mais) e o bico retrai. Ao recomeçar na camada
seguinte, o filamento demora a voltar à pressão ideal. A
irregularidade — um caroço ou um buraquinho — se repete camada após
camada, formando uma linha vertical na lateral: o "risco" que você
sente ao passar o dedo na peça.

A costura é mais visível em peças cilíndricas (sem canto para
escondê-la), filamentos brilhantes (o *silk* mostra cada defeito) e
paredes externas finas. Em peças com muitos cantos e detalhes, ela
quase some sozinha.

### As posições da costura

A posição é escolhida em *Seam position*, nas opções de processo:

![Configurações da costura (Seam) na aba Quality: posição Alinhada e as opções de scarf joint, que suavizam a marca](imagens/cap-04-08.png)

- **Aligned (alinhada):** todos os começos e fins ficam no mesmo
  lugar, formando uma única linha vertical. É a mais comum e a mais
  recomendada: uma linha só é mais fácil de esconder que marcas
  espalhadas. Se a peça tem um canto, a costura vai para ele — e ali
  ela some.
- **Rear (atrás):** a costura vai para o fundo da peça. Ideal para
  peças com "frente" óbvia — vaso, miniatura, objeto decorativo.
  Gire o modelo até a parte de trás ficar para o fundo.
- **Random (aleatória):** cada camada começa num ponto diferente:
  dezenas de pontinhos espalhados pela superfície. Parece uma boa
  ideia, mas costuma ser pior — a peça fica com textura de "pele".
  Use só quando a peça for lixada e pintada depois.
- **Nearest (mais próxima):** a costura fica no ponto mais próximo do
  fim do deslocamento anterior — onde o bico já estava. É a mais
  rápida, mas a costura fica num lugar imprevisível. Vale para peças
  funcionais.

**Para começar, use *Aligned*.** Ela resolve a maioria dos casos, e
quando não resolve, a solução é girar a peça na mesa ou escolher
outra estratégia de esconderijo — não trocar para aleatório.

### Como esconder a costura

Esconder a costura é um trabalho de posicionamento, não de ajuste fino:

1. **Atrás da peça:** gire o modelo até o lado menos visível ficar
   para trás e use *Rear* ou *Aligned*. É a solução mais simples e a
   mais usada.
2. **Em quinas e cantos:** coloque a costura num canto vivo. O canto
   já é uma descontinuidade natural, e a costura some nele. A opção
   *Aligned* já faz isso sozinha na maioria dos casos.
3. **Embaixo ou em superfícies que serão lixadas:** peças que vão
   apoiar na mesa, ou que serão lixadas, podem receber a costura na
   parte de baixo.
4. **Com *Scarf joint* (junta em bisel):** nas versões mais recentes,
   a opção *Scarf joint seam* sobrepõe o começo e o fim do perímetro
   em diagonal, como uma junta em bisel de marcenaria. A costura fica
   bem mais suave, quase sem caroço. Custa um pouco de tempo e nem
   sempre está disponível, mas vale testar — principalmente em peças
   cilíndricas e em filamento brilhante.

[ILUSTRAÇÃO: a mesma peça cilíndrica impressa duas vezes, uma com a costura alinhada visível como linha vertical e outra com scarf joint, com a costura quase imperceptível]

### A costura e a prévia

Antes de imprimir, confira a costura na aba *Preview*: ative o
marcador de *Seam* e veja onde a linha vai cair. Se cair no meio da
frente, gire o modelo alguns graus e fatie de novo. São trinta
segundos que evitam uma peça marcada — muita gente só percebe a
costura com a peça pronta, e aí só resta reimprimir ou lixar.

> **A costura não é defeito de calibração.** Se está muito marcada —
> caroço grande ou buraco visível —, pode ser retração ou *Flow
> Dynamics* desajustados (Capítulo 8). Mas uma costura discreta é
> normal: é a assinatura do processo FDM. Não persiga a costura zero;
> persiga a costura no lugar certo.

## 9.2 Ironing: o topo liso como vidro

*Ironing* alisa a camada superior da peça: depois de imprimir o topo
normalmente, o bico passa de novo por cima dele, bem devagar e bem
quente, com uma quantidade mínima de filamento — como um ferro de
passar roupa. O resultado é um topo muito mais liso e uniforme, com as
linhas entre os traços quase desaparecendo. Em peças com topo plano e
grande, a diferença é impressionante.

> **Exemplo:** o *ironing* passa o bico quente sobre o topo, sem extrusão, a 15 a 30 mm/s. Devagar: pressa no alisamento marca o topo em vez de alisar.


### Quando vale a pena

- **Topos planos e grandes:** tampas, bases, placas, porta-copos.
  Quanto maior e mais plano o topo, maior o efeito.
- **Peças à vista:** o topo é a face que mais aparece numa peça sobre
  a mesa.
- **Texto em relevo no topo:** letras e números ficam mais legíveis,
  porque as linhas internas não competem com o relevo.

### Quando não vale a pena

- **Peças funcionais escondidas:** se o topo não aparece, não gaste
  tempo alisando-o.
- **Topos pequenos ou irregulares:** o ganho é mínimo, e em
  superfícies curvas o resultado pode ficar pior que o topo normal.
- **Peças com pressa:** o *ironing* é o ajuste que mais custa tempo.
  Se o prazo aperta, desligue.

### O custo em tempo

O *ironing* adiciona uma passada extra sobre o topo, em velocidade
baixa: numa peça com topo grande, de 10 a 30% a mais no tempo total —
numa peça de 2 horas, 15 a 30 minutos a mais. Fatie com e sem
*ironing* e compare na prévia.

**Exemplo:** uma tampa de 80 × 80 mm, camada de 0,2 mm, em PLA.
Fatie com o *Standard* e anote o tempo. Ligue o *Ironing* só em *Top
surfaces* e fatie de novo. Se as linhas sumiram e o acréscimo ficou
aceitável, guarde essa configuração para tampas e placas. Se o topo
ficou com rebarba, baixe o fluxo do *ironing* antes de desistir dele.

### Os ajustes principais

No Bambu Studio, o *Ironing* fica nas configurações de processo, com
algumas opções:

- **Ironing type:** quais superfícies são alisadas — só o topo
  (*Top surfaces*) ou todas as planas. Para começar, use só o topo.
- **Ironing speed (velocidade):** o bico passa devagar, 15 a 30 mm/s.
  Mais devagar alisa melhor, mas demora mais.
- **Ironing flow (fluxo):** a quantidade de filamento na passada —
  10 a 20% do fluxo normal. Fluxo alto demais cria excesso e
  rebarbas; baixo demais não preenche nada e o efeito some.
- **Ironing spacing (espaçamento):** a distância entre as passadas,
  ~0,1 mm. Menor alisa mais, mas demora mais.

**Comece com os valores padrão do programa.** Eles são conservadores
e funcionam bem na maioria dos casos. Só ajuste se o resultado não
agradar: topo ainda com linhas visíveis, baixe um pouco a velocidade;
topo com excesso e rebarba, baixe o fluxo.

![Ironing na aba Quality: desligado por padrão (No ironing) — ligue só no topo quando o acabamento pedir](imagens/cap-09-03.png)

### Ironing e filamento

Funciona melhor em PLA, que funde e realisa com facilidade. Em PETG,
o resultado também é bom, mas o material grudento pode deixar o bico
arrastando material — observe a primeira peça. Em ABS e ASA, ajuda
menos: o material esfria devagar e a passada pode marcar em vez de
alisar. Em TPU, não use: o flexível não responde bem ao alisamento.

> **Cuidado:** o *ironing* alisa o topo, mas não corrige um topo mal
> impresso. Se o topo tem falhas, buracos ou linhas separadas, o ferro
> passa por cima do problema sem resolvê-lo. Antes de ligar o
> *ironing*, garanta que o topo já sai bom sem ele — fluxo certo e 4 a
> 6 camadas de topo. O *ironing* é acabamento, não conserto.

## 9.3 Superfícies: a ordem dos traços no topo

Olhe o topo de uma peça impressa e você verá linhas — os traços do
bico, lado a lado. A forma como esses traços são organizados muda
completamente a aparência do topo: linhas retas e paralelas, linhas
concêntricas seguindo o contorno, ou espirais. No Bambu Studio, essa
escolha é o *Top surface pattern*, nas configurações de processo.

> **Dica:** a ordem dos traços no topo muda o aspecto da superfície — confira na prévia o sentido das linhas antes de imprimir. Topo com linhas cruzadas esconde falhas melhor que linhas paralelas.


### Monotonic: o padrão recomendado

*Monotonic*: todos os traços do topo vão na mesma direção, sem
alternar. Em padrões comuns, o bico alterna o sentido a cada faixa —
e a pequena diferença cria listras sutis, visíveis principalmente em
filamento brilhante. No *monotonic*, o topo fica uniforme, sem
listras. É o recomendado para quase tudo.

### Concentric: o topo que segue o contorno

*Concentric* desenha os traços seguindo o contorno da peça, como os
anéis de uma árvore. Em peças redondas — vasos, tampas, bases
circulares —, o resultado é bonito e natural. Em peças retangulares ou
irregulares, os anéis criam cantos estranhos. Use *concentric* quando
a peça for redonda e o topo for a estrela da peça.

### Outros padrões

- **Rectilinear:** linhas retas que alternam de direção a cada camada.
  Clássico, rápido e resistente. Pode mostrar listras sutis em
  filamento brilhante.
- **Archimedean chords:** uma espiral contínua, do centro para fora.
  Bonito em peças redondas, mas pode deixar uma marquinha no centro.
- **Hilbert curve e outros:** padrões decorativos, mais lentos.
  Curiosos, mas raramente valem o tempo extra.

[ILUSTRAÇÃO: o topo da mesma peça redonda impresso em três padrões — monotonic, concentric e rectilinear — lado a lado, mostrando a diferença de textura]

### Linhas visíveis e como suavizar

Mesmo com o melhor padrão, as linhas do topo continuam existindo — são
a natureza do processo. Para suavizá-las sem *ironing*:

- **Camada mais fina no topo:** 0,12 a 0,16 mm deixa as linhas menos
  marcadas. Custa tempo, mas é o mais eficaz depois do *ironing*.
- **Fluxo do topo um pouco maior:** 2 a 5% a mais só nas camadas
  superiores, para as linhas se fundirem melhor; demais cria excesso.
- **Evite filamento brilhante em topos grandes:** o *silk* mostra cada
  linha — aí o *ironing* passa de opcional a quase obrigatório.

## 9.4 Paredes externas: a ordem importa

As paredes de uma peça são impressas em voltas — geralmente 2 a 4
voltas, uma dentro da outra. A ordem em que essas voltas são impressas
muda o acabamento da superfície externa, que é a face mais visível da
peça.

### A ordem padrão: de dentro para fora

O padrão do Bambu Studio imprime primeiro as paredes internas e por
último a parede externa. As internas servem de apoio, e a externa,
impressa por último, fica perfeita. Para a maioria das peças, esta é
a ordem certa — deixe como está.

### External perimeter first: quando inverter

A opção *External perimeter first* (ou *External perimeters first*)
inverte a ordem: a parede externa é impressa primeiro, e as internas
depois. Quando isso ajuda?

- **Detalhes pequenos e textos em relevo:** imprimi-la primeiro — com
  o bico frio e a superfície limpa — preserva o detalhe. Se as
  internas forem impressas antes, o calor e a vibração podem deformar
  a região.
- **Peças com balanços na parede externa:** impressa primeiro, ela tem
  o apoio da camada de baixo, sem o peso das internas empurrando.

O preço da inversão é a precisão dimensional: a parede externa,
impressa sem o apoio das internas, pode sair levemente mais larga ou
com mais variação. Para peças funcionais com medidas críticas, não
inverta. Para peças decorativas com detalhes finos, teste e compare.

### Overhangs e velocidade da parede externa

A parede externa é impressa mais devagar que o resto da peça — é o
ajuste *Outer wall speed*. Devagar, o bico deposita o filamento com
mais precisão e a superfície fica mais lisa. Se a sua peça tem a
lateral áspera, experimente baixar a velocidade da parede externa em
torno de 20 a 30% antes de mexer em qualquer outra coisa. É um dos
ajustes com melhor retorno em acabamento por minuto de tempo
adicionado.

## 9.5 Furos e detalhes pequenos: devagar e sempre

Furos, textos pequenos e detalhes finos são os pontos fracos da
impressão FDM: o bico precisa desacelerar e mudar de direção várias
vezes num espaço minúsculo, e qualquer excesso de velocidade ou de
fluxo deforma o detalhe.

> **Atenção:** furos impressos saem um pouco menores que o modelo — o plástico expande levemente e o furo fecha. Furo que precisa encaixar alguma coisa merece um teste pequeno antes da peça inteira.


### Slow down for holes: devagar nos furos

A opção *Slow down for holes* reduz a velocidade do bico no contorno
de um furo. Em velocidade normal, os furos saem menores que o modelo —
o filamento é puxado para dentro da curva — e com a borda irregular.
Devagar, o furo sai redondo e no tamanho certo. Deixe ligada sempre
que a peça tiver furos funcionais — parafusos, encaixes, eixos. O custo
é mínimo, porque só os furos ficam mais lentos.

### Small perimeters: devagar nos detalhes

O *small perimeters speed* faz o mesmo para detalhes pequenos:
perímetros curtos — textos, relevos, saliências — são impressos mais
devagar. É o que salva letras em relevo de virarem borrões. Texto
ilegível? Baixe a velocidade de perímetros pequenos antes de aumentar
a fonte.

### Furos que precisam de precisão: o truque da folga

Mesmo com tudo certo, furos em FDM saem um pouco menores que o modelo
— 0,1 a 0,3 mm a menos, conforme o material e o tamanho do furo. Para
peças funcionais, projete o furo um pouco maior que a medida final, ou
use a compensação de furos (*Hole compensation* / *XY hole
compensation*). Se você modela as próprias peças, deixe uma folga de
pelo menos 0,2 mm em furos para parafusos — e teste com uma peça
pequena antes de imprimir o projeto inteiro.

![Seção Precision na aba Quality: compensações de furo e de contorno (X-Y hole e X-Y contour) e a compensação de pé de elefante](imagens/cap-04-09.png)

## 9.6 Textura da mesa: o fundo da peça também é acabamento

O fundo da peça — a face que fica em contato com a mesa — copia a
textura da mesa. É um detalhe que muita gente esquece, mas que define
a aparência da base da peça:

- **Mesa texturizada (textured PEI):** deixa o fundo com uma textura
  granulada, fosca, que disfarça marcas e esconde pequenas
  imperfeições da primeira camada. É a mais tolerante: gruda bem,
  solta fácil depois de fria, e o fundo fica com aspecto profissional.
  É a melhor escolha para a maioria das peças.
- **Mesa lisa (smooth PEI):** deixa o fundo liso e brilhante, quase
  espelhado. É lindo em peças decorativas — o fundo vira uma face de
  vitrine. Mas mostra cada defeito da primeira camada, e o PETG gruda
  nela com tanta força que pode danificar o revestimento ao soltar.
  Use com PETG só com uma fina camada de cola bastão como separador.

A mesa também afeta a aderência (Capítulo 8): a texturizada gruda bem
com PLA e PETG, e a lisa gruda ainda mais — às vezes demais. Use a
texturizada no dia a dia e a lisa quando o fundo for aparecer.

**Primeira camada e textura:** na mesa texturizada, a primeira camada
pode ser um pouco mais "apertada" sem prejuízo, porque a textura
esconde o excesso. Na mesa lisa, precisa estar perfeita — qualquer
falha fica visível no fundo espelhado. Se trocar de mesa, revise a
primeira camada.

## 9.7 Pós-processamento rápido: os últimos 10%

Nenhuma peça sai perfeita da impressora. O pós-processamento é o
trabalho manual de minutos que transforma uma peça boa numa peça
ótima — e a maioria dos passos abaixo leva menos de cinco minutos por
peça.

> **Dica:** o pós-processamento rápido resolve 90% do acabamento: estilete nas rebarbas, lixa fina nas marcas de suporte e pano seco na poeira. Não é falta de ajuste — é o acabamento normal de uma peça impressa.


### Remover os suportes

Retire os suportes com calma, puxando para fora, nunca torcendo. Use
um alicate de corte pequeno para os pontos de contato mais teimosos, e
uma espátula fina para levantar a borda do suporte. As marquinhas no
ponto de contato são normais; elas saem na lixa. Se os suportes estão
grudados demais, reveja a distância entre suporte e peça no fatiador
(Capítulo 6) — suporte que não sai é problema de configuração, não de
força.

### Lixa: pouco e na ordem certa

Lixar é o pós-processamento mais útil e o mais fácil de exagerar.
Regras práticas:

- Comece com lixa grossa (120 a 180) só nas marcas de suporte e na
  costura — nunca na peça inteira.
- Passe para lixa fina (220 a 400) para uniformizar.
- Lixe com a peça seca e, se possível, com lixa d'água — ela entope
  menos e deixa a superfície mais uniforme.
- Lixe em movimentos leves e constantes, sem pressionar num ponto só:
  o PLA amolece com o calor do atrito. Depois, limpe a peça com um
  pano úmido para tirar o pó.

Não lixe peças funcionais com medidas críticas: 0,2 mm de lixa já
estragam um encaixe justo. Lixe só onde a aparência importa.

### Removedor de suporte e acabamento

Para as marquinhas teimosas de suporte, um estilete afiado ou uma
lima fina resolve melhor que a lixa. Para fios de *stringing*, passe
rapidamente a chama de um isqueiro a alguns centímetros da peça — os
fios encolhem e somem. Longe de material inflamável, em passes
rápidos, sem deixar a chama parada: o objetivo é queimar o fio, não a
peça.

### Primer: a base para pintura

Se a peça vai ser pintada, o **primer** é o passo que faz a diferença
entre uma pintura que descasca e uma que dura: uma tinta de fundo, em
spray, que preenche as microfalhas e dá aderência para a tinta final.
Aplique em camadas finas, a uns 20 cm, deixe secar entre as demãos e
lixe levemente com lixa fina entre elas. Duas demãos + lixa fina
deixam a peça com aparência de injetada. Sem primer, a tinta destaca
as linhas das camadas.

## 9.8 Checklist do capítulo

- [ ] Sei onde está a costura e já conferi na prévia.
- [ ] Uso *Aligned* como padrão e sei quando trocar para *Rear* ou
      *Scarf joint*.
- [ ] Sei quando o *ironing* vale a pena e quanto tempo ele custa.
- [ ] Uso *monotonic* no topo e sei quando o *concentric* fica melhor.
- [ ] Sei que a parede externa é impressa mais devagar.
- [ ] Deixo o *slow down for holes* ligado em peças com furos.
- [ ] Sei a diferença de acabamento entre mesa texturizada e mesa lisa.
- [ ] Tenho lixa fina, alicate e estilete por perto para o
      pós-processamento.

## 9.9 Glossário rápido do capítulo

- **Costura (seam):** a marca vertical onde cada perímetro começa e
  termina.
- **Scarf joint:** junta em bisel no começo e fim do perímetro, que
  deixa a costura mais suave.
- **Ironing:** passada extra do bico quente sobre o topo, com pouco
  filamento, para alisar a superfície.
- **Monotonic:** padrão de topo em que todos os traços seguem a mesma
  direção, sem listras.
- **Concentric:** padrão de topo em que os traços seguem o contorno da
  peça, em anéis.
- **External perimeter first:** imprimir a parede externa antes das
  internas.
- **Slow down for holes:** redução de velocidade ao imprimir o contorno
  de furos.
- **Textured / smooth:** mesa texturizada (fundo fosco e granulado) e
  mesa lisa (fundo liso e brilhante).
- **Primer:** tinta de fundo em spray, que prepara a peça para a
  pintura final.

## 9.10 O que vem a seguir

Acabamento dominado: costura escondida, topo liso, paredes limpas,
furos redondos e um pós-processamento rápido. No **Capítulo 10**,
vamos falar de impressão com várias cores e materiais — o AMS, a
troca de filamento, a torre de purga e como evitar o desperdício que
acompanha as peças coloridas.

---

# Capítulo 10 — Multicolor e AMS: cores, trocas e desperdício

> **Sobre os nomes em inglês:** neste capítulo (e em todo o guia), os menus, botões e abas do Bambu Studio aparecem em inglês, como são exibidos no programa — por exemplo, *AMS*, *Flush*, *Prime Tower* e *Paint*. Dependendo do idioma configurado no seu Bambu Studio, esses nomes podem aparecer traduzidos para o português. O conteúdo é o mesmo; só a etiqueta muda.

Imprimir em várias cores é o recurso que mais impressiona numa Bambu Lab: a impressora troca de filamento sozinha, no meio da impressão, e a peça sai colorida da mesa. Por trás disso há um sistema mecânico — o AMS — e um custo real: cada troca desperdiça um pouco de filamento. Este capítulo mostra como o sistema funciona, como pintar o modelo e como reduzir o desperdício.

## 10.1 O que é o AMS e como ele funciona

**O que é:** AMS é a sigla de *Automatic Material System* — o sistema de troca automática de filamento da Bambu Lab. Em vez de um rolo só alimentando o bico, o AMS guarda vários rolos e empurra um deles por vez para a impressora, conforme o fatiador pede.

**Quando mexer:** só antes de fatiar. Durante a impressão, ele trabalha sozinho.

Cada unidade do AMS comporta **até 4 rolos**. Dá para ligar **até 4 unidades** na mesma impressora — até 16 filamentos numa única impressão, nas impressoras compatíveis. Na prática, uma unidade com 4 cores já basta.

Quando o fatiador pede uma troca, o AMS: (1) recolhe o filamento atual de volta para o rolo; (2) gira o rolo da próxima cor até a ponta chegar ao bico; (3) empurra o novo filamento até sair material pelo bico; (4) descarta o resto do filamento antigo que estava dentro do bico — é a purga (seção 10.4). Seu trabalho é carregar os rolos, informar cor e material de cada posição e configurar pintura e purga.

### O que o AMS não faz

O AMS **não mistura cores**. Ele não cria um tom novo combinando dois filamentos, como uma impressora jato de tinta. Cada parte da camada sai numa única cor. Degradês suaves não existem — o que existe é a troca de cores em blocos, camada por camada ou região por região.

Ele também não aceita qualquer filamento: materiais muito flexíveis (como TPU macio) ou muito abrasivos e frágeis não passam bem pelo sistema, e o próprio Bambu Studio avisa quando um material não é recomendado para o AMS. Na dúvida, use o rolo externo para esses materiais.

## 10.2 Carregando os rolos e configurando as cores

**O que é:** o passo que diz ao programa o que está em cada posição do AMS.

> **Atenção:** confira qual cor está em cada posição do AMS antes de fatiar. O programa pinta pelo que está no seletor — se o rolo vermelho está na posição 2 e o projeto acha que está na 1, as cores saem trocadas.


**Quando mexer:** sempre que trocar um rolo — antes de fatiar, nunca depois.

1. Abra a tampa do AMS e coloque o rolo no compartimento, com o filamento saindo por baixo, no sentido do alimentador.
2. Empurre a ponta do filamento pelo tubo até o alimentador puxar sozinho. Você vai sentir o motor agarrar o filamento — é o sinal de que ele foi aceito.
3. Na aba *Device* (ou na tela da impressora), confira cada posição: o programa identifica os rolos originais Bambu Lab pela etiqueta RFID. Rolos de outras marcas aparecem como desconhecidos — informe manualmente material (PLA, PETG etc.) e cor.
4. Na aba *Prepare*, os filamentos carregados aparecem na lista de filamentos da placa. É ali que você escolhe qual cor vai para qual parte do modelo.

![Dois filamentos no projeto: a posição 1 (verde) e a posição 2 (amarela), ambas PLA Basic — com duas cores, o botão de volumes de purga aparece](imagens/cap-10-02.png)

**A cor que você informa importa.** O Bambu Studio usa a cor configurada para mostrar a prévia colorida e calcular as trocas. Se você disser que o rolo é vermelho e ele é azul, a prévia mostra vermelho, a troca acontece na hora certa, mas a peça sai azul — e você só descobre no fim.

### A ponta do filamento

**O que é:** a ponta do filamento é o detalhe que mais causa falha de carregamento no AMS. Ela deve estar **cortada reta, sem dobra e sem rebarba**. Uma ponta torta ou amassada enrosca no tubo, o alimentador não puxa e a impressora para com erro de carregamento.

**Exemplo:** sempre que guardar um rolo ou trocar de cor, corte a ponta com um alicate de corte, em ângulo reto, e só então empurre no alimentador. São dois segundos que evitam a maior parte dos erros de AMS. O Capítulo 11 volta a esse assunto na parte de entupimentos e falhas de alimentação.

## 10.3 Pintando o modelo: Color Painting

**O que é:** a ferramenta que diz ao fatiador **onde vai cada cor**. Fica na barra de ferramentas da aba *Prepare* (ícone de pincel, ou o botão *Paint* na barra lateral com o objeto selecionado).

**Quando mexer:** depois de carregar as cores, antes de fatiar.

### Pincel (Brush)

**O que é:** pinta a superfície onde você clica e arrasta. Você escolhe a cor na paleta e ajusta o tamanho do pincel. É a ferramenta mais livre — boa para letras em relevo, olhos de um boneco, detalhes de uma peça decorativa.

**Exemplo:** chaveiro com um coração em relevo — escolha o vermelho, pincele só o coração e deixe o resto na cor base. Gire o modelo enquanto pinta: o pincel só alcança a superfície visível.

### Balde (Fill / Bucket)

**O que é:** preenche uma região inteira de uma só vez. Clique numa face e o programa preenche toda a área conectada com a cor escolhida — por exemplo, toda a base de um chaveiro, ou toda a lateral de uma caixa. É a mais rápida quando as cores seguem a geometria da peça.

**Cuidado:** em modelos com muitas faces pequenas, um detalhe pode exigir vários cliques — aí o pincel é mais rápido.

### Pintura por altura (Height Range)

**O que é:** colore o modelo em faixas horizontais: tudo abaixo de certa altura numa cor, tudo acima noutra. É a forma mais simples de fazer peças em duas cores — base de uma cor, texto em relevo de outra, por exemplo.

**Exemplo:** plaquinha de 10 mm de altura, camada de 0,2 mm. Defina 0 a 4 mm em preto e 4 a 10 mm em branco: a base sai preta e o texto em relevo, branco. É a mais previsível das três: o resultado é sempre uma linha reta na altura escolhida.

### Pintar por objeto: dividir para colorir

Quando o modelo é formado por **várias partes separadas** — um boneco com corpo, cabeça e acessórios, ou um conjunto de peças na mesa — atribua uma cor a cada objeto inteiro: selecione o objeto e escolha o filamento dele no painel. Cada objeto sai numa cor, e o fatiador faz as trocas automaticamente.

![Cubo pintado com o Color Painting: o círculo amarelo no topo foi pintado com o pincel na segunda cor (filamento 2); ao lado, o painel da ferramenta com o tamanho do pincel](imagens/cap-10-01.png)

## 10.4 A troca de filamento: Prime Tower e o "poop" de purga

**O que é:** a cada troca, o filamento novo precisa empurrar o resto do antigo para fora do bico. Se isso acontecesse em cima da peça, a cor antiga contaminaria a nova — um fio vermelho no meio de uma área branca. Por isso o Bambu Studio purga **fora da peça**, de duas formas.

> **Dica:** uma única troca de cor é o ideal: purga mínima, tempo mínimo. Se a prévia mostrar várias trocas, revise a pintura — quase certamente a divisão cortou o meio de alguma parte.


### A torre de purga (Prime Tower)

**O que é:** uma pequena torre impressa ao lado da peça, na mesma mesa. A cada troca de cor, o bico vai até a torre e deposita ali o filamento de transição, até a cor nova sair limpa. Só depois ele volta para a peça.

**Quando mexer:** a torre é ativada automaticamente com mais de uma cor — você a vê na prévia, ao lado do modelo. Ela ocupa espaço e consome filamento, mas garante a troca limpa. Na seção de multicolor das configurações de processo, dá para ajustar o tamanho: torre maior é mais segura, mas gasta mais. O tamanho padrão serve para a maioria das peças.

![Adesão à mesa (Bed adhesion) e torre de purga (Prime tower): brim automático de 5 mm e a torre ativada, com 35 mm de largura](imagens/cap-06-05.png)

### O "poop" de purga

**O que é:** além da torre, a impressora expele um pequeno monte de filamento purgado atrás da mesa — o famoso *poop*: o filamento antigo empurrado para fora do bico antes da torre, uma purga rápida que limpa o grosso da cor anterior.

só esvazie a bandeja de coleta atrás da mesa de tempos em tempos — se ela encher, os montes podem atrapalhar o movimento da mesa. É só resíduo: vai para o lixo (ou para a caixa de sobras — veja o Capítulo 12).

### Quantas trocas, afinal?

Cada troca de cor custa tempo e filamento. Uma peça com duas cores trocando a cada camada tem dezenas de trocas; a mesma peça com as cores divididas por altura (base de uma cor, topo de outra) tem **uma única troca**. Essa é a diferença mais importante deste capítulo: **o número de trocas depende de como as cores estão distribuídas no modelo**, não só de quantas cores existem.

**Exemplo:** um cubo de 25 mm, camada de 0,2 mm, com as laterais em duas cores alternadas, troca de cor em quase todas as 125 camadas. O mesmo cubo com a metade de baixo numa cor e a metade de cima noutra troca **uma vez só**. Antes de imprimir, olhe na prévia quantas trocas o fatiador previu e quanto de purga será gasto. Se assustar, reorganize as cores — a seção 10.5 mostra como.

## 10.5 O desperdício: por que multicolor gasta tanto (e como reduzir)

**O que é:** multicolor gasta mais filamento que uma cor só, porque a cada troca o bico precisa ser limpo — e essa limpeza é filamento jogado fora. Em peças com muitas trocas, a purga pode passar do filamento da própria peça. Não é defeito — é o preço da troca de cor num sistema de bico único. Mas dá para reduzir muito.

> **Exemplo:** o *Flush into Infill* manda a purga para dentro da peça, e a *Prime Tower* encolhe. Numa plaquinha com preenchimento suficiente, a purga some dentro do miolo em vez de virar torre.


### Volumes de purga (Flush Volumes)

**O que é:** a quantidade de filamento purgada em cada troca, em milímetros cúbicos. O Bambu Studio calcula um valor padrão para cada par de cores — de preto para branco exige mais purga do que de branco para amarelo, porque o preto contamina mais.

**Quando mexer:** no botão *Flushing Volumes* na aba *Prepare*, ao lado da lista de filamentos. **Regra:** reduza com cuidado e teste — diminuir demais deixa a cor antiga aparecendo na nova (um branco levemente cinza, um amarelo esverdeado); aumentar demais é jogar filamento fora.

### Purgar no preenchimento (Flush into Infill / Flush into Object)

**O que é:** a técnica que mais economiza filamento em impressão multicolor. Em vez de purgar tudo na torre, o fatiador purga **dentro da peça**, no preenchimento (*infill*) ou em partes internas que não aparecem.

- *Flush into Infill*: o filamento de transição é depositado dentro da peça, como parte do preenchimento. O interior fica com cores misturadas, mas ninguém vê o interior.
- *Flush into Object*: o filamento de transição vai para dentro de outro objeto da mesma impressão — por exemplo, uma peça de teste ou um objeto que será impresso de qualquer forma.

**Quando mexer:** nas configurações de processo, na seção de multicolor. **Valor inicial:** ative *Flush into Infill* sempre que a peça tiver preenchimento suficiente — com 15% a 20%, boa parte da purga some para dentro da peça e a torre encolhe. Em peças ocas ou com preenchimento muito baixo, a torre continua fazendo a maior parte do trabalho.

### Outras formas de reduzir o desperdício

- **Menos trocas por camada:** prefira dividir as cores por altura ou por objeto, em vez de misturar cores na mesma camada. Cada camada com duas cores é uma troca; uma peça com as cores empilhadas verticalmente troca uma vez só.
- **Imprima várias peças iguais de uma vez:** as trocas acontecem por camada, não por peça. Imprimir quatro chaveiros iguais na mesma mesa custa praticamente as mesmas trocas que imprimir um só — o custo de purga se divide entre as peças.

> **Regra de bolso:** antes de imprimir uma peça multicolor, confira na prévia quanto do filamento total é purga. Se a purga passar de metade do total, vale repensar a pintura — quase sempre há uma forma de cortar as trocas pela metade sem mudar o visual da peça.

## 10.6 Usando o AMS com material de suporte

**O que é:** o AMS não serve só para cores — ele também troca **materiais**. A aplicação mais útil é o material de suporte: peça num material, suportes noutro — que se solta com facilidade ou dissolve em água.

> **Atenção:** material de suporte no AMS precisa combinar em temperatura com o material da peça. Suporte de PLA numa peça de PETG — ou o contrário — não gruda direito e a troca vira entupimento.


**Quando usar:**

- **Suporte em PETG para peça em PLA (ou o contrário):** PLA e PETG não grudam bem um no outro. Com suportes em PETG sob uma peça de PLA, o suporte se solta com muito menos esforço — e a superfície fica mais limpa. O Capítulo 6 explica os suportes em detalhe.
- **Filamento de suporte solúvel:** filamentos próprios para suporte que dissolvem em água. A peça vai para um recipiente com água depois de impressa, o suporte some e sobra só a peça, com a superfície inferior perfeita. É mais caro e mais lento, mas é a melhor solução para geometrias internas complicadas.

**Como configurar:** atribua o material de suporte na seção de suportes do perfil de processo e carregue o rolo correspondente numa posição do AMS. O fatiador faz as trocas sozinho — e cada troca de material também tem purga. Vale a pena quando a peça tem suportes difíceis de remover à mão.

### Filamento de suporte e filamento de purga: não confunda

- **Filamento de suporte** é o material usado para imprimir os suportes — pode ser um material comum (PETG) ou um material solúvel feito para isso.
- **Filamento de purga** não é um produto: é só o nome do filamento descartado durante a purga (o *poop* e a torre). Não existe um rolo de "filamento de purga" para comprar — a purga usa os próprios filamentos da impressão.

## 10.7 AMS lite vs. AMS: as diferenças práticas

Quem tem uma A1 encontra o **AMS lite**, versão mais simples e aberta. Quem tem X1 ou P1 encontra o **AMS** fechado, em forma de caixa. Os dois trocam filamentos automaticamente, mas com diferenças práticas importantes:

| | AMS | AMS lite |
|---|---|---|
| Formato | Caixa fechada | Aberto, rolos expostos |
| Posições | 4 por unidade, até 4 unidades | 4 rolos |
| Proteção contra umidade | A caixa fechada protege mais; aceita sílica dentro | Rolos expostos ao ar do ambiente |
| Filamentos flexíveis | Não recomendado | Aceita melhor o TPU, por ter caminho mais curto e menos curvas |
| Troca de rolo | Abrir a tampa, encaixar o rolo | Encaixar o rolo no suporte, bem visível |
| Custo | Mais caro | Mais barato |

Na prática: o AMS fechado é melhor para materiais que sofrem com umidade e para empilhar unidades. O AMS lite é mais simples, mais barato e lida melhor com TPU — mas deixa os rolos expostos ao ar. A pintura, a purga, a torre e a economia valem iguais para os dois — a diferença está no hardware, não no programa.

## 10.8 Dicas para o AMS não travar

A maior parte dos problemas de AMS não é defeito — é manejo. Quatro cuidados resolvem quase tudo:

> **Atenção:** rolo mal enrolado ou com a ponta solta trava o AMS. Antes de culpar o programa, confira o rolo: ponta presa, carretel sem trinca e filamento sem nó por baixo das voltas.


### Rolo mal enrolado

Um rolo com enrolamento frouxo, voltas cruzadas ou a ponta solta por baixo das outras voltas trava dentro do AMS: o filamento prende, o motor força e a impressora para com erro de alimentação. Ao abrir um rolo novo, confira o enrolamento — as voltas devem estar paralelas e firmes. E **nunca solte a ponta do filamento** sem segurar o rolo: se ela escapar por baixo das voltas, o rolo está praticamente perdido para o AMS.

### Ponta do filamento

Ponta cortada reta, sem dobra e sem rebarba, sempre — é a causa número um de falha de carregamento. Corte antes de carregar e de novo antes de guardar o rolo.

### Umidade

Filamento úmido fica quebradiço e quebra dentro do tubo do AMS, no meio da impressão. O pedaço quebrado entope o caminho e a troca falha. Se o filamento estala durante a impressão ou quebra ao dobrar, seque o rolo antes de usar no AMS. No AMS fechado, mantenha sílica dentro da caixa e troque-a quando saturar (ela muda de cor). No AMS lite, guarde os rolos fora de uso em sacos fechados com sílica.

### Rolos de outras marcas e rolos quase vazios

Rolos de outras marcas funcionam no AMS, mas atenção ao diâmetro do carretel e ao peso. Carretéis muito largos ou estreitos podem não girar bem na caixa; carretéis de papelão soltam fibras e deformam com a umidade. Rolo quase vazio também dá problema: com pouco filamento, ele enrola mais frouxo e a ponta final vem curvada. Se a impressão precisa de mais filamento do que resta no rolo, o AMS não completa sozinho com outro rolo igual, a menos que você configure o *auto-refill*. Para peças grandes, comece com rolo cheio.

## 10.9 Checklist: antes de imprimir em multicolor

- [ ] Rolos carregados nas posições certas, com material e cor conferidos no programa.
- [ ] Pontas dos filamentos cortadas retas.
- [ ] Modelo pintado — confira a prévia colorida, girando o modelo para ver todos os lados.
- [ ] *Prime Tower* ativada e posicionada sem invadir a área da peça.
- [ ] *Flush into Infill* ativado, se a peça tem preenchimento suficiente.
- [ ] Volumes de purga conferidos — reduza só o que você testou antes.
- [ ] Tempo e consumo conferidos na prévia — incluindo o filamento de purga.
- [ ] Bandeja de coleta do *poop* esvaziada.
- [ ] Sílica do AMS em dia (no AMS fechado).

## 10.10 O que vem a seguir

Você já sabe como o AMS funciona, como pintar um modelo e onde o desperdício se esconde. No **Capítulo 11**, vamos para o outro lado da moeda: quando a impressão dá errado — entupimentos, falhas de aderência, *stringing*, *warping* — como identificar a causa e como resolver, problema por problema.

---

# Capítulo 11 — 20 problemas comuns, com causa e solução

## Introdução: como diagnosticar antes de consertar

Quase todo defeito tem mais de uma causa possível. A tentação é mexer em cinco parâmetros de uma vez e torcer — e quando a peça sai boa, você não sabe o que funcionou. Na semana seguinte, o problema volta e você começa do zero.

O método deste capítulo vale para os 20 problemas abaixo:

1. **Olhe a peça com calma.** Anote onde o defeito aparece, quando ele começa e se acontece sempre ou só às vezes.
2. **Suspeite da causa mais comum primeiro.** Cada problema lista as causas da mais comum para a menos comum. Comece pela primeira — na maioria das vezes, é ela.
3. **Mude UMA coisa por vez.** Ajuste um parâmetro, imprima uma peça pequena de teste (um cubo de calibração, por exemplo) e compare.
4. **Anote o que mudou.** Registre o que você ajustou, em que direção e qual foi o resultado.

## Antes de mexer em qualquer parâmetro: as cinco verificações de 2 minutos

Antes de abrir a lista, passe por estas cinco verificações — elas resolvem uma parte surpreendente dos defeitos.

1. **A mesa está limpa?** Passe o dedo: se houver poeira, gordura ou resíduo, lave a mesa com água morna e detergente neutro e seque bem. Mesa suja é a causa número um de descolamento (problema 11.1).
2. **O filamento no programa é o mesmo que está na impressora?** Confira o perfil na aba *Preparar*: material, marca e cor. Imprimir PETG com perfil de PLA — ou o contrário — dá errado em temperatura, aderência e fluxo ao mesmo tempo.
3. **O bico é o mesmo do perfil?** Se trocou o bico de 0,4 mm por um de 0,6 mm (ou o contrário) sem atualizar o perfil, todos os cálculos de fluxo e largura de linha saem errados.
4. **O filamento está seco?** Rolo aberto há semanas, dias úmidos ou estalos durante a impressão: suspeite de umidade (problema 11.15).
5. **A primeira camada saiu boa?** Acompanhe os primeiros minutos: linhas unidas, sem falhas e sem ondulação. Se a primeira camada está ruim, pare ali (problema 11.7).

Se as cinco passaram e o problema continua, abra o problema correspondente e siga as causas na ordem.

---

## 11.1 Peça descolando da mesa

**Você vê:** a peça começa bem, mas em algum momento se solta da mesa — inteira ou só de um lado — e a impressora continua imprimindo no ar, formando um emaranhado de filamento.

> **Atenção:** peça descolando da mesa? Limpe a mesa antes de qualquer outro ajuste. Gordura e poeira são a causa número um — e nenhum ajuste de temperatura compensa mesa suja.


**Causa provável:** (1) mesa suja — gordura, poeira e resíduos, a causa número um; (2) primeira camada mal ajustada — bico longe demais da mesa; (3) mesa fria demais — PLA pede 55–65 °C, PETG e ABS pedem mais; (4) área de contato pequena — peças altas e estreitas; (5) corrente de ar ou ambiente frio.

**Faça:** (1) Lave a mesa com água morna e detergente neutro, esfregue com esponja macia, enxágue e seque bem. Em mesas texturizadas, água e detergente valem mais que álcool isopropílico. Depois, não toque na superfície. (2) Refaça o nivelamento; as linhas da primeira camada devem sair levemente achatadas e unidas, sem falhas. (3) Suba a mesa 5 °C por vez (por exemplo, de 55 para 60 °C no PLA). (4) Ative o *brim*: *Build plate adhesion type → Brim*, com borda de 5–10 mm. Para base muito pequena, use *Raft*. (5) Imprima longe de janelas e correntes de ar.

---

## 11.2 Warping — cantos levantados

**Você vê:** os cantos da base se levantam da mesa durante a impressão, como se a peça "encolhesse" para dentro. A base fica arqueada e, em casos graves, a peça descola por completo. Muito comum em peças grandes e planas, principalmente em ABS e ASA.

**Causa provável:** (1) contração do material ao resfriar — os cantos esfriam primeiro e puxam o resto para cima; (2) mesa fria demais — ABS e ASA pedem 90–110 °C; (3) ambiente frio ou com corrente de ar; (4) primeira camada fraca.

**Faça:** (1) Suba a mesa: ABS/ASA 95–110 °C; PETG 70–85 °C. Suba de 5 em 5 °C. (2) Ative o *brim* (largo, 8–15 mm) ou o *raft*. (3) Reduza a ventoinha nas primeiras camadas (*Fan speed* perto de 0%). (4) Imprima com a impressora fechada (ou cubra uma impressora aberta), longe de janelas e ventiladores. (5) Se nada resolver, imprima em PLA — ele encolhe bem menos que o ABS.

[ILUSTRAÇÃO: foto de uma peça com os cantos da base visivelmente levantados, ao lado da mesma peça impressa com brim, com a base reta]

---

## 11.3 Entupimento do bico

**Você vê:** o filamento para de sair — ou sai em fio fino, irregular, com falhas. Às vezes a impressora continua se movendo sem depositar nada; outras vezes, o extrusor faz um "clique" repetido. Pode aparecer no meio de uma impressão que começou perfeita.

> **Dica:** antes de trocar o bico entupido, aqueça-o na temperatura do filamento e empurre filamento manualmente para desobstruir. Entupimento parcial sai assim na maioria das vezes — e trocar bico sem precisar é gasto à toa.


**Causa provável:** (1) resíduo carbonizado dentro do bico; (2) filamento com umidade ou de má qualidade; (3) bico frio demais para o material; (4) retração excessiva — o filamento quente endurece numa parte fria do extrusor e forma um tampão; (5) troca de material sem purga suficiente.

**Faça:** (1) Aqueça o bico na temperatura do material (cerca de 220 °C para PLA) e empurre o filamento manualmente até sair um fio contínuo. (2) Se não sair, faça um *cold pull*: aqueça, empurre o filamento, deixe esfriar até 90–100 °C e puxe de uma vez — ele traz a sujeira junto. Repita duas ou três vezes até a ponta sair limpa. (3) Em último caso, troque o bico — se o problema volta sempre, ele pode estar gasto ou com o furo alargado. (4) Depois de desentupir, suba o bico 5 °C e observe se o fluxo fica estável. (5) Reduza a retração se o entupimento acontece sempre no mesmo ponto: *Retraction length* em torno de 0,5–1,0 mm em extrusão direta (Bambu Lab) é um bom ponto de partida.

---

## 11.4 Stringing — fios entre partes

**Você vê:** fios finos de plástico ligam uma parte da peça à outra, como teia de aranha. Aparecem onde o bico viaja de um ponto a outro sem imprimir — várias torres, buracos, partes separadas.

> **Atenção:** stringing com filamento novo quase sempre é umidade, não retração. Seque o rolo primeiro; só mexa na retração se os fios continuarem com o filamento seco.


**Causa provável:** (1) retração insuficiente — o filamento escorre do bico durante o deslocamento; (2) bico quente demais; (3) filamento úmido — a umidade vira vapor e empurra o filamento para fora; (4) deslocamento lento — o bico demora a chegar ao próximo ponto.

**Faça:** (1) Suba o *Retraction length* cerca de 0,2 mm por vez. Em impressoras Bambu, 0,5 a 1,0 mm costuma bastar; acima disso, há risco de entupimento (problema 11.3). (2) Baixe o bico 5 °C por vez, até o menor valor em que o material ainda funde bem. (3) Ative o *Wipe while retracting* e o *Avoid crossing walls*. (4) Aumente a *Travel speed* em torno de 10–20%. (5) Se os fios persistirem, seque o filamento (problema 11.15).

---

## 11.5 Under-extrusion — falhas, linhas faltando

**Você vê:** a peça sai com linhas falhando, paredes finas demais, furos inesperados e camadas incompletas. Contra a luz, dá para ver através das paredes. A peça fica frágil e, em casos graves, parece uma esponja.

**Causa provável:** (1) fluxo (*flow rate*) baixo; (2) bico parcialmente entupido; (3) bico frio demais; (4) velocidade alta demais; (5) filamento escorregando no extrusor — a engrenagem patina; (6) diâmetro do filamento configurado errado — se o programa acha 1,75 mm e o filamento tem 1,70 mm, o fluxo sai errado.

**Faça:** (1) Calibre o fluxo (menu *Calibration → Flow rate*): o programa imprime padrões e você escolhe o melhor. Ajuste o *Flow ratio* em passos de 0,02. (2) Suba o bico 5 °C. (3) Reduza a velocidade 20–30% para testar se o problema é capacidade de extrusão — filamentos comuns têm um limite de fluxo em torno de 15–25 mm³/s. (4) Meça o diâmetro real com paquímetro em três pontos do rolo e corrija no perfil (*Filament diameter*). (5) Limpe a engrenagem do extrusor — poeira acumulada faz patinar. (6) Falhas sempre no mesmo ponto: suspeite de entupimento parcial (problema 11.3).

---

## 11.6 Over-extrusion — excesso, bolhas

**Você vê:** excesso de material: bolhas e caroços na superfície, cantos inchados, detalhes pequenos entupidos de plástico e dimensões maiores do que o modelo. A primeira camada pode ondular e o bico pode arrastar no excesso (veja também o problema 11.16).

**Causa provável:** (1) fluxo (*flow rate*) alto; (2) bico perto demais da mesa — o material é espremido para os lados; (3) bico quente demais; (4) diâmetro configurado errado — se o programa acha 1,75 mm e o filamento tem 1,80 mm, sai material demais.

**Faça:** (1) Calibre o fluxo (menu *Calibration → Flow rate*) e reduza o *Flow ratio* em passos de 0,02 até as bolhas sumirem. (2) Afaste o bico da mesa: *Z-offset* para cima em torno de 0,02–0,05 mm, ou refaça o nivelamento. (3) Baixe o bico 5 °C por vez. (4) Meça o diâmetro real com paquímetro e corrija no perfil (*Filament diameter*). (5) Confira a prévia em *Preview*: se as linhas da primeira camada se sobrepõem muito, o fluxo está alto.

---

## 11.7 Primeira camada ruim — muito grudada ou muito solta

**Você vê:** dois extremos. **Muito solta** — linhas separadas, como espaguete, e a peça descola. Ou **muito grudada** — linhas espremidas, ondulações, o bico arrasta e a base fica com textura de "elefante" (veja também o problema 11.17). O ideal: linhas levemente achatadas, unidas, sem falhas nem sobreposição.

**Causa provável:** (1) distância bico–mesa errada; (2) mesa desnivelada — um lado bom, o outro ruim; (3) mesa suja ou com resíduo; (4) primeira camada rápida demais; (5) primeira camada fria demais.

**Faça:** (1) Refaça o nivelamento com mesa e bico aquecidos, na temperatura de impressão. (2) Imprima um teste de primeira camada — um quadrado fino cobrindo boa parte da mesa — e ajuste o *Z-offset* em passos de 0,02 mm até as linhas ficarem unidas e lisas. (3) Reduza a velocidade da primeira camada para 20–30 mm/s (*Initial layer speed*). (4) Suba a mesa 5 °C e o bico 5 °C só na primeira camada (*Initial layer nozzle temperature*). (5) Limpe a mesa antes do teste — sem mesa limpa, nenhum ajuste de altura é confiável.

[ILUSTRAÇÃO: comparação lado a lado de três primeiras camadas — linhas separadas e soltas, linhas unidas e lisas, e linhas espremidas com ondulações]

---

## 11.8 Layer shift — camadas deslocadas

**Você vê:** um degrau repentino: a partir de certa altura, todas as camadas estão deslocadas para o lado, como se alguém tivesse empurrado a peça no meio da impressão. Pode acontecer uma ou várias vezes na mesma peça.

> **Dica:** layer shift — camadas deslocadas de repente — quase sempre é mecânico: correia frouxa, peça que bateu no bico ou mesa que se moveu. Confira a mecânica antes de culpar o fatiamento.


**Causa provável:** (1) colisão do bico com a peça — uma parte levantada bate no bico e a impressora perde a posição (veja o problema 11.16); (2) velocidade ou aceleração alta demais — o motor perde passos; (3) correia frouxa ou polia solta — a correia do eixo X ou Y escorrega; (4) peça descolando da mesa; (5) impressora instável.

**Faça:** (1) Confira se a peça descolou ou empenou: se sim, resolva primeiro o problema 11.1 ou 11.2. (2) Reduza velocidade e aceleração 20–30% e teste com a mesma peça. (3) Confira a tensão das correias: firmes, sem folga, sem estarem esticadas ao ponto de cantar. Aperte os parafusos das polias. (4) Ative o *Z-hop* (problema 11.16). (5) Coloque a impressora sobre uma superfície firme e nivelada.

---

## 11.9 Ringing / ghosting — ondulações perto de cantos

**Você vê:** perto de cantos, letras e mudanças bruscas de direção, a superfície mostra ondulações — linhas que repetem o formato do canto e vão sumindo aos poucos, como um eco. Mais visível em superfícies lisas e brilhantes; não afeta a resistência, só o acabamento.

**Causa provável:** (1) velocidade e aceleração altas demais — a impressora vibra ao frear e acelerar nos cantos; (2) estrutura vibrando — mesa frouxa, base instável ou peças soltas; (3) pressão avançada (*pressure advance*) desajustada.

**Faça:** (1) Reduza a velocidade das paredes externas (*Outer wall speed*) para 30–50 mm/s. (2) Reduza a aceleração (*Acceleration*) 20–30%. (3) Confira se a impressora está firme: aperte parafusos, confira a mesa, use uma base rígida. (4) Calibre a pressão avançada (menu *Calibration → Flow dynamics*). (5) Se o problema persistir só em um eixo, suspeite de correia frouxa nesse eixo (veja o problema 11.8).

---

## 11.10 Costura muito visível

**Você vê:** uma linha vertical percorre a lateral da peça, do início ao fim — é a costura, o ponto onde cada camada começa e termina. Em peças cilíndricas ela aparece como uma cicatriz reta. Quando muito marcada, forma uma saliência ou falha ao longo de toda a altura.

**Causa provável:** (1) posição da costura mal escolhida — o modo padrão alinha todos os inícios de camada no mesmo ponto; (2) retração desajustada no início da camada; (3) pressão avançada desajustada.

**Faça:** (1) Mude o modo da costura: em *Seam position*, experimente *Aligned* (alinhada num canto, onde ela some no ângulo), *Nearest* (espalha um pouco) ou *Random* (esconde a linha, mas espalha pequenas marcas pela peça). Para peças com canto vivo, *Aligned* no canto é quase sempre a melhor escolha. (2) Ative o *Wipe* (limpeza do bico ao fim da camada). (3) Ajuste a retração em passos pequenos (problema 11.4): costura com bolha indica retração curta demais; com falha, longa demais. (4) Calibre a pressão avançada (menu *Calibration → Flow dynamics*).

![Prévia do cilindro na camada 22: a costura alinhada aparece como uma linha vertical branca na frente da peça](imagens/cap-11-03.png)

---

## 11.11 Suporte que não sai ou marca demais

**Você vê:** depois da impressão, o suporte não quer sair: gruda na peça, quebra em pedacinhos ou arranca lascas do modelo. No outro extremo, quando sai, deixa marcas profundas na superfície que tocava — textura áspera ou pequenos buracos.

**Causa provável:** (1) distância entre suporte e peça (*Z distance*) pequena demais — o suporte funde com a peça; (2) interface de suporte densa demais; (3) suporte do tipo errado — *Tree* (árvore) e *Normal* se comportam muito diferente; (4) material de suporte igual ao da peça.

**Faça:** (1) Aumente o *Top Z distance* para 0,15–0,25 mm — com bico de 0,4 mm, algo perto de 0,2 mm costuma separar bem sem deixar a superfície despencar. (2) Reduza a densidade da interface (*Support interface density*) para 60–80% e use apenas 2–3 camadas de interface. (3) Troque o tipo: *Tree* toca a peça em poucos pontos e sai mais fácil em superfícies curvas; *Normal* sustenta melhor áreas planas e grandes. (4) Com AMS, use um material de interface diferente (por exemplo, PETG como interface de uma peça de PLA): materiais diferentes não grudam e o suporte sai limpo. (5) Remova o suporte com a peça ainda morna, com alicate de corte e paciência — puxar com força arranca lascas.

---

## 11.12 Buracos e falhas no topo

**Você vê:** o topo da peça — superfícies planas e horizontais — sai com buracos, falhas ou uma textura de "grade" aparecendo por baixo. Em peças com topo curvo, aparecem degraus ou rasgos. A peça parece incompleta por cima, mesmo com as laterais perfeitas.

**Causa provável:** (1) poucas camadas de topo; (2) preenchimento (*infill*) muito baixo — o topo afunda entre as linhas do preenchimento; (3) under-extrusion no topo (veja o problema 11.5); (4) velocidade alta nas camadas de topo.

**Faça:** (1) Aumente as camadas de topo (*Top shell layers*) para 4–6 camadas em peças comuns; em peças com preenchimento baixo, 5–7 camadas. (2) Suba o preenchimento para 15–25% ou troque o padrão para *Grid* ou *Gyroid*. (3) Ative o *Ironing* (alisamento): o bico passa de novo sobre o topo, quente e sem extrusão. Deixe a velocidade de *Ironing* baixa (15–30 mm/s). (4) Reduza a velocidade das camadas de topo (*Top surface speed*) 20–30%.

---

## 11.13 Paredes com frestas — gaps entre linhas

**Você vê:** as paredes mostram frestas: linhas paralelas que não se encostam, deixando vãos por onde entra luz. A peça fica frágil, pode vazar líquido e o acabamento fica áspero. Aparecem principalmente em paredes finas e em curvas.

**Causa provável:** (1) under-extrusion (veja o problema 11.5); (2) largura de linha incompatível com a espessura da parede — parede de 1,0 mm com linha de 0,45 mm deixa 0,1 mm sem preencher; (3) poucas paredes — com um só perímetro, qualquer falha vira fresta; (4) sobreposição entre preenchimento e parede baixa demais.

**Faça:** (1) Resolva primeiro qualquer under-extrusion (problema 11.5): calibre o fluxo e confira o bico. (2) Aumente as paredes (*Wall loops*) para 3–4 em peças funcionais. Use pelo menos 2–3 paredes por padrão em peças que precisam de resistência. (3) Ative o *Detect thin walls* — o fatiador passa a preencher paredes finas demais que antes eram ignoradas. (4) Aumente a sobreposição entre preenchimento e parede (*Infill/wall overlap*) para 20–30%. (5) Se a parede tem espessura estranha (por exemplo, 1,0 mm), ajuste a largura de linha (*Line width*) para um valor que divida a espessura — ou modele a parede com espessura múltipla da largura de linha (para bico de 0,4 mm: 0,8 mm, 1,2 mm, 1,6 mm...).

---

## 11.14 Peça quebrando entre camadas — baixa adesão entre camadas

**Você vê:** a peça se parte ao longo de uma camada, como se fosse feita de folhas empilhadas. Às vezes quebra na mão com pouca força; às vezes rachaduras aparecem sozinhas depois de um tempo. A quebra é sempre horizontal, na junção entre duas camadas.

**Causa provável:** (1) bico frio demais — as camadas não fundem uma na outra; (2) resfriamento forte demais — a ventoinha esfria a camada antes da próxima chegar; (3) velocidade alta demais; (4) material úmido (veja o problema 11.15); (5) altura de camada grande demais para o bico.

**Faça:** (1) Suba o bico 5–10 °C. Para ABS e ASA, trabalhe na faixa alta recomendada pelo fabricante. (2) Reduza a ventoinha (*Fan speed*) para 30–50% em ABS/ASA — ou desligue-a nas primeiras camadas. Em PLA, reduza para 50–70% se a peça estiver quebrando. (3) Reduza a velocidade de impressão 20–30%. (4) Reduza a altura de camada: para bico de 0,4 mm, fique em 0,16–0,24 mm quando a resistência entre camadas importa. (5) Seque o filamento antes de tentar outros ajustes (problema 11.15).

---

## 11.15 Filamento estalando / bolhas — umidade

**Você vê:** durante a impressão, o filamento estala, chia ou solta vaporzinho no bico. A peça sai com bolhas, furinhos e superfície áspera, e o fluxo fica irregular. Piora em rolos abertos há semanas e em dias úmidos.

**Causa provável:** (1) filamento absorveu umidade do ar — PLA, PETG e principalmente nylon e TPU absorvem água; no bico quente, a água vira vapor e forma bolhas; (2) armazenamento inadequado — rolo aberto, fora de saco fechado, em ambiente úmido; (3) rolo novo já úmido — alguns chegam úmidos de fábrica, principalmente os mais baratos.

**Faça:** (1) Seque o filamento: use um secador de filamento, o forno da impressora se ela tiver essa função, ou um forno comum em temperatura baixa e controlada (45–55 °C para PLA, 60–65 °C para PETG, por algumas horas). Nunca use temperatura alta demais — o filamento pode amolecer e grudar no rolo. (2) Depois de seco, imprima uma peça de teste: se os estalos sumiram e a superfície ficou lisa, o problema era umidade. (3) Sem secador, guarde o rolo num saco fechado com sílica por um ou dois dias — mais lento do que secar com calor. (4) Em casos extremos, descarte o trecho inicial do rolo: a parte de fora absorve mais umidade do que o miolo. Rolos abertos há mais de um ou dois meses em clima úmido quase sempre precisam de secagem.

[ILUSTRAÇÃO: foto de uma peça com bolhas e superfície áspera por umidade, ao lado da mesma peça impressa com o filamento seco, com superfície lisa]

---

## 11.16 Bico arrastando na peça — colisão, Z-hop

**Você vê:** durante os deslocamentos, o bico raspa na peça já impressa: você ouve um barulho de arrasto, vê marcas de raspagem no topo e, em casos graves, o bico empurra a peça, desloca camadas (problema 11.8) ou derruba a peça da mesa. Aparece mais em peças com partes altas e em impressões com várias peças na mesa.

**Causa provável:** (1) over-extrusion — o excesso forma saliências no caminho do bico (veja o problema 11.6); (2) warping ou cantos levantados (veja o problema 11.2); (3) *Z-hop* desativado — o bico não levanta durante os deslocamentos; (4) primeira camada com excesso.

**Faça:** (1) Ative o *Z-hop* (*Z-hop type → Normal* ou *Spiral*) com altura de 0,2–0,4 mm. O custo é um pouco mais de tempo de impressão. (2) Resolva a causa de fundo: over-extrusion, calibre o fluxo (problema 11.6); warping, ajuste mesa e *brim* (problema 11.2). (3) Ative o *Avoid crossing walls*. (4) Reduza a velocidade de deslocamento (*Travel speed*) 10–20% se as batidas continuarem.

---

## 11.17 Elephant's foot — base alargada

**Você vê:** a base da peça fica mais larga do que o resto — um "pé de elefante" de um ou dois milímetros ao redor do contorno inferior. A peça não encaixa onde deveria.

**Causa provável:** (1) bico perto demais da mesa — a primeira camada é espremida e o material transborda para os lados; (2) primeira camada quente demais; (3) mesa quente demais — a base permanece mole e cede sob o peso das camadas de cima.

**Faça:** (1) Ajuste o *Z-offset* para cima em passos de 0,02 mm, ou refaça o nivelamento — a primeira camada deve ficar levemente achatada, não esmagada. (2) Use a compensação de pé de elefante: *Elephant foot compensation* com 0,1–0,2 mm — o fatiador encolhe só as primeiras camadas. (3) Baixe a mesa 5 °C e a primeira camada do bico 5 °C. (4) Se o problema for só estético, lixe a base depois — mas corrija a causa, porque base alargada indica primeira camada espremida demais.

---

## 11.18 Impressão parando no meio / filamento acabando

**Você vê:** a impressão para no meio: a impressora continua se movendo, mas nada sai do bico, ou ela para de vez e mostra erro. Outra versão: o filamento acaba no meio da peça e a impressora não percebe.

**Causa provável:** (1) filamento acabou; (2) filamento embolado no rolo — o fio se cruzou e travou; (3) entupimento no meio da impressão (veja o problema 11.3); (4) queda de energia ou falha no cartão microSD; (5) sensor de filamento desligado ou com defeito.

**Faça:** (1) Se o filamento acabou e a impressora pausou: troque o rolo, empurre o filamento até sair pelo bico e retome. Nas Bambu Lab com AMS, a troca para outro rolo do mesmo material pode ser automática — configure o *AMS auto refill* na aba *Dispositivo*. (2) Se o filamento embolou: desenrole o trecho com calma, reenrole com o fio sempre tensionado e nunca solte a ponta sem prendê-la nos furos laterais do carretel. (3) Se houve entupimento, siga o problema 11.3 e retome do ponto em que parou, se a impressora oferecer o *Resume*. (4) Se a impressão morreu por falta de energia: com recuperação de queda de energia, retome; sem ela, a peça está perdida — meça a altura impressa e, se valer a pena, imprima só o restante e cole as partes. (5) Confira se o sensor de filamento está ativado.

---

## 11.19 Cores trocando errado no multicolor

**Você vê:** numa impressão multicolor, as cores saem erradas: uma cor aparece onde deveria estar outra, há manchas da cor anterior dentro da nova, ou a troca acontece no lugar errado da peça. Às vezes a impressora troca de cor, mas a peça sai toda de uma cor só.

**Causa provável:** (1) ordem das cores no AMS diferente da do projeto — o programa acha que a posição 1 é vermelha, mas o rolo vermelho está na posição 2; (2) purga insuficiente — resta material da cor anterior no bico; (3) cores atribuídas ao objeto errado; (4) materiais diferentes no AMS — trocar PLA por PETG no meio da impressão não funciona bem, as temperaturas são diferentes.

**Faça:** (1) Confira a correspondência de cores antes de imprimir: na aba *Preparar*, compare cada posição do AMS com a cor usada no modelo. (2) Aumente o volume de purga (*Flushing volumes*), principalmente de cor escura para cor clara — trocas de preto para branco pedem o maior volume de purga. (3) Use a torre de purga (*Prime tower*) quando o modelo tiver trocas frequentes. (4) Na ferramenta de pintura (*Paint*), confira parte por parte qual cor foi aplicada — um clique errado pinta a região inteira com a cor errada. (5) Use o mesmo material em todas as posições do AMS numa mesma impressão (todo PLA, por exemplo).

---

## 11.20 Tempo estimado muito diferente do real

**Você vê:** o Bambu Studio estima 2 horas, mas a impressão leva 3. Ou estima 5 horas e termina em 3 horas e meia — o suficiente para atrapalhar o planejamento.

> **Exemplo:** o tempo estimado da prévia é uma estimativa: variação pequena em relação ao real é normal. Diferença grande e sistemática — sempre 30% a mais, por exemplo — pede revisão de aceleração e velocidade volumétrica.


**Causa provável:** (1) aceleração real diferente da configurada — se a impressora limita a aceleração no firmware, o tempo real cresce; (2) calibrações automáticas antes da impressão — nivelamento, calibração de fluxo e de pressão avançada levam vários minutos e não entram na estimativa; (3) trocas de cor e purgas — cada troca no AMS leva tempo, e em peças multicolor esse tempo soma horas; (4) aquecimento e resfriamento — não estão na estimativa; (5) velocidade limitada pelo fluxo máximo do material.

**Faça:** (1) Some uma margem: em impressões comuns, acrescente 10–15%; em multicolor, acrescente o tempo de cada troca (1–2 minutos por troca) multiplicado pelo número de trocas. (2) Desative as calibrações automáticas que você não precisa: na tela de envio (*Send*), desmarque a calibração de fluxo quando o filamento já foi calibrado — ela leva vários minutos. (3) Reduza o número de trocas de cor: agrupe as cores por altura ou por região. (4) Confira os limites de aceleração e velocidade no perfil da impressora: se os valores do perfil são maiores do que a máquina consegue, a estimativa sempre será otimista. (5) Depois de algumas impressões, anote a diferença entre estimado e real para os seus perfis mais usados — esse fator de correção pessoal vale mais do que qualquer fórmula.

---

## Tabela-resumo: sintoma → onde aprofundar

| Sintoma | Para aprofundar |
|---|---|
| Peça descolando da mesa | Capítulo 4 — primeira camada e aderência |
| Warping (cantos levantados) | Capítulo 4 — primeira camada; Capítulo 9 — materiais (ABS/ASA) |
| Entupimento do bico | Capítulo 8 — calibração de fluxo; Capítulo 9 — materiais |
| Stringing (fios entre partes) | Capítulo 8 — retração e pressão avançada |
| Under-extrusion | Capítulo 8 — calibração de fluxo |
| Over-extrusion | Capítulo 8 — calibração de fluxo |
| Primeira camada ruim | Capítulo 4 — primeira camada e nivelamento |
| Layer shift (camadas deslocadas) | Capítulo 8 — velocidades e aceleração |
| Ringing / ghosting | Capítulo 8 — velocidades e aceleração |
| Costura muito visível | Capítulo 6 — paredes e costura; Capítulo 8 — pressão avançada |
| Suporte que não sai ou marca demais | Capítulo 6 — suportes |
| Buracos e falhas no topo | Capítulo 5 — preenchimento e camadas de topo |
| Paredes com frestas | Capítulo 5 — paredes e preenchimento |
| Peça quebrando entre camadas | Capítulo 9 — materiais; Capítulo 8 — temperatura e resfriamento |
| Filamento estalando / bolhas (umidade) | Capítulo 9 — armazenamento de filamento |
| Bico arrastando na peça (Z-hop) | Capítulo 6 — deslocamentos; Capítulo 8 — velocidades |
| Elephant's foot (base alargada) | Capítulo 4 — primeira camada |
| Impressão parando no meio | Capítulo 1 — primeira impressão; Capítulo 7 — AMS |
| Cores trocando errado no multicolor | Capítulo 7 — AMS e impressão multicolor |
| Tempo estimado diferente do real | Capítulo 3 — perfis; Capítulo 7 — AMS |

---

## O que vem a seguir

Você já sabe reconhecer os 20 problemas mais comuns, descobrir a causa mais provável e corrigir um parâmetro por vez. No **Capítulo 12**, vamos juntar tudo num fluxo de trabalho completo: do modelo baixado à peça finalizada, com os checklists de cada etapa — o resumo prático de todo o guia.

---

# Capítulo 12 — Economia de filamento: onde cortar sem enfraquecer a peça

> **Sobre os nomes em inglês:** neste capítulo (e em todo o guia), os menus, botões e abas do Bambu Studio aparecem em inglês, como são exibidos no programa — por exemplo, *Infill*, *Walls*, *Support* e *Brim*. Dependendo do idioma configurado no seu Bambu Studio, esses nomes podem aparecer traduzidos para o português. O conteúdo é o mesmo; só a etiqueta muda.

Filamento é o custo que mais pesa no dia a dia de quem imprime. Um rolo de PLA de 1 kg custa, em valores aproximados, entre R$ 80 e R$ 150, dependendo da marca — e ele acaba mais rápido do que parece, principalmente quando cada peça sai com preenchimento alto, paredes grossas e suportes enormes. A boa notícia: dá para economizar muito filamento sem deixar a peça fraca. O segredo é saber **onde o filamento vai** e cortar no lugar certo.

## 12.1 As maiores fontes de gasto

**O que é:** para onde vai o filamento numa impressão típica, em valores aproximados:

- **Preenchimento (*infill*):** de 15% a 40% do filamento, dependendo da densidade. É a maior fonte de gasto em peças grandes e ocas.
- **Paredes (*walls*):** de 20% a 35%. Peças pequenas e detalhadas gastam proporcionalmente mais em paredes do que em preenchimento.
- **Suportes (*support*):** de 0% a 30% — zero quando a peça não precisa de suporte, e uma parcela enorme quando precisa de muito.
- **Purga e torre:** em impressão de uma cor só, quase zero. Em multicolor, pode passar de 50% do total (o Capítulo 10 explica por quê).
- **Brim e raft:** de 2% a 10%. O *brim* é uma borda fina ao redor da base; o *raft*, uma base inteira sob a peça. Os dois são descartados depois.

**Preenchimento, paredes e suportes** respondem pela maior parte do gasto em quase toda impressão. É ali que estão as economias.

> **A regra de ouro deste capítulo:** a resistência de uma peça vem, na maior parte, das **paredes externas e da orientação** — não do preenchimento. Peças com 100% de preenchimento são pesadas, caras e, na maioria dos casos, apenas um pouco mais resistentes do que a mesma peça com 15% a 20%. Corte no preenchimento primeiro; mexa nas paredes por último.

## 12.2 Reduzir o preenchimento com inteligência

**O que é:** o preenchimento é a estrutura interna da peça. Ele existe para dar apoio às camadas de cima (o teto da peça) e para dar alguma rigidez ao conjunto. Mas ele não precisa ser denso — e o padrão faz mais diferença do que a porcentagem.

> **Dica:** *Lightning* para peça decorativa é a maior economia do guia sem mudar nada no visual: ele sustenta só o topo e deixa o miolo quase oco. Peça que ninguém vai apertar não precisa de miolo.


### Padrões leves: Lightning e Gyroid

- **Lightning:** coloca material só onde é estruturalmente necessário — ramificações que sustentam o teto e quase nada nas laterais. Com 10% a 15%, sustenta o topo gastando uma fração de um preenchimento comum. Ideal para peças decorativas sem esforço. Limitação: a peça fica frágil nas laterais, porque por dentro é quase oca. Não use em peças funcionais sob pancada ou peso.
- **Gyroid:** um padrão de ondas que distribui a resistência em todas as direções. Mais resistente que os retilíneos na mesma densidade e imprime rápido. Com 10% a 15%, dá uma peça leve e surpreendentemente rígida — bom meio-termo entre economia e resistência. Recomendamos como padrão de uso geral para economizar sem arriscar.

Outros padrões — *Grid*, *Triangles*, *Cubic* — gastam mais para a mesma resistência, ou imprimem mais devagar.

### A densidade certa para cada uso

Em valores aproximados, como ponto de partida:

- **Peças decorativas** (vasos, bonecos, enfeites): 5% a 15%, com *Lightning* ou *Gyroid*.
- **Peças de uso leve** (suportes, organizadores, peças que ficam paradas): 15% a 20%, com *Gyroid* — é o padrão do perfil *Standard*.
- **Peças funcionais** (força, peso ou impacto): 20% a 40%, com *Gyroid* ou *Cubic*. Acima de 40%, o ganho por grama cai muito — quase nunca vale a pena.
- **100% de preenchimento:** só em casos específicos — peças pequenas que precisam de peso, roscas sob torque, ou partes a usinar depois. Para o resto, é desperdício.

**Exemplo:** um cubo de 25 mm, camada de 0,2 mm, 2 paredes, com 15% de *Gyroid*, usa uma fração do filamento do mesmo cubo com 100% de preenchimento — e, para um enfeite de mesa, a resistência é praticamente a mesma. Fatie os dois e compare o consumo na aba *Preview*.

![O mesmo cubo fatiado com 15% de Gyroid (à esquerda, grade ondulada) e com 100% de preenchimento (à direita, maciço) — o de 100% gasta 3 vezes mais filamento](imagens/cap-12-01.png)

![Painel de resultado do fatiamento com 100%: 6,93 m e 20,99 g de filamento, 29m7s no total — contra 2,25 m e 6,83 g com 15% de Gyroid](imagens/cap-12-02.png)

## 12.3 Menos paredes onde não há esforço

**O que é:** as paredes são as camadas externas da peça — o *perímetro* que forma a casca. Elas são a principal fonte de resistência: paredes grossas + preenchimento baixo vencem paredes finas + preenchimento alto. Por isso o corte nas paredes pede mais cuidado.

**Quando mexer:** há economia segura a fazer. **2 paredes** (o *Standard* usa 2 paredes com bico de 0,4 mm) bastam para a maioria das peças decorativas e de uso leve. Subir para 3 ou 4 só vale quando a peça sofre esforço — suporte de celular, gancho, peça parafusada. **Reduza para 2 paredes** peças decorativas que você vinha imprimindo com 3 ou 4 por hábito.

**Exemplo:** um vaso decorativo de 15 cm de altura, camada de 0,2 mm, com 2 paredes e 10% de *Gyroid*, sai leve, bonito e barato. As mesmas 4 paredes dobrariam o gasto de parede sem mudar nada no visual.

## 12.4 Orientação: menos suporte é menos gasto

**O que é:** suporte é filamento que vai para o lixo: orientar a peça de forma que ela precisa de suporte é pagar filamento para sustentar o ar. A orientação certa pode eliminar o suporte por completo.

> **Dica:** girar a peça para eliminar o suporte é a maior economia do guia: suporte é filamento jogado fora. Uma rotação de 90° que elimina o suporte vale mais que qualquer redução de preenchimento.


**Quando mexer:** antes de fatiar, ao posicionar a peça na mesa:

- **Gire a peça para que a maior face plana fique na mesa.** Uma peça deitada quase sempre precisa de menos suporte — e imprime mais rápido.
- **Evite saliências em ângulo maior que 45° a 60° em relação à vertical.** Até esse ângulo, o filamento se sustenta sozinho, camada sobre camada. Acima disso, precisa de suporte. Girar a peça alguns graus pode transformar uma saliência que precisa de suporte numa que se sustenta sozinha.
- **Divida peças grandes em partes menores.** Uma peça que precisa de suporte quando impressa inteira pode ser dividida em duas metades que se imprimem sem suporte e depois são coladas ou encaixadas. As partes menores imprimem mais rápido e, se uma der errado, você só reimprime uma parte.
- **Use suporte em árvore (*Tree*)** quando o suporte for inevitável. Ele usa menos material que o suporte comum, porque ramifica a partir de poucos pontos de contato. Em peças com suportes grandes, a árvore pode cortar o gasto de suporte pela metade.

**Exemplo:** uma peça em forma de L, deitada na mesa, imprime sem suporte. A mesma peça em pé precisa de suporte sob o braço do L. Confira na prévia: o Bambu Studio mostra os suportes em cor diferente. Se a área de suporte parece maior que a área da peça, repense a orientação.

## 12.5 Brim só quando precisa

**O que é:** o *brim* é aquela borda fina impressa ao redor da base da peça, que aumenta a área de contato com a mesa e ajuda a peça a não descolar. Ele é barato — poucos gramas — mas é filamento jogado fora em toda impressão.

**Quando usar:** a base da peça é pequena em relação à altura (peças altas e estreitas, que podem tombar); o material empena com facilidade (ABS, ASA); a peça já descolou antes.

**Quando NÃO usar:** base larga e baixa; material PLA, que adere bem à mesa limpa; acabamento da base importa — o *brim* deixa uma rebarba na borda.

O *raft* é uma base inteira impressa sob a peça. Hoje, com mesas modernas e nivelamento automático, quase nunca é necessário. Se o seu perfil usa *raft* por padrão, desligue-o: a economia é imediata e a base melhora, porque a peça passa a tocar a mesa diretamente.

## 12.6 Altura de camada maior em peças grandes

**O que é:** a altura de camada é a espessura de cada camada impressa. Camadas mais grossas usam mais filamento por camada, mas precisam de **menos camadas** — e o tempo total cai muito. O gasto por volume é praticamente o mesmo; a economia está no **tempo**: menos horas ligada, menos desgaste, menos chance de algo dar errado.

> **Exemplo:** numa peça grande, subir a camada de 0,12 mm para 0,24 mm pode cortar o tempo quase pela metade — são metade das camadas. O detalhe perdido numa peça grande e lisa quase não aparece.


**Quando mexer:** como referência, com bico de 0,4 mm:

- **0,12 mm a 0,16 mm:** peças pequenas e detalhadas — miniaturas, letras pequenas, peças com encaixe fino. Mais lento, mais detalhe.
- **0,20 mm:** o padrão *Standard*. Bom equilíbrio para a maioria das peças.
- **0,24 mm a 0,28 mm:** peças grandes e simples — vasos, caixas, suportes, organizadores. O acabamento fica com as camadas mais visíveis, mas a peça sai em quase metade do tempo.

**Exemplo:** uma caixa de 20 cm de altura com 0,12 mm leva o dobro do tempo da mesma caixa com 0,24 mm — e o detalhe extra não aparece numa peça grande e lisa. **Não imprima uma caixa de 20 cm de altura com camada de 0,12 mm.** Reserve as camadas finas para onde o olho alcança o detalhe.

## 12.7 Reaproveitar sobras e calcular o custo por peça

### Reaproveitar sobras

Todo mundo que imprime acumula sobras: pedaços do fim do rolo, a torre de purga, os suportes removidos, as peças que deram errado. A maior parte não tem reaproveitamento prático em casa — reciclar filamento exige equipamento próprio. Mas algumas sobras valem:

- **Pedaços de filamento com 1 a 2 metros** ainda servem para peças pequenas — chaveiros, testes de cor, cubos de calibração. Guarde-os enrolados e identificados por material e cor.
- **Peças que deram errado** servem como material de teste: para calibrar fluxo, testar uma cor nova ou treinar a remoção de suporte.

### Calcular o custo por peça

**O que é:** o hábito que mais muda a relação com o gasto: **saber quanto custa cada peça que sai da impressora**. O Bambu Studio já mostra o consumo em gramas na prévia, depois de fatiar. O resto é uma conta simples.

**Quando mexer:** primeiro, informe o preço do quilo no perfil do filamento: no Bambu Studio, cada perfil de filamento tem um campo de preço por quilo (ou por rolo). Preencha com o preço que você pagou — o programa calcula o custo estimado de cada impressão e mostra junto com o tempo.

A conta, para fazer à mão, é:

> **custo da peça = (gramas consumidas ÷ 1.000) × preço do quilo**

**Exemplo:** uma peça que consome 50 g de um PLA que custou R$ 100 o quilo sai por R$ 5,00 de filamento. Uma peça que consome 200 g do mesmo filamento sai por R$ 20,00. Com esses números, fica fácil precificar peças para vender ou decidir se vale imprimir aquela peça grande.

Se for vender, inclua o tempo de impressão (energia e desgaste da impressora) e o seu tempo de acabamento. O filamento é o custo mais visível, mas não é o único.

## 12.8 Quando NÃO economizar

Economizar é bom — até o ponto em que a peça deixa de cumprir a função dela. Há situações em que cortar filamento é erro, não economia:

> **Atenção:** não economize em peça que segura peso, vai para fora de casa ou precisa durar. Economia é para peça decorativa e protótipo — peça funcional pede parede e preenchimento de verdade.


- **Peças funcionais sob esforço:** suporte que segura peso, gancho, peça de reposição, encaixe montado e desmontado. Use paredes a mais (3 a 4), preenchimento entre 30% e 40% e o material certo. Uma peça que quebra em uso custa mais que o filamento economizado — e pode causar um acidente.
- **Peças de segurança:** qualquer peça cuja falha possa machucar alguém ou danificar algo — suportes de objetos pesados, peças de bicicletas, brinquedos para crianças pequenas. Aqui não se economiza: use os parâmetros mais conservadores e teste a peça antes de confiar nela.
- **Peças que vão ficar ao ar livre ou sob calor:** sol e calor enfraquecem o PLA — economizar no preenchimento de uma peça que vai ficar no sol é pedir para ela deformar. O Capítulo 9 fala de materiais para cada uso.
- **Encaixes e roscas:** peças com tolerância apertada precisam de paredes suficientes para o encaixe não deformar com o uso. Um encaixe com 2 paredes pode funcionar novo e folgar depois de algumas montagens.

> **A pergunta certa não é "quanto filamento eu consigo economizar?", e sim "quanto filamento esta peça precisa para fazer o trabalho dela?".** Peças decorativas precisam de pouco. Peças funcionais precisam do suficiente. Saber a diferença é o que separa quem economiza de quem só imprime peça fraca.

## 12.9 Checklist: fatiando com economia

- [ ] Preenchimento entre 5% e 20% para peças decorativas e de uso leve; *Lightning* ou *Gyroid*.
- [ ] Paredes em 2 para peças sem esforço; 3 a 4 só onde há esforço.
- [ ] Orientação revisada: dá para eliminar o suporte girando a peça?
- [ ] Suporte em árvore quando o suporte for inevitável.
- [ ] *Brim* só quando a peça é alta, estreita ou o material empena.
- [ ] *Raft* desligado.
- [ ] Altura de camada adequada ao tamanho da peça — 0,24 mm a 0,28 mm para peças grandes e simples.
- [ ] Preço do quilo preenchido no perfil do filamento, para o custo aparecer na prévia.
- [ ] Custo e tempo conferidos na prévia antes de imprimir.

## 12.10 O que vem a seguir

Você já sabe onde o filamento vai e como cortar o gasto sem enfraquecer a peça. No **Capítulo 13**, vamos juntar tudo: onze projetos completos, passo a passo, do chaveiro à caixa com dobradiça, com os perfis, os ajustes e os resultados esperados — e um roteiro de treino de 7 dias para praticar.

---

# Capítulo 13 — Exemplos práticos passo a passo

> **Sobre os nomes em inglês:** neste capítulo (e em todo o guia), os menus, botões e abas do Bambu Studio aparecem em inglês, como são exibidos no programa — por exemplo, *Prepare*, *Preview*, *Support*, *Vase Mode* e *Paint*. Dependendo do idioma configurado no seu Bambu Studio, esses nomes podem aparecer traduzidos para o português. O conteúdo é o mesmo; só a etiqueta muda.

Os capítulos anteriores explicaram os conceitos. Este capítulo junta tudo em onze projetos completos, do início ao fim. Cada projeto tem o mesmo roteiro: objetivo, modelo, perfis, ajustes (e o porquê), tempo e consumo estimados, e o que observar no resultado.

Os modelos são genéricos — "suporte de celular", "vaso", "plaquinha com nome" — e estão nas bibliotecas gratuitas do Capítulo 1 (MakerWorld, Printables, Thingiverse). Sem links de propósito: procure o modelo que mais gostar, leia os comentários e escolha um arquivo bem avaliado.

Tempos e consumos são estimativas aproximadas, para impressoras Bambu Lab com bico de 0,4 mm e PLA. O seu resultado vai variar conforme o modelo, a impressora e o perfil. Para os números reais: fatie e leia o tempo e o consumo na aba *Preview*.

## 13.1 Projeto 1 — Chaveiro simples em PLA (primeira peça decorativa)

### Objetivo

Fazer a primeira peça decorativa completa — do modelo à mesa — e aprender o fluxo básico: importar, posicionar, fatiar, imprimir e avaliar. Ideal para quem acabou de instalar o Bambu Studio e quer uma peça pronta no mesmo dia.

### Modelo sugerido

Um chaveiro simples: plaquinha arredondada ou em formato de objeto (pata, estrela, coração) com um furo para a argola. Busque "chaveiro" ou "keychain". Espessura em torno de 3 mm a 5 mm, sem detalhes menores que 1 mm — detalhes muito finos somem na impressão.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab (ou o perfil genérico, se for outra marca).
- **Filamento:** PLA, na cor que você tiver carregada.
- **Processo:** *Standard* (0,20 mm), sem nenhuma mudança. A primeira peça não precisa de ajuste — o perfil padrão existe para isso.

### Ajustes feitos (e por quê)

Nenhum ajuste de processo. Só preparação:

1. Importe o modelo na aba *Prepare*.
2. Deite o modelo sobre a mesa, com a face maior para baixo. Em pé, o chaveiro cai fácil e demora mais.
3. Se o furo da argola estiver na horizontal, gire o modelo para o furo ficar na vertical em relação à mesa — assim o furo sai redondo, sem suporte dentro dele.
4. Fatie e confira a prévia: a primeira camada deve cobrir bem a mesa e não deve haver suporte (um chaveiro bem orientado não precisa de suporte).

A ideia é deliberada: **a primeira peça deve ser fácil**. Todo ajuste agora é uma variável a mais para confundir o diagnóstico, se algo der errado. Aprenda o fluxo primeiro; os ajustes vêm nos próximos projetos.

### Tempo e consumo estimados

- **Tempo:** em torno de 20 a 40 minutos, para um chaveiro de 4 cm a 6 cm.
- **Consumo:** em torno de 5 g a 10 g de PLA.
- **Custo de filamento:** menos de R$ 1,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **Primeira camada:** fundo liso, linhas bem unidas. Falhada = nivelamento ou mesa suja (Capítulo 1).
- **O furo:** passe a argola. Menor ou com rebarba: lixe levemente ou alargue com broca manual. Furos impressos saem um pouco menores que o modelo (Capítulo 4).
- **As bordas:** passe o dedo. Rebarbas ou fios finos: remova com estilete. Um pouco de rebarba é normal na primeira peça.
- **Resistência:** tente entortar. Com 3 mm a 5 mm de espessura e 15% a 20% de preenchimento, deve ser rígido. Dobrou fácil demais = preenchimento baixo ou PLA úmido.

Se o chaveiro saiu bom, você já sabe o fluxo inteiro. Guarde-o: é a sua primeira peça de referência.

[ILUSTRAÇÃO: foto de um chaveiro impresso em PLA ao lado da prévia fatiada na aba Preview, mostrando a primeira camada e o tempo estimado]

## 13.2 Projeto 2 — Suporte de celular com encaixe (peça funcional, orientação e paredes)

### Objetivo

Imprimir uma peça funcional — um suporte de celular — e aprender as duas decisões que mais pesam numa peça que sofre esforço: **a orientação** (de que lado a peça trabalha) e **o número de paredes** (o que dá resistência de verdade).

### Modelo sugerido

Um suporte de celular de mesa, do tipo que segura o aparelho inclinado para assistir a vídeos. Busque "suporte de celular" ou "phone stand". Base larga, apoio inclinado e, se possível, um encaixe ou uma trava — é o encaixe que vai ensinar a lição de tolerância deste projeto. Evite modelos com braços finos e longos: eles quebram com facilidade, qualquer que seja o ajuste.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PLA. Se o suporte for ficar dentro do carro, no sol, prefira PETG — o PLA deforma com calor (Capítulo 9).
- **Processo:** *Standard* (0,20 mm), com os ajustes abaixo.

### Ajustes feitos (e por quê)

1. **Orientação — a decisão principal.** Imprima o suporte com a maior face plana na mesa. Na maioria dos modelos, isso significa imprimi-lo deitado, com a parte inclinada para cima. Assim, as camadas ficam perpendiculares à força que o celular faz quando apoiado — e peças impressas resistem muito mais à força perpendicular às camadas do que à força que tenta separar as camadas. Imprimir em pé, com as camadas paralelas ao peso do celular, é o erro clássico: a peça quebra na linha entre duas camadas.
2. **Paredes — de 2 para 3.** O perfil *Standard* usa 2 paredes. Para uma peça funcional que segura peso, suba para 3 paredes (*Walls* = 3). Como o Capítulo 12 explica, a resistência vem principalmente das paredes — uma parede a mais custa poucos gramas e muda completamente a rigidez do suporte.
3. **Preenchimento — 20% a 30% com *Gyroid*.** Suba um pouco em relação ao padrão, mas não exagere: acima de 30%, o ganho de resistência por grama cai muito. O *Gyroid* distribui a resistência em todas as direções, o que ajuda num suporte que recebe força em ângulo.
4. **Suporte — só se o modelo pedir.** Se o modelo tem uma saliência que fica no ar, ative o suporte (*Support*), de preferência em árvore (*Tree*), que usa menos material. Mas antes de ativar, tente girar o modelo: muitas vezes uma rotação de 90° elimina o suporte por completo.
5. **Brim — só se a base for estreita.** Se o suporte tem base larga, não precisa de *brim*. Se a base for estreita e a peça for alta, ative o *brim* para ela não tombar no meio da impressão.

### Tempo e consumo estimados

- **Tempo:** em torno de 1 a 2 horas, dependendo do tamanho do suporte.
- **Consumo:** em torno de 40 g a 80 g de PLA.
- **Custo de filamento:** em torno de R$ 4,00 a R$ 8,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **O encaixe:** teste-o antes de comemorar. Encaixes impressos saem apertados: o plástico expande levemente e o furo sai menor que o modelo. Se não entrar, lixe as superfícies de contato com lixa fina, aos poucos, testando a cada passada. Se entrar folgado demais, o modelo tinha folga de sobra — da próxima, imprima primeiro uma versão de teste pequena só do encaixe, em vez da peça inteira.
- **Rigidez:** apoie o celular e empurre levemente. Não deve flexionar de forma visível. Se flexionar, a orientação estava errada (camadas paralelas à força) ou as paredes estavam finas demais.
- **A base:** deve ficar firme na mesa, sem balançar. Se balançar, a base empenou — mesa suja, temperatura errada ou material inadequado (Capítulo 11).
- **A superfície de apoio:** passe o dedo onde o celular encosta. Se houver rebarba de suporte ali, lixe — é a parte que fica em contato com o aparelho todos os dias.

Este é o projeto que separa a impressão decorativa da impressão funcional. Se o suporte aguentar uma semana de uso diário sem folgar nem quebrar, você já sabe projetar para esforço.

## 13.3 Projeto 3 — Vaso em modo espiral / Vase Mode (paredes, velocidade, acabamento)

### Objetivo

Imprimir um vaso em *Vase Mode* — o modo espiral — e aprender como uma única parede contínua, impressa sem interrupção, produz um acabamento liso e uma peça leve. É também o projeto que ensina que **nem toda peça precisa de preenchimento**.

### Modelo sugerido

Um vaso simples, de paredes lisas ou com uma leve ondulação, com altura em torno de 12 cm a 18 cm. Busque "vaso" ou "vase". Escolha um modelo **sem alças, sem detalhes em relevo e com a boca mais larga que a base** — qualquer saliência fora da parede quebra a lógica do modo espiral.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PLA. Um PLA com efeito — seda, mármore ou translúcido — fica especialmente bonito em modo espiral, porque a parede única mostra o efeito do filamento sem interrupção.
- **Processo:** *Standard* (0,20 mm), com o *Vase Mode* ativado.

### Ajustes feitos (e por quê)

1. **Ativar o *Vase Mode* (*Spiral Vase*).** Nas configurações de processo, ative o modo espiral. Em vez de imprimir camada por camada, com parada e início em cada camada, o bico sobe continuamente em espiral, imprimindo **uma única parede** do início ao fim, sem emenda. O resultado é uma superfície lisa, sem a marquinha de início de camada das impressões normais.

![Opções de purga e modo especial (Special mode) na aba Others: é aqui que o Slicing Mode muda para Spiral vase](imagens/cap-13-06.png)

2. **Altura de camada — 0,20 mm a 0,28 mm.** Camadas mais grossas deixam o vaso mais rápido e dão um efeito de ondas suaves na parede. Camadas finas deixam a parede mais lisa, mas demoram mais. Para um vaso decorativo, 0,20 mm a 0,24 mm é um bom equilíbrio.
3. **Velocidade — reduza um pouco.** O modo espiral imprime uma parede contínua e fina; velocidade alta demais faz a parede vibrar e o acabamento piora. Reduza a velocidade de parede externa para algo em torno de 60% a 80% do padrão. Se a parede sair lisa, pode subir de novo na próxima.
4. **Sem preenchimento, sem topo, sem suporte.** O *Vase Mode* já desliga o preenchimento e o topo automaticamente — o vaso é oco, com uma única parede e o fundo fechado. Não ative suporte: qualquer suporte dentro de um vaso em modo espiral é impossível de remover depois.
5. **Sem *brim* se a base for larga.** Vasos têm base larga e aderem bem. Se o modelo tiver base estreita, ative o *brim* — um vaso que tomba no meio da impressão é uma perda total, porque não dá para retomar do meio.

### Tempo e consumo estimados

- **Tempo:** em torno de 1 a 2 horas, para um vaso de 12 cm a 18 cm de altura.
- **Consumo:** em torno de 30 g a 60 g de PLA — bem menos do que um vaso impresso do modo normal, porque não há preenchimento nem paredes múltiplas.
- **Custo de filamento:** em torno de R$ 3,00 a R$ 6,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **A parede:** olhe o vaso contra a luz. Deve ser contínua, sem emendas verticais e sem falhas. Linha vertical = o modo espiral não estava ativado — confira nas configurações.
- **Transparência:** segure o vaso contra uma luz forte. Com uma única parede, a luz passa levemente pelo PLA — é normal, parte do charme do modo espiral. Para um vaso opaco, imprima com 2 paredes no modo normal (e aceite o tempo maior).
- **A base:** o fundo deve estar fechado e firme. Se ficou falhado, o preenchimento da base estava leve demais — aumente as camadas de base (*Bottom Layers*) na próxima.
- **Estanqueidade:** o vaso em modo espiral **não é à prova d'água** — uma única parede deixa passar umidade com o tempo. Use-o como cachepô (com um copo dentro) ou para flores secas, não como vaso direto com água. Para guardar água, passe resina ou verniz no interior.

O modo espiral é a técnica com melhor relação entre esforço e resultado em todo o guia: um ajuste, e a peça sai com acabamento de outro nível.

![Cilindro em modo espiral na prévia: uma única parede contínua, sem emenda de camada, com o fundo sólido visível por dentro](imagens/cap-13-02.png)

## 13.4 Projeto 4 — Peça com suporte em árvore (escolha do suporte, remoção)

### Objetivo

Imprimir uma peça que **precisa** de suporte — e aprender a escolher o tipo certo, a remover o suporte sem danificar a peça e a avaliar a superfície que ficou por baixo dele. É o projeto que tira o medo do suporte.

### Modelo sugerido

Um objeto com uma saliência clara: uma miniatura de personagem com um braço estendido, um busto com o queixo para fora, um porta-objetos com uma aba, ou uma peça com um arco. Busque "miniatura" ou "busto" e escolha um modelo que, na orientação natural, tenha uma parte flutuando no ar. Se não tiver certeza, fatie o modelo sem suporte e olhe a prévia: as partes em vermelho (ou sem nada por baixo) são as que precisam de suporte.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PLA.
- **Processo:** *Standard* (0,20 mm), com os ajustes abaixo.

### Ajustes feitos (e por quê)

1. **Orientação primeiro, suporte depois.** Antes de ativar o suporte, gire o modelo e veja se alguma orientação elimina ou reduz a área que precisa de suporte. Uma miniatura inclinada para trás pode transformar um braço que precisa de suporte num braço que se sustenta sozinho. Só ative o suporte para o que restar — suporte é filamento jogado fora, e o Capítulo 12 explica a conta.
2. **Suporte em árvore (*Tree*).** Nas configurações de suporte (*Support*), escolha o tipo *Tree*. O suporte em árvore cresce a partir de poucos pontos na mesa e ramifica até tocar a peça, como galhos. Ele usa menos material que o suporte comum, toca a peça em menos pontos e, na hora de remover, solta-se em pedaços maiores. Para miniaturas e peças com detalhes, é quase sempre a melhor escolha.
3. **Distância Z do suporte (*Top Z Distance*).** É a folga entre o topo do suporte e a peça — em torno de 0,15 mm a 0,25 mm com camada de 0,20 mm. Essa folga é o que permite remover o suporte depois: sem folga, o suporte gruda na peça e não sai; com folga demais, a superfície da peça afunda sobre o suporte e fica áspera. O valor padrão do Bambu Studio funciona bem na maioria dos casos — mexa nele só se a remoção estiver difícil.
4. **Ângulo de suporte (*Threshold Angle*).** É o ângulo a partir do qual o programa coloca suporte — em torno de 30° a 45°. Abaixo desse ângulo, a saliência se sustenta sozinha. Se o programa estiver colocando suporte em lugares que não precisam, aumente o ângulo; se estiver deixando de colocar onde precisa, diminua.
5. **Densidade do suporte.** Para PLA, a densidade padrão (em torno de 15% a 20%) é suficiente. Suporte muito denso gruda mais na peça e é mais difícil de remover; suporte muito ralo pode ceder sob o peso da peça.

### Tempo e consumo estimados

- **Tempo:** em torno de 2 a 4 horas, dependendo do tamanho da peça e da quantidade de suporte.
- **Consumo:** em torno de 60 g a 150 g de PLA, dos quais 20% a 40% podem ser só suporte.
- **Custo de filamento:** em torno de R$ 6,00 a R$ 15,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **A remoção:** retire o suporte com as mãos primeiro, puxando com cuidado; só use alicate de corte ou estilete nos pontos que resistirem. Saiu em pedaços grandes e limpos = ajustes certos. Esfarelou em pedacinhos grudados = distância Z pequena demais; superfície da peça afundou = grande demais.
- **A superfície sob o suporte:** olhe a área que estava apoiada. Nunca fica tão lisa quanto o resto — fica levemente áspera, com as marcas dos pontos de contato. É normal. Uma lixa fina (grão 200 a 400) suaviza bastante. Se ficou muito áspera, a distância Z estava grande demais ou o suporte estava ralo.
- **Os detalhes:** confira os detalhes finos — dedos de miniatura, pontas, relevos. Suporte mal colocado quebra detalhes na remoção. Se um detalhe quebrou, anote: na próxima, vale pintar o suporte manualmente (o Bambu Studio permite bloquear suporte em áreas e forçar suporte em outras) ou mudar a orientação.
- **O quanto de suporte foi gasto:** pese a peça e pese o suporte removido, se tiver balança. É o exercício do Capítulo 12 na prática: se o suporte pesou mais que a peça, a orientação estava errada — e o próximo projeto com suporte deve começar pela orientação, não pelo suporte.

Depois deste projeto, o suporte deixa de ser um monstro: é só uma estrutura temporária, com ajustes que você já sabe fazer.

## 13.5 Projeto 5 — Plaquinha multicolor com nome (AMS, pintura, purga)

### Objetivo

Imprimir uma plaquinha com um nome em relevo, em duas cores, usando o AMS — e aprender o fluxo multicolor completo: pintar o modelo, conferir as trocas na prévia e controlar a purga. É o projeto que junta tudo o que o Capítulo 10 ensinou.

### Modelo sugerido

Uma plaquinha retangular ou em formato de nuvem/estrela, com um nome em relevo na superfície. Busque "plaquinha com nome" ou "name plate". O ideal é um modelo em que o nome já está em relevo — letras com 1 mm a 2 mm de altura em relação à base — porque a pintura por altura funciona perfeitamente nesse caso. Se não encontrar com o nome que quer, use um modelo genérico e troque o nome no próprio Bambu Studio: a ferramenta de texto (*Text*) permite adicionar letras em relevo sobre a placa.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab, com AMS (ou AMS lite) conectado.
- **Filamento:** dois PLAs de cores contrastantes — por exemplo, base preta com letras brancas, ou base branca com letras coloridas. O contraste alto é o que faz a plaquinha funcionar; duas cores parecidas somem uma na outra.
- **Processo:** *Standard* (0,20 mm), com os ajustes abaixo.

### Ajustes feitos (e por quê)

1. **Carregar as duas cores no AMS.** Coloque os dois rolos nas posições do AMS e confira no programa qual cor está em cada posição (o Capítulo 10 explica a conferência). A base vai numa cor e as letras, noutra.
2. **Pintar por altura (*Height Range*).** Este é o caso perfeito para a pintura por altura: tudo até a altura da base numa cor, tudo acima (as letras) noutra. Defina a faixa de altura no ponto exato em que as letras começam — dá para descobrir olhando a prévia por camada: avance camada por camada até ver as letras aparecerem, anote a altura e use-a como divisão. É a técnica mais previsível de pintura, sem risco de borrar a borda das letras.
3. **Conferir as trocas na prévia.** Depois de fatiar, olhe a aba *Preview*: a plaquinha deve ter **uma única troca de cor** — a base inteira numa cor, as letras inteiras noutra. Se a prévia mostrar várias trocas, algo está errado na pintura (provavelmente a divisão de altura cortou o meio das letras). Uma troca só é o ideal: purga mínima, tempo mínimo.
4. **Ativar o *Flush into Infill*.** A plaquinha tem preenchimento suficiente para absorver a purga da única troca. Ative a opção nas configurações de multicolor — a purga vai para dentro da peça e a *Prime Tower* encolhe.
5. **Primeira camada em cor única.** A base da plaquinha é de uma cor só, então a primeira camada não tem troca — é só a base, lisa. Confira na prévia que a primeira camada está completa e bem aderida, porque a plaquinha é fina e qualquer descolamento estraga a peça.

### Tempo e consumo estimados

- **Tempo:** em torno de 30 minutos a 1 hora, para uma plaquinha de 10 cm a 15 cm.
- **Consumo:** em torno de 15 g a 30 g de PLA, mais uma pequena quantidade de purga — em torno de 5 g a 10 g, por haver apenas uma troca.
- **Custo de filamento:** em torno de R$ 2,00 a R$ 4,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **A leitura do nome:** afaste a plaquinha e leia o nome. As letras devem estar nítidas, com as bordas limpas. Bordas borradas ou com a cor da base misturada = purga da troca insuficiente — aumente um pouco o *Flush Volume* da troca escuro-para-claro na próxima impressão.
- **A contaminação de cor:** olhe as letras de perto. Letras brancas levemente cinzas ou amareladas = a cor da base contaminou a purga. Sintoma clássico de volume de purga baixo demais numa troca de escuro para claro (o Capítulo 10 explica a ordem das cores e os volumes).
- **A superfície da base:** deve estar lisa, sem marcas da *Prime Tower* — a torre fica ao lado da peça, não em cima dela. Se houver alguma marca, confira o posicionamento da torre na mesa.
- **A conta da purga:** compare o consumo de purga com o consumo da peça na prévia. Com uma única troca, a purga deve ser uma fração pequena do total. Se a purga estiver maior que a peça, volte ao Capítulo 10 e revise a pintura — quase certamente há trocas demais.

Este projeto é a prova de que multicolor não precisa ser desperdício: com a pintura por altura e uma única troca, a plaquinha sai colorida gastando quase o mesmo filamento que uma peça de uma cor só.

![Cubo em duas cores na prévia (verde com o círculo amarelo no topo) ao lado da torre de purga, que recebe o filamento de transição a cada troca de cor](imagens/cap-13-03.png)

## 13.6 Projeto 6 — Organizador com encaixes (peça funcional, tolerância)

### Objetivo

Imprimir um organizador de gaveta ou de mesa, em duas ou três partes que se encaixam — e aprender a lição de tolerância: peças impressas não têm a medida exata do modelo, e encaixe bom se projeta com folga.

### Modelo sugerido

Um organizador modular: caixas retangulares que encaixam lado a lado, ou uma caixa com divisórias removíveis. Busque "organizador modular" ou "drawer organizer". Prefira um modelo em que as partes se encaixam por trilho ou por encaixe simples — é o encaixe que ensina a lição. Evite modelos com paredes muito finas (menos de 2 mm): elas empenam e o encaixe nunca fica certo.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PLA.
- **Processo:** *Standard* (0,20 mm), com os ajustes abaixo.

### Ajustes feitos (e por quê)

1. **Paredes — 3.** O organizador sofre esforço toda vez que você tira e coloca as partes: 3 paredes (*Walls* = 3) dão rigidez às laterais sem pesar muito no tempo.
2. **Preenchimento — 15% a 20% com *Grid* ou *Gyroid*.** O organizador não sustenta peso: 15% basta. O *Grid* é mais rápido; o *Gyroid* distribui melhor a resistência nas laterais.
3. **Altura de camada — 0,20 mm.** Peça grande e funcional: 0,20 mm equilibra tempo e acabamento. Camada fina aqui só aumenta o tempo sem melhorar o encaixe.
4. **Imprima uma parte de teste primeiro.** Antes de imprimir o organizador inteiro, imprima só um par de encaixe — um pedaço pequeno do trilho ou da junção, com uns 2 cm — e teste o encaixe. É o teste que evita imprimir 3 horas de peças que não entram uma na outra.
5. **Sem suporte, se a orientação permitir.** Organizadores são caixas abertas: imprima com a abertura para cima e a base na mesa. Se o modelo tiver uma aba que fica no ar, gire-o antes de ativar o suporte.

### Tempo e consumo estimados

- **Tempo:** em torno de 2 a 4 horas, dependendo do tamanho do organizador.
- **Consumo:** em torno de 100 g a 200 g de PLA.
- **Custo de filamento:** em torno de R$ 10,00 a R$ 20,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **O encaixe:** as partes devem entrar com uma leve pressão e sair sem forçar. Não entrou = folga pequena demais no modelo ou *elephant foot* na base (a primeira camada alargada fecha o encaixe por baixo). Entrou folgado = folga grande demais. Nos dois casos, o teste pequeno do passo 4 é o que resolve — ajuste a escala do encaixe em 1% a 2% e reimprima só o teste.
- **As paredes laterais:** devem ficar retas, sem empenar. Lateral empenada = mesa fria, corrente de ar ou preenchimento baixo demais para a altura da parede.
- **O fundo:** o fundo das caixas deve estar fechado e liso. Se ficou falhado, aumente as camadas de base (*Bottom Layers*) ou confira se o filamento estava úmido.

## 13.7 Projeto 7 — Peça em PETG para uso externo (material além do PLA)

### Objetivo

Imprimir uma peça que vai ficar fora de casa — um suporte, um gancho, uma presilha — em PETG, e aprender o que muda quando o material muda: temperatura, mesa, resfriamento e aderência.

### Modelo sugerido

Uma peça simples e funcional para área externa: um gancho de parede, um suporte de mangueira, uma presilha de varal. Busque "gancho externo" ou "outdoor hook". Escolha um modelo sem detalhes finos e sem suporte necessário — o objetivo é o material, não a geometria.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PETG, na cor que você tiver. Use o perfil de filamento PETG do programa — não imprima PETG com perfil de PLA.
- **Processo:** *Standard* (0,20 mm), com os ajustes abaixo.

### Ajustes feitos (e por quê)

1. **Perfil de filamento PETG.** Troque o filamento no programa para PETG antes de fatiar. O perfil PETG já traz os valores certos: bico em torno de 230 °C a 250 °C e mesa em torno de 70 °C a 80 °C (o Capítulo 8 traz a tabela completa). Imprimir PETG com perfil de PLA dá errado em temperatura, aderência e fluxo ao mesmo tempo.
2. **Resfriamento — menos vento.** O PETG pede menos resfriamento que o PLA: ventilador alto demais deixa as camadas fracas e a peça delamina. O perfil padrão de PETG já reduz o ventilador; confira que ele está ativo e não copie o resfriamento do PLA.
3. **Primeira camada — atenção redobrada.** O PETG gruda na mesa com mais força que o PLA — tanto que pode grudar demais em mesa lisa. Na mesa texturizada (PEI), o PETG solta bem; na mesa lisa, passe uma camada fina de cola bastão como desmoldante antes de imprimir.
4. **Velocidade — um pouco menor.** Imprima a primeira peça em PETG sem pressa: reduza a velocidade de parede externa para algo em torno de 70% a 80% do padrão. O PETG escorre mais que o PLA, e velocidade alta demais piora os fios e a qualidade da parede.
5. **Paredes — 3 a 4.** Peça de uso externo sofre sol, chuva e esforço: 3 a 4 paredes (*Walls* = 3 ou 4) valem o filamento extra.

### Tempo e consumo estimados

- **Tempo:** em torno de 1 a 2 horas, dependendo do tamanho da peça.
- **Consumo:** em torno de 30 g a 80 g de PETG.
- **Custo de filamento:** em torno de R$ 4,00 a R$ 10,00, com PETG a cerca de R$ 120 o quilo.

### O que observar no resultado

- **A aderência entre camadas:** tente torcer a peça. Camadas que separam com facilidade = temperatura baixa demais ou resfriamento alto demais. Suba o bico em 5 °C e reimprima.
- **Os fios (stringing):** o PETG faz mais fios que o PLA. Alguns fios finos são normais e saem com um isqueiro passado rapidamente ou com estilete. Muitos fios grossos = retração insuficiente ou filamento úmido (o PETG absorve umidade rápido — seque o rolo se ele está aberto há semanas).
- **A resistência ao sol e à água:** deixe a peça uma semana no lugar de uso. O PETG aguenta sol e chuva bem melhor que o PLA — se deformar ou ficar quebradiço, o filamento pode ser PLA com rótulo errado, ou o perfil usado era o de PLA.

> **Atenção:** nunca misture PLA e PETG na mesma impressão (por exemplo, suporte de PLA numa peça de PETG, ou vice-versa). Os dois plásticos não grudam um no outro e as temperaturas são diferentes — a peça desmonta na mão.

## 13.8 Projeto 8 — Brinquedo articulado (peça impressa já montada)

### Objetivo

Imprimir um brinquedo articulado — um animal, um robô, uma figura com juntas — que sai da impressora já montado e se mexendo, e aprender o ajuste mais delicado da impressão 3D: a folga entre partes móveis.

### Modelo sugerido

Um brinquedo articulado de impressão única (*print-in-place*): um dragão, um polvo, um dinossauro ou um robô com juntas. Busque "brinquedo articulado" ou "articulated dragon". Escolha um modelo bem avaliado, com comentários dizendo que as juntas soltaram na primeira tentativa — modelos sem avaliação são loteria neste projeto.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PLA, de preferência uma cor lisa (PLA com efeito seda ou mármore esconde os defeitos das juntas).
- **Processo:** *Standard* (0,20 mm), com os ajustes abaixo.

### Ajustes feitos (e por quê)

1. **Altura de camada — 0,16 mm ou 0,20 mm.** As juntas têm folgas de frações de milímetro: camada muito grossa (0,28 mm) fecha a folga e solda as partes. Use 0,16 mm se o modelo for pequeno (menos de 10 cm) e 0,20 mm se for maior.
2. **Paredes — 2.** O brinquedo é decorativo e leve: 2 paredes bastam. Mais paredes engrossam as juntas e fecham a folga.
3. **Sem suporte, sem *brim*.** Brinquedos articulados são desenhados para imprimir sem suporte — as juntas já têm a folga prevista. Suporte dentro de uma junta é impossível de remover sem quebrar a peça. Se o fatiador sugerir suporte, confira a orientação: quase sempre o modelo tem um lado certo para ficar na mesa.
4. **Velocidade normal, sem pressa.** Não acelere: as juntas são a parte mais sensível da peça, e vibração em velocidade alta fecha folga e borra detalhe.
5. **Imprima pequeno primeiro.** Se o modelo tiver versão em escala menor, imprima a menor primeiro para testar as juntas. Uma junta que não solta num modelo de 5 cm também não vai soltar num de 15 cm — e o teste custa 20 minutos, não 2 horas.

### Tempo e consumo estimados

- **Tempo:** em torno de 2 a 3 horas, dependendo do tamanho do brinquedo.
- **Consumo:** em torno de 40 g a 100 g de PLA.
- **Custo de filamento:** em torno de R$ 4,00 a R$ 10,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **As juntas:** mexa cada junta com cuidado, devagar, na primeira vez. Devem soltar com um estalo leve e depois girar livres. Junta que não solta = folga fechada por excesso de fluxo ou camada grossa demais. Force com jeitinho: torça devagar, sem puxar — puxar quebra a junta.
- **A primeira camada:** se a base das juntas grudou na mesa com *elephant foot*, as juntas da base ficam soldadas. Lixe levemente a base ou ative a compensação de pé de elefante (*Elephant Foot Compensation*) na próxima impressão.
- **Os detalhes:** confira olhos, dedos e pontas. Detalhe que sumiu = camada grossa demais para o tamanho do detalhe, ou velocidade alta demais.

> **Dica:** se uma junta não soltar de jeito nenhum, não force até quebrar. Passe a peça em água morna por alguns minutos e tente de novo: o PLA amolece levemente e a junta costuma soltar. Se nem assim soltar, reduza o fluxo em 2% a 3% (*Flow Ratio*) e reimprima o teste pequeno.

## 13.9 Projeto 9 — Luminária em modo espiral (parede translúcida, luz)

### Objetivo

Imprimir uma luminária em modo espiral — um abajur ou uma cúpula — e aprender como uma parede única e translúcida transforma a luz. É o projeto que junta o modo espiral do Projeto 3 com um uso real: iluminar.

### Modelo sugerido

Uma luminária ou cúpula de abajur, de paredes lisas ou com padrão vazado, com altura em torno de 12 cm a 20 cm. Busque "luminária" ou "lampshade". Escolha um modelo **sem alças, sem detalhes em relevo e com a boca mais larga que a base** — a mesma regra do vaso. O modelo precisa caber na sua fonte de luz: meça o soquete ou a lâmpada LED antes de escolher o tamanho.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PLA translúcido, branco ou de cor clara — a luz precisa atravessar a parede. PLA opaco escuro bloqueia a luz e a luminária vira enfeite apagado.
- **Processo:** *Standard* (0,20 mm), com o *Vase Mode* ativado.

### Ajustes feitos (e por quê)

1. **Ativar o *Vase Mode* (*Spiral Vase*).** Como no Projeto 3: uma única parede contínua, sem emenda. Na luminária, a parede única é o que deixa a luz passar de forma uniforme — uma parede dupla ou com emenda cria manchas de luz.
2. **Altura de camada — 0,20 mm a 0,24 mm.** Camada mais grossa deixa a parede mais resistente e a luz mais difusa; camada fina deixa a parede mais transparente e a luz mais forte. Para luminária, 0,20 mm é o ponto de partida.
3. **Velocidade — reduza um pouco.** Como no vaso: parede única e fina vibra em velocidade alta. Reduza a velocidade de parede externa para algo em torno de 60% a 80% do padrão.
4. **Sem preenchimento, sem topo, sem suporte.** O *Vase Mode* já desliga tudo isso. Não ative suporte: dentro de uma luminária, suporte é impossível de remover.
5. **Base larga, sem *brim* se possível.** Luminárias têm base larga e aderem bem. Se a base for estreita, ative o *brim* — uma luminária que tomba no meio da impressão é uma perda total.

### Tempo e consumo estimados

- **Tempo:** em torno de 1 a 2 horas, para uma luminária de 12 cm a 20 cm de altura.
- **Consumo:** em torno de 30 g a 60 g de PLA.
- **Custo de filamento:** em torno de R$ 3,00 a R$ 6,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **A luz:** acenda a luminária num ambiente escuro. A luz deve sair uniforme, sem manchas escuras nem pontos brilhantes. Mancha escura = parede mais grossa ali (variação de fluxo); ponto brilhante = parede fina demais.
- **A parede:** olhe contra a luz, como no vaso. Deve ser contínua, sem emendas verticais. Linha vertical = o modo espiral não estava ativado.
- **O calor:** use **só lâmpada LED fria** dentro da luminária. Lâmpada incandescente ou halógena esquenta e deforma o PLA — a luminária amolece e desaba. LED não esquenta o suficiente para isso.
- **O encaixe da lâmpada:** confira se o soquete entra e a luminária fica firme. Se ficar folgado, imprima um anel adaptador; se ficar apertado, lixe a borda interna.

> **Atenção:** luminária de PLA é decoração com LED frio, nunca com lâmpada quente. O PLA amolece a partir de cerca de 60 °C — uma lâmpada incandescente chega a essa temperatura em minutos e a peça deforma. Se precisar de luminária para lâmpada quente, o material certo é o PETG ou o ASA, não o PLA.

## 13.10 Projeto 10 — Gancho de parede com rosca (rosca impressa, esforço)

### Objetivo

Imprimir um gancho de parede com rosca — do tipo que aparafusa num bucha ou num suporte — e aprender a imprimir roscas: a geometria que mais testa a precisão da impressora.

### Modelo sugerido

Um gancho de parede com rosca externa, ou um parafuso e uma porca impressos. Busque "gancho com rosca" ou "threaded hook". Escolha um modelo com rosca grossa (passo grande) — rosca fina demais some na impressão. Evite modelos em que a rosca é o único ponto de fixação de algo pesado: rosca impressa segura peso leve e médio, não carga de segurança.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PLA ou PETG. PETG se a peça ficar em ambiente quente ou úmido (banheiro, área externa); PLA se for uso interno leve.
- **Processo:** *Standard* (0,20 mm), com os ajustes abaixo.

### Ajustes feitos (e por quê)

1. **Altura de camada — 0,12 mm ou 0,16 mm.** Rosca é detalhe fino: camada grossa transforma o filete da rosca em degraus e ela não aparafusa. Use 0,12 mm para roscas pequenas (menos de 20 mm de diâmetro) e 0,16 mm para roscas maiores.
2. **Orientação — rosca na vertical.** Imprima o gancho com o eixo da rosca na vertical (a rosca "em pé"). Assim, cada filete da rosca é uma camada completa e sai redondo. Rosca impressa na horizontal sai ovalada e não aparafusa.
3. **Paredes — 3 a 4.** A rosca trabalha sob esforço: 3 a 4 paredes dão corpo ao filete. Com 2 paredes, a rosca esfarela ao apertar.
4. **Velocidade — reduza a parede externa.** A rosca é a parede externa da peça: reduza a velocidade de parede externa para algo em torno de 60% a 70% do padrão, para o filete sair limpo e sem vibração.
5. **Teste a rosca antes de usar.** Imprima primeiro só a rosca (corte o modelo ou imprima uma porca de teste) e aparafuse no lugar. Se não entrar, o problema é tolerância — e o conserto é escalar a peça em 1% a 2% (*Scale*), não forçar.

### Tempo e consumo estimados

- **Tempo:** em torno de 2 a 3 horas, dependendo do tamanho do gancho.
- **Consumo:** em torno de 30 g a 70 g de PLA ou PETG.
- **Custo de filamento:** em torno de R$ 3,00 a R$ 8,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **A rosca:** aparafuse e desaparafuse algumas vezes. Deve girar com resistência suave, sem folga e sem travar. Travou no meio = filete com rebarba ou camada grossa demais; folga demais = escala do modelo ou fluxo baixo.
- **A resistência:** pendure o peso que o gancho vai segurar e observe por um dia. Rosca impressa em PLA segura peso leve (toalha, chave, fone); para peso maior, use PETG e 4 paredes — e nunca confie rosca impressa para segurar algo que, ao cair, machuca alguém ou quebra.
- **O acabamento do filete:** passe o dedo na rosca. Rebarbas cortam a mão e travam o aparafusamento — lixe levemente com lixa fina antes de usar.

## 13.11 Projeto 11 — Caixa com tampa e dobradiça impressa (encaixe preciso)

### Objetivo

Imprimir uma caixa com tampa articulada por dobradiça impressa junto (*print-in-place*) e aprender o ajuste mais exigente de todos: folga, camada fina e orientação trabalhando juntos numa só peça.

### Modelo sugerido

Uma caixinha com tampa e dobradiça impressa, do tipo porta-joias ou caixa de peças pequenas. Busque "caixa com dobradiça" ou "box with hinge". Escolha um modelo bem avaliado, em que a tampa abre e fecha no vídeo ou nas fotos dos comentários. Evite modelos grandes para a primeira tentativa: uma caixa de 8 cm a 10 cm já ensina tudo.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PLA.
- **Processo:** *Standard* (0,20 mm), com os ajustes abaixo.

### Ajustes feitos (e por quê)

1. **Altura de camada — 0,16 mm.** A dobradiça tem folgas de frações de milímetro: 0,16 mm dá detalhe suficiente para a junta sem demorar como 0,12 mm. Camada de 0,20 mm ou mais fecha a folga da dobradiça e a tampa não abre.
2. **Paredes — 3.** A caixa sofre esforço ao abrir e fechar: 3 paredes dão rigidez às laterais e à tampa.
3. **Orientação — tampa para cima, dobradiça na horizontal.** Imprima a caixa com a abertura para cima e a dobradiça na horizontal, deitada na mesa. Assim, o pino da dobradiça é impresso ao longo das camadas e não através delas — e a tampa abre no eixo certo.
4. **Sem suporte dentro da dobradiça.** A dobradiça é desenhada para imprimir sem suporte. Se o fatiador sugerir suporte ali, confira a orientação antes de aceitar: suporte dentro da junta solda a tampa na caixa.
5. **Velocidade normal, parede externa mais lenta.** Reduza a velocidade de parede externa para algo em torno de 70% do padrão: a dobradiça e o encaixe da tampa são detalhes finos e vibração fecha folga.

### Tempo e consumo estimados

- **Tempo:** em torno de 2 a 3 horas, para uma caixa de 8 cm a 10 cm.
- **Consumo:** em torno de 50 g a 100 g de PLA.
- **Custo de filamento:** em torno de R$ 5,00 a R$ 10,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **A dobradiça:** abra e feche a tampa devagar na primeira vez. Deve abrir com um estalo leve e girar livre depois. Não abriu = folga fechada — tente água morna e movimento suave; se não abrir, reduza o fluxo em 2% a 3% e reimprima.
- **O fechamento:** a tampa deve fechar alinhada com a caixa, sem folga visível de um lado e encostando do outro. Tampa torta = mesa desnivelada ou empenamento da base — confira o nivelamento e a limpeza da mesa.
- **O encaixe:** se a caixa tem trava ou encaixe de pressão, teste-o várias vezes. Trava que afrouxa com o uso = paredes finas demais ou material inadequado — suba para 4 paredes na próxima.

> **Dica:** este é o projeto que mais vale reimprimir. A primeira caixa ensina onde está a folga errada; a segunda, com o ajuste de fluxo ou de escala que a primeira pediu, costuma sair perfeita. Guarde as duas: a comparação mostra exatamente o que o ajuste mudou.

## 13.12 Roteiro de treino — 7 dias para praticar

Os onze projetos acima são o treino. Abaixo está um roteiro de 7 dias para fazê-los com calma, um conceito por dia, sem pressa. Se você só pode imprimir no fim de semana, faça dois projetos por dia e complete o roteiro em um fim de semana prolongado — a ordem importa mais que o calendário.

### Dia 1 — O fluxo completo (Projeto 1)

Imprima o chaveiro. Objetivo do dia: aprender o caminho inteiro — importar, posicionar, fatiar, conferir a prévia, imprimir, avaliar. Não mexa em nenhum ajuste de processo. No fim do dia, você deve saber responder: quanto tempo levou, quanto filamento gastou, como ficou a primeira camada.

### Dia 2 — Paredes e orientação (Projeto 2, parte 1)

Imprima o suporte de celular com os ajustes do Projeto 2: 3 paredes, preenchimento de 20% a 30% com *Gyroid*, orientação com a maior face na mesa. Use o celular nele por um dia inteiro e observe: ele flexiona? A base balança? Anote o que observou.

### Dia 3 — Suporte em árvore (Projeto 4)

Imprima a peça com suporte em árvore. Objetivo do dia: perder o medo do suporte. Pratique a remoção com as mãos e com o alicate, lixe a superfície que ficou por baixo e avalie: a remoção foi limpa? A superfície ficou aceitável? Se não ficou, ajuste a distância Z e reimprima só a parte que falhou — não a peça inteira.

### Dia 4 — Modo espiral (Projeto 3)

Imprima o vaso em *Vase Mode*. Objetivo do dia: ver uma parede única e contínua saindo do bico e entender o que o modo espiral faz. Compare o tempo e o consumo com um vaso igual impresso no modo normal (fatie os dois e compare na prévia, sem imprimir o segundo). Anote a diferença.

### Dia 5 — Multicolor (Projeto 5)

Imprima a plaquinha com nome em duas cores. Objetivo do dia: pintar por altura, conferir a única troca na prévia e controlar a purga. Depois de pronta, olhe as letras de perto: há contaminação de cor? Se houver, aumente o *Flush Volume* e reimprima — é a forma mais rápida de aprender a calibrar a purga.

### Dia 6 — Economia na prática (revisão)

Escolha um dos projetos anteriores e reimprima-o com os olhos do Capítulo 12: reduza o preenchimento para *Lightning* ou *Gyroid* em baixa densidade, tire o *brim* se não precisou dele, suba a altura de camada se a peça for grande. Compare o tempo, o consumo e o custo com a primeira versão — e compare a resistência com as mãos. Anote quanto economizou e o que mudou na peça.

### Dia 7 — Projeto livre e revisão

Escolha um modelo que você realmente quer — um organizador, um presente, uma peça de reposição — e imprima-o aplicando tudo: orientação sem suporte (ou com suporte em árvore se precisar), paredes conforme o esforço, preenchimento conforme o uso, altura de camada conforme o tamanho. Depois, revise o guia: volte aos capítulos dos ajustes que você usou e confira se entendeu o porquê de cada um. Se algum conceito ainda estiver confuso, reimprima o projeto daquele capítulo.

> **Depois dos 7 dias:** você já sabe o fluxo completo, já imprimiu peça decorativa e funcional, já usou suporte, modo espiral e multicolor, e já sabe calcular o custo de cada peça. O resto do guia — os capítulos de calibração fina, materiais avançados e solução de problemas — existe para quando você quiser ir além. Guarde as peças destes 7 dias: elas são o seu portfólio de aprendizado e a referência para comparar as próximas impressões.

## 13.13 O que vem a seguir

Você completou a parte prática do guia. Nos próximos capítulos, vamos aprofundar: calibração fina de fluxo e pressão avançada, materiais além do PLA e do PETG, e a solução de problemas — o que fazer quando a impressão falha no meio, quando o bico entope e quando a peça descola.

---

# Apêndice A — Os parâmetros do Bambu Studio explicados um a um

Referência de consulta: cada parâmetro em poucas linhas, na ordem das abas de configuração do programa. Se um assunto precisa de contexto, o texto indica o capítulo onde ele é explicado em detalhe.

**Como usar:** cada entrada traz o nome do parâmetro em inglês, como ele aparece no programa, o **valor típico** (ou o padrão) e **quando mexer**. Os valores são faixas aproximadas, para bico de 0,4 mm e PLA, salvo indicação em contrário. Ajuste em passos pequenos, um parâmetro por vez.

**Aviso:** os nomes e a lista exata de parâmetros variam conforme a versão do Bambu Studio e o perfil de impressora selecionado. Alguns só aparecem quando outro está ativado (as opções de *Ironing*, por exemplo, só aparecem com o *Ironing* ligado), e outros só existem em versões recentes. Se um parâmetro deste apêndice não aparecer na sua tela, sua versão provavelmente é mais antiga — ou mais nova — que a usada como referência. Os valores padrão também mudam de um perfil para outro.

Este apêndice cobre os parâmetros de **processo** (as abas *Quality*, *Strength*, *Speed* e *Support*) e os de **filamento, impressora e outros** (*Filament*, *Printer* e *Others*). Ao todo são cerca de 150 parâmetros catalogados aqui — a lista exata varia conforme a versão do programa e o perfil de impressora selecionado.

---

## Quality

A aba *Quality* (Qualidade) controla o acabamento: altura de camada, largura das linhas, paredes e camadas sólidas.

### Layer height

Espessura de cada camada (mm): fina = liso e detalhado; grossa = rápido. **Típico:** 0,20 mm no *Standard*; 0,12 mm detalhe; 0,28 mm rápido.
**Mexer:** quando o acabamento importar mais (ou menos) que o tempo. Ex.: um cubo de 25 mm em 0,12 mm fica bem mais liso que em 0,28 mm. Não resolve aderência nem resistência.

### Initial layer height

Espessura só da primeira camada, a que gruda na mesa. Um pouco mais grossa perdoa erros de nivelamento e melhora a aderência. **Típico:** 0,20 mm; alguns perfis usam 0,24 mm.
**Mexer:** se a primeira camada não gruda bem, suba para 0,24–0,28 mm.

### Line width

Largura da linha de filamento que o bico deposita (mm). O padrão é um pouco maior que o diâmetro do bico. **Típico:** 0,42 mm para bico de 0,4 mm.
**Mexer:** quase nunca no valor geral. Cada tipo de linha pode ser ajustado separadamente:

- **Outer wall line width** (parede externa, a superfície visível): 0,42 mm. Reduzir para 0,40 mm pode melhorar detalhes finos e cantos.
- **Inner wall line width** (paredes internas): 0,45 mm. Aumentar acelera a impressão e reforça a peça, com pouco efeito no acabamento visível.
- **Top surface line width** (superfície superior): 0,42 mm. Reduzir levemente pode deixar o topo mais liso.
- **Sparse infill line width** (preenchimento esparso): 0,45 mm. Aumentar acelera peças grandes com muito preenchimento.
- **Internal solid infill line width** (preenchimento sólido interno): 0,42 mm. Mexa quase nunca — para um topo mais forte, aumente as camadas de topo (*Top shell layers*).
- **Support line width** (suportes): 0,42 mm. Aumentar deixa os suportes mais rígidos em peças altas; diminuir facilita a remoção.

### Wall loops

Número de voltas de parede (o perímetro) da peça. Mais voltas = mais forte e laterais mais lisas; menos voltas = menos tempo e filamento. **Típico:** 2 voltas no *Standard*; 3 para peças funcionais que vão sofrer esforço.
**Mexer:** quando a peça precisa de resistência mecânica ou as paredes ficam com falhas. Ex.: um suporte de celular com 3 paredes, em vez de 2, fica bem mais rígido com poucos gramas a mais.

### Top shell layers

Número de camadas sólidas no topo, que fecham o preenchimento por cima. **Típico:** 5 camadas (cerca de 1 mm com camada de 0,20 mm).
**Mexer:** se o topo fica com buracos ou o preenchimento aparece através dele, suba para 6–8 camadas.
**Top shell thickness** é a mesma coisa por espessura, em mm (típico 0,8–1,0 mm): o programa usa o maior dos dois valores, então ajuste um só.

### Bottom shell layers

Número de camadas sólidas no fundo, que fecham o preenchimento por baixo. **Típico:** 3–5 camadas.
**Mexer:** se o fundo fica com falhas ou o preenchimento aparece, suba para 5–6 camadas.
**Bottom shell thickness** é a mesma coisa por espessura, em mm (típico 0,6–1,0 mm): o programa usa o maior dos dois valores, então ajuste um só.

### Top surface pattern

Padrão das linhas da camada de topo. Opções mais comuns: *Monotonic* (linhas paralelas num só sentido), *Monotonic line*, *Aligned rectilinear* e *Concentric* (círculos concêntricos). **Típico:** *Monotonic*.
**Mexer:** para mudar a aparência: *Concentric* fica bonito em peças redondas; *Monotonic* é o mais uniforme em superfícies planas.

### Bottom surface pattern

Padrão das linhas da camada de fundo, vista por baixo. As opções são as mesmas do topo. **Típico:** *Monotonic*.
**Mexer:** para um acabamento mais bonito em peças redondas vistas por baixo, com *Concentric*.

### Infill pattern

Desenho do preenchimento interno. Os padrões (grade, gyroid, cúbico, favo de mel e os demais) e quando usar cada um estão no **Capítulo 5**. O padrão é escolhido na aba *Strength* — e quase nunca é a causa de um problema de acabamento.

### Ironing

Alisamento do topo: depois da última camada, o bico passa de novo por cima dela, quente e quase sem extrudar. Deixa o topo bem mais liso, mas aumenta o tempo. **Típico:** desligado por padrão.
**Mexer:** em peças planas onde o topo precisa ficar bonito (tampas, placas, peças de exposição). Em superfícies curvas, o *Ironing* nem faz diferença. As opções só aparecem com o *Ironing* ligado:

- **Ironing type** — em quais superfícies: *All top surfaces* (todas as superiores, o padrão), *Topmost surface only* (só a mais alta — economiza tempo em peças com vários degraus) ou *All solid surfaces* (todas as sólidas, incluindo as internas).
- **Ironing pattern** — o desenho do movimento: *Rectilinear* (linhas retas, o padrão) ou *Concentric* (círculos, mais bonito em superfícies redondas). Melhora a textura, não fecha buracos.
- **Ironing line spacing** — distância entre as linhas do alisamento, em mm (típico cerca de 0,1 mm). Menor alisa mais e demora mais.
- **Ironing flow** — quantidade de filamento durante o alisamento, em % do fluxo normal (típico cerca de 10%). Topo com sulcos ou falhas: aumente para 12–15%. Com excesso e rebarbas: diminua. Teste numa peça pequena primeiro.
- **Ironing speed** — velocidade do alisamento, em mm/s (típico cerca de 30 mm/s). Diminuir melhora o alisamento em topos grandes.
- **Ironing inset** — quanto o alisamento recua da borda, em mm (típico cerca de 0,2 mm), para o bico não criar rebarba. Aumente se as bordas do topo ficarem com rebarba.

### Seam position

Onde fica a costura — o ponto onde cada camada começa e termina, que deixa uma marquinha na lateral. Opções: *Nearest* (o ponto mais próximo da camada anterior), *Aligned* (tudo alinhado num canto), *Back* (atrás da peça) e *Random* (aleatório). **Típico:** *Aligned*.
**Mexer:** para esconder a costura: *Back* a deixa atrás da peça; *Random* espalha as marcas para não formarem uma linha.

### Seam gap

Pequena folga que o fatiador deixa no ponto da costura, em porcentagem, para compensar o excesso de material que se acumula ali. **Típico:** cerca de 10–15%.
**Mexer:** se a costura fica com um calombo (aumente a folga) ou com um buraco (diminua).

### Wall order

Ordem em que as paredes são impressas em cada camada: *Inner/Outer* (dentro para fora) ou *Outer/Inner* (fora para dentro). **Típico:** *Inner/Outer*.
**Mexer:** para melhorar o acabamento externo em peças com detalhes finos, com *Outer/Inner*.

### Only one wall on top surfaces

Quando ativada, usa só uma parede nas superfícies superiores, em vez de todas as voltas. Deixa o topo mais limpo, porque as voltas extras não criam marcas na superfície. **Típico:** ativada por padrão.
**Mexer:** desativando se o topo ficar fraco ou com falhas nas bordas — as voltas extras ajudam a sustentar a borda.

### Detect thin wall

Quando ativada, o fatiador tenta imprimir paredes mais finas que a largura de linha, ajustando o fluxo para caber na geometria. **Típico:** ativada por padrão.
**Mexer:** desativando se aparecerem artefatos estranhos em paredes finas, ou se o fatiador criar linhas onde não deveria.

### Detect overhang wall

Quando ativada, o fatiador identifica paredes em balanço (inclinadas para fora) e ajusta a impressão delas para reduzir a deformação. **Típico:** ativada por padrão.
**Mexer:** desativando se as paredes inclinadas saírem com defeito, para testar se a detecção está atrapalhando.

### Slice gap closing radius

Raio, em mm, dentro do qual o fatiador fecha pequenos vãos entre linhas ao fatiar — corrige imperfeições minúsculas do modelo. **Típico:** cerca de 0,05 mm.
**Mexer:** se o modelo tem falhas pequenas que aparecem como buracos na prévia, aumentando um pouco.

### Resolution

Precisão com que o fatiador simplifica as curvas do modelo, em mm. Valores menores preservam mais detalhe; valores maiores simplificam e aceleram o fatiamento. **Típico:** cerca de 0,01 mm.
**Mexer:** para 0,02–0,05 mm se o fatiamento de um modelo muito detalhado estiver demorando demais.

### Elephant foot compensation

Compensa o "pé de elefante": a primeira camada tende a ficar um pouco mais larga que o resto, porque o filamento é espremido contra a mesa. O valor encolhe as primeiras camadas para compensar. **Típico:** cerca de 0,15 mm.
**Mexer:** se a base da peça fica visivelmente mais larga que o resto, aumentando a compensação.

### XY hole compensation

Encolhe ou alarga os furos horizontais da peça, para compensar o fato de que furos impressos tendem a sair menores que o modelo. **Típico:** 0 mm (desligado) nos perfis padrão.
**Mexer:** se um furo precisa encaixar um parafuso ou um eixo e está saindo apertado, aumentando em passos de 0,05 mm. Ex.: um furo de 3 mm para um parafuso M3 quase sempre precisa de +0,05 a +0,1 mm.

### XY contour compensation

Ajusta o contorno externo da peça no plano XY, encolhendo ou alargando todas as dimensões horizontais. **Típico:** 0 mm (desligado).
**Mexer:** quando a peça precisa encaixar em outra com precisão e está saindo sistematicamente maior ou menor que o modelo. Meça a peça impressa com paquímetro antes — compensar no escuro só piora o encaixe.

### Precise wall

Quando ativada, o fatiador usa um cálculo mais exato para posicionar as paredes, melhorando a precisão dimensional em peças com paredes finas. **Típico:** desativada por padrão.
**Mexer:** ativando em peças que precisam de medida exata, como encaixes e peças mecânicas.

### Small area flow compensation

Compensa o fluxo em áreas muito pequenas, onde o bico passa pouco tempo e o filamento tende a acumular ou faltar. **Típico:** ativada por padrão, com valores pequenos.
**Mexer:** se detalhes minúsculos (letras, relevos, pontas) saem deformados ou com excesso de material, ajustando em passos pequenos.

### Fuzzy skin

Cria uma textura rugosa e fosca na superfície externa da peça, como uma casca. É um efeito estético: o bico faz pequenos desvios aleatórios ao imprimir a parede externa. **Típico:** desligado por padrão.
**Mexer:** quando você quer esconder as linhas de camada ou dar um acabamento diferente à peça (capas, suportes, peças de exposição). Não use em peças que precisam de medida exata — a textura muda as dimensões externas em alguns décimos de milímetro. As opções, que só fazem sentido com o *Fuzzy skin* ativado, são: **Fuzzy skin thickness** — a amplitude do desvio, em mm (típico cerca de 0,3 mm; aumente para uma textura mais grossa e visível, diminua para um efeito mais sutil); e **Fuzzy skin point distance** — a distância entre os pontos de desvio, em mm (típico cerca de 0,8 mm; diminua para uma textura mais fina e densa, aumente para uma mais grossa e espaçada).

---

## Strength

A aba *Strength* (Resistência) controla o interior da peça: quanto preenchimento, com que padrão, e como ele se liga às paredes. Regra geral: parede e topo/fundo valem mais que o preenchimento.

### Sparse infill density

Porcentagem de preenchimento interno da peça. 0% é oca, 100% é maciça. **Típico:** 15% no perfil *Standard*.
**Mexer:** subindo para 20–30% em peças que vão sofrer esforço, ou baixando para 5–10% em peças decorativas para economizar tempo e filamento. Ex.: um cubo de 25 mm com 15% de infill é leve e rígido o bastante para decorar; com 30% e 3 paredes, aguenta uso diário.

### Infill pattern

Desenho do preenchimento interno. Os padrões e quando usar cada um estão no **Capítulo 5** — aqui vale o resumo: *Grid* e *Triangles* são rápidos e bons para peças comuns; *Gyroid* distribui o esforço em todas as direções e é o melhor para peças funcionais; *Cubic* e *Adaptive cubic* economizam material em peças grandes. **Típico:** *Grid* ou *Gyroid*, conforme o perfil.
**Mexer:** quando a peça precisar de resistência em várias direções ou quando quiser economizar filamento.

### Infill direction

Ângulo das linhas do preenchimento em relação à mesa, em graus. O programa alterna o ângulo a cada camada para cruzar as linhas. **Típico:** 45° na primeira camada, alternando com -45° nas seguintes.
**Mexer:** quase nunca. Para resistência direcional, o padrão *Gyroid* ou mais paredes resolvem melhor.

### Infill wall overlap

Quanto o preenchimento se sobrepõe às paredes, em porcentagem, para garantir que os dois grudem bem um no outro. **Típico:** cerca de 15–25%.
**Mexer:** se a peça delamina — isto é, se o preenchimento se solta das paredes — aumentando a sobreposição.

### Infill combination

Quando ativada, combina várias camadas de preenchimento numa só camada mais grossa, imprimindo o infill com altura de camada maior que a das paredes. Economiza tempo em peças com preenchimento alto. **Típico:** desligada por padrão.
**Mexer:** ativando em peças grandes com muito preenchimento, para ganhar velocidade.

### Top/bottom shell

Não é um parâmetro separado nesta aba: é o conjunto das camadas sólidas de topo e de fundo, definido em *Quality* por *Top shell layers*, *Top shell thickness*, *Bottom shell layers* e *Bottom shell thickness*.
**Mexer:** quando a peça parecer frágil por cima ou por baixo — topo e fundo grossos deixam a peça mais rígida e com melhor acabamento. Veja as entradas correspondentes em *Quality*.

### Wall loops

Também aparece na aba *Quality*, e é o mesmo parâmetro: o número de voltas de parede. Cada volta a mais de parede vale mais do que muito preenchimento a mais.
**Mexer:** para deixar a peça mais forte, subindo primeiro as voltas de parede (de 2 para 3 ou 4) e só depois pensando no preenchimento. Veja a entrada completa em *Quality*.

### Ensure vertical shell thickness

Quando ativada, garante que as paredes inclinadas tenham a espessura mínima de casca, adicionando material onde a inclinação deixaria a parede fina demais. **Típico:** ativada por padrão.
**Mexer:** desativando se paredes inclinadas saírem com excesso de material ou com aparência estranha.

### Internal solid infill

Preenchimento sólido interno — as camadas sólidas entre o topo, o fundo e o preenchimento esparso. Nesta aba, o que importa é que ele existe e é controlado pelos mesmos valores de *Quality*: a largura de linha está em *Quality* (*Internal solid infill line width*) e a velocidade, na aba *Speed*.
**Mexer:** na velocidade ou na largura de linha se as camadas sólidas internas ficarem com falhas — não aqui. Veja as entradas correspondentes em *Quality* e *Speed*.

### Bridge settings

Controlam as pontes — os trechos em que o bico imprime no ar, ligando dois pontos de apoio. **Bridge flow** é a quantidade de filamento nas pontes (típico cerca de 90–100% do fluxo normal — pontes precisam de menos fluxo, porque o filamento é esticado no ar; diminua se as pontes caem ou ficam com fios soltos, aumente se ficam finas demais e quebram). **Bridge speed** é a velocidade das pontes, em mm/s (típico cerca de 30–50 mm/s — pontes precisam ser rápidas, para o filamento não ter tempo de cair; aumente se as pontes caem no meio, diminua se ficam cheias de falhas).
**Atenção:** estes parâmetros podem não aparecer na sua versão do programa — em algumas versões, as configurações de ponte ficam em outras abas ou não são expostas.

### Infill anchor

Comprimento de ancoragem do preenchimento nas paredes: o quanto a linha de infill entra dentro da parede para grudar nela. **Típico:** cerca de 1–2 mm.
**Mexer:** se o preenchimento se solta das paredes em peças com paredes finas, aumentando a ancoragem.
**Infill anchor max length** é o comprimento máximo dessa ancoragem (típico cerca de 5 mm): limita o quanto a linha pode entrar na parede, para não desperdiçar material nem deformar a parede. Mexa quase nunca — o padrão já é um limite seguro.

---

## Speed

A aba *Speed* (Velocidade) controla o quão rápido o bico se move em cada parte da impressão. Velocidade demais causa defeitos; velocidade de menos só gasta tempo. Ajuste com calma, um valor por vez.

### Initial layer speed

Velocidade da primeira camada (mm/s), impressa devagar para grudar bem na mesa. **Típico:** 20–30 mm/s no *Standard*.
**Mexer:** baixar para 15–20 mm/s se a primeira camada não gruda ou fica com falhas.

### Outer wall speed

Velocidade da parede externa (mm/s) — a que mais afeta o acabamento visível da peça. **Típico:** 30–60 mm/s, conforme o perfil.
**Mexer:** baixar para 20–30 mm/s quando o acabamento lateral importar (peças de exposição); subir quando a peça é funcional e o tempo importa.

### Inner wall speed

Velocidade das paredes internas (mm/s). Como elas não aparecem, podem ser mais rápidas que a parede externa. **Típico:** 80–150 mm/s.
**Mexer:** subir para ganhar tempo em peças grandes; baixar se as paredes internas tiverem falhas que afetam a parede externa.

### Sparse infill speed

Velocidade do preenchimento esparso (mm/s) — uma das mais altas da impressão, porque o preenchimento não aparece. **Típico:** 150–270 mm/s, conforme o perfil.
**Mexer:** baixar se o preenchimento sair com falhas ou se a impressora vibrar demais; subir se a peça é grande e o preenchimento está bom.

### Internal solid infill speed

Velocidade do preenchimento sólido interno (mm/s). **Típico:** 150–250 mm/s.
**Mexer:** baixar se as camadas sólidas internas ficarem com falhas que aparecem no topo.

### Top surface speed

Velocidade da camada de topo (mm/s). O topo é a parte mais visível, então é impresso mais devagar que o preenchimento. **Típico:** 50–100 mm/s.
**Mexer:** baixar para 30–50 mm/s se o topo ficar áspero ou com falhas entre as linhas.

### Support speed

Velocidade com que os suportes são impressos (mm/s). **Típico:** 50–150 mm/s.
**Mexer:** baixar se os suportes ficarem fracos ou caírem; subir se os suportes estão bons e a peça tem muito suporte. É o mesmo valor da aba *Support* — mudar num lugar muda no outro. Não resolve suporte que não gruda na peça: isso é trabalho das distâncias de suporte (*Top/Bottom Z distance*).

### Travel speed

Velocidade dos deslocamentos sem extrusão, quando o bico se move de um ponto a outro sem imprimir (mm/s). **Típico:** 200–500 mm/s, conforme a impressora.
**Mexer:** baixar se a impressora vibrar muito nos deslocamentos ou se aparecerem fios finos entre as partes (*stringing*).

### Acceleration

Aceleração do bico em cada tipo de movimento (mm/s²) — o quão rápido ele ganha velocidade. Há uma aceleração para cada parte da impressão: *Initial layer*, *Outer wall*, *Inner wall*, *Top surface*, *Sparse infill*, *Internal solid infill* e *Travel*. **Típico:** 500–1.000 mm/s² para a parede externa e a primeira camada, e até 5.000–10.000 mm/s² para preenchimento e deslocamentos, conforme a impressora.
**Mexer:** baixar a aceleração da parede externa se as laterais ficarem com ondulações (*ringing*), ou a do preenchimento se a impressora vibrar demais. Não mexa em todas de uma vez — ajuste uma, imprima e compare.

### Jerk

Limite de variação brusca de velocidade nas mudanças de direção (mm/s). Valores altos deixam a impressão mais rápida, mas com mais vibração; valores baixos deixam tudo mais suave. **Típico:** 8–12 mm/s, conforme o perfil.
**Mexer:** baixar se aparecerem ondulações nas laterais perto dos cantos.
**Atenção:** pode não aparecer na sua versão do programa ou no seu perfil de impressora — em algumas versões, o controle de vibração é feito por outros meios e o *Jerk* não é exposto.

### Max volumetric speed

Velocidade volumétrica máxima (mm³/s) — o quanto de filamento pode sair do bico por segundo. É um teto de segurança: se a combinação de velocidade, altura de camada e largura de linha pedir mais filamento do que o bico consegue derreter, o programa reduz a velocidade. **Típico:** 12–20 mm³/s para PLA em bico de 0,4 mm.
**Mexer:** subir se você trocou para um bico de alto fluxo ou um filamento que derrete mais rápido; baixar se aparecer subextrusão em velocidades altas.

### Slow down for overhangs

Quando ativada, o programa reduz a velocidade automaticamente nas partes em balanço (overhangs), para o filamento ter tempo de esfriar e não cair. **Típico:** ativada por padrão.
**Mexer:** desativar se os balanços já saem bons e você quer ganhar tempo, ou ajustar os limites de ângulo se os balanços saírem deformados.

### Slow down for curled perimeters

Quando ativada, reduz a velocidade nos perímetros que tendem a enrolar — cantos e curvas pequenas que se deformam com o calor. **Típico:** ativada por padrão.
**Mexer:** desativar para testar se ela está deixando a impressão lenta sem necessidade; mantenha ativada em peças com muitos cantos pequenos.

### Small perimeters speed

Velocidade dos perímetros pequenos — contornos curtos, como furos pequenos e detalhes finos — em mm/s. Eles são impressos mais devagar para não deformar. **Típico:** cerca de 50% da velocidade da parede externa.
**Mexer:** baixar se os detalhes pequenos saírem deformados ou com excesso de material.

### Small area speed

Velocidade das áreas pequenas — regiões com pouca área por camada, como pontas e torres finas — em mm/s. Áreas pequenas acumulam calor, então imprimir devagar dá tempo de esfriar. **Típico:** cerca de 50% da velocidade normal.
**Mexer:** baixar se pontas e torres finas derreterem ou deformarem.

---

## Support

A aba *Support* (Suporte) controla as estruturas temporárias que sustentam as partes da peça que ficariam no ar. O Capítulo 6 explica quando usar suporte e como escolher o tipo — aqui ficam os parâmetros, um a um.

### Enable support

Liga ou desliga os suportes. **Típico:** desligado por padrão; o programa não coloca suporte sozinho.
**Mexer:** ativando sempre que a peça tiver partes em balanço com ângulo maior que o limite do seu filamento (em geral, acima de 45–60° a partir da vertical) ou partes flutuando no ar. Ative, fatie, confira na aba *Pré-visualizar* onde os suportes apareceram e só então imprima.

### Support type

Tipo de suporte: *Normal* (o clássico, em grade ou em linhas, que sobe em coluna), *Tree* (em árvore, com galhos que se ramificam e tocam a peça em poucos pontos) ou *Organic* (o nome que algumas versões dão ao suporte em árvore). **Típico:** *Normal*.
**Mexer:** usando *Tree* em peças orgânicas ou com superfícies curvas — ele marca menos a peça e usa menos material; *Normal* em peças com balanços grandes e planos, onde a sustentação precisa ser uniforme.

### Support threshold angle

Ângulo a partir do qual o programa coloca suporte, em graus medidos a partir da vertical. Ângulos menores que o limite não recebem suporte. **Típico:** 30°.
**Mexer:** subir para 45–60° se a sua impressora imprime balanços bem e você quer menos suporte; baixar para 20° se os balanços saírem deformados.

### Support on build plate only

Quando ativada, os suportes só nascem na mesa, nunca sobre a própria peça. **Típico:** desligada por padrão.
**Mexer:** ativando quando a peça tem balanços que podem ser sustentados a partir da mesa — evita marcas de suporte sobre a peça. Não use se a peça tem balanços no meio do ar sem mesa embaixo: sem suporte sobre a peça, esses balanços não terão sustentação nenhuma.

### Support critical regions only

Quando ativada, o programa coloca suporte só nas regiões críticas — os balanços mais difíceis — e ignora os balanços leves. **Típico:** desligada por padrão.
**Mexer:** ativando para economizar material e tempo em peças com muitos balanços leves que a impressora aguenta sozinha.

### Support top Z distance

Distância vertical entre o topo do suporte e a peça, em mm. Essa folga é o que permite remover o suporte depois. **Típico:** cerca de 0,2 mm (uma camada).
**Mexer:** baixar para 0,1 mm se o balanço ficar com a parte de baixo deformada (o suporte estava longe demais), ou subir para 0,3 mm se o suporte grudar na peça e for difícil de remover. É o ajuste que mais afeta a facilidade de remoção do suporte.

### Support bottom Z distance

Distância vertical entre a base do suporte e a mesa (ou a peça, quando o suporte nasce sobre ela), em mm. **Típico:** cerca de 0,2 mm.
**Mexer:** ajustar junto com o *Top Z distance*: os dois trabalham em par.

### Support X-Y distance

Distância horizontal entre o suporte e a peça, em mm. Evita que o suporte grude na lateral da peça. **Típico:** cerca de 0,2–0,5 mm.
**Mexer:** subir se o suporte grudar nas laterais da peça; baixar se o suporte ficar longe demais e não sustentar a borda do balanço.

### Support density

Porcentagem de preenchimento do suporte. Suportes mais densos sustentam melhor, mas gastam mais material e são mais difíceis de remover. **Típico:** cerca de 15%.
**Mexer:** subir para 20–25% em balanços grandes e pesados; baixar para 5–10% em balanços leves, para facilitar a remoção. Não adianta mexer só na densidade esperando facilitar a remoção — a distância Z é o que mais importa para isso.

### Support pattern

Desenho do preenchimento do suporte: *Rectilinear* (grade reta), *Grid*, *Honeycomb* e outros, conforme o tipo de suporte. **Típico:** *Rectilinear*.
**Mexer:** para mudar o equilíbrio entre sustentação e remoção: *Honeycomb* sustenta bem com pouco material; *Rectilinear* é o mais fácil de remover.

### Support interface

Camada de interface entre o suporte e a peça — uma ou mais camadas mais densas no topo e na base do suporte, que dão uma superfície lisa para o balanço apoiar. As opções são: *Top interface layers* e *Bottom interface layers* (quantas camadas de interface, em geral 2–3), *Top interface spacing* e *Bottom interface spacing* (a distância entre as linhas da interface, em geral 0,2–0,5 mm — espaçamento maior facilita a remoção) e *Interface pattern* (o desenho da interface, em geral *Rectilinear* ou *Concentric*). **Típico:** 2–3 camadas de interface no topo, 2 na base.
**Mexer:** aumentar as camadas se a parte de baixo do balanço sair áspera, ou aumentar o espaçamento se a interface grudar na peça.

### Support speed

Velocidade com que os suportes são impressos, em mm/s. É o mesmo valor que aparece na aba *Speed* — mudar num lugar muda no outro. **Típico:** cerca de 50–150 mm/s.
**Mexer:** baixar se os suportes ficarem fracos ou caírem durante a impressão.

### Tree support branch diameter

Diâmetro dos galhos do suporte em árvore, em mm. Galhos mais grossos sustentam mais peso; galhos mais finos marcam menos a peça. **Típico:** cerca de 2–5 mm.
**Mexer:** subir em peças pesadas ou com balanços grandes; baixar em peças leves para deixar menos marca. Só existe para o tipo *Tree*.

### Tree support branch angle

Ângulo máximo de inclinação dos galhos do suporte em árvore, em graus. Galhos mais inclinados alcançam balanços mais distantes, mas sustentam menos peso. **Típico:** cerca de 40–45°.
**Mexer:** subir se os galhos não alcançarem o balanço; baixar se os galhos inclinados dobrarem ou falharem. Só existe para o tipo *Tree*.

### Tree support wall loops

Número de voltas de parede dos galhos do suporte em árvore. Mais voltas deixam os galhos mais rígidos. **Típico:** 1 volta.
**Mexer:** subir para 2 voltas em peças altas ou pesadas, quando os galhos balançarem ou dobrarem.

### Support painting

Ferramenta de pintura de suporte: em vez de deixar o programa decidir onde vai suporte, você pinta diretamente no modelo as áreas que precisam de suporte (ou as que não precisam). Funciona com o pincel na aba *Preparar*: escolha o tamanho do pincel, pinte as regiões e fatie — o suporte aparece só onde você pintou.
**Usar:** quando o suporte automático coloca suporte onde não precisa, ou não coloca onde precisa.
**Não usar:** em peças simples, onde o suporte automático já acerta — pintar à mão em peça simples é trabalho à toa.

### Support base pattern

Desenho da base do suporte, a primeira camada dele sobre a mesa. Uma base bem desenhada evita que o suporte descole da mesa no meio da impressão. **Típico:** *Rectilinear* ou o padrão da primeira camada.
**Mexer:** se os suportes descolarem da mesa, mudando o padrão da base ou aumentando a área de contato.

---

## Filamento, impressora e outros

Os parâmetros abaixo ficam nos perfis de filamento e de impressora e na aba *Others*. O formato é o mesmo da primeira parte: o que faz, um valor típico ou padrão, e quando mexer (e quando não mexer).
## Filament — Temperature

Os parâmetros de temperatura ficam na aba *Filament*, seção *Temperature*: em que temperatura o bico, a mesa e a câmara trabalham para aquele material. São os primeiros valores a conferir quando se troca de filamento.

### Nozzle temperature (first layer)

Temperatura do bico na primeira camada, em geral igual à das outras camadas ou 5 °C acima, para ajudar a aderência: PLA 205–220 °C, PETG 235–250 °C.
**Mexer:** se a primeira camada não grudar mesmo com a mesa limpa e nivelada, subindo 5–10 °C.

### Nozzle temperature (other layers)

Temperatura do bico da segunda camada até o fim: PLA 200–220 °C, PETG 230–250 °C, ABS e ASA 250–270 °C, TPU 220–240 °C.
**Mexer:** se houver falha de adesão entre camadas (suba 5–10 °C) ou muitos fios e brilho exagerado (desça 5 °C). Ajuste de 5 em 5 °C e teste antes de decidir.

### Bed temperature (first layer)

Temperatura da mesa na primeira camada, em geral igual à das outras camadas ou 5 °C acima: PLA 55–65 °C, PETG 70–80 °C, ABS 90–110 °C.
**Mexer:** se a peça descolar no começo da impressão, subindo a mesa em 5 °C.

### Bed temperature (other layers)

Temperatura da mesa durante o resto da impressão, mantendo a base aquecida para não contrair e descolar: em geral os mesmos valores da primeira camada, ou 5 °C abaixo.
**Mexer:** se a peça empenar no meio da impressão (suba 5 °C) ou se a base ficar mole e deformada (desça 5 °C). Em PLA, acima de 65 °C o PLA amolece e a base da peça pode deformar.

### Chamber temperature

Temperatura alvo dentro da câmara fechada da impressora. Só existe em impressoras com câmara aquecida e controlada, como a X1C — em impressoras abertas, o campo nem aparece ou fica sem efeito. **Típico:** desligada ou ambiente para PLA, 40–50 °C para PETG, 50–65 °C para ABS e ASA.
**Mexer:** ao imprimir ABS ou ASA: câmara quente reduz empenamento e rachaduras entre camadas. Não mexa para PLA: câmara quente com PLA pode amolecer o filamento no tubo e entupir o bico.

### Nozzle temperature range

Faixa de temperatura do bico considerada válida para aquele filamento — um mínimo e um máximo. O programa usa essa faixa como referência para as funções automáticas da impressora e para avisar quando um valor está fora do recomendado: PLA 190–230 °C, ABS 240–280 °C.
**Mexer:** só se o fabricante do filamento recomendar uma faixa diferente da que está no perfil. O valor que manda na impressão é o *Nozzle temperature*, não esta faixa.

### Softening temperature

Temperatura em que o filamento começa a amolecer. O programa usa esse valor nas operações de carga e descarga do filamento — para amolecer a ponta antes de puxar ou empurrar o material — e não durante a impressão. **Típico:** um pouco abaixo da temperatura de impressão: PLA 180–200 °C, PETG 210–230 °C, ABS 230–250 °C.
**Mexer:** apenas se a troca de filamento falhar, com a ponta saindo deformada ou travando no tubo.

### Max temperature

Temperatura máxima do bico permitida para aquele filamento — um teto de segurança que o programa não ultrapassa ao calcular a impressão. **Típico:** acima da temperatura de impressão, com margem: PLA 240–250 °C, ABS 280–300 °C.
**Mexer:** somente se o perfil estiver limitando uma temperatura que o fabricante recomenda, e você souber que sua impressora suporta. Não use para "liberar" temperaturas altas em impressoras com tubo de PTFE, que não aguentam acima de 260 °C por muito tempo: passar desse limite degrada o tubo e solta fumaça tóxica.

## Filament — Cooling

Os parâmetros de resfriamento ficam na aba *Filament*, seção *Cooling*: quanto vento, quando começa e quando para. Regra geral: PLA gosta de muito vento, ABS e ASA gostam de pouco ou nenhum.

### Min fan speed

Velocidade mínima do ventilador de resfriamento da peça, em porcentagem. O ventilador trabalha entre esse mínimo e o máximo, variando conforme o tempo de cada camada: camadas rápidas usam mais vento, camadas lentas usam menos. **Típico:** PLA 50–100%, PETG 30–60%, ABS e ASA 0–25%.
**Mexer:** se os balanços saírem caídos (suba o mínimo) ou se as camadas não grudarem umas nas outras (desça o mínimo). Em ABS e ASA, vento demais causa rachadura entre camadas.

### Max fan speed

Velocidade máxima do ventilador de resfriamento da peça, em porcentagem — o teto que o ventilador atinge nas camadas mais rápidas ou mais delicadas. **Típico:** PLA 100%, PETG 60–100%, ABS e ASA 0–30%.
**Mexer:** junto com o mínimo: os dois formam a faixa de trabalho do ventilador, e o programa ajusta a velocidade dentro dela conforme o tempo de camada. Não resolve empenamento: ventilador no máximo piora o empenamento em ABS.

### Fan speed for overhangs

Velocidade do ventilador quando o bico imprime um balanço — uma parte da peça que fica suspensa no ar, sem apoio embaixo. Balanços precisam de resfriamento forte para o filamento endurecer antes de cair. **Típico:** 100% para PLA e PETG, e 50–100% para ABS e ASA, mesmo que o resto da peça use pouco vento.
**Mexer:** se os balanços saírem caídos ou com aspecto derretido: suba para 100%.

### Fan speed for bridges

Velocidade do ventilador quando o bico imprime uma ponte — um trecho de filamento esticado entre dois apoios, sem nada embaixo. Pontes são o caso mais extremo de resfriamento: sem vento forte, o filamento cai no meio do vão. **Típico:** 100% para quase todos os materiais.
**Mexer:** se as pontes saírem com barriga ou caindo: confirme que está em 100% e reduza a velocidade de impressão da ponte. Nunca mexa para baixo: ponte com pouco vento quase sempre falha.

### Close fan for the first X layers

Número de camadas iniciais impressas com o ventilador desligado. As primeiras camadas precisam de calor para grudar na mesa — vento nelas esfria o filamento antes da hora e a peça descola. **Típico:** 2–3 camadas para PLA e PETG, e 4–5 ou mais para ABS e ASA.
**Mexer:** se a primeira camada descolar com frequência: aumente para 3–4 camadas. Não zere em peças pequenas: sem vento nas primeiras camadas, a base pode ficar mole e deformada.

### Auxiliary part cooling fan

Ventilador auxiliar de resfriamento da peça, presente em algumas impressoras Bambu Lab (como X1 e P1) — um ventilador extra na lateral da câmara, que sopra ar sobre a peça de lado. **Típico:** 70–100% para PLA e 0% (desligado) para ABS e ASA.
**Mexer:** se a peça tiver balanços ruins mesmo com o ventilador principal no máximo: o auxiliar ajuda nesses casos. Em ABS e ASA, o vento lateral esfria a peça de forma desigual e piora o empenamento.

### Chamber fan

Ventilador da câmara — o exaustor que tira o ar quente de dentro da impressora fechada. Ele ajuda a controlar a temperatura interna e a retirar fumos, mas também esfria a câmara. **Típico:** baixo ou desligado para ABS e ASA (para manter a câmara quente) e moderado para PLA.
**Mexer:** se a câmara esquentar demais imprimindo PLA, ou se houver cheiro forte de filamento no ambiente: aumente a exaustão. Não aumente durante uma impressão de ABS: tirar o ar quente da câmara no meio da peça é um convite ao empenamento.

### Nozzle fan

Ventilador do bico — o ventilador que resfria a região do bico e do bloco aquecedor, diferente do ventilador que sopra na peça. Ele evita que o calor suba pelo tubo e amoleça o filamento antes da hora, o que causaria entupimento. Na prática, ele é automático: liga quando o bico esquenta e desliga quando esfria.
**Mexer:** somente se o perfil da sua impressora oferecer o ajuste e você estiver com entupimentos por calor subindo no tubo (*heat creep*). No dia a dia, não mexa: desligar esse ventilador é uma das formas mais rápidas de entupir o bico.

## Filament — Retraction & Flow

Os parâmetros de retração e fluxo ficam na aba *Filament*, nas seções *Retraction* e *Flow*: quanto filamento entra e sai do bico, e como o programa compensa o atraso entre o comando e a saída real do material. Em impressoras Bambu Lab, boa parte já vem calibrada de fábrica.

### Retraction length

O quanto o filamento é puxado para trás quando o bico vai se deslocar sem imprimir — o "recuo" que impede o plástico derretido de vazar e formar fiozinhos. **Típico:** depende do tipo de extrusora: em *direct drive* (como nas Bambu Lab), 0,5–1 mm; em Bowden (tubo longo entre o motor e o bico), 3–6 mm.
**Mexer:** se houver muitos fiozinhos entre as partes da peça: aumente em passos de 0,2–0,5 mm. Retração longa demais puxa ar para dentro do bico e causa falhas no recomeço da linha.

### Retraction speed

Velocidade com que o filamento é puxado para trás durante a retração, em milímetros por segundo. **Típico:** 30–40 mm/s em *direct drive* e 40–60 mm/s em Bowden.
**Mexer:** se os fiozinhos persistirem mesmo com o comprimento certo: subir a velocidade ajuda a cortar o fio de plástico derretido. Retração rápida demais desgasta o filamento e pode moê-lo na engrenagem.

### Deretraction speed

Velocidade com que o filamento volta para frente depois da retração, retomando a extrusão. Costuma ser igual ou um pouco menor que a velocidade de retração. **Típico:** 20–40 mm/s.
**Mexer:** se aparecerem falhas ou bolhas no ponto onde cada linha recomeça: deretração mais lenta empurra o filamento com mais controle.

### Retraction minimum travel

Distância mínima de deslocamento sem imprimir para que a retração aconteça. Deslocamentos menores que esse valor não retraem, porque o risco de fiozinho é pequeno e retrair toda hora desgasta o filamento. **Típico:** 1–2 mm.
**Mexer:** se houver fiozinhos em deslocamentos curtos, dentro de detalhes pequenos: reduza para 0,5–1 mm. Não zere: retrair em todo deslocamento aumenta o desgaste do filamento e o tempo de impressão sem ganho visível.

### Z-hop type

Estilo do levantamento do bico durante os deslocamentos sem imprimir. As opções são *Normal* (sobe reto e desce reto), *Spiral* (sobe em espiral, mais suave) e *Slope* (sobe em rampa, acompanhando o movimento). **Típico:** *Normal*.
**Mexer:** para *Spiral* ou *Slope* se o bico estiver batendo nas partes já impressas e deixando marcas, ou se você ouvir o bico raspando na peça.

### Z-hop height

Altura que o bico levanta durante os deslocamentos, em milímetros. **Típico:** 0,2–0,6 mm — o suficiente para passar por cima da camada sem encostar.
**Mexer:** se o bico arrastar na peça durante os deslocamentos: suba para 0,4–0,6 mm. Altura exagerada custa tempo e aumenta o risco de fiozinhos.

### Wipe

Limpeza do bico no fim de cada linha: antes de retrair, o bico faz um pequeno movimento de volta sobre a linha que acabou de imprimir, "limpando" o plástico que sobrou na ponta. Vem ativado na maioria dos perfis.
**Mexer (ative):** se houver fiozinhos no ponto onde as linhas terminam, mesmo com a retração ajustada. Não desative sem motivo: a limpeza custa quase nada e ajuda a manter as costuras discretas.

### Flow ratio

Quantidade de filamento extrudado em relação ao calculado — o ajuste fino de fluxo. O valor padrão é 1,00 (ou 0,95–1,00, conforme o filamento): 1,00 significa "extrude exatamente o calculado".
**Mexer:** depois de calibrar o fluxo (o Capítulo 8 mostra como): se a peça sair com excesso de material e linhas inchadas, desça para 0,95–0,98; se sair com falhas e linhas separadas, suba para 1,02–1,05. Nunca mexa no chute: fluxo errado estraga tudo ao mesmo tempo. Calibre com um cubo de teste antes.

### Pressure advance (Flow dynamics — K factor)

Compensação do atraso entre o comando de extrusão e a saída real do filamento — o famoso *pressure advance*, que no Bambu Studio aparece como *Flow dynamics* e é medido pelo fator K. Quando está certo, os cantos ficam retos e as mudanças de velocidade não deixam falhas nem excessos. **Típico:** em *direct drive*: K entre 0,02 e 0,05 para PLA; cada material e cada bico têm o seu.
**Mexer:** somente através da calibração do programa (menu *Calibração*): nunca chute o valor. Cantos inchados podem ser velocidade alta, não pressão avançada — e um K errado piora a impressão inteira.

### Max volumetric speed

Velocidade máxima de extrusão que o filamento aguenta, em milímetros cúbicos por segundo — o limite de quanto plástico o bico consegue derreter. O programa usa esse valor para limitar a velocidade real de impressão: não adianta pedir 300 mm/s se o filamento só derrete 12 mm³/s. **Típico:** PLA 12–21 mm³/s, PETG 8–15 mm³/s, ABS 10–18 mm³/s, conforme o material e o bico.
**Mexer:** se a impressão sair com falhas em velocidades altas (desça o valor) ou se você tiver um bico de alto fluxo e quiser aproveitar (suba com teste). Não suba sem testar: passar do limite derrete mal o filamento e a peça sai fraca.

### Filament shrinkage

O quanto o filamento encolhe ao esfriar, em porcentagem — a compensação que o programa aplica no tamanho da peça para ela sair na medida certa. **Típico:** PLA perto de 0%, PETG 0,2–0,5%, ABS e ASA 0,5–1%.
**Mexer:** se suas peças saírem sistematicamente menores que o modelo, sempre na mesma proporção: ajuste em passos de 0,1%. Não resolve peça torta ou empenada: encolhimento é uniforme, empenamento não.

### Filament density

Densidade do material, em gramas por centímetro cúbico. O programa usa esse valor para calcular o peso da peça e o custo do filamento gasto. **Típico:** PLA 1,24 g/cm³, PETG 1,27 g/cm³, ABS 1,04 g/cm³, TPU 1,21 g/cm³.
**Mexer:** somente se você souber a densidade exata informada pelo fabricante do seu rolo — ela varia um pouco entre marcas. Não muda nada no G-code, só no cálculo de peso e custo que aparece no resumo.

### Filament cost (price and weight)

Preço do filamento e o peso do rolo, usados só para estimar o custo de cada impressão. O preço típico é o valor do quilo — por exemplo, PLA entre R$ 80 e R$ 150 o quilo no Brasil, conforme a marca — e o peso é o do rolo cheio (geralmente 1 kg).
**Mexer:** para deixar a estimativa de custo certa: coloque o preço real que você pagou. Esses campos não afetam temperatura, velocidade nem qualidade — só o valor em reais que aparece no resumo depois de fatiar.

## Filament — Advanced

A seção *Advanced* do perfil de filamento guarda os ajustes que não cabem nas outras seções: os códigos de início e fim do filamento, a troca de filamento por objeto e o uso de um material como suporte. A maioria das pessoas nunca precisa mexer neles.

### Start G-code (filament)

Trecho de comandos G-code executado sempre que esse filamento começa a ser usado — por exemplo, na troca de cor ou de material no meio da impressão. Não é o G-code inicial da impressora, e sim o específico do filamento: ele pode ajustar temperatura, fazer uma purga ou preparar o bico para aquele material.
**Mexer:** somente se você souber exatamente qual comando quer adicionar e por quê — por exemplo, um comando de purga extra para um filamento que mancha o próximo. Sem entender G-code, não mexa: um comando errado aqui se repete a cada troca de filamento e pode arruinar a impressão inteira.

### End G-code (filament)

Trecho de comandos G-code executado quando o uso desse filamento termina — por exemplo, ao final da impressão ou antes de trocar para outro material. Assim como o de início, ele serve para ações específicas daquele material, como baixar a temperatura ou retrair o filamento de um jeito próprio.
**Mexer:** somente para uma necessidade específica e documentada do material. No dia a dia, não mexa: os perfis prontos já trazem os comandos necessários, e o G-code de fim da impressora (que é outro parâmetro) cuida do desligamento geral.

### Filament settings override

Possibilidade de usar configurações de filamento diferentes das do perfil, para um objeto específico ou uma placa específica. No Bambu Studio, isso acontece quando você seleciona um objeto e muda o filamento dele, ou quando ajusta um parâmetro só para aquela impressão sem salvar no perfil.
**Usar:** quando uma peça precisa de um ajuste pontual — por exemplo, mais temperatura para um objeto específico — sem estragar o perfil que funciona para todo o resto.
**Não usar:** como forma de "consertar" um perfil ruim: se o ajuste vale para todas as impressões, salve no perfil; se ficar só no objeto, você vai esquecer dele na próxima vez.

### Support material interface

Uso de um filamento como camada de interface do suporte — a camada entre o suporte e a peça, que precisa descolar com facilidade. O caso clássico é imprimir a peça em PETG com a interface do suporte em PLA (ou o contrário), porque os dois materiais não grudam bem um no outro e o suporte sai limpo.
**Usar:** quando o suporte grudar demais na peça e estragar o acabamento: escolha o filamento de interface na aba de suportes e ajuste o perfil dele aqui.
**Não usar:** sem testar: a combinação errada de materiais pode grudar mais que o suporte comum — e filamento de suporte dedicado existe justamente para os casos difíceis.

### Flush volumes

Quantidade de filamento purgada a cada troca de material ou de cor em impressoras multimaterial — o volume que o bico joga fora (na torre de purga ou no balde de purga) para limpar o material anterior antes de continuar. **Típico:** varia com o contraste entre as cores: 100–200 mm³ para cores parecidas, 300 mm³ ou mais ao trocar de uma cor escura para uma clara.
**Mexer:** quando houver contaminação de cor na peça — por exemplo, o branco saindo amarelado depois do preto: aumente o volume daquela troca específica. Não baixe só para economizar filamento: purga curta demais mancha a peça, e o prejuízo é maior que a economia.

## Printer — Machine

Os parâmetros de impressora ficam na aba *Printer*, seção *Machine*: tamanho, bico, mesa, câmara. O perfil de impressora muda raramente: só quando você troca de máquina ou de bico.

### Build volume

Volume de impressão da máquina — a área da mesa e a altura máxima, que definem o maior objeto que cabe nela. **Exemplos:** X1C e P1S, 256 × 256 × 256 mm; A1, 256 × 256 × 256 mm; A1 mini, 180 × 180 × 180 mm.
**Mexer:** somente se você estiver criando um perfil para uma impressora que não está na lista, informando as medidas reais da sua máquina. Não mexa para "aumentar" o volume da sua impressora: o programa passaria a fatiar peças maiores que a mesa, e o bico bateria no limite da máquina.

### Nozzle diameter

Diâmetro do bico instalado na impressora, em milímetros. O padrão é 0,4 mm — o que vem instalado na maioria das impressoras — e as opções comuns são 0,2 mm (detalhes finos), 0,6 mm e 0,8 mm (peças grandes e rápidas).
**Mexer:** sempre que trocar o bico fisicamente: o programa precisa saber o diâmetro real para calcular a largura das linhas e a altura máxima de camada. Não mexa sem trocar o bico: informar 0,6 mm com um bico de 0,4 mm instalado faz o programa extrudir mais plástico do que o bico consegue derreter.

### Extruder type (direct drive vs. Bowden)

Tipo de extrusora da impressora — não um campo que se digita, e sim uma característica da máquina que explica vários outros valores. Em *direct drive*, o motor que empurra o filamento fica junto ao bico, com um caminho curto: a retração é pequena (0,5–1 mm) e a resposta é rápida. Em Bowden, o motor fica longe e empurra o filamento por um tubo: a retração é longa (3–6 mm) e há mais atraso. As Bambu Lab são *direct drive*.
**Considere:** esse tipo ao copiar valores de retração e de pressão avançada de outra pessoa: um valor de Bowden aplicado numa *direct drive* (ou o contrário) vai dar errado.
**Não tente mudar:** o tipo no programa: ele é da máquina, não da configuração.

### Machine limits (max speed and acceleration)

Limites físicos da máquina — a velocidade e a aceleração máximas que a impressora aguenta, em milímetros por segundo e milímetros por segundo ao quadrado. O programa usa esses limites como teto: nenhum perfil de processo pode pedir mais do que a máquina suporta. **Exemplos:** uma X1C chega a 500 mm/s e 20.000 mm/s² de aceleração; impressoras mais simples ficam em 150–250 mm/s.
**Mexer:** somente ao criar um perfil para uma impressora que não está na lista, colocando os limites reais do fabricante. Não mexa para "deixar a impressora mais rápida": o limite é da máquina, e passar dele causa perda de passos, vibração e peças tortas.

### Retraction (printer)

Retração definida no perfil da impressora — quando existir. No Bambu Studio, os valores de retração vivem no perfil de **filamento** (veja *Filament — Retraction & Flow*), não no da impressora: cada material retrai de um jeito, então o ajuste acompanha o rolo. O perfil de impressora pode trazer valores padrão que servem de base, mas o que vale na impressão é o do filamento.
**Mexer:** no perfil de filamento, não no da impressora.
**Não procure:** a retração nas configurações da máquina esperando encontrá-la lá: se o campo não existir no seu perfil, não é erro — é o programa organizando o ajuste onde ele faz mais sentido.

### Bed type

Tipo de mesa de impressão instalada — a superfície sobre a qual a peça é impressa. As opções comuns nas Bambu Lab são *Textured PEI Plate* (texturizada, a mais usada), *Smooth PEI Plate* (lisa, para acabamento liso na base), *Cool Plate* (para PLA em temperatura mais baixa) e *Engineering Plate* (para materiais de engenharia).
**Mexer:** sempre que trocar a mesa fisicamente: o tipo de mesa muda a temperatura recomendada e o cuidado na limpeza. Não mexa sem trocar a mesa: informar o tipo errado faz o programa sugerir temperaturas inadequadas para a superfície real.

### Chamber (enclosed vs. open)

Fato de a impressora ter câmara fechada ou aberta — também uma característica da máquina, não um campo digitado. Impressoras fechadas (X1C, P1S) mantêm o ar quente lá dentro e imprimem ABS e ASA com menos empenamento; impressoras abertas (A1, A1 mini, P1P) ventilam melhor e são mais adequadas para PLA.
**Considere:** a câmara ao escolher o material: ABS e ASA pedem câmara fechada, PLA funciona em qualquer uma.
**Não tente:** "fechar" uma impressora aberta só no programa: a câmara é física, e o programa apenas adapta os perfis ao que a máquina realmente tem.

## Printer — Extruder & Motion

A seção de extrusora e movimento do perfil de impressora define o que o bico pode fazer: menor e maior altura de camada, como a máquina se movimenta e quais comandos ela executa no começo e no fim da impressão. Ajustes de uma vez só, ao configurar a máquina.

### Nozzle diameter (layer height and line width)

O mesmo diâmetro do bico da seção anterior, visto pelo lado do que ele permite fazer. O diâmetro do bico limita a altura de camada: a camada mais alta que um bico imprime bem é cerca de 75–80% do diâmetro — para um bico de 0,4 mm, algo como 0,28–0,32 mm — e a largura de linha típica fica perto do próprio diâmetro.
**Considere:** essa relação ao escolher a altura de camada: pedir 0,3 mm num bico de 0,2 mm não funciona, e o programa vai avisar.
**Não force:** camadas acima do limite: o filamento não adere direito e a peça sai fraca.

### Min layer height

Menor altura de camada que o bico consegue imprimir com qualidade. **Típico:** para um bico de 0,4 mm, 0,08 mm; para um bico de 0,2 mm, 0,05 mm.
**Mexer:** somente ao criar um perfil para um bico diferente, informando o mínimo real dele. Não tente imprimir mais fino que o mínimo: abaixo dele, o filamento sai irregular, o tempo de impressão explode e o ganho de detalhe é mínimo.

### Max layer height

Maior altura de camada que o bico consegue imprimir com qualidade — o teto da seção anterior. **Típico:** para um bico de 0,4 mm, 0,28–0,32 mm; para um bico de 0,6 mm, 0,45 mm; para um bico de 0,8 mm, 0,6 mm.
**Mexer:** somente ao trocar de bico, ajustando o teto para o novo diâmetro. Não acelere uma impressão pedindo camadas acima do máximo: a adesão entre camadas cai, a peça fica frágil e o acabamento piora muito.

### Retraction settings (printer)

Ajustes de retração que pertencem à impressora — na prática, os valores padrão que o perfil da máquina sugere e que o perfil de filamento pode substituir. Em impressoras de outras marcas, configuradas com perfil genérico, pode haver campos de retração próprios da extrusora, como o comprimento máximo que o motor aguenta.
**Mexer:** aqui somente se o seu perfil de impressora trouxer esses campos e você souber o limite da sua extrusora. No dia a dia, não mexa: o ajuste que vale é o do filamento, explicado na seção *Filament — Retraction & Flow* — mexer nos dois lugares ao mesmo tempo é a receita para não saber o que mudou.

### Z-hop (printer)

Levantamento do bico definido no perfil da impressora — o valor padrão que a máquina usa quando o perfil de filamento não define outro. Assim como a retração, o Z-hop do dia a dia é ajustado no perfil de filamento (*Z-hop type* e *Z-hop height*, explicados acima).
**Mexer:** no perfil da impressora somente se você quiser um comportamento padrão diferente para todos os filamentos — por exemplo, sempre levantar o bico em impressoras que raspam na peça. Sem necessidade, não mexa: dois valores diferentes (impressora e filamento) brigando entre si confundem mais do que ajudam.

### Homing

Movimento de busca da origem — a operação em que a impressora leva o bico e a mesa até os sensores de fim de curso para saber onde está o ponto zero. O *homing* acontece no início de cada impressão, automaticamente, e é definido pelos comandos de início da impressora.
**Mexer:** somente se a sua impressora tiver sensores em posições incomuns e o *homing* padrão falhar — nesse caso, o ajuste é feito no G-code inicial, não num campo próprio. No uso normal, não mexa: *homing* errado faz o bico bater no limite da máquina e pode danificar a impressora.

### Start G-code (printer)

Trecho de comandos G-code que a impressora executa antes de começar a imprimir — o ritual de abertura: aquecer o bico e a mesa, fazer o *homing*, nivelar a mesa, limpar o bico e purgar um pouco de filamento. Cada modelo de impressora tem o seu, e o Bambu Studio já traz o correto para cada perfil.
**Mexer:** somente se você souber exatamente qual comando quer mudar e tiver lido o G-code atual com atenção — por exemplo, para pular uma etapa que sua impressora não precisa. Não copie G-code inicial de outra impressora ou da internet: comandos de um modelo podem mandar o bico para o lugar errado em outro.

### End G-code (printer)

Trecho de comandos G-code executado quando a impressão termina — o ritual de fechamento: retrair o filamento, desligar o aquecimento do bico e da mesa, levar o bico para uma posição segura e desligar os ventiladores. Também já vem correto para cada perfil de impressora.
**Mexer:** somente para um ajuste pequeno e consciente — por exemplo, mudar a posição final do bico para facilitar a retirada da peça. Não remova comandos de desligamento: bico quente esquecido ligado depois da impressão é risco de queimadura e de dano à máquina.

## Others (Outros)

A aba *Others* do perfil de processo reúne os ajustes que não cabem em *Quality*, *Strength*, *Speed* nem *Support*: aderência à mesa (*brim*, *skirt*, *raft*), torre de purga, modo vaso, *timelapse* e a ordem de impressão dos objetos. Mexem-se por peça, conforme o modelo e o material.

### Brim type

Tipo de *brim* — a aba fina de filamento impressa ao redor da base da peça para aumentar a área de contato com a mesa e evitar que ela descole. As opções são *Auto* (o programa decide), *Outer brim only* (só por fora), *Inner brim only* (só nos buracos internos) e *Outer and inner brim* (por fora e por dentro).
**Usar:** *brim* em peças com base pequena, cantos finos ou materiais que empenam, como ABS.
**Não usar:** em peças com base larga que já grudam bem: o *brim* precisa ser removido depois e deixa marca na borda.

### Brim width

Largura da aba do *brim*, em milímetros. **Típico:** 5–10 mm: 5 mm já ajuda bastante, 10 mm segura peças teimosas.
**Mexer:** se a peça descolar mesmo com *brim*: aumente para 10–15 mm. Não use valores muito grandes em peças pequenas: o *brim* passa a gastar mais filamento e tempo que a própria peça, e a remoção fica trabalhosa.

### Brim-object gap

Distância entre o *brim* e a peça, em milímetros. Com folga zero, o *brim* gruda firme na peça e segura bem, mas é mais difícil de remover; com folga de 0,1–0,2 mm, ele solta com mais facilidade, mas segura um pouco menos. **Típico:** 0–0,1 mm.
**Mexer:** se o *brim* estiver difícil demais de tirar e deixando a borda feia: aumente a folga para 0,1–0,2 mm. Acima de 0,3 mm o *brim* praticamente não segura mais nada.

### Skirt loops

Número de voltas da *skirt* — o contorno impresso ao redor da peça, sem encostar nela, antes de começar a impressão. A *skirt* serve para purgar o bico e confirmar que o filamento está saindo bem. **Típico:** 1–3 voltas.
**Mexer:** para 2–3 voltas quando trocar de filamento ou de cor: mais voltas purgam melhor o material anterior. Não use muitas voltas sem motivo: a *skirt* é descartada, e cada volta a mais é filamento e tempo jogados fora.

### Skirt distance

Distância entre a *skirt* e a peça, em milímetros. **Típico:** 2–6 mm.
**Mexer:** se a *skirt* estiver grudando na peça: aumente a distância. Não zere: sem distância, a *skirt* vira *brim*, e o propósito dela — purgar o bico sem tocar na peça — se perde.

### Skirt height

Altura da *skirt*, em número de camadas. **Típico:** 1 camada — o suficiente para purgar o bico e verificar a extrusão.
**Mexer:** para 2–3 camadas se quiser observar a extrusão por mais tempo antes da peça começar, ou para purgar mais material. Não use muitas camadas: a *skirt* alta não ajuda a peça em nada e só gasta filamento.

### Raft layers

Número de camadas do *raft* — a "jangada" de filamento impressa sob a peça, usada quando a aderência à mesa é muito difícil. O *raft* cria uma base grossa e nivelada sobre a qual a peça é construída. **Típico:** de 3 a 6 camadas no total, contando base e interface.
**Usar:** *raft* em peças com base muito pequena ou irregular, ou em materiais que não grudam na mesa de jeito nenhum.
**Não usar:** como solução padrão: o *raft* gasta muito filamento, demora, e a base da peça fica com acabamento ruim onde encosta nele.

### Raft expansion

O quanto o *raft* se estende para além da peça, em milímetros — a margem da jangada ao redor do objeto. **Típico:** 2–5 mm.
**Mexer:** se as bordas do *raft* descolarem da mesa: aumentar a expansão distribui melhor a aderência. Expansão exagerada só aumenta o gasto de filamento e o tempo, sem segurar melhor a peça.

### Prime tower

Torre de purga — uma torre impressa ao lado da peça em impressões multimaterial, onde o bico purga o filamento antigo antes de trocar de cor ou de material. Sem ela, a troca aconteceria dentro da peça e mancharia as cores.
**Ativar:** sempre que imprimir com duas ou mais cores ou materiais.
**Não ativar:** em impressões de um único filamento: sem troca de material, a torre é só gasto de filamento e tempo.

### Prime tower width

Largura da torre de purga, em milímetros. **Típico:** 20–40 mm — o suficiente para a purga caber dentro da torre sem transbordar.
**Mexer:** se a torre estiver transbordando ou desmoronando: aumente a largura para dar mais base a ela. Torre estreita demais cai no meio da impressão e a purga vai parar dentro da peça.

### Prime tower volume

Volume de filamento purgado dentro da torre a cada troca de material, em milímetros cúbicos. Ele trabalha junto com o *Flush volumes*: parte da purga vai para a torre, parte para o balde de purga. **Típico:** varia com o contraste entre as cores, como no *Flush volumes*.
**Mexer:** se a cor nova sair contaminada pela antiga mesmo com a torre ativada: aumente o volume. Não baixe só para economizar: purga curta na torre mancha a peça do mesmo jeito que purga curta no balde.

### Spiral vase

Modo vaso — a impressão em espiral contínua, em que a peça é feita de uma única parede, sem costura e sem troca de camada visível. O bico sobe aos poucos, em espiral, em vez de subir de camada em camada. Para funcionar, a peça precisa ter uma única parede, sem topo e com preenchimento zero.
**Usar:** para vasos, copos e objetos decorativos de parede única: o acabamento fica liso e sem costura.
**Não usar:** em peças que precisam de resistência, topo ou mais de uma parede: o modo vaso não faz nada disso, e a peça sai frágil e aberta em cima.

### Timelapse

Vídeo em *timelapse* que a impressora grava durante a impressão, quando há câmera. As opções são *Traditional* (uma foto por camada, com o bico parado no mesmo lugar) e *Smooth* (o bico estaciona numa posição fixa a cada camada, para o vídeo ficar sem o bico atravessando a cena).
**Usar:** *Smooth* quando quiser um vídeo bonito para mostrar: o resultado é muito mais limpo.
**Não usar:** *timelapse* quando o tempo importar: o modo *Smooth* para o bico a cada camada e alonga a impressão, e o *Traditional* também adiciona pausas.

### Print sequence

Ordem em que os objetos da mesa são impressos. As opções são *By layer* (o padrão: a impressora imprime uma camada de todos os objetos, depois a próxima camada de todos) e *By object* (imprime um objeto inteiro antes de passar para o próximo).
**Usar:** *By object* quando quiser retirar as peças prontas uma a uma, ou quando um objeto alto não puder esperar os outros.
**Não usar:** *By object* com objetos altos e próximos: o bico pode bater num objeto já impresso ao passar para o próximo — o programa avisa, mas a margem de segurança é sua.

### Avoid crossing wall

Opção que faz o bico evitar atravessar as paredes da peça durante os deslocamentos sem imprimir. Em vez de cortar caminho por dentro da peça, o bico contorna as paredes por fora — o que evita marcas e fiozinhos na superfície, mas aumenta o tempo de deslocamento. É o mesmo comportamento que outros fatiadores chamam de evitar cruzar perímetros.
**Ativar:** em peças com acabamento visível e muitos deslocamentos internos: a superfície fica mais limpa.
**Não ativar:** quando o tempo for crítico: os desvios alongam os deslocamentos e a impressão fica mais lenta.

### G-code flavor

Dialeto de G-code que o programa gera — o conjunto de comandos que a impressora entende. O padrão para a maioria das impressoras é *Marlin*; outras opções são *Klipper*, *RepRap* e *MakerBot*, conforme o firmware da máquina.
**Mexer:** somente ao criar um perfil para uma impressora com firmware diferente do padrão — o *flavor* precisa combinar com o firmware real. Não mexa por curiosidade: G-code no dialeto errado pode ser ignorado pela impressora ou, pior, interpretado de forma diferente do esperado.

### Post-processing scripts

Possibilidade de rodar um script sobre o G-code depois do fatiamento — um programa externo que lê o arquivo gerado, modifica o que precisar e salva de volta. Serve para automações avançadas, como inserir comandos personalizados em pontos específicos da impressão ou adaptar o G-code para um acessório.
**Usar:** somente se você souber programar e tiver uma necessidade que nenhum parâmetro do programa resolve.
**Não usar:** sem testar o resultado: um script com erro pode corromper o G-code inteiro, e o problema só aparece no meio da impressão.

## Como continuar aprendendo

Mude um parâmetro por vez e imprima uma peça de teste antes de mudar o próximo — assim você sabe o que fez diferença. Guarde os perfis que funcionaram: quando uma combinação de filamento e configuração der certo, salve com um nome claro e não mexa mais nela. E quando travar num problema, leve a peça, o perfil usado e uma foto para o grupo Impressão 3D Brasil: com essas três informações, alguém consegue ajudar em minutos.

---

# Apêndice B — Glossário

Os termos do Capítulo 1.13, ampliados, mais os termos que aparecem ao longo do guia. Em ordem alfabética.

**Aceleração (acceleration):** a taxa com que o bico ganha velocidade, medida em mm/s². Aceleração alta imprime mais rápido, mas vibra mais (Capítulo 7).

**Adesão (adhesion):** a força com que a primeira camada gruda na mesa. Sem adesão, a peça solta e vira "espaguete" (Capítulos 1 e 11).

**AMS (Automatic Material System):** o sistema da Bambu Lab que troca filamentos automaticamente durante a impressão, com até 4 rolos por unidade (Capítulo 10).

**Brim:** a aba fina ao redor da base da peça, que aumenta a área de contato com a mesa e evita o descolamento. É removida depois da impressão (Capítulo 4).

**Bridge (ponte):** o trecho de filamento impresso no ar entre dois apoios. Pontes curtas saem bem; pontes longas precisam de suporte (Capítulo 6).

**Camada (layer):** cada fatia horizontal do modelo. A altura de camada define o detalhe e o tempo de impressão (Capítulo 4).

**Costura (seam):** a marca vertical onde cada camada começa e termina. Pode ser escondida num canto ou pintada (Capítulo 9).

**Elephant foot (pé de elefante):** a base da peça alargada, porque a primeira camada é esmagada contra a mesa. Corrige-se com *Elephant foot compensation* (Capítulo 4).

**Fatiar (slice):** transformar o modelo 3D em camadas e gerar o G-code que a impressora executa (Capítulo 1).

**Filamento (filament):** o plástico em fio que alimenta a impressora. PLA, PETG, ABS, ASA e TPU são os mais comuns (Capítulo 3).

**Flow ratio:** o multiplicador de extrusão do filamento. 1,0 é o fluxo nominal; menos que isso subextrui, mais que isso sobreextrui (Capítulo 8).

**Fuzzy skin:** a textura áspera aplicada na superfície da peça, imitando grip ou lixa (Capítulo 9).

**G-code:** a linguagem de comandos que a impressora executa (mover, extrudar, aquecer). O fatiador gera o G-code a partir do modelo (Capítulo 1).

**Infill (preenchimento):** o miolo da peça, entre as paredes. A densidade (15%, por padrão) define peso e resistência (Capítulo 5).

**Ironing:** o alisamento do topo com o bico quente, que deixa a superfície lisa (Capítulo 9).

**Jerk:** a variação instantânea de velocidade nas mudanças de direção. Jerk alto é rápido e vibra; jerk baixo é lento e suave (Capítulo 7).

**Overhang (balanço):** a parte do modelo que fica suspensa no ar, sem apoio embaixo. Balanços acima de 45° precisam de suporte (Capítulo 6).

**Paredes (walls):** o contorno da peça, em voltas de filamento. São a principal fonte de resistência (Capítulos 4 e 5).

**Perfil (preset):** um conjunto de configurações — de impressora, de filamento ou de processo. Os três perfis se combinam em cada impressão (Capítulo 3).

**Primeira camada (initial layer):** a camada em contato com a mesa. Dela depende a aderência de toda a peça (Capítulo 4).

**Prime tower (torre de purga):** a torre impressa ao lado da peça em impressões multicolor, onde o bico purga o filamento da cor anterior (Capítulo 10).

**Pressure advance (flow dynamics):** a compensação do atraso de pressão no bico, que evita o excesso de plástico nos cantos (Capítulo 8).

**Processo (process):** o perfil que define altura de camada, velocidades, suportes e preenchimento (Capítulo 3).

**Raft (jangada):** a base grossa impressa sob a peça, para aderência em peças que tombam ou empenam (Capítulo 4).

**Retração (retraction):** o recuo do filamento antes de cada deslocamento, para não deixar fios — o *stringing* (Capítulo 8).

**Skirt (saia):** a linha fina ao redor da peça na primeira camada, usada para purgar o bico antes de começar a peça (Capítulo 4).

**Spiral vase (vaso espiral):** o modo que imprime a peça em espiral contínua, com uma só parede e sem costura (Capítulo 13).

**STL / 3MF:** formatos de modelo 3D. O 3MF guarda mais informações (cores, vários objetos, configurações); o STL, só a geometria (Capítulo 1).

**Stringing:** os fios finos de plástico entre partes da peça, causados por retração insuficiente ou filamento úmido (Capítulos 8 e 11).

**Suporte (support):** a estrutura temporária que sustenta balanços e pontes durante a impressão, removida depois (Capítulo 6).

**Topo e base (top / bottom layers):** as camadas sólidas que fecham a peça por cima e por baixo (Capítulo 4).

**Warping:** o empenamento da peça — os cantos da base sobem e descolam da mesa, por contração do plástico ao esfriar (Capítulo 11).

**Z-hop:** a elevação do bico durante os deslocamentos, para não raspar na peça já impressa (Capítulo 8).

---

# Apêndice C — Menus e atalhos

## Atalhos de teclado

Os mesmos do Capítulo 2.10, reunidos aqui para consulta rápida. No macOS, *Cmd* substitui o *Ctrl* na maioria dos casos.

| Atalho | O que faz |
|---|---|
| *Ctrl + Z* | Desfazer a última ação |
| *Ctrl + Y* (ou *Ctrl + Shift + Z*) | Refazer a ação desfeita |
| *Ctrl + A* | Selecionar todos os objetos da placa |
| *Delete* (ou *Backspace*) | Excluir o objeto selecionado |
| *Ctrl + D* | Duplicar (clonar) o objeto selecionado |
| *Ctrl + S* | Salvar o projeto |
| *Ctrl + O* | Abrir um projeto ou modelo |
| *Ctrl + R* | Fatiar (em algumas versões, é o atalho de *Slice*) |
| *Setas do teclado* | Mover o objeto selecionado em passos pequenos |
| *Shift + setas* | Mover o objeto em passos maiores |
| *Espaço* | Alternar entre as ferramentas de manipulação, em algumas versões |
| *F* | Centralizar a vista na seleção |
| *1, 2, 3...* | Trocar a vista (frontal, superior, lateral), em algumas versões |

> **Atenção:** os atalhos podem variar um pouco entre versões do programa e entre Windows, macOS e Linux. Se um atalho não funcionar, confira o menu correspondente — o atalho certo aparece ao lado do nome do comando.

## Menu File

| Item | O que faz |
|---|---|
| New Project | Criar um projeto vazio |
| Open | Abrir um projeto (.3mf) ou modelo |
| Save Project (Ctrl + S) | Salvar o projeto atual |
| Save Project As | Salvar o projeto com outro nome |
| Import | Importar modelo, G-code ou configuração |
| Export G-code | Exportar o G-code da impressão fatiada |
| Export Config Bundle | Exportar os perfis personalizados (backup) |
| Preferences (Ctrl + P) | Preferências do programa |

## Menu Edit

| Item | O que faz |
|---|---|
| Undo / Redo | Desfazer / refazer a última ação |
| Copy / Paste | Copiar / colar o objeto selecionado |
| Delete | Apagar o objeto selecionado |
| Select all | Selecionar todos os objetos da mesa |
| Fix model | Reparar a malha do modelo selecionado |

## Menu View

| Item | O que faz |
|---|---|
| Top / Front / Side | Vistas ortográficas da mesa |
| Isometric | Vista isométrica |
| Zoom in / out | Aproximar / afastar a vista |
| Show / hide grid | Mostrar ou esconder a grade da mesa |

## Menu Calibration

O menu de calibração do Bambu Studio, na barra superior da aba *Prepare*. Cada item imprime um padrão de teste e pede para você escolher o melhor resultado.

| Item | O que faz |
|---|---|
| Flow rate | Calibração de fluxo: padrões com fluxos diferentes (por exemplo, de 0,90 a 1,10) para escolher o mais uniforme |
| Flow dynamics | Calibração de pressure advance: padrões com valores de K diferentes para corrigir cantos inchados e falhas no início da linha |

## Menu da barra de camadas (Preview, botão direito)

Na aba *Preview*, clique com o botão direito sobre a barra vertical de camadas para abrir este menu.

| Item | O que faz |
|---|---|
| Add pause | Pausar a impressão naquela camada (para trocar filamento ou inserir um objeto) |
| Add custom G-code | Inserir G-code naquela camada |
| Change filament | Trocar o filamento a partir daquela camada |

## Abas do editor de filamento

Ao editar um perfil de filamento, estas são as abas que aparecem.

| Aba | Contém |
|---|---|
| Filament | Tipo, fabricante, densidade, preço, temperaturas |
| Cooling | Ventilador, tempo mínimo por camada |
| Setting Overrides | Exceções do filamento sobre o processo |
| Advanced | Flow ratio, pressure advance, retração, Z-hop |
| Multimaterial | Volumes de purga e troca de filamento |
| Dependencies | Perfis de impressora dependentes |
| Notes | Anotações livres sobre o rolo |

---

*Grátis — CC BY-NC-SA 4.0 — impressao3dbr.com.br*
