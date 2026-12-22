# Backlog snapshot

42 tickets, 12 sprints; source PDF pp. 6–8. IDs, titles and estimates preserved. Dependencies and acceptance details are proposed additions. Notion is live status authority.

| Sprint | Ticket | SP | Hours | Dependencies | Task |
|---|---|---:|---:|---|---|
| 01 | [CD-001](../specs/sprint-01.md) | 2 | 2 | — | Verificar dispositivos, Xcode e assinatura pessoal |
| 01 | [CD-002](../specs/sprint-01.md) | 3 | 3 | CD-001 | Aprender fundamentos de Swift com exemplos pequenos |
| 01 | [CD-003](../specs/sprint-01.md) | 3 | 3 | CD-001, CD-002 | Criar projeto SwiftUI, Git e navegação inicial |
| 01 | [CD-004](../specs/sprint-01.md) | 3 | 3 | CD-003 | Provar persistência de peça com SwiftData |
| 02 | [CD-005](../specs/sprint-02.md) | 3 | 3 | CD-004 | Definir domínio, categorias e validações |
| 02 | [CD-006](../specs/sprint-02.md) | 3 | 4 | CD-005 | Implementar repositório SwiftData e mapeamento |
| 02 | [CD-007](../specs/sprint-02.md) | 3 | 4 | CD-006 | Construir formulário de peça e edição |
| 02 | [CD-008](../specs/sprint-02.md) | 3 | 3 | CD-007 | Construir closet, filtros e detalhe básico |
| 03 | [CD-009](../specs/sprint-03.md) | 3 | 4 | CD-008 | Importar imagens do PhotosPicker e câmera |
| 03 | [CD-010](../specs/sprint-03.md) | 5 | 5 | CD-009 | Implementar MediaAsset, FileManager e miniaturas |
| 03 | [CD-011](../specs/sprint-03.md) | 3 | 3 | CD-010 | Criar galeria e zoom de fotos de peças |
| 03 | [CD-012](../specs/sprint-03.md) | 3 | 3 | CD-010 | Experimentar remoção de fundo com Vision |
| 04 | [CD-013](../specs/sprint-04.md) | 3 | 3 | CD-006, CD-010 | Criar Outfit e relações com peças |
| 04 | [CD-014](../specs/sprint-04.md) | 5 | 5 | CD-013 | Criar editor com seleção de peças e acessórios |
| 04 | [CD-015](../specs/sprint-04.md) | 3 | 3 | CD-014 | Salvar, editar, favoritar e listar looks |
| 05 | [CD-016](../specs/sprint-05.md) | 3 | 3 | CD-015 | Criar contextos de estações e clima manual |
| 05 | [CD-017](../specs/sprint-05.md) | 3 | 3 | CD-015 | Criar eventos e filtro de formalidade |
| 05 | [CD-018](../specs/sprint-05.md) | 3 | 3 | CD-015 | Criar paletas e preferências de cores |
| 06 | [CD-019](../specs/sprint-06.md) | 5 | 5 | CD-016, CD-017, CD-018 | Implementar regras compatíveis de composição |
| 06 | [CD-020](../specs/sprint-06.md) | 3 | 4 | CD-019 | Pontuar combinações das peças e contexto |
| 06 | [CD-021](../specs/sprint-06.md) | 3 | 4 | CD-020 | Integrar sugestões, troca de itens e favoritos |
| 06 | [CD-022](../specs/sprint-06.md) | 2 | 2 | CD-021, CD-011 | Validar e instalar MVP no simulador |
| 07 | [CD-023](../specs/sprint-07.md) | 3 | 3 | CD-022 | Importar recibos por foto, PDF e scanner opcional |
| 07 | [CD-024](../specs/sprint-07.md) | 5 | 5 | CD-023 | Extrair texto local com Vision e PDFKit |
| 07 | [CD-025](../specs/sprint-07.md) | 3 | 4 | CD-024 | Parsear itens e criar revisão de rascunho |
| 08 | [CD-026](../specs/sprint-08.md) | 3 | 3 | CD-025 | Investigar busca por SKU, EAN, marca e modelo |
| 08 | [CD-027](../specs/sprint-08.md) | 5 | 5 | CD-026 | Implementar importação por URL de produto |
| 08 | [CD-028](../specs/sprint-08.md) | 3 | 3 | CD-027 | Confirmar correspondência e deduplicar peças |
| 09 | [CD-029](../specs/sprint-09.md) | 3 | 3 | CD-008 | Cadastrar peça desejada por marca/modelo/tamanho |
| 09 | [CD-030](../specs/sprint-09.md) | 3 | 3 | CD-029 | Criar tela e filtros do armário temporário |
| 09 | [CD-031](../specs/sprint-09.md) | 5 | 5 | CD-030, CD-021 | Simular looks com peça desejada e promover ao closet |
| 10 | [CD-032](../specs/sprint-10.md) | 3 | 3 | CD-010, CD-015 | Modelar ângulos e galeria de fotos de looks |
| 10 | [CD-033](../specs/sprint-10.md) | 5 | 5 | CD-032 | Implementar visualizador multiângulo e zoom |
| 10 | [CD-034](../specs/sprint-10.md) | 3 | 4 | CD-033 | Investigar Object Capture para itens rígidos |
| 11 | [CD-035](../specs/sprint-11.md) | 3 | 4 | CD-022, CD-015 | Criar target watchOS e telas de consulta |
| 11 | [CD-036](../specs/sprint-11.md) | 5 | 5 | CD-035 | Implementar transporte WatchConnectivity |
| 11 | [CD-037](../specs/sprint-11.md) | 3 | 4 | CD-036 | Implementar cache e estados offline no Watch |
| 11 | [CD-038](../specs/sprint-11.md) | 2 | 2 | CD-037 | Validar instalação e sincronização no Watch |
| 12 | [CD-039](../specs/sprint-12.md) | 5 | 5 | CD-031, CD-033 | Exportar backup local com manifesto de dados |
| 12 | [CD-040](../specs/sprint-12.md) | 5 | 5 | CD-039 | Restaurar backup com validação e confirmação |
| 12 | [CD-041](../specs/sprint-12.md) | 3 | 4 | CD-038, CD-040 | Executar regressão, acessibilidade e desempenho |
| 12 | [CD-042](../specs/sprint-12.md) | 2 | 2 | CD-041 | Gerar documentação de instalação e validar entrega |

Total: 142 SP / 152 h. MVP milestone: CD-022. No tasks marked completed.
