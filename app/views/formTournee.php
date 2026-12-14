<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulaire - tournee</title>
</head>

<body>
    <h3>Nouvelle tournée :</h3>
    <form action="#" method="post">
        <label>Date début :</label>
        <input type="datetime-local" name="debut">
        <br>
        <label>Date fin :</label>
        <input type="datetime-local" name="fin">
        <br>

        <label>Montant de la recette :</label>
        <input type="number" name="recette" id="">
        <br>

        <label for="">Montant carburant :</label>
        <input type="number" name="carburant" id="">
        <br>

        <input type="submit" value="Valider">
    </form>
</body>

</html>