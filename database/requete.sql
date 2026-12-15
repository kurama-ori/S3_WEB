(1)
select 
m.marque , l.prenom , t.date_debut , t.date_fin 
from tournee t 
join livreur l on t.id_livreur = l.id
join moto m on t.id_moto = m.id;

(1)-a
select 
m.marque as Marque , l.prenom as livreur , Date(t.date_debut) as jour, sum(t.distance_km) as distance_parcouru 
from tournee t 
join livreur l on t.id_livreur = l.id
join moto m on t.id_moto = m.id
group by date(t.date_debut) , m.marque , l.prenom;



(1)-b
SELECT
DATE(t.date_debut) AS jour,
m.marque,
l.prenom,
SUM(t.recette) AS montant_recette
FROM tournee t
JOIN livreur l ON t.id_livreur = l.id
JOIN moto m    ON t.id_moto = m.id
GROUP BY DATE(t.date_debut), m.marque, l.prenom ;

(1)-c
select 
m.marque as Marque , l.prenom as livreur , Date(t.date_debut) as jour, sum(t.carburant) as carburant
from tournee t
join livreur l on t.id_livreur = l.id
join moto m on t.id_moto = m.id
group by date(t.date_debut)  , l.prenom ;

(2)-
select 
m.marque , sum(t.recette) as recette_total_moto, sum(t.carburant) as carburant_total_moto , (sum(t.recette) - sum(t.carburant)) as benefice
from tournee t 
join moto m 
on t.id_moto = m.id
group by m.marque ;

(3)
select 
Date(t.date_debut) , sum(t.recette) as recette_total_moto, sum(t.carburant) as carburant_total_moto , (sum(t.recette) - sum(t.carburant)) as benefice
from tournee t 
group by date(t.date_debut) ;

(4)
select 
Date(t.date_debut) , t.id as tourne , sum(t.recette) as recette_total_moto, sum(t.carburant) as carburant_total_moto , (sum(t.recette) - sum(t.carburant)) as benefice
from tournee t 
group by date(t.date_debut) 
order by benefice desc
limit 1;


