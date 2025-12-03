# 🤖 Workflow n8n - Tri Automatique de CVs avec IA

Automatisez le tri de vos candidatures RH grâce à l'intelligence artificielle. Ce workflow n8n analyse automatiquement les CVs, les score selon des critères définis, et envoie des emails personnalisés aux candidats.

## 📋 Vue d'ensemble

### Problème résolu
Une entreprise reçoit 50-100 CVs par mois. Chaque CV prend 5-10 minutes à analyser manuellement. Ce workflow automatise **80% du processus** en :
- Extrayant automatiquement les informations clés avec GPT-4
- Scorant les candidats selon des critères objectifs
- Envoyant des emails personnalisés (convocation ou refus poli)
- Stockant toutes les données pour analyse RH

### Gains estimés
- ⏱️ **Temps gagné** : 7-8 minutes par CV → 6-13 heures/mois économisées
- 💰 **Coût IA** : ~0.001€ par CV avec GPT-4o-mini
- 📊 **Traçabilité** : 100% des candidatures archivées et analysables

---

## 🏗️ Architecture du workflow

```
┌─────────────┐
│  Webhook    │  Réception du CV (JSON)
│  (Trigger)  │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│   OpenAI    │  Extraction IA (GPT-4o-mini)
│  API Call   │  → Années XP, compétences, formation...
└──────┬──────┘
       │
       ▼
┌─────────────┐
│   Scoring   │  Algorithme de notation /10
│  Algorithm  │  → Expérience (6 pts) + Compétences (3 pts) + Diplôme (1 pt)
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ Décision IF │  Score >= 6 ?
└──────┬──────┘
       │
       ├─── OUI ──→ Email Convocation ┐
       │                              │
       └─── NON ──→ Email Refus Poli  │
                                      │
                    ┌─────────────────┘
                    ▼
              ┌─────────────┐
              │   Stockage  │  Google Sheets (archive)
              │   Données   │
              └─────────────┘
```

---

## 📥 Installation

### Prérequis

1. **n8n installé** (self-hosted ou cloud)
   ```bash
   npm install -g n8n
   n8n start
   ```
   Ou via Docker :
   ```bash
   docker run -it --rm --name n8n -p 5678:5678 n8nio/n8n
   ```

2. **Compte OpenAI** avec clé API
   - Créez un compte sur [platform.openai.com](https://platform.openai.com)
   - Générez une API key dans [API Keys](https://platform.openai.com/api-keys)
   - Ajoutez 5-10€ de crédits (optionnel, compte gratuit suffisant pour tests)

3. **Compte Gmail** (pour l'envoi d'emails)
   - Ou configurez un serveur SMTP

4. **Google Sheet** (pour le stockage)
   - Créez une nouvelle feuille avec les colonnes suivantes :
     ```
     Date | Nom | Email | Téléphone | Poste | Expérience (ans) |
     Compétences | Formation | Langues | Compétences matchées |
     Score | Statut | Décision
     ```

### Import du workflow

1. Ouvrez n8n (http://localhost:5678)
2. Cliquez sur **"Import from File"** (coin supérieur droit)
3. Sélectionnez le fichier `cv-sorting-workflow.json`
4. Le workflow s'ouvre avec tous les nodes et connexions

---

## ⚙️ Configuration

### 1. Configuration OpenAI API

Le node **"OpenAI - Extraction CV"** nécessite vos credentials OpenAI :

1. Cliquez sur le node "OpenAI - Extraction CV"
2. Dans la section **Credentials**, cliquez sur "Create New Credentials"
3. Sélectionnez **"HTTP Header Auth"**
4. Configurez :
   - **Name** : `Authorization`
   - **Value** : `Bearer sk-VOTRE_CLE_API_OPENAI`
   - Remplacez `sk-VOTRE_CLE_API_OPENAI` par votre vraie clé
5. Cliquez sur **"Save"**

### 2. Configuration Gmail (Envoi d'emails)

Les nodes **"Email Convocation"** et **"Email Refus Poli"** utilisent Gmail :

1. Cliquez sur l'un des nodes Gmail
2. Cliquez sur **"Create New Credentials"**
3. Sélectionnez **"OAuth2"**
4. Suivez le processus d'authentification Google
5. Autorisez n8n à envoyer des emails

**Alternative SMTP** : Si vous n'utilisez pas Gmail, remplacez les nodes Gmail par des nodes **"Send Email"** (SMTP) et configurez votre serveur SMTP.

### 3. Configuration Google Sheets (Stockage)

Le node **"Stockage Google Sheets"** archive les candidatures :

1. Créez une Google Sheet vide
2. Notez l'ID de la feuille (dans l'URL : `https://docs.google.com/spreadsheets/d/ID_ICI/edit`)
3. Dans n8n, cliquez sur le node "Stockage Google Sheets"
4. Dans **Document ID**, remplacez `YOUR_GOOGLE_SHEET_ID` par votre ID réel
5. Configurez les credentials OAuth2 Google (similaire à Gmail)

### 4. Activation du Webhook

1. Cliquez sur le node **"Webhook - Réception CV"**
2. Activez le workflow (toggle en haut à droite)
3. Notez l'URL du webhook (ex: `http://localhost:5678/webhook-test/cv-submission`)

---

## 🧪 Tests

### Données de test fournies

Le fichier `test-cv-data.json` contient 2 candidats fictifs :

#### Candidat 1 : Marie Dupont (Junior)
- **Expérience** : 2 ans
- **Compétences** : HTML, CSS, JavaScript, WordPress (2 compétences requises sur 4)
- **Formation** : BTS (pas de diplôme qualifiant)
- **Score attendu** : 3-4/10
- **Décision attendue** : REFUS

#### Candidat 2 : Thomas Martin (Senior)
- **Expérience** : 6 ans
- **Compétences** : React, Node.js, PostgreSQL, Docker (4/4 compétences requises)
- **Formation** : Master
- **Score attendu** : 9-10/10
- **Décision attendue** : CONVOCATION

### Lancer un test avec curl

```bash
# Test du candidat junior (Marie Dupont)
curl -X POST http://localhost:5678/webhook-test/cv-submission \
  -H 'Content-Type: application/json' \
  -d '{
    "candidateName": "Marie Dupont",
    "candidateEmail": "marie.dupont@example.com",
    "jobPosition": "Développeur Full Stack",
    "requiredSkills": ["React", "Node.js", "PostgreSQL", "Docker"],
    "cvContent": "CURRICULUM VITAE\n\nMarie DUPONT\nEmail : marie.dupont@example.com\nTéléphone : +33 6 12 34 56 78\n\nFORMATION\n2021-2023 : BTS Services Informatiques\n\nEXPÉRIENCE PROFESSIONNELLE\nJuin 2023 - Présent (2 ans) : Développeuse Web Junior\n- Développement avec WordPress\n- HTML, CSS, JavaScript basique\n\nCOMPÉTENCES TECHNIQUES\n- HTML5, CSS3, JavaScript\n- WordPress, PHP basique\n\nLANGUES\n- Français : Langue maternelle\n- Anglais : B1"
  }'
```

### Lancer un test avec Postman

1. Créez une nouvelle requête **POST**
2. URL : `http://localhost:5678/webhook-test/cv-submission`
3. Headers : `Content-Type: application/json`
4. Body (raw JSON) : Copiez le contenu de `webhookPayload` depuis `test-cv-data.json`
5. Cliquez sur **Send**

### Vérifier les résultats

Après l'exécution :

1. **Dans n8n** : Vérifiez l'exécution du workflow (onglet "Executions")
2. **Emails** : Vérifiez que l'email a été envoyé (convocation ou refus selon le score)
3. **Google Sheets** : Vérifiez qu'une nouvelle ligne a été ajoutée avec toutes les données
4. **Console** : La réponse webhook affiche :
   ```json
   {
     "success": true,
     "candidateName": "Marie Dupont",
     "score": 4,
     "decision": "REFUS",
     "message": "Candidature traitée avec succès"
   }
   ```

---

## 📊 Algorithme de scoring

Le scoring est calculé sur **10 points** :

### 1. Expérience professionnelle (6 points max)
| Années d'expérience | Points |
|---------------------|--------|
| 0-1 an              | 0 pt   |
| 1-3 ans             | 2 pts  |
| 3-5 ans             | 4 pts  |
| 5+ ans              | 6 pts  |

### 2. Compétences techniques (3 points max)
- **+1 point** par compétence requise détectée dans le CV
- Maximum 3 points
- Matching case-insensitive et partiel (ex: "React" match "React.js")

### 3. Formation (1 point)
- **+1 point** si diplôme pertinent détecté :
  - Master, Ingénieur, Bac+5, Doctorat, Licence, Bac+3

### Seuil de qualification
- **Score >= 6/10** → Convocation à un entretien
- **Score < 6/10** → Refus poli

---

## 💰 Coûts estimés

### OpenAI API (GPT-4o-mini)
- **Prix** : $0.150 / 1M tokens input + $0.600 / 1M tokens output
- **Par CV** : ~2000 tokens input + 300 tokens output
- **Coût unitaire** : ~$0.0005 (0.0005€)
- **Pour 100 CVs/mois** : ~0.05€/mois

### Alternatives gratuites
- **Llama 3** (via Ollama local) : Gratuit, mais nécessite un serveur
- **Google Gemini** : 60 requêtes/minute gratuites

---

## 🔧 Personnalisation

### Modifier les critères de scoring

Éditez le node **"Calcul du Score"** (JavaScript) :

```javascript
// Exemple : Augmenter le poids de l'expérience
if (yearsOfExperience >= 7) {
  score += 8;  // Au lieu de 6
}

// Exemple : Ajouter un bonus pour certaines compétences
if (technicalSkills.includes("Kubernetes")) {
  score += 1;  // Bonus pour compétence rare
}
```

### Personnaliser les emails

Éditez les nodes **"Email Convocation"** et **"Email Refus Poli"** pour modifier :
- Le ton (formel/informel)
- Le contenu (ajoutez des détails, des liens, etc.)
- Le design (HTML/CSS)

### Ajouter des critères

Modifiez le prompt OpenAI dans le node **"OpenAI - Extraction CV"** :

```json
{
  "role": "user",
  "content": "Extrais aussi : niveau d'anglais (A1-C2), certifications, lien GitHub"
}
```

Puis adaptez le code de scoring et les colonnes Google Sheets.

---

## 🚀 Optimisations possibles

### 1. Support PDF natif
Actuellement, le workflow attend du texte. Pour gérer des PDFs :
- **Option A** : Ajoutez un node "Extract from File" (n8n premium)
- **Option B** : Utilisez une API de parsing PDF (PDFCo, Adobe)
- **Option C** : Passez le PDF en base64 directement à GPT-4 Vision

### 2. Matching avancé avec embeddings
Remplacez le scoring manuel par des embeddings OpenAI :
```javascript
// Calculez la similarité entre description de poste et CV
const similarity = cosineSimilarity(jobEmbedding, cvEmbedding);
```

### 3. Interface web pour RH
Créez un formulaire HTML qui :
- Permet d'uploader un PDF
- Affiche le score en temps réel
- Permet de valider/rejeter manuellement

### 4. Notifications Slack
Ajoutez un node Slack pour notifier l'équipe RH :
```
"Nouveau candidat qualifié : Thomas Martin (9/10) pour Développeur Full Stack"
```

---

## 🐛 Troubleshooting

### Erreur : "401 Unauthorized" (OpenAI)
- Vérifiez que votre clé API est correcte
- Vérifiez que vous avez des crédits OpenAI

### Erreur : "Invalid JSON response" (OpenAI)
- GPT-4 peut parfois retourner du texte au lieu de JSON pur
- Solution : Augmentez `temperature: 0.1` pour plus de déterminisme

### Emails non envoyés
- Vérifiez les credentials Gmail OAuth2
- Alternative : Utilisez un node SMTP avec un service comme SendGrid

### Google Sheets : "403 Forbidden"
- Vérifiez que la feuille est partagée avec le compte OAuth
- Ou rendez la feuille publique en écriture (non recommandé)

### Webhook non accessible
- Si n8n est en local, utilisez `ngrok` pour exposer le webhook :
  ```bash
  ngrok http 5678
  ```

---

## 📚 Ressources

- [Documentation n8n](https://docs.n8n.io/)
- [OpenAI API Reference](https://platform.openai.com/docs/api-reference)
- [Guide complet sur les webhooks n8n](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.webhook/)

---

## 📝 Licence

Ce workflow est fourni à titre d'exemple éducatif. Libre d'utilisation et de modification.

---

## 🙋 Support

Pour toute question ou amélioration :
1. Consultez la section Troubleshooting
2. Vérifiez les logs d'exécution dans n8n
3. Testez chaque node individuellement pour isoler le problème

**Bon recrutement automatisé ! 🎉**
