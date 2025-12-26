# Windows Server 2022 sur Google Cloud Platform

Déploiement automatisé d'une instance Windows Server 2022 sur Google Cloud Platform avec Terraform.

## Prérequis

- Terraform >= 1.0
- gcloud CLI installé et configuré
- Compte Google Cloud avec facturation activée
- Projet GCP créé

## Architecture

- **VPC** : Réseau privé dédié
- **Subnet** : 10.0.1.0/24
- **Instance** : Windows Server 2022 (e2-medium)
- **Firewall** : RDP (3389) et ICMP
- **Service Account** : Avec rôles Logging et Monitoring

## Déploiement

### 1. Cloner le repository
```bash
git clone https://github.com/Pierre-DevOps/windows-server-2022-gcp.git
cd windows-server-2022-gcp/terraform
```

### 2. Configurer gcloud
```bash
gcloud auth application-default login
gcloud config set project pierre-windows-server-gcp
```

### 3. Initialiser Terraform
```bash
terraform init
```

### 4. Planifier le déploiement
```bash
terraform plan
```

### 5. Déployer l'infrastructure
```bash
terraform apply
```

### 6. Récupérer le mot de passe Windows
```bash
gcloud compute reset-windows-password windows-server-2022 --zone=europe-west1-b --user=admin
```

### 7. Connexion RDP

Utilisez l'IP publique affichée dans les outputs et les identifiants obtenus à l'étape 6.

## Nettoyage

Pour détruire l'infrastructure :
```bash
terraform destroy
```

## Outputs

- `public_ip` : Adresse IP publique de l'instance
- `instance_name` : Nom de l'instance
- `rdp_connection` : Commande pour récupérer le mot de passe

## Tags

`GCP` `Terraform` `Windows Server 2022` `Compute Engine` `IaC` `Cloud`

## Auteur

**Pierre** - [Portfolio](https://pierre-devops.com) - [GitHub](https://github.com/Pierre-DevOps)

## Licence

Projet éducatif - Formation Bachelor DevOps
