# Requires: $Env:AZURE_DEVOPS_PAT contains *the PAT string* (not base64)
$org    = 'fortify-presales'
$project= 'IWA-DotNet'
$pat    = $Env:AZURE_DEVOPS_TOKEN

# Build Basic header: base64(":$pat")
$pair      = ":$pat"
$bytes     = [System.Text.Encoding]::ASCII.GetBytes($pair)
$b64       = [Convert]::ToBase64String($bytes)
$authValue = "Basic $b64"

$headers = @{
  "Accept"           = "application/json"
  "Accept-Encoding"  = "identity"         # optional: ask for plain JSON
  "Authorization"    = $authValue
}

$uri = "https://dev.azure.com/$org/$project/_apis/git/repositories?api-version=7.0"

Invoke-RestMethod -Uri $uri -Headers $headers -Method GET |
  ConvertTo-Json -Depth 6