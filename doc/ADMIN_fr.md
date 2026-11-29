## Régler le nœud

Le démon se configure comme n'importe quel nœud Kubo, avec le binaire
`ipfs` exécuté en tant qu'utilisateur de l'app :

```bash
sudo -u ipfs env IPFS_PATH=/home/yunohost.app/ipfs ipfs config --json <Clé> '<valeur>'
sudo systemctl restart ipfs
```

Levier utiles : `Reprovider.Interval` et `AcceleratedDHTClient` (annonce des
épinglages au DHT, principal coût RAM/CPU), `Swarm.ConnMgr` (connexions
maximales), et `ipfs repo gc` pour libérer l'espace des données non épinglées.

## Machines peu puissantes

Sous 4 Go de RAM, le dépôt a été initialisé avec le profil `lowpower`.
`ipfs init` refuse de tourner sur un dépôt existant : pour changer de
profil, supprimez l'app (en gardant le répertoire de données) puis
réinstallez, ou éditez à la main la liste `Profile` dans `config`.

## Servir du contenu en HTTPS (passerelle publique)

La passerelle HTTP reste sur `127.0.0.1:<port>`. Pour exposer du contenu en
lecture seule, ajoutez un fragment nginx (`/etc/nginx/conf.d/<domaine>.d/`)
avec des `location /ipfs/` et `/ipns/` vers ce port, puis ouvrez les
permissions correspondantes :

```bash
sudo yunohost user permission add ipfs.guests -d <domaine> --url /ipfs/ --add-status visitors
sudo yunohost user permission add ipfs.guests -d <domaine> --url /ipns/ --add-status visitors
sudo yunohost tools regen-conf nginx
```

N'importe qui peut alors pousser votre nœud à télécharger du contenu : à
utiliser en connaissance de cause.

## Installation dans un sous-dossier

L'interface web pointe par défaut sur `https://domaine/api/v0`. Dans un
sous-dossier, réglez l'adresse API dans *Settings > API addresses* sur
`https://domaine/sous_dossier/api/v0` ; le réglage est conservé par le
navigateur.
