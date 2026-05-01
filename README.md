# D&D MonsterDex

Aplicação Flutter desenvolvida para a disciplina Desenvolvimento de Software para Dispositivos Móveis I.

## Descrição

O D&D MonsterDex é um aplicativo de consulta de monstros do universo Dungeons & Dragons. A aplicação consome dados da API pública D&D 5e API e possui integração com Firebase Authentication para cadastro e login de usuários.

## Funcionalidades

- Cadastro de usuário com Firebase
- Confirmação de senha no cadastro
- Login com e-mail e senha
- Logout
- Listagem de monstros
- Busca de monstros por nome
- Tela de detalhes do monstro
- Exibição de imagem, tipo, tamanho, alinhamento, classe de armadura, pontos de vida, XP e atributos

## API utilizada

D&D 5e API:

https://www.dnd5eapi.co/api/2014/monsters

Endpoint de detalhe:

https://www.dnd5eapi.co/api/2014/monsters/adult-black-dragon

## Tecnologias utilizadas

- Flutter
- Dart
- Firebase Core
- Firebase Authentication
- HTTP
- D&D 5e API
- VS Code

## Estrutura do projeto

lib/
- main.dart
- firebase_options.dart
- models/
  - monster_model.dart
- services/
  - api_service.dart
  - auth_service.dart
- pages/
  - login_page.dart
  - register_page.dart
  - home_page.dart
  - monster_detail_page.dart
- widgets/
  - monster_card.dart

## Arquitetura da aplicação

Interface do Usuário → Pages/Widgets → Services → API D&D 5e/Firebase Authentication → Models

## Explicação da arquitetura

- Pages: telas principais da aplicação.
- Widgets: componentes reutilizáveis.
- Services: comunicação com API externa e Firebase.
- Models: classes responsáveis por representar os dados dos monstros.
- Firebase Authentication: responsável pelo cadastro e login dos usuários.
- D&D 5e API: responsável pelo fornecimento dos dados dos monstros.

## Como executar o projeto

Clone o repositório:

git clone https://github.com/PatrickSoaresVitor/dnd_monsterdex.git

Entre na pasta do projeto:

cd dnd_monsterdex

Instale as dependências:

flutter pub get

Execute o projeto:

flutter run

Para executar no navegador:

flutter run -d chrome

## Configuração do Firebase

Este projeto utiliza Firebase Authentication.

Para executar corretamente em outro ambiente, é necessário configurar o Firebase com FlutterFire:

dart pub global activate flutterfire_cli

flutterfire configure

Depois, no Firebase Console, ative:

Authentication > Método de login > E-mail/senha

## Link do app WEB

https://patricksoaresvitor.github.io/dnd_monsterdex/

## Prints da aplicação

### Tela de Login

assets login.png

### Tela de Cadastro

assets register.png

### Tela de Lista de Monstros

assets bestiario.png

### Tela de Detalhes do Monstro

assets dados.png

### Tela de pesquisa

assets pesquisa.png

## Autor

Patrick Soares Vitor

## Observação

Projeto desenvolvido com fins acadêmicos para demonstrar consumo de API externa e integração com Firebase em uma aplicação Flutter.