MATCH (ana:User {name:'Ana'})-[:FOLLOWS]->(amigo:User)-[:POSTED]->(p:Post)
RETURN amigo.name AS autor, p.text AS conteudo;
