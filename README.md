# DCR customisées

Le but de ce projet est de construire des images de Data Clean Room (DCR) customisées pour la plateforme EDS d'Arkhn.

Pour des besoins très spécifiques auxquels Arkhn ne peut pas répondre, on peut utiliser ce repo comme base pour maintenir nos propres images de bulles sécurisées construites par dessus celles proposées par l'éditeur, dédiées à notre établissement.

Cette base de projet est celle utilisée à Toulouse, qui permet de customiser les images avec ou sans GPU, avec des traitements supplémentaires pour celles avec GPU (_installation de drivers non publics_). Vous pouvez modifier les fichiers dans le dossier `provision` et la configuration appliquée dans `custom-dcr.pkr.hcl` pour vous l'approprier pour vos besoin !

## Environnement

Pour construire vos images customisées à vous, vous avez besoin d'un environnement de build. Ce doit être une machine sur laquelle vous installez :
- [packer](https://developer.hashicorp.com/packer/install), l'outil de build d'image utilisé ici
- [qemu](https://www.qemu.org/download/), qui gère la virtualisation dans Kubevirt et est utilisé pendant le process de build d'image. La machine que vous utilisez doit donc supporter la virtualisation !

Une fois ces pré-requis installés, vous pouvez lancer dans le dossier du projet `packer init .` pour installer le plugin qui fait le lien entre packer et qemu, et `packer validate .` pour confirmer que la configuration est correcte !

## Utilisation

1. Récupération des images sources depuis les containers publiés par Arkhn :
   `./utils/fetch-source-images.sh`
2. Build des images :
   `packer build .`
3. Packaging des images dans des containers, prêts à être utilisés par Kubevirt :
   `REGISTRY=example.net/eds/dcr-custom ./utils/build-containers.sh`

_Les scripts dans `utils` nettoient agressivement le cache `docker` pour éviter les problèmes d'espace de stockage !_
