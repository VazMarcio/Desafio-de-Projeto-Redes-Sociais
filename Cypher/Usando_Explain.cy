EXPLAIN MATCH (u:User)-[:FOLLOWS]->(v:User)
RETURN u.name AS seguidor, v.name AS seguido;
