
// Example 1: Create two nodes and connect them
CREATE (john:Person {name: 'John'})-[:KNOWS]->(mary:Person {name: 'Mary'})

// Example 2: Create relationship between existing nodes
MATCH
    (a:Person {name: 'John'}),
    (b:Person {name: 'Mary'})
CREATE (a)-[:WORKS_WITH]->(b)

// Example 3: Create relationship with reference variable
MATCH
    (a:Person {name: 'John'}),
    (b:Person {name: 'Mary'})
CREATE (a)-[r:FRIENDS_WITH]->(b)
// With reference variable r - you CAN set relationship properties
SET r.since = 2020, r.department = 'Engineering'
RETURN r
		
-------------------------------------------------------------------------------------------------------


// Example 1: Different types of relationships
CREATE (p1:Person {name: 'John'})
CREATE (p2:Person {name: 'Mary'})
CREATE (c:Company {name: 'TechCorp'})
CREATE
    (p1)-[:WORKS_AT]->(c),
    (p2)-[:MANAGES]->(c),
    (p1)-[:REPORTS_TO]->(p2)

// Example 2: Domain-specific relationships
CREATE (user:Person {name: 'Alice'})
CREATE (product:Product {name: 'Phone'})
CREATE
    (user)-[:PURCHASED]->(product),
_______________________________________________________________________________________________________
