#!/bin/bash

# Test du candidat Senior (Thomas Martin)
# Score attendu : 9-10/10 → CONVOCATION

echo "🧪 Test du candidat SENIOR (Thomas Martin)"
echo "Score attendu : 9-10/10"
echo "Décision attendue : CONVOCATION"
echo ""
echo "Envoi de la requête..."
echo ""

curl -X POST http://localhost:5678/webhook-test/cv-submission \
  -H 'Content-Type: application/json' \
  -d '{
    "candidateName": "Thomas Martin",
    "candidateEmail": "thomas.martin@example.com",
    "jobPosition": "Développeur Full Stack",
    "requiredSkills": ["React", "Node.js", "PostgreSQL", "Docker"],
    "cvContent": "CURRICULUM VITAE\n\nThomas MARTIN\nDéveloppeur Full Stack Senior\nEmail : thomas.martin@example.com\nTéléphone : +33 6 98 76 54 32\nLinkedIn : linkedin.com/in/thomasmartin\nGitHub : github.com/tmartin\n\nFORMATION\n2012-2017 : Master Informatique - Spécialité Génie Logiciel\nUniversité Paris-Saclay\nMention Très Bien\nMémoire : Architecture microservices pour applications e-commerce\n\nEXPÉRIENCE PROFESSIONNELLE\n\nJanvier 2020 - Présent (6 ans) : Lead Developer Full Stack\nTechCorp France, Paris (150 employés)\n- Architecture et développement d une plateforme SaaS B2B (500k+ utilisateurs)\n- Stack : React 18, TypeScript, Node.js, Express, PostgreSQL, Redis\n- Mise en place CI/CD avec Docker, Kubernetes, GitHub Actions\n- Management d une équipe de 5 développeurs\n- Réduction du temps de réponse API de 40% via optimisation SQL et cache\n- Migration réussie vers une architecture microservices\n\nSeptembre 2017 - Décembre 2019 (2.5 ans) : Développeur Full Stack\nDigital Innovations, Lyon\n- Développement d applications web avec React, Node.js, MongoDB\n- Intégration d APIs tierces (Stripe, Twilio, SendGrid)\n- Mise en place de tests automatisés (Jest, Cypress)\n- Refactoring code legacy et amélioration des performances\n\nMars 2017 - Août 2017 (6 mois) : Stage Développement Web\nStartup FinTech, Paris\n- Développement d un dashboard analytics en React\n- API REST avec Node.js et PostgreSQL\n\nCOMPÉTENCES TECHNIQUES\n\nFront-end :\n- React, Redux, Next.js, TypeScript\n- Vue.js, Angular\n- HTML5, CSS3, Sass, Tailwind CSS\n- Jest, React Testing Library, Cypress\n\nBack-end :\n- Node.js, Express, NestJS\n- Python, Django, FastAPI\n- GraphQL, REST APIs\n- Microservices, Event-driven architecture\n\nBases de données :\n- PostgreSQL, MySQL\n- MongoDB, Redis\n- Prisma, TypeORM\n\nDevOps & Cloud :\n- Docker, Kubernetes\n- AWS (EC2, S3, RDS, Lambda)\n- GitHub Actions, GitLab CI\n- Terraform\n\nAutres :\n- Git, Agile/Scrum\n- Architecture logicielle\n- Code review et mentoring\n\nLANGUES\n- Français : Langue maternelle\n- Anglais : Courant (C1) - Travail quotidien avec équipes internationales\n- Espagnol : Intermédiaire (B2)\n\nCERTIFICATIONS\n- AWS Certified Developer Associate (2022)\n- MongoDB Certified Developer (2021)\n\nCONFÉRENCES & PUBLICATIONS\n- Speaker au React Paris Meetup (2023) : Optimisation des performances React\n- Article Medium : Building Scalable Node.js Microservices (15k+ vues)\n\nCENTRES D INTÉRÊT\n- Contributions open source (3 projets actifs sur GitHub)\n- Veille technologique\n- Course à pied (marathon)"
  }'

echo ""
echo ""
echo "✅ Vérifiez :"
echo "1. La réponse JSON ci-dessus (score, décision)"
echo "2. L'email de CONVOCATION envoyé à thomas.martin@example.com"
echo "3. La nouvelle ligne dans Google Sheets"
