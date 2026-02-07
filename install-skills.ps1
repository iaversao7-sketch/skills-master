# Skills Master - Instalador Automatico
# Copia as skills para usar em qualquer projeto

param(
    [string]$TargetPath = "."
)

# Cores para output
$ErrorColor = "Red"
$SuccessColor = "Green"
$InfoColor = "Cyan"

# Detecta o caminho do Skills Master automaticamente
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsMasterPath = $ScriptDir

# Resolve o caminho de destino
$TargetPath = Resolve-Path $TargetPath -ErrorAction SilentlyContinue
if (-not $TargetPath) {
    Write-Host "Erro: Diretorio de destino nao encontrado!" -ForegroundColor $ErrorColor
    exit 1
}

Write-Host "`nSkills Master - Instalador Automatico" -ForegroundColor $InfoColor
Write-Host ("=" * 50) -ForegroundColor $InfoColor
Write-Host "Fonte: $SkillsMasterPath" -ForegroundColor $InfoColor
Write-Host "Destino: $TargetPath" -ForegroundColor $InfoColor

# Verifica se Skills Master existe
if (-not (Test-Path $SkillsMasterPath)) {
    Write-Host "Erro: Skills Master nao encontrado em:" -ForegroundColor $ErrorColor
    Write-Host "   $SkillsMasterPath" -ForegroundColor $ErrorColor
    exit 1
}

# Cria diretorio .agent se nao existir
$AgentPath = Join-Path $TargetPath ".agent"
if (-not (Test-Path $AgentPath)) {
    Write-Host "Criando diretorio .agent..." -ForegroundColor $InfoColor
    New-Item -ItemType Directory -Path $AgentPath -Force | Out-Null
}

# Lista de itens para copiar
$ItemsToCopy = @(
    @{Source = "skills"; Type = "Directory" },
    @{Source = "GEMINI.md"; Type = "File" },
    @{Source = "CLAUDE.md"; Type = "File" }
)

$SuccessCount = 0
$SkipCount = 0

foreach ($Item in $ItemsToCopy) {
    $SourcePath = Join-Path $SkillsMasterPath ".agent\$($Item.Source)"
    $DestPath = Join-Path $AgentPath $Item.Source
    
    # Verifica se a fonte existe
    if (-not (Test-Path $SourcePath)) {
        Write-Host "Pulando $($Item.Source) (nao encontrado na fonte)" -ForegroundColor Yellow
        $SkipCount++
        continue
    }
    
    # Remove destino existente
    if (Test-Path $DestPath) {
        Write-Host "Removendo versao antiga: $($Item.Source)" -ForegroundColor Yellow
        Remove-Item $DestPath -Force -Recurse
    }
    
    # Copia o item
    try {
        if ($Item.Type -eq "Directory") {
            Copy-Item -Path $SourcePath -Destination $DestPath -Recurse -Force
        }
        else {
            Copy-Item -Path $SourcePath -Destination $DestPath -Force
        }
        Write-Host "Copiado: $($Item.Source)" -ForegroundColor $SuccessColor
        $SuccessCount++
    }
    catch {
        Write-Host "Erro ao copiar $($Item.Source): $_" -ForegroundColor $ErrorColor
    }
}

# Resumo
Write-Host ("`n" + ("=" * 50)) -ForegroundColor $InfoColor
Write-Host "Resumo:" -ForegroundColor $InfoColor
Write-Host "   Itens copiados: $SuccessCount" -ForegroundColor $SuccessColor
if ($SkipCount -gt 0) {
    Write-Host "   Itens pulados: $SkipCount" -ForegroundColor Yellow
}
Write-Host "`nSkills Master instalado em:" -ForegroundColor $SuccessColor
Write-Host "   $TargetPath\.agent" -ForegroundColor $SuccessColor
Write-Host "`nPara atualizar, rode o script novamente!`n" -ForegroundColor $InfoColor
