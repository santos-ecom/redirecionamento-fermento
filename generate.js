const fs = require('fs');
const path = require('path');

const redirects = {
  "bulgaro": "https://forseniors.shop/bg/pages/fermento-bulgaro",
  "grego": "https://forseniors.shop/el/pages/fermento-grego",
  "holandes": "https://forseniors.shop/nl/pages/fermento-holandes",
  "hungaro": "https://forseniors.shop/hu/pages/fermento-hungaro",
  "romeno": "https://forseniors.shop/ro/pages/fermento-romeno",
  "croata": "https://forseniors.shop/hr/pages/fermento-croata",
  "eslovaco": "https://forseniors.shop/sk/pages/fermento-eslovaco",
  "espanhol": "https://forseniors.shop/es/pages/fermento-espanhol",
  "noruegues": "https://forseniors.shop/no/pages/fermento-noruegues",
  "polones": "https://forseniors.shop/pl/pages/fermento-polones",
  "esloveno": "https://forseniors.shop/sl/pages/fermento-esloveno",
  "turco": "https://forseniors.shop/tr/pages/fermento-turco",
  "finlandes": "https://forseniors.shop/fi/pages/fermento-finlandes",
  "alemao": "https://forseniors.shop/de/pages/fermento-alemao",
  "dinamarques": "https://forseniors.shop/da/pages/fermento-dinamarques",
  "frances": "https://forseniors.shop/fr/pages/fermento-frances",
  "sueco": "https://forseniors.shop/sv/pages/fermento-sueco",
  "italiano": "https://forseniors.shop/it/pages/fermento-italiano"
};

fs.writeFileSync('index.html', '<!DOCTYPE html>\n<html lang="pt-BR">\n<head>\n  <meta charset="UTF-8">\n  <title>Início</title>\n</head>\n<body>\n</body>\n</html>');

for (const [lang, url] of Object.entries(redirects)) {
  if (!fs.existsSync(lang)) {
    fs.mkdirSync(lang);
  }
  const html = `<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta http-equiv="refresh" content="0; url=${url}">
  <title>Redirecionando...</title>
  <script>window.location.replace("${url}");</script>
</head>
<body>
  <p>Se você não for redirecionado automaticamente, <a href="${url}">clique aqui</a>.</p>
</body>
</html>`;
  fs.writeFileSync(path.join(lang, 'index.html'), html);
}
console.log('Arquivos gerados com sucesso!');
