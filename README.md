<a id="readme-top"></a>

<div align="center">
  <h1>Closet Digital</h1>
  <p>Seu guarda-roupa digital, privado e offline para iOS e Apple Watch.</p>
  <p><a href="docs/product.md"><strong>Explorar documentação</strong></a> · <a href="docs/ai-workflow.md">Desenvolver com IA</a> · <a href="docs/backlog.md">Backlog</a></p>
</div>

[![Swift][swift-shield]][swift-url] [![iOS][ios-shield]][ios-url] [![Status][status-shield]][roadmap-url]

<details>
<summary>Sumário</summary>

- [Sobre o projeto](#sobre-o-projeto)
- [Tecnologias](#tecnologias)
- [Primeiros passos](#primeiros-passos)
- [Uso com IA](#uso-com-ia)
- [Roadmap](#roadmap)
- [Contribuindo](#contribuindo)
- [Licença](#licença)
- [Contato](#contato)
- [Referências](#referências)
</details>

## Sobre o projeto

Aplicativo pessoal nativo para catalogar roupas, importar fotos e recibos, montar looks, organizar ocasiões e estações, simular peças desejadas e consultar looks no relógio. O primeiro MVP funciona sem internet; não existe backend ou serviço pago previsto.

**Estado atual:** o app iOS tem cinco abas com conteúdo provisório (Closet, Looks, Seasons, Events e More). A persistência local está prevista para o CD-004.

Arquitetura sugerida: SwiftUI → ViewModel → Use Case → Repository Protocol → Adapter (SwiftData / FileManager / Vision). Consulte [arquitetura](docs/architecture.md) e [produto](docs/product.md).

<p align="right"><a href="#readme-top">Voltar ao topo</a></p>

## Tecnologias

- Swift e SwiftUI; SwiftData para metadados locais.
- PhotosUI, AVFoundation, ImageIO e FileManager para mídia.
- Vision, VisionKit e PDFKit para importação.
- WatchConnectivity para o companion; RealityKit opcional após prova técnica.
- Swift Testing/XCTest, Xcode e Git; Python 3.11+ apenas para validar o harness.
- Claude Code e Codex para desenvolvimento assistido; sem IA paga em runtime.

## Primeiros passos

Pré-requisitos: Mac com Xcode compatível, simulador iOS, Git; Python 3.11+ para checks do harness. Confirme iPhone/Watch e versões reais antes de criar targets. A assinatura Personal Team e a instalação no Watch exigem validação física.

Depois de clonar ou extrair o repositório:

```sh
cd closet-digital
python3 scripts/validate_harness.py
bash scripts/check-environment.sh
```

O projeto requer iOS 17.0 ou posterior. Ambiente de referência do CD-003: Xcode 27.3 e Swift 6.4.4.

```sh
open ClosetDigital.xcodeproj
```

No Xcode, selecione o scheme `ClosetDigital` e um simulador de iPhone disponível. Use **Product → Build** (⌘B), **Run** (⌘R) e **Test** (⌘U). O teste `NavigationUITests.testTabNavigation()` abre o app em Closet, percorre as outras quatro abas e volta à primeira.

Consulte a [primeira sprint](specs/sprint-01.md) e as [evidências do CD-003](docs/evidence/CD-003.md).

## Uso com IA

Claude Code: abra a raiz, revise as permissões/hooks e solicite `/closet-plan-ticket CD-001` ou "Planeje CD-001, sem alterar arquivos". Codex: abra a raiz e solicite a skill `$closet-plan-ticket` com CD-001. Aprove o plano antes da implementação.

Leia o [manual de agentes](docs/ai-workflow.md), [prompts](PROMPTS.md) e [regras](AGENTS.md). As respostas de implementação devem ser em pt-BR, instruções internas em inglês.

## Roadmap

- [ ] S01 — Ambiente e fundamentos
- [ ] S02 — Domínio e CRUD
- [ ] S03 — Fotos e detalhe
- [ ] S04 — Montador de looks
- [ ] S05 — Estações, eventos e paletas
- [ ] S06 — Recomendações offline (MVP)
- [ ] S07 — Recibos e OCR
- [ ] S08 — Pesquisa de produtos
- [ ] S09 — Armário temporário
- [ ] S10 — Multiângulo e prova 3D
- [ ] S11 — Apple Watch
- [ ] S12 — Backup e release pessoal

[42 tarefas, dependências e critérios de aceite](docs/backlog.md). O Notion continua sendo a fonte viva de status. Estimativas não são compromissos.

## Contribuindo

Projeto pessoal. Trabalhe por ticket, use branch `feature/CD-xxx-descricao` ou `fix/CD-xxx-descricao`, valide o diff, abra PR somente sob autorização. Veja [CONTRIBUTING.md](CONTRIBUTING.md).

## Licença

Licença do aplicativo ainda não definida pelo proprietário; não se presume autorização de redistribuição. O README foi inspirado na estrutura do template indicado.

## Contato

[GitHub — YagoMilitao](https://github.com/YagoMilitao)

## Referências

Consulte [fontes e metodologia](docs/references.md). README inspirado em [Best-README-Template](https://github.com/YagoMilitao/Best-README-Template).

[swift-shield]: https://img.shields.io/badge/Swift-native-F05138?logo=swift&logoColor=white
[swift-url]: https://www.swift.org/
[ios-shield]: https://img.shields.io/badge/iOS-watchOS-111111?logo=apple
[ios-url]: https://developer.apple.com/
[status-shield]: https://img.shields.io/badge/status-planning-blue
[roadmap-url]: docs/backlog.md
