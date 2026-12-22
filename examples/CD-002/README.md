# CD-002 — Fundamentos de Swift

Cada arquivo é um programa independente. Todos usam peças fictícias em memória.
Antes de executar, tente prever a saída. Depois, compare com os blocos abaixo.

## Run one example

From the repository root, change the filename to select a lesson. Compile each
file separately because each declares its own `@main` entry point.

```sh
file=examples/CD-002/01-Basics.swift
out=$(mktemp -d) &&
xcrun swiftc -swift-version 6 -warnings-as-errors -parse-as-library "$file" -o "$out/demo" &&
"$out/demo"
```

## 1. O que acontece quando falta uma informação?

[01-Basics.swift](01-Basics.swift) usa `let` para o nome fixo e `var` para o
tamanho que muda de S para M. Swift infere `String` a partir de `"S"`.
Já `String?` admite um texto ou a ausência de valor, representada por `nil`.

O operador `??` fornece um texto para exibição sem alterar a marca original.
O `if let` permite ler o prefixo apenas quando existe um código. Na função
`describeCode`, o `guard let` encerra a função cedo se o código faltar.
Depois do `guard`, o código já é uma `String` dentro da função.

```text
T-shirt Unknown brand M
Missing code
Prefix: TS
Code: TS-01
```

**Exercise 1** — Set `code` to `nil`. Predict which lines disappear and how
many times the missing-code message appears.

## 2. Quantas peças estão disponíveis?

[02-Models.swift](02-Models.swift) representa cada peça com uma `struct`,
um tipo por valor. O `enum` limita a categoria às opções previstas. O método
`matches` exige que a peça esteja disponível e pertença à categoria pedida.

O array preserva a ordem. Em `filter`, `$0` é a peça que está sendo testada.
O `map(\.name)` extrai os nomes das aprovadas. O `Set` conta cada categoria
uma vez. O dicionário agrupa **todas** as peças por categoria, por isso o
suéter entra no total mesmo estando indisponível.

```text
Available tops: ["Shirt"]
Categories: 2
All tops: 2
```

**Exercise 2** — Make the sweater available. Which two counts stay the same, and how does the list change?

## 3. Como tratar uma busca sem resultado?

[03-ProtocolsAndErrors.swift](03-ProtocolsAndErrors.swift) separa a operação
de busca da forma de armazenar os dados. O protocolo declara o que a busca
oferece. A implementação em memória cumpre esse contrato usando um dicionário.
Passar o repositório ao criar `FindGarment` é injeção de dependência.
O tipo `any GarmentRepository` aceita qualquer implementação do protocolo.

Com `throws(ClosetError)`, o compilador conhece o tipo de erro possível.
O `throw` carrega o identificador ausente. O `try` marca a chamada que pode
falhar e o `catch` permite tratar a falha sem encerrar o programa.

```text
Found: Shirt
Missing item: 99
```

**Exercise 3** — Add a garment with ID 99. Run both lookups again.

## 4. Como acompanhar uma consulta assíncrona?

[04-ObservationAndConcurrency.swift](04-ObservationAndConcurrency.swift)
mantém o estado de apresentação em uma classe `@Observable`. O `@MainActor`
isola o acesso ao estado no ator principal. A consulta é uma função separada
que usa apenas dados locais.

Em cada busca, o programa define `Loading` antes de registrar a observação.
A leitura de `status` dentro de `withObservationTracking` indica qual propriedade
acompanhar. A primeira alteração dispara o aviso antes da escrita. Por isso
o programa lê o resultado depois da atribuição e registra a observação de
novo na próxima busca.

Uma função `async` pode suspender sua execução. O `await` marca essa possibilidade
sem garantir uma troca de thread. Aqui `Task.yield()` dá a outras tarefas a
oportunidade de executar. A verificação de cancelamento permite interromper
a busca separadamente do erro de peça ausente.

```text
Before lookup: Loading
Status will change
After lookup: Found: Blue shirt
Before lookup: Loading
Status will change
After lookup: Garment not found
```

**Exercise 4** — Reverse the lookup IDs. Predict the order of the results
and the number of change notifications.
