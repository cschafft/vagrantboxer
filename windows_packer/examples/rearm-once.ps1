# rearm-once.ps1
# ----------------------------------------------------------------------
# Ce script consomme un "rearm" de Windows (slmgr /rearm) au premier boot
# pour redémarrer la période d'évaluation (180 jours).
# Un marqueur est écrit pour éviter de le relancer à chaque `vagrant up`.
# ----------------------------------------------------------------------

$ErrorActionPreference = 'Stop'

# Fichier de marqueur pour éviter plusieurs rearms
$marker = 'C:\ProgramData\.rearm_done'

# Si le marker existe déjà, on ne fait rien
if (Test-Path $marker) {
    Write-Host "➡ Rearm déjà effectué, on ne recommence pas."
    exit 0
}

# Chemin vers la clé de registre qui contient le compteur
$regPath = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SoftwareProtectionPlatform'

# Lire le compteur de rearms restants
try {
    $remaining = (Get-ItemProperty -Path $regPath -Name RemainingWindowsReArmCount -ErrorAction Stop).RemainingWindowsReArmCount
} catch {
    $remaining = 0
}

Write-Host "➡ Rearms disponibles: $remaining"

if ($remaining -gt 0) {
    Write-Host "➡ Rearm en cours..."
    # Exécution silencieuse de slmgr.vbs /rearm
    Start-Process -FilePath "cscript.exe" `
        -ArgumentList "//nologo", "$env:WINDIR\System32\slmgr.vbs", "/rearm" `
        -Wait

    # Crée un marker pour éviter les rearms multiples
    New-Item -ItemType File -Path $marker -Force | Out-Null

    Write-Host "➡ Rearm terminé. Redémarrage immédiat..."
    Restart-Computer -Force
} else {
    Write-Warning "⚠ Aucun rearm restant disponible. Impossible de prolonger l'évaluation."
}
