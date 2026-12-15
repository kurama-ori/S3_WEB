<?php ob_start(); ?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
     <!-- id | id_moto | date_debut | date_fin   | description    -->
    <form action="/insert_panne" method="post">
        Date et heure de debut<input type="datetime-local" name="date_debut" ><br>
        Date et heure de fin<input type="datetime-local" name="date_fin" ><br>
        Moto :<select name="moto" id="">
            <?php foreach ($m as $moto): ?>
                <option value="<?= htmlspecialchars($moto['id']) ?>"><?= htmlspecialchars($moto['marque']) ?></option>
            <?php endforeach; ?>
        </select><br>
        Description <textarea name="description" id=""></textarea>
        <input type="submit" value="Valider">
    </form>
</body>
</html>