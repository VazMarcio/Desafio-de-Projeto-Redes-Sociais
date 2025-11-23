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
