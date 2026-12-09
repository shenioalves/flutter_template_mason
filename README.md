# Flutter Template Mason

Este repositório gera projetos Flutter com uma organização comum de pastas, componentes e fluxo de desenvolvimento. Os guias foram escritos para ajudar uma pessoa nova no time a executar o app e implementar sua primeira funcionalidade.

## Por onde começar

| Quero… | Guia |
| --- | --- |
| Instalar o Mason | Continue nesta página |
| Criar um aplicativo do zero | [Criar projeto](clean_project/README.md) |
| Adicionar uma funcionalidade | [Criar feature](clean_feature/README.md) |
| Trabalhar no app gerado | Abra o `README.md` dentro do novo app |

## 1. Entender as ferramentas

- **Flutter** executa e compila o aplicativo. Sua instalação inclui o Dart.
- **Mason** cria arquivos a partir de modelos.
- **Brick** é um desses modelos: `clean_project` cria o app; `clean_feature` cria uma funcionalidade.
- **mason.yaml** informa de onde baixar os bricks.
- **mason get** baixa os bricks.
- **flutter pub get** baixa as bibliotecas do app. São tarefas diferentes.

## 2. Preparar a máquina

Instale [Git](https://git-scm.com/downloads) e o [FVM](https://fvm.app/documentation/getting-started/installation), que baixa e fixa a versão do Flutter por projeto. Configure Android Studio/SDK (com a plataforma Android 37) e um emulador para Android. Para executar ou compilar iOS, use macOS com Xcode.

Os apps gerados usam **Flutter 3.50.1 (Dart 3.14)**, fixado no arquivo `.fvmrc` de cada app, a mesma versão do DRE Metrics. Instale-a uma vez:

```sh
fvm install 3.50.1
fvm flutter --version
git --version
fvm flutter doctor
```

Resolva os problemas da plataforma desejada indicados por `flutter doctor`. Sem FVM, instale o [Flutter 3.50.1](https://docs.flutter.dev/install) diretamente e use os comandos sem o prefixo `fvm`.

## 3. Instalar o Mason

Execute de qualquer pasta:

```sh
dart pub global activate mason_cli
mason --version
```

Se `mason` não for reconhecido, adicione a pasta de executáveis do Pub ao `PATH` do usuário e reabra o terminal:

| Sistema | Pasta padrão |
| --- | --- |
| Windows | `%LOCALAPPDATA%\Pub\Cache\bin` |
| macOS/Linux | `$HOME/.pub-cache/bin` |

Se você definiu `PUB_CACHE`, use a subpasta `bin` desse caminho. No Windows, pesquise **Editar as variáveis de ambiente da sua conta**, edite `Path` e adicione a pasta. Não é necessário executar o Mason como administrador.

Como alternativa, substitua `mason` por `dart pub global run mason_cli:mason` em qualquer comando. Referências: [Mason](https://docs.brickhub.dev/) e [executáveis globais do Dart](https://dart.dev/tools/pub/cmd/pub-global).

## 4. Escolher de onde usar o template

### Usar esta cópia local, inclusive mudanças ainda não publicadas

Na raiz deste repositório, onde está este README:

```sh
mason get
mason make clean_project
```

Resultado: `../apps/meu_app`. Continue no [guia do projeto](clean_project/README.md#3-preparar-e-executar-o-app).

### Usar a versão publicada no Git (instalação global)

Instale os dois bricks **uma vez**, de qualquer pasta. O `-g` registra o brick no seu usuário, e não em um projeto, então o `mason make` passa a funcionar em qualquer pasta da máquina, sem `mason.yaml` nem `mason get`:

```sh
mason add -g clean_project --git-url https://github.com/shenioalves/flutter_template_mason.git --git-path clean_project
mason add -g clean_feature --git-url https://github.com/shenioalves/flutter_template_mason.git --git-path clean_feature
mason list -g
```

O `mason list -g` deve mostrar `clean_project` e `clean_feature`.

> **Windows:** o Mason guarda a cópia do Git em `%USERPROFILE%\m_cache\git\<nome longo>`, e os caminhos do `clean_project` passam de 260 caracteres. O `mason make clean_project` falha com `PathNotFoundException ... kotlin\{{org_name.pathCase()}}`, mesmo com caminhos longos habilitados. No Windows, instale o global a partir de um clone em pasta curta:
>
> ```powershell
> git clone https://github.com/shenioalves/flutter_template_mason.git C:/dev/flutter_template_mason
> mason add -g clean_project --path C:/dev/flutter_template_mason/clean_project
> mason add -g clean_feature --path C:/dev/flutter_template_mason/clean_feature
> ```
>
> O resultado é o mesmo: o brick fica global e funciona em qualquer pasta. Para atualizar, rode `git pull` no clone.

Depois, gere o app onde quiser. Há duas formas:

```sh
# 1. Entrar na pasta de destino: cria ./meu_app
cd C:/dev/apps
mason make clean_project --project_name meu_app --org_name com.exemplo

# 2. Ficar em qualquer pasta e indicar o destino com -o: cria C:/dev/apps/meu_app
mason make clean_project --project_name meu_app --org_name com.exemplo -o C:/dev/apps
```

O brick sempre cria a subpasta com o nome do projeto dentro do destino. Sem `--project_name` e `--org_name`, o Mason pergunta os valores. Não gere dentro de outro app Flutter.

Para receber uma versão nova do template já publicada, rode `mason upgrade -g` (ou `git pull` no clone, se instalou por `--path`). O Git só entrega alterações já commitadas e enviadas ao remoto. Para testar mudanças locais, use a opção anterior. Se você instalou o brick global a partir de uma pasta local, o `mason add -g` com `--git-url` substitui essa instalação. Consulte as opções de [instalação](https://docs.brickhub.dev/mason-add/) e [destino da geração](https://docs.brickhub.dev/mason-make/).

## 5. No dia a dia

Na raiz do app criado:

```sh
# com o clean_feature global, basta:
mason make clean_feature --feature_name pedidos -o lib/src/features
# usando o mason.yaml do app, rode antes:
mason get
```

Siga [Criar feature](clean_feature/README.md).

## O que o template inclui

- Flutter 3.50.1 fixado por FVM (`.fvmrc`), com Material pelo pacote `material_ui`.
- Ambientes `develop` e `production` (flavors Android e schemes iOS), com `lib/main_develop.dart`, `lib/main_production.dart` e `bootstrap`.
- URL da API por ambiente no `.env` (`API_URL_DEV` e `API_URL_PROD`).
- Android com AGP 9.3.1, Gradle 9.5.0, Kotlin integrado e `compileSdk` 37.
- Contratos de injeção de dependências, rede, storage e logger.
- Clean Architecture com organização por features.
- Models com parsing explícito e conversão para Entities.
- Cubits com estados de loading, sucesso e erro, protegidos por `SafeEmitMixin`.
- Componentes compartilhados, tema e centralização de assets.
- Testes com `flutter_test`, `mocktail` e `bloc_test`.
- Configuração opcional de assinaturas e publicação nas lojas.
- Protocolo multi-agent para dividir tarefas com segurança.

## Manter os bricks

Edite `clean_project/__brick__` ou `clean_feature/__brick__`. As expressões com chaves duplas são variáveis Mason; não substitua por nomes reais. Mantenha a feature `example` coerente com `clean_feature`.

Para validar, gere um app em uma pasta nova, siga seu README, gere também uma feature e rode as verificações **no app gerado**. Não rode o analyzer nos arquivos que ainda contêm variáveis Mason. No PowerShell, na raiz deste repositório:

```powershell
mason get
mason make clean_project --project_name app_teste --org_name com.exemplo -o C:\dev\tmp
Set-Location C:\dev\tmp\app_teste
Copy-Item .env.example .env
fvm flutter pub get
mason make clean_feature --feature_name pedidos -o lib/src/features
fvm dart format --output=none --set-exit-if-changed lib test
fvm flutter analyze
fvm flutter test
fvm flutter build apk --debug --flavor develop -t lib/main_develop.dart
```

Apague a pasta de teste ao terminar. Ao trocar a versão do Flutter, atualize `.fvmrc` e `environment` no `pubspec.yaml` do brick e os textos que citam a versão.

O `mason.yaml` da raiz usa caminhos locais. O do app usa Git; troque para `path` local ao testar mudanças ainda não publicadas. Versione `mason-lock.json` no app. Para fixar uma revisão da equipe, adicione `ref: <tag-ou-commit-real>` ao bloco `git` e rode `mason get`. A versão em `brick.yaml` não cria uma tag automaticamente.

## Problemas comuns

| Problema | Como resolver |
| --- | --- |
| `mason` não reconhecido | Corrija o PATH ou use `dart pub global run mason_cli:mason` |
| Brick não encontrado | Rode `mason get` na pasta do `mason.yaml` correto |
| Feature na pasta errada | Use `-o lib/src/features` a partir da raiz do app |
| Arquivo já existe | Confira o diff; não sobrescreva trabalho em andamento |
| Caminho longo no Windows | Prefira clone e destino curtos, como `C:\dev\templates` |
| Mudança local não aparece | Confira se o brick aponta para `path` local ou Git |
| `Entrypoint develop rodado com --flavor production` | Use o mesmo nome no `--flavor` e no `-t lib/main_<flavor>.dart` |
| `API_URL_DEV não definido no .env` | Crie o `.env` a partir do `.env.example` e preencha a URL do ambiente |
| Versão do Dart incompatível no `pub get` | Rode com `fvm flutter`, para usar o 3.50.1 do `.fvmrc` |

Se caminhos longos ainda forem um problema, habilite `git config --global core.longpaths true`. Em máquina corporativa, peça à equipe responsável para verificar a política de caminhos longos do Windows.
