#!/bin/bash

# Test du candidat Junior (Marie Dupont)
# Score attendu : 3-4/10 → REFUS

echo "🧪 Test du candidat JUNIOR (Marie Dupont)"
echo "Score attendu : 3-4/10"
echo "Décision attendue : REFUS"
echo ""
echo "Envoi de la requête..."
echo ""

curl -X POST http://localhost:5678/webhook-test/cv-submission \
  -H 'Content-Type: application/json' \
  -d '{
    "candidateName": "Marie Dupont",
    "candidateEmail": "marie.dupont@example.com",
    "jobPosition": "Développeur Full Stack",
    "requiredSkills": ["React", "Node.js", "PostgreSQL", "Docker"],
    "cvContent": "CURRICULUM VITAE\n\nMarie DUPONT\nEmail : marie.dupont@example.com\nTéléphone : +33 6 12 34 56 78\nAdresse : 15 rue des Fleurs, 75001 Paris\n\nFORMATION\n2021-2023 : BTS Services Informatiques aux Organisations\nLycée Technique Jean Moulin, Lyon\nMention Bien\n\nEXPÉRIENCE PROFESSIONNELLE\n\nJuin 2023 - Présent (2 ans) : Développeuse Web Junior\nWebAgency Solutions, Paris\n- Développement de sites vitrine avec WordPress\n- Maintenance de sites existants\n- Création de landing pages\n- Utilisation de HTML, CSS, JavaScript basique\n\nAvril 2023 - Juin 2023 (3 mois) : Stage Développement Web\nStartup TechVision, Lyon\n- Assistance sur des projets React\n- Tests fonctionnels\n- Documentation technique\n\nCOMPÉTENCES TECHNIQUES\n- HTML5, CSS3, JavaScript\n- WordPress, PHP basique\n- Git (niveau débutant)\n- Photoshop, Figma\n\nLANGUES\n- Français : Langue maternelle\n- Anglais : Niveau scolaire (B1)\n\nCENTRES D INTÉRÊT\n- Photographie\n- Yoga\n- Voyages"
  }'

echo ""
echo ""
echo "✅ Vérifiez :"
echo "1. La réponse JSON ci-dessus (score, décision)"
echo "2. L'email de REFUS envoyé à marie.dupont@example.com"
echo "3. La nouvelle ligne dans Google Sheets"
