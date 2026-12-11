<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajout d'un etudiant</title>
</head>
<body>
    <form action="/" method="POST">
        <label>Nom : </label><input type="text" name="nom" required>
        <br>
        <label for="prenom">Prenom : </label><input type="text" name="prenom" required>
        <br>
        <label for="email">e-mail</label><input type="text" name="email" required>
        <br>
        <label for="promo">Promo :</label><input type="text" name ="promo" required>
        <br>
        <input type="submit" value="inserer">
    </form>
    
</body>
</html>