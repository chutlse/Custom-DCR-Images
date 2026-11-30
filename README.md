# DCR customisées

Le but de ce projet est de construire des images de Data Clean Room (DCR) customisées pour la plateforme EDS d'Arkhn.

Pour des besoins très spécifiques auxquels Arkhn ne peut pas répondre, on peut utiliser ce repo comme base pour maintenir nos propres images de bulles sécurisées construites par dessus celles proposées par l'éditeur, dédiées à notre établissement.

Cette base de projet est celle utilisée à Toulouse, qui permet de customiser les images avec ou sans GPU, avec des traitements supplémentaires pour celles avec GPU (_installation de drivers non publics_). Vous pouvez modifier les fichiers dans le dossier `provision` et la configuration appliquée dans `custom-dcr.pkr.hcl` pour vous l'approprier pour vos besoin !

## Utilisation

1. Récupération des images sources depuis les containers publiés par Arkhn :
   `./utils/fetch-source-images.sh`
2. Build des images :
   `packer build .`
3. Packaging des images dans des containers, prêts à être utilisés par Kubevirt :
   `REGISTRY=example.net/eds/dcr-custom ./utils/build-containers.sh`

_Les scripts dans `utils` nettoient agressivement le cache `docker` pour éviter les problèmes d'espace de stockage !_
