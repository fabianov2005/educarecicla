# Guia de Publicação do Projeto

## 📦 Preparação para Publicação

### 1. Configurar Git (se ainda não configurado)

```bash
git config --global user.name "Seu Nome"
git config --global user.email "seu.email@example.com"
```

### 2. Fazer o Commit Inicial

```bash
# Adicionar todos os arquivos
git add .

# Fazer o commit inicial
git commit -m "feat: Implementação inicial do EducaRecicla

- Arquitetura em camadas (Clean Architecture)
- Sistema de autenticação completo
- Cache local com SQLite
- Configuração de API com Dio e interceptors
- Telas de UI principais
- Testes unitários
- Padrão Builder para DTOs
- Transformação DTO -> Entity"
```

### 3. Renomear Branch Principal (Opcional)

```bash
git branch -m master main
```

## 🚀 Publicar no GitHub

### Opção 1: Criar Repositório no GitHub Primeiro

1. Acesse [GitHub](https://github.com) e crie um novo repositório
2. **NÃO** inicialize com README, .gitignore ou license
3. Copie a URL do repositório (ex: `https://github.com/seu-usuario/educarecicla.git`)

4. Execute os comandos:

```bash
# Adicionar remote
git remote add origin https://github.com/seu-usuario/educarecicla.git

# Fazer push
git push -u origin main
```

### Opção 2: Usar GitHub CLI

```bash
# Instalar GitHub CLI (se não tiver)
# Ubuntu/Debian: sudo apt install gh
# macOS: brew install gh

# Fazer login
gh auth login

# Criar repositório e fazer push
gh repo create educarecicla --public --source=. --remote=origin --push
```

## 🚀 Publicar no GitLab

1. Acesse [GitLab](https://gitlab.com) e crie um novo projeto
2. Copie a URL do repositório

3. Execute:

```bash
git remote add origin https://gitlab.com/seu-usuario/educarecicla.git
git push -u origin main
```

## 📋 Checklist Antes de Publicar

- [ ] Verificar se não há informações sensíveis (tokens, senhas) no código
- [ ] Verificar se o `.gitignore` está configurado corretamente
- [ ] Atualizar o README.md com informações do projeto
- [ ] Verificar se todos os arquivos necessários estão incluídos
- [ ] Fazer commit de todas as alterações
- [ ] Testar que o projeto compila: `flutter pub get && flutter analyze`

## 🔒 Segurança

### Arquivos que NÃO devem ser commitados:

- Arquivos de configuração com credenciais
- Chaves de API
- Certificados e keystores
- Arquivos `.env` com informações sensíveis

### Se você acidentalmente commitou informações sensíveis:

```bash
# Remover arquivo do histórico (CUIDADO!)
git filter-branch --force --index-filter \
  "git rm --cached --ignore-unmatch caminho/do/arquivo" \
  --prune-empty --tag-name-filter cat -- --all

# Forçar push (após verificar que está correto)
git push origin --force --all
```

## 📝 Tags e Releases

### Criar uma Tag de Versão

```bash
# Tag anotada
git tag -a v1.0.0 -m "Versão inicial do EducaRecicla"

# Push da tag
git push origin v1.0.0
```

### Criar Release no GitHub

1. Vá para o repositório no GitHub
2. Clique em "Releases" > "Create a new release"
3. Selecione a tag criada
4. Adicione notas de release
5. Publique

## 🔄 Atualizações Futuras

### Workflow de Atualização

```bash
# Verificar status
git status

# Adicionar alterações
git add .

# Commit
git commit -m "tipo: descrição da alteração"

# Push
git push origin main
```

### Convenções de Commit

Use [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` Nova funcionalidade
- `fix:` Correção de bug
- `docs:` Documentação
- `style:` Formatação
- `refactor:` Refatoração
- `test:` Testes
- `chore:` Tarefas de manutenção

Exemplo:
```bash
git commit -m "feat: adicionar tela de perfil do usuário"
git commit -m "fix: corrigir erro de autenticação"
git commit -m "docs: atualizar README com instruções de instalação"
```

## 📊 Estatísticas do Projeto

Após publicar, você pode verificar:

```bash
# Estatísticas de commits
git shortlog -sn

# Arquivos mais modificados
git log --pretty=format: --name-only | sort | uniq -c | sort -rg | head -10

# Contribuidores
git shortlog -sn --all
```

## 🆘 Problemas Comuns

### Erro: "remote origin already exists"

```bash
# Verificar remotes existentes
git remote -v

# Remover e adicionar novamente
git remote remove origin
git remote add origin <nova-url>
```

### Erro: "failed to push some refs"

```bash
# Fazer pull primeiro
git pull origin main --rebase

# Depois fazer push
git push origin main
```

### Erro: "authentication failed"

```bash
# Usar token de acesso pessoal ao invés de senha
# GitHub: Settings > Developer settings > Personal access tokens
# GitLab: Preferences > Access Tokens
```

---

**Boa sorte com a publicação! 🚀**

