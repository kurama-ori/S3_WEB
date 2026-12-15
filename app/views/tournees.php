<?php ob_start(); ?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <h1>Une nouvelle tournee</h1>
    <form action="/tournee_insert" method="post">
        Date et heure de debut<input type="datetime-local" name="date_debut" ><br>
        Date et heure de fin<input type="datetime-local" name="date_fin" ><br>
        Mentant de la recette (avec frai de livraison) <input type="number" name="recette"><br>
        livreur : <select name="livreur" id="">
            <?php foreach ($l as $livreur): ?>
                <option value="<?= htmlspecialchars($livreur['id']) ?>"><?= htmlspecialchars($livreur['nom']) ?></option>
            <?php endforeach; ?>
        </select><br>


        Moto :<select name="moto" id="">
            <?php foreach ($m as $moto): ?>
                <option value="<?= htmlspecialchars($moto['id']) ?>"><?= htmlspecialchars($moto['marque']) ?></option>
            <?php endforeach; ?>
        </select><br>
        



        zone :<select name="zone" id="">
            <?php foreach ($z as $zone): ?>
                <option value="<?= htmlspecialchars($zone['id']) ?>"><?= htmlspecialchars($zone['nom']) ?></option>
            <?php endforeach; ?>
        </select><br>

        Depot :<select name="depot" id="">
            <?php foreach ($d as $depot): ?>
                <option value="<?= htmlspecialchars($depot['id']) ?>"><?= htmlspecialchars($depot['nom']) ?></option>
            <?php endforeach; ?>
        </select><br>

        distance <input type="number" name="distance">
        carburant <input type="number" name="carburant">
        <input type="submit" value="valider">
    </form>
</body>
</html>