MATCH (u:User)-[:POSTED]->(p:Post)
RETURN u.name AS autor, p.text AS conteudo;
