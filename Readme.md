# 📊 Projeto: Análise de Rede Social com Neo4j

Este projeto é um **protótipo simplificado** de uma rede social fictícia, modelada em um banco de dados de grafos usando **Neo4j**.  
O objetivo é demonstrar como criar nós, relacionamentos e consultas para extrair insights sobre conexões e engajamento.

---

## 🚀 Objetivos
- Criar um grafo com usuários e posts.
- Modelar relações de **seguidores (FOLLOWS)** e **publicações (POSTED)**.
- Executar consultas para entender:
  - Quem segue quem.
  - Quem postou o quê.
  - Posts dos amigos de um usuário.
- Usar **EXPLAIN** e **PROFILE** para analisar desempenho das consultas.

---

## 🛠️ Pré-requisitos
- [Neo4j Desktop](https://neo4j.com/download/) ou [Neo4j AuraDB](https://neo4j.com/cloud/aura/) instalado.
- Conhecimento básico de Cypher.

---

## 📂 Estrutura do Grafo

### Nós
- **User** → representa uma pessoa  
  Propriedades: `userId`, `name`
- **Post** → representa um conteúdo publicado  
  Propriedades: `postId`, `text`

### Relacionamentos
- **(:User)-[:FOLLOWS]->(:User)** → quem segue quem
- **(:User)-[:POSTED]->(:Post)** → quem publicou o post

---

## 📜 Scripts Cypher

### 1. Criar Usuários
```cypher
CREATE (:User {userId:1, name:'Ana'});
CREATE (:User {userId:2, name:'Bruno'});
CREATE (:User {userId:3, name:'Carla'});
```` 

### 2. Criar Posts
````cypher
CREATE (:Post {postId:101, text:'Primeiro post da Ana'});
CREATE (:Post {postId:102, text:'Post do Bruno sobre viagens'});
````
### 3. Criar Relações
````cypher
// Ana segue Bruno
MATCH (a:User {userId:1}), (b:User {userId:2})
CREATE (a)-[:FOLLOWS]->(b);

// Bruno segue Carla
MATCH (b:User {userId:2}), (c:User {userId:3})
CREATE (b)-[:FOLLOWS]->(c);

// Ana publicou um post
MATCH (a:User {userId:1}), (p:Post {postId:101})
CREATE (a)-[:POSTED]->(p);

// Bruno publicou um post
MATCH (b:User {userId:2}), (p:Post {postId:102})
CREATE (b)-[:POSTED]->(p);
````
## 🔎 Consultas básicas
### 1. Quem segue quem
````cypher
MATCH (u:User)-[:FOLLOWS]->(v:User)
RETURN u.name AS seguidor, v.name AS seguido;
```` 
### 2. Quem postou o quê
````cypher
MATCH (u:User)-[:POSTED]->(p:Post)
RETURN u.name AS autor, p.text AS conteudo;
````
### 3. Posts dos amigos de Ana
````cypher
MATCH (ana:User {name:'Ana'})-[:FOLLOWS]->(amigo:User)-[:POSTED]->(p:Post)
RETURN amigo.name AS autor, p.text AS conteudo;
````
## Aprendizado do Projeto de Rede Social em Neo4J

  1. Modelagem de grafos
   - Nós(Nodes): representam entidades principais (Usuário, Post).
   - Relacionamentos (Edges): representam conexões entre entidades (FOLLOWS, POSTED).
   - Propriedades: atributos que descrevem os nós (ex.: name, text).

## ✅ Conclusão

Este projeto mostra como:
  1. Criar um grafo simples de rede social.
  2. Consultar conexões e posts.
  3. Usar EXPLAIN e PROFILE para entender e otimizar queries.
   
## 👤 Autor
- Márcio Antonio Vaz
## 📧 Email
- githubmarcio@gmail.com


