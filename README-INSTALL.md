# 🚀 Skills Master - Instalador Automático

## Como Usar

### Instalação Rápida

No diretório do seu projeto, rode:

```powershell
& "C:\Users\Davib\OneDrive\Área de Trabalho\Skills Master\install-skills.ps1"
```

Ou, se estiver em outro diretório:

```powershell
& "C:\Users\Davib\OneDrive\Área de Trabalho\Skills Master\install-skills.ps1" -TargetPath "C:\caminho\do\seu\projeto"
```

### O Que Ele Faz

1. ✅ Cria links simbólicos de `skills/` para `.agent/skills/`
2. ✅ Cria links para `GEMINI.md` e `CLAUDE.md`
3. ✅ Mantém tudo sincronizado automaticamente

### Vantagens

- **Uma única fonte**: Edite no Skills Master, aparece em todos os projetos
- **Zero duplicação**: Não copia arquivos
- **Atualização automática**: Mudanças aparecem instantaneamente
- **Reversível**: Basta deletar os links

### Exemplo de Uso

```powershell
# Navegue até seu projeto
cd "C:\Users\Davib\OneDrive\Área de Trabalho\MeuProjeto"

# Rode o instalador
& "C:\Users\Davib\OneDrive\Área de Trabalho\Skills Master\install-skills.ps1"

# Pronto! Agora você tem acesso a todas as skills
```

### Verificação

Após rodar, verifique:

```powershell
ls .agent
```

Você deve ver:

- `skills/` (link simbólico)
- `GEMINI.md` (link simbólico)
- `CLAUDE.md` (link simbólico)

### Desinstalação

Para remover os links:

```powershell
Remove-Item .agent\skills -Force
Remove-Item .agent\GEMINI.md -Force
Remove-Item .agent\CLAUDE.md -Force
```

### Requisitos

- Windows com PowerShell
- Permissões de administrador (para criar symlinks)

### Troubleshooting

**Erro de permissão?**

- Rode o PowerShell como Administrador

**Link já existe?**

- O script pula automaticamente
- Para recriar, delete o link existente primeiro

**Skills Master não encontrado?**

- Verifique o caminho em `$SkillsMasterPath` no script
