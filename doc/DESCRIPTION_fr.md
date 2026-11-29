Kubo est l'implémentation de référence du protocole IPFS : un démon
pair-à-pair qui stocke et diffuse des données adressées par contenu.

Ce paquet exécute un nœud Kubo complet sur le serveur. Il expose :

 - l'interface web IPFS (état du nœud, fichiers, épinglage, carte des pairs)
   sur `/webui/`, protégée par l'authentification unique YunoHost ;
 - l'API RPC sur `/api/v0`, derrière la même authentification, pour des
   outils comme `ipfs` utilisé depuis votre ordinateur ;
 - le listener libp2p sur un port TCP/UDP dédié (4001 par défaut), sur
   lequel se connectent les autres pairs IPFS. Rediriger ce port (routeur)
   améliore l'accessibilité du nœud.

La passerelle HTTP et l'API RPC elles-mêmes restent bindées sur localhost.

Les données épinglées s'accumulent dans `/home/yunohost.app/$app`. Les
sauvegardes incluent l'identité du nœud, la configuration et les épinglages,
mais **pas** les blocs de données eux-mêmes : adressés par contenu, ils sont
 censés être re-téléchargés depuis le réseau après une restauration.
