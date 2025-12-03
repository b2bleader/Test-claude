# 🚀 Guide de démarrage rapide

## Installation en 5 minutes

### 1. Importer le workflow dans n8n

```bash
# Démarrez n8n
n8n start

# Ou avec Docker
docker run -it --rm --name n8n -p 5678:5678 n8nio/n8n
```

Allez sur http://localhost:5678 et importez `cv-sorting-workflow.json`

### 2. Configurer l'API OpenAI

1. Obtenez votre clé API : https://platform.openai.com/api-keys
2. Dans le node "OpenAI - Extraction CV"
3. Credentials → Create New → HTTP Header Auth
4. Name: `Authorization`
5. Value: `Bearer sk-VOTRE_CLE_API`

### 3. Configurer Gmail

1. Dans les nodes "Email Convocation" et "Email Refus Poli"
2. Credentials → Create New → OAuth2
3. Suivez l'authentification Google

### 4. Configurer Google Sheets

1. Créez une Google Sheet avec ces colonnes :
   ```
   Date | Nom | Email | Téléphone | Poste | Expérience (ans) |
   Compétences | Formation | Langues | Compétences matchées |
   Score | Statut | Décision
   ```
2. Copiez l'ID de la feuille (dans l'URL)
3. Dans le node "Stockage Google Sheets"
4. Remplacez `YOUR_GOOGLE_SHEET_ID` par votre ID
5. Configurez les credentials OAuth2 Google

### 5. Activer le workflow

1. Toggle en haut à droite pour activer
2. Notez l'URL du webhook

### 6. Tester !

```bash
# Test candidat junior (score faible → refus)
./test-junior.sh

# Test candidat senior (score élevé → convocation)
./test-senior.sh
```

## Résultats attendus

### Test Junior (Marie Dupont)
- ✉️ Email de refus poli envoyé
- 📊 Score : 3-4/10
- 📝 Ligne ajoutée dans Google Sheets

### Test Senior (Thomas Martin)
- ✉️ Email de convocation envoyé
- 📊 Score : 9-10/10
- 📝 Ligne ajoutée dans Google Sheets

## Problèmes courants

### Erreur 401 OpenAI
→ Vérifiez votre clé API et vos crédits

### Emails non envoyés
→ Vérifiez les credentials Gmail OAuth2

### Webhook non accessible
→ Si n8n est en local, utilisez `ngrok http 5678`

## Support

Consultez le fichier `README.md` pour la documentation complète.
