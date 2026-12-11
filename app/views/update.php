<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modification</title>
</head>
<body>
    <form action="/modifier" method="POST">
        <input type="hidden" name="id" value="<?= (int) $etudiants['id'] ?>">
        <label>Nom : </label><input type="text" name="nom" value=<?= $etudiants['nom'] ?>>
        <br>
        <label for="prenom">Prenom : </label><input type="text" name="prenom" value=<?= $etudiants['prenom'] ?>>
        <br>
        <label for="email">e-mail</label><input type="text" name="email" value=<?= $etudiants['email'] ?>>
        <br>
        <label for="promo">Promo :</label><input type="text" name ="promo" value=<?= $etudiants['promo'] ?>>
        <br>
        <input type="submit" value="Modifier">
    </form>
    
</body>
</html>