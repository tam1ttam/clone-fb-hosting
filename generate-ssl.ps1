# PowerShell script to generate self-signed SSL certificate for development

# Create SSL directory if not exists
New-Item -ItemType Directory -Force -Path ".\nginx\ssl"

# Generate self-signed certificate for development
$cert = New-SelfSignedCertificate -DnsName "socialnetwork.local", "www.socialnetwork.local" -CertStoreLocation "cert:\CurrentUser\My" -NotAfter (Get-Date).AddYears(1)

# Export certificate and private key
$certPath = ".\nginx\ssl\socialnetwork.local.crt"
$keyPath = ".\nginx\ssl\socialnetwork.local.key"

# Export certificate
Export-Certificate -Cert $cert -FilePath $certPath -Type CERT

# Export private key (requires password)
$password = ConvertTo-SecureString -String "socialnetwork123" -Force -AsPlainText
Export-PfxCertificate -Cert $cert -FilePath ".\nginx\ssl\socialnetwork.local.pfx" -Password $password

# Convert PFX to PEM format for nginx
Write-Host "SSL certificate generated successfully!" -ForegroundColor Green
Write-Host "Certificate: $certPath" -ForegroundColor Yellow  
Write-Host "PFX: .\nginx\ssl\socialnetwork.local.pfx (password: socialnetwork123)" -ForegroundColor Yellow
Write-Host ""
Write-Host "Add this line to your hosts file (C:\Windows\System32\drivers\etc\hosts):" -ForegroundColor Cyan
Write-Host "127.0.0.1 socialnetwork.local www.socialnetwork.local" -ForegroundColor White