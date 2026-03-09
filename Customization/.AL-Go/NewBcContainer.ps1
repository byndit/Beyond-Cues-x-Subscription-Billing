Param(
    [Hashtable]$parameters
)

# Fix for WinRM session instability in GitHub Actions
# Force BcContainerHelper to use docker exec instead of WinRM sessions
$bcContainerHelperConfig.useWinRmSession = "never"
if($env:Secrets -ne $null) {
    $secrets = $ENV:Secrets | ConvertFrom-Json | ConvertTo-HashTable
    $gitHubPackagesContext = [Text.Encoding]::Utf8.GetString([Convert]::FromBase64String($secrets.gitHubPackagesContext))
    $gitHubPackagesCredential = $gitHubPackagesContext | ConvertFrom-Json

    $env:GITHUB_TOKEN = $gitHubPackagesCredential.token;
}
$ALGoPath = $PSScriptRoot;

$ProjectRoot = Join-Path $ALGoPath "..";

Write-Host "JS projects:"
$javascriptProjects = Get-ChildItem -Path (Join-Path $ProjectRoot '*') -Include package.json -Recurse | ForEach-Object {
    $parent = Split-Path $_.FullName;
    Write-Host $parent;
    $parent;
}

$javascriptProjects | ForEach-Object {
    try {
        Write-Host "Building" $_ "...";
        Push-Location $_;
        if($env:GITHUB_TOKEN -ne $null) {
            Write-Host "Adding GitHub token to .npmrc...";
            Add-Content -Path .npmrc -Value "`n//npm.pkg.github.com/:_authToken=`${GITHUB_TOKEN}"
        }
        npm install --frozen-lockfile
        npm run build:prod
    }
    finally {
        if($env:GITHUB_TOKEN -ne $null) {
            Write-Host "Removing GitHub token from .npmrc...";
            (Get-Content .npmrc) | Where-Object {$_ -notmatch "`n//npm.pkg.github.com/:_authToken=`${GITHUB_TOKEN}"} | Set-Content .npmrc
        }
        Pop-Location;
    }
}

New-BcContainer @parameters;
Invoke-ScriptInBcContainer $parameters.ContainerName -scriptblock { $progressPreference = 'SilentlyContinue' } 
