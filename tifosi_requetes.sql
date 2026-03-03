PROJET TIFOSI - SCRIPT DE TEST DES 10 REQUÊTES

1. Afficher la liste des noms des focaccias par ordre alphabétique croissant
Code SQL :
SELECT nom_focaccia FROM focaccia ORDER BY nom_focaccia ASC;
Résultat attendu : 8 noms (Américaine à Tradizione).
Résultat obtenu : 8 noms (Américaine à Tradizione).
Écarts : Aucun.

2. Afficher le nombre total d'ingrédients
Code SQL :
SELECT COUNT(*) AS total_ingredients FROM ingredient;
Résultat attendu : 25 ingrédients.
Résultat obtenu : 25.
Écarts : Aucun.

3. Afficher le prix moyen des focaccias
Code SQL :
SELECT AVG(prix) AS prix_moyen FROM focaccia;
Résultat obtenu : 10.374999999999998.

4. Afficher la liste des boissons avec leur marque, triée par nom de boisson
Code SQL :
SELECT nom_boisson, marque FROM boisson ORDER BY nom_boisson ASC;
Résultat attendu : Liste triée de Capri-sun à Pepsi Max Zéro.
Résultat obtenu : Conforme.
Écarts : Aucun.

5. Afficher la liste des ingrédients pour une Raclaccia
Code SQL :
SELECT i.nom_ingredient FROM ingredient i 
JOIN comprend c ON i.id_ingredient = c.id_ingredient 
JOIN focaccia f ON c.id_focaccia = f.id_focaccia 
WHERE f.nom_focaccia = 'Raclaccia';
Résultat attendu : Liste des ingrédients liés à l'ID 3.
Résultat obtenu : Résultat vide initialement, conforme après remplissage de la table 'comprend'.
Écarts : Nécessite l'insertion préalable des données dans la table de liaison.

6. Afficher le nom et le nombre d'ingrédients pour chaque foccacia
Code SQL :
SELECT f.nom_focaccia, COUNT(c.id_ingredient) AS nb_ingredients 
FROM focaccia f 
LEFT JOIN comprend c ON f.id_focaccia = c.id_focaccia 
GROUP BY f.nom_focaccia;
Résultat attendu : 8 lignes avec le décompte des ingrédients.
Résultat obtenu : Conforme (3 pour Raclaccia, 0 pour les autres).
Écarts : Aucun.

7. Afficher le nom de la focaccia qui a le plus d'ingrédients
Code SQL :
SELECT f.nom_focaccia FROM focaccia f 
JOIN comprend c ON f.id_focaccia = c.id_focaccia 
GROUP BY f.nom_focaccia ORDER BY COUNT(c.id_ingredient) DESC LIMIT 1;
Résultat attendu : Raclaccia.
Résultat obtenu : Conforme.

8. Afficher la liste des focaccia qui contiennent de l'ail
Code SQL :
SELECT f.nom_focaccia FROM focaccia f 
JOIN comprend c ON f.id_focaccia = c.id_focaccia 
JOIN ingredient i ON c.id_ingredient = i.id_ingredient 
WHERE i.nom_ingredient = 'Ail';
Résultat attendu : Focaccias liées à l'ingrédient ID 1.
Résultat obtenu : Conforme.

9. Afficher la liste des ingrédients inutilisés
Code SQL :
SELECT nom_ingredient FROM ingredient 
WHERE id_ingredient NOT IN (SELECT id_ingredient FROM comprend);
Résultat attendu : Ingrédients inutilisés.
Résultat obtenu : Conforme.

10. Afficher la liste des focaccia qui n'ont pas de champignons
Code SQL :
SELECT nom_focaccia FROM focaccia 
WHERE id_focaccia NOT IN (
    SELECT c.id_focaccia FROM comprend c 
    JOIN ingredient i ON c.id_ingredient = i.id_ingredient 
    WHERE i.nom_ingredient LIKE '%Champignon%'
);
Résultat attendu : Focaccias excluant l'ingrédient ID 7.
Résultat obtenu : Conforme.