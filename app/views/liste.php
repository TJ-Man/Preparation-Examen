<?php ob_start(); ?>
<h1>Liste des étudiants</h1>
<a href="/insertion">Ajouter un etudiant</a>
<br>
<br>
<table>
<tr><th>#</th><th>Nom</th><th>Prénom</th><th>Promo</th><th>Fiche</th><th>Suppression</th><th>Modification</th></tr>
<?php foreach ($etudiants as $e): ?>
<tr>
  <td><?= $e['id'] ?></td>
  <td><?= htmlspecialchars($e['nom']) ?></td>
  <td><?= htmlspecialchars($e['prenom']) ?></td>
  <td><?= htmlspecialchars($e['promo']) ?></td>
  <td><a href="/etudiant/<?= $e['id'] ?>">Voir la fiche</a></td>
  <td><a href="/suppression?id=<?= $e['id'] ?>">Supprimer</a></td>
  <td><a href="/update?id=<?= $e['id'] ?>">Modifier</a></td>

</tr>
<?php endforeach; ?>
</table>
<?php $content = ob_get_clean(); include __DIR__ . '/layout.php'; ?>
