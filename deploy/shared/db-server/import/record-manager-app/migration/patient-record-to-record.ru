PREFIX rm: <http://onto.fel.cvut.cz/ontologies/record-manager/>

# Migrate rm:patient-record  to rm:record .
DELETE {
    GRAPH ?rec {
        ?rec a ?oldType .
    }
}
INSERT {
    GRAPH ?rec {
        ?rec a ?newType .
    }
} WHERE {
    BIND(rm:patient-record as ?oldType)
    BIND(rm:record as ?newType)
    GRAPH ?rec {
        ?rec a ?oldType .
    }
}
