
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

