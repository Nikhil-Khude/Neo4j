// Example 1: Most basic node - no labels, no properties
CREATE ()

// Example 2: Node with a variable reference
CREATE (p)

// Example 3: Creating multiple basic nodes
CREATE (), (), ()

-----------------------------------------------------------------
// Example 1: Creating a node with single label
CREATE (p:Person)

// Example 2: Creating different types of labeled nodes
CREATE (m:Movie)
CREATE (b:Book)

// Example 3: Query to see your created nodes
MATCH (p:Person) RETURN p


-------------------------------------------------------------


// Example 1: Creating node with multiple labels
CREATE (p:Person:Actor)

// Example 2: Creating node with three labels
CREATE (p:Person:Actor:Director)

// Example 3: Finding nodes with multiple specific labels
MATCH (p:Actor:Actor) RETURN p

------------------------------------------------------------------------------

// Example 1: Creating node with single property
CREATE (p:Person {name: 'John'})

// Example 2: Creating node with multiple properties
CREATE (p:Person {
    name: 'John Doe',
    age: 30,
    city: 'New York'
})

// Example 3: Creating node with mixed data types in properties
CREATE (m:Movie {
    title: 'The Matrix',
    released: 1999,
    tagline: 'Welcome to the Real World',
    rating: 4.5
})

--------------------------------------------------------------------------


// Example 1: Creating multiple similar nodes
CREATE
    (p1:Person {name: 'John'}),
    (p2:Person {name: 'Mary'}),
    (p3:Person {name: 'Peter'})

// Example 2: Creating different types of nodes
CREATE
    (p:Person {name: 'Tom Hanks'}),
    (m:Movie {title: 'Cast Away'}),
    (d:Director {name: 'Robert Zemeckis'})

-----------------------------------------------------------------------------


// Example 1: Delete a single node (without relationships)
MATCH (p:Person {name: 'John'})
DELETE p

// Example 2: Delete node and all its relationships
MATCH (p:Person {name: 'John'})
DETACH DELETE p

// Example 3: Delete all nodes of a specific type
MATCH (m:Movie)
DETACH DELETE m

--------------------------------------------------------------