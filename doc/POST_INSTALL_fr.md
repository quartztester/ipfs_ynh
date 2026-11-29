L'interface web se trouve sur `https://votre.domaine/webui/` (réservée aux
administrateurs par défaut, ajustez la permission `ipfs.main` pour la
partager).

Installer à la **racine d'un (sous-)domaine dédié** est fortement recommandé :
l'interface web parle à l'API RPC sur `https://votre.domaine/api/v0`.
Après une installation dans un sous-dossier, l'interface se charge mais
affiche le nœud comme hors ligne : allez dans *Settings > API addresses* et
indiquez `https://votre.domaine/votre_chemin/api/v0` (et l'URL de passerelle
`https://votre.domaine/votre_chemin/gwipfs`). Le réglage est conservé par le
navigateur.
