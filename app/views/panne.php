<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saisie de panne pour une moto</title>
</head>
<body>
    <h1>Saisie de panne pour une moto</h1>
    <form action="/inserer_panne" method="post">
        <label >Date debut :</label>
        <input type="datetime-local" name="debut" required>
        <br>
        <label>Date fin : </label>
        <input type="datetime-local" name="fin" required>
        <br>
        <label>Les motos disponibles :</label>
        <select name="moto">
            <?php foreach ($motos as $m){ ?>
                <option value="<?= $m['id'] ?>"><?= $m['matriculation'] ?></option>
            <?php }?>
        </select>
        <br>
        <input type="submit" value="Inserer">
    </form>
</body>
</html>