$redirects = @{
    "bulgaro" = "https://forseniors.shop/bg/pages/fermento-bulgaro"
    "grego" = "https://forseniors.shop/el/pages/fermento-grego"
    "holandes" = "https://forseniors.shop/nl/pages/fermento-holandes"
    "hungaro" = "https://forseniors.shop/hu/pages/fermento-hungaro"
    "romeno" = "https://forseniors.shop/ro/pages/fermento-romeno"
    "croata" = "https://forseniors.shop/hr/pages/fermento-croata"
    "eslovaco" = "https://forseniors.shop/sk/pages/fermento-eslovaco"
    "espanhol" = "https://forseniors.shop/es/pages/fermento-espanhol"
    "noruegues" = "https://forseniors.shop/no/pages/fermento-noruegues"
    "polones" = "https://forseniors.shop/pl/pages/fermento-polones"
    "esloveno" = "https://forseniors.shop/sl/pages/fermento-esloveno"
    "turco" = "https://forseniors.shop/tr/pages/fermento-turco"
    "finlandes" = "https://forseniors.shop/fi/pages/fermento-finlandes"
    "alemao" = "https://forseniors.shop/de/pages/fermento-alemao"
    "dinamarques" = "https://forseniors.shop/da/pages/fermento-dinamarques"
    "frances" = "https://forseniors.shop/fr/pages/fermento-frances"
    "sueco" = "https://forseniors.shop/sv/pages/fermento-sueco"
    "italiano" = "https://forseniors.shop/it/pages/fermento-italiano"
}

$rootHtml = @"
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <title>Início</title>
</head>
<body>
</body>
</html>
"@

Set-Content -Path "index.html" -Value $rootHtml -Encoding UTF8

foreach ($lang in $redirects.Keys) {
    $url = $redirects[$lang]
    if (-not (Test-Path -Path $lang)) {
        New-Item -ItemType Directory -Path $lang | Out-Null
    }
    
    $html = @"
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <title>Redirecionando...</title>
  <script>
    var dest = "$url" + window.location.search;
    window.location.replace(dest);
  </script>
</head>
<body>
  <p>Se você não for redirecionado automaticamente, <a href="$url" id="fallback-link">clique aqui</a>.</p>
  <script>
    document.getElementById('fallback-link').href = "$url" + window.location.search;
  </script>
</body>
</html>
"@
    Set-Content -Path "$lang\index.html" -Value $html -Encoding UTF8
}

Write-Host "Arquivos gerados com sucesso!"
