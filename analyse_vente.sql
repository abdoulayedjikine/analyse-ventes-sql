-- requete de creation de la table clients
CREATE TABLE clients (
             id INTEGER,
             nom VARCHAR,
             zone VARCHAR,
             email VARCHAR
         );

-- requete d'insertion des informations dans la table clients
INSERT INTO clients VALUES
             (1, 'Ines',  'Nord',   'ines@example.com'),
             (2, 'Malik', 'Sud',    NULL),
             (3, 'Sara',  'Centre', 'sara@example.com'),
             (4, 'Noe',   'Nord',   NULL),
             (5, 'Lina',  'Sud',    'lina@example.com');

-- requete de creation de la table commandes
CREATE TABLE commandes (
             id INTEGER,
             client_id INTEGER,
             produit VARCHAR,
             categorie VARCHAR,
             montant INTEGER,
             semaine INTEGER
         );

-- requete d'insertion des informations dans la table commandes
INSERT INTO commandes VALUES
             (1,  1, 'riz',     'epicerie', 3600, 1),
             (2,  1, 'savon',   'hygiene',   800, 1),
             (3,  2, 'huile',   'epicerie', 5000, 1),
             (4,  3, 'lait',    'frais',    1500, 2),
             (5,  2, 'riz',     'epicerie', 6000, 2),
             (6,  4, 'tomates', 'frais',    2400, 2),
             (7,  1, 'huile',   'epicerie', 2500, 3),
             (8,  3, 'savon',   'hygiene',  1600, 3),
             (9,  4, 'sucre',   'epicerie', 5400, 3),
             (10, 2, 'lait',    'frais',    3000, 4),
             (11, 3, 'riz',     'epicerie', 7200, 4),
             (12, 1, 'tomates', 'frais',    1200, 4);


--Cette requete nous a permis d'afficher les commandes
--de plus de 2000 du plus grand au plus petite commande
SELECT id, produit, categorie, montant
                  FROM commandes
                  WHERE montant > 2000
                  ORDER BY montant DESC;


-- Cette requete permet d'afficher chaque commande avec le nom 
--et la zone du client qui l'a effectuee
SELECT  clients.nom,
        clients.zone,
        commandes.produit,
        commandes.categorie,
        commandes.montant,
FROM clients
INNER JOIN commandes
ON clients.id = commandes.client_id
ORDER BY clients.nom;


--La requete permet d'afficher les clients dont le total 
--des achats depasse 8000 du plus grand au plus petit
SELECT nom,
        SUM(montant) AS total
FROM clients
JOIN commandes ON clients.id = commandes.client_id
GROUP BY nom
HAVING SUM(montant) > 8000;


--Cette requete permet d'identifier les clients ayant
--effectué au moins 5000 d'achats au total, puis les 
--classer du plus acheteur au plus petit
WITH ventes_clients AS (
    SELECT
        c.id AS client_id,
        c.nom AS nom_client,
        SUM(co.montant) AS total_achats
    FROM clients AS c
    INNER JOIN commandes AS co
        ON c.id = co.client_id
    GROUP BY c.id, c.nom
),
clients_fideles AS (
    SELECT
        nom_client,
        total_achats
    FROM ventes_clients
    WHERE total_achats >= 5000
)
SELECT nom_client, total_achats
FROM clients_fideles
ORDER BY total_achats DESC;

--la commande permet de classer les clients par chiffre total de ventes.
--attribue un rang sans regrouper les lignes
SELECT
    c.nom AS nom_client,
    SUM(co.montant) AS total_achats,
    RANK() OVER (ORDER BY SUM(co.montant) DESC) AS rang_ventes
FROM clients AS c
INNER JOIN commandes AS co
    ON c.id = co.client_id
GROUP BY c.id, c.nom
ORDER BY rang_ventes;