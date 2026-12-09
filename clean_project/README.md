# Criar um projeto Flutter

Este brick cria o app, Android/iOS, arquitetura, exemplo funcional, testes e documentação para o time.

## 1. Preparar as ferramentas

Siga a [instalação de FVM, Flutter 3.50.1, Git e Mason](../README.md). Confira `fvm flutter doctor` e `mason --version`.

## 2. Gerar o projeto

Para usar a cópia local, execute na raiz deste repositório:

```sh
mason get
mason make clean_project --project_name meu_app --org_name com.exemplo -o ../apps
```

Para usar a versão publicada no Git, instale globalmente uma vez, de qualquer pasta:

```sh
mason add -g clean_project --git-url https://github.com/shenioalves/flutter_template_mason.git --git-path clean_project
mason add -g clean_feature --git-url https://github.com/shenioalves/flutter_template_mason.git --git-path clean_feature
```

Com o brick global, gere em qualquer pasta. Rode na pasta de destino ou indique-a com `-o`:

```sh
mason make clean_project --project_name meu_app --org_name com.exemplo
mason make clean_project --project_name meu_app --org_name com.exemplo -o C:/dev/apps
```

Atualize os bricks globais com `mason upgrade -g`. No Windows, instale o global a partir de um clone em pasta curta, com `mason add -g clean_project --path C:/dev/flutter_template_mason/clean_project`; o [README principal](../README.md#usar-a-versão-publicada-no-git-instalação-global) explica o motivo.

| Variável | Exemplo | Significado |
| --- | --- | --- |
| `project_name` | `meu_app` | Nome do pacote Dart e da pasta. Use letras minúsculas e `_`; sem espaços, acentos ou hífens; não comece com número |
| `org_name` | `com.minhaempresa` | Prefixo dos identificadores Android/iOS |

Sem as opções, o Mason pergunta os valores. Não gere dentro de outro app Flutter. O brick já cria a pasta do projeto: `-o ../apps` resulta em `../apps/meu_app`.

## 3. Preparar e executar o app

Entre na pasta **gerada**, ajustando ao destino escolhido:

```sh
cd ../apps/meu_app
```

O app já vem com `.fvmrc` apontando para o Flutter 3.50.1. Crie sua configuração local e baixe as bibliotecas no PowerShell:

```powershell
fvm install
Copy-Item .env.example .env
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter devices
fvm flutter run --flavor develop -t lib/main_develop.dart -d ID_DO_DISPOSITIVO
```

No macOS/Linux, copie com `cp .env.example .env`. Substitua `ID_DO_DISPOSITIVO` por um ID listado em `flutter devices`. Não é preciso rodar `flutter create`: o brick já traz Android e iOS, e o Flutter baixa o wrapper do Gradle no primeiro build. iOS requer macOS/Xcode.

### Ambientes develop e production

O app gerado tem dois ambientes. Escolha sempre o flavor e o entrypoint de mesmo nome:

| Quero rodar… | Comando |
| --- | --- |
| Desenvolvimento | `fvm flutter run --flavor develop -t lib/main_develop.dart` |
| Produção | `fvm flutter run --flavor production -t lib/main_production.dart` |
| Com back local | acrescente `--dart-define=API_URL=http://10.0.2.2:8080` |
| Web | `fvm flutter run -d chrome -t lib/main_develop.dart` (sem `--flavor`) |

A URL de cada ambiente fica no `.env`: `API_URL_DEV` para develop e `API_URL_PROD` para production. O develop instala ao lado do production, com `.dev` no identificador e "Dev" no nome do app. Se o flavor e o entrypoint não baterem, o app para com uma mensagem dizendo o comando certo. O README do app explica como o mecanismo funciona e como criar outro ambiente.

Ao abrir, a splash leva ao exemplo. Toque em **Carregar exemplo**: aparecerá **Meu primeiro exemplo**, usando dados locais. Não é preciso ter uma API pronta. A implementação remota também está disponível para o exercício descrito no README do app.

## 4. Preparar o gerador de features

Se você instalou o `clean_feature` globalmente (`mason add -g`), pule esta etapa: o `mason make clean_feature` já funciona na raiz do app.

Para fixar o brick por projeto, o app inclui `mason.yaml` apontando para Git. Com a versão desejada publicada:

```sh
mason get
```

Para experimentar mudanças locais, substitua o conteúdo do `mason.yaml` do app pelo caminho do seu clone. Ajuste o caminho do exemplo; `/` funciona no YAML do Windows:

```yaml
bricks:
  clean_feature:
    path: C:/dev/flutter_template_mason/clean_feature
```

Execute `mason get` novamente. Não mantenha `git` e `path` na mesma entrada.

## 5. Personalizar e começar

Leia o `README.md` do app: ele explica arquitetura, integração, use cases, componentes, assets, testes e uso dos perfis multi-agent. Pesquise `TODO` no projeto; os comentários apontam configurações de API, nome, tema, módulos e lojas. O guia `docs/PERSONALIZACAO.md` organiza esses pontos.

Depois siga [Criar feature](../clean_feature/README.md). O gerador entrega o ponto de partida; campos e endpoints precisam representar a funcionalidade real.
