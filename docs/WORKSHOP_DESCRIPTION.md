# Steam Workshop description

Copy the block below into the Steam Workshop description editor.

```bbcode
[h1]Nice Inventory Tab Add-on: Preview[/h1]

Adds a rotatable and zoomable preview of the selected pawn directly beside [url=https://steamcommunity.com/sharedfiles/filedetails/?id=3609897594]Nice Inventory Tab[/url].

[h2]Features[/h2]
[list]
[*]Integrated preview of the selected pawn or corpse.
[*]Vanilla minus and plus controls to zoom from 25% to 200%.
[*]Improved framing for Thrumbos and very large modded pawns.
[*]Four portrait orientations controlled by left and right arrows.
[*]Toolbar toggle to show or hide the preview.
[*]Helmet button to show or hide headgear in the preview without changing worn items.
[*]Shirt button to hide or restore the outfit while remembering your headgear preference. Clicking helmet while the outfit is hidden restores everything.
[*]The inventory tab expands only while the preview is visible.
[*]The preview closes automatically with Nice Inventory Tab.
[*]Runtime compatibility checks; the original mod is never modified.
[/list]

[h2]Requirements[/h2]
[list]
[*][url=https://steamcommunity.com/sharedfiles/filedetails/?id=2009463077]Harmony[/url]
[*][url=https://steamcommunity.com/sharedfiles/filedetails/?id=3609897594]Nice Inventory Tab[/url]
[/list]

Load this add-on after Nice Inventory Tab. The dependency metadata normally handles the order automatically.

[h2]Compatibility[/h2]

Supports RimWorld 1.6 and 1.7. Compatibility with the 1.7 unstable branch has been tested by the maintainer.

The add-on uses RimWorld's standard portrait renderer. Apparel and pawn appearance are shown, but the equipped weapon may be omitted by the standard portrait system. Dedicated compatibility adaptations for alternative portrait renderers are not currently included.

If a future Nice Inventory Tab update changes the expected extension methods, the preview disables itself instead of altering or breaking the original interface.

[h2]Source and bug reports[/h2]

[url=https://github.com/Diablood/NiceInventoryTab-AddOn-Preview]GitHub repository[/url]

When reporting a problem, include the RimWorld version, Nice Inventory Tab version, reproduction steps and the relevant part of Player.log.

[h2]Credits[/h2]

Nice Inventory Tab is created by Andromeda. This project is an independent add-on and does not redistribute or modify its assembly.

[hr]

[h1]Français[/h1]

Ajoute un aperçu orientable avec zoom du colon sélectionné directement à droite de [url=https://steamcommunity.com/sharedfiles/filedetails/?id=3609897594]Nice Inventory Tab[/url].

[h2]Fonctionnalités[/h2]
[list]
[*]Aperçu intégré du colon ou du cadavre sélectionné.
[*]Boutons vanilla moins et plus pour zoomer de 25 % à 200 %.
[*]Cadrage amélioré pour les Thrumbos et les très grands pawns ajoutés par des mods.
[*]Quatre orientations contrôlées par des flèches gauche et droite.
[*]Bouton dans la barre de Nice Inventory Tab pour afficher ou masquer l'aperçu.
[*]Bouton casque pour afficher ou masquer les couvre-chefs dans l'aperçu sans modifier les objets portés.
[*]Bouton tenue qui mémorise votre choix pour le casque. Cliquer sur le casque quand toute la tenue est masquée réaffiche tout.
[*]L'onglet s'élargit uniquement lorsque l'aperçu est visible.
[*]L'aperçu se ferme automatiquement avec l'onglet.
[*]Contrôles de compatibilité au démarrage, sans modification du mod original.
[/list]

[h2]Prérequis[/h2]
[list]
[*][url=https://steamcommunity.com/sharedfiles/filedetails/?id=2009463077]Harmony[/url]
[*][url=https://steamcommunity.com/sharedfiles/filedetails/?id=3609897594]Nice Inventory Tab[/url]
[/list]

L'add-on doit être chargé après Nice Inventory Tab. Les dépendances déclarées gèrent normalement cet ordre automatiquement.

[h2]Compatibilité[/h2]

Compatible avec RimWorld 1.6 et 1.7. La compatibilité avec la branche instable 1.7 a été testée par le mainteneur.

L'aperçu utilise le moteur de portrait standard de RimWorld. Les vêtements et l'apparence du pawn sont affichés, mais l'arme équipée peut être absente du portrait. Les moteurs de portrait alternatifs ne disposent pas encore d'adaptations dédiées.

Si une future mise à jour de Nice Inventory Tab modifie les points d'extension attendus, l'aperçu se désactive au lieu de modifier ou de casser l'interface originale.

[h2]Source et rapports de bugs[/h2]

[url=https://github.com/Diablood/NiceInventoryTab-AddOn-Preview]Dépôt GitHub[/url]

Pour signaler un problème, joindre la version de RimWorld, la version de Nice Inventory Tab, les étapes de reproduction et la partie utile de Player.log.

[h2]Crédits[/h2]

Nice Inventory Tab est créé par Andromeda. Ce projet est un add-on indépendant qui ne redistribue ni ne modifie son assembly.
```

## Workshop metadata checklist

- Title: `Nice Inventory Tab Add-on: Preview`
- Supported version tags: `1.6`, `1.7`
- Required items:
  - Harmony — `2009463077`
  - Nice Inventory Tab — `3609897594`
- Suggested visibility for the first verification: private or friends-only.
- Suggested update change note: `Reduce static preview state to address recurring startup crashes on RimWorld 1.7 while preserving preview controls.`
