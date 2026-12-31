# Docker e operação do MVP

> Revisão do roteiro local em 20/11/2026, baseada no commit [59072a3](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/59072a3d24a5eb6add2f03f957e1a8ee8f4e5b64).
> Evidências: [Compose](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/59072a3d24a5eb6add2f03f957e1a8ee8f4e5b64/compose.yaml),
> [variáveis de exemplo](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/59072a3d24a5eb6add2f03f957e1a8ee8f4e5b64/.env.example) e
> [bootstrap do administrador](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/59072a3d24a5eb6add2f03f957e1a8ee8f4e5b64/backend/src/main/java/br/com/salgadosdalucia/api/config/BootstrapAdmin.java).
> A revisão histórica de endereço do PR #122 permanece registrada nas pendências abaixo; esta atualização trata da execução local.

## Primeiro uso: do clone ao login

Docker é a opção recomendada para quem quer experimentar o projeto. Ele executa MySQL, API Java e frontend com Nginx;
você precisa instalar apenas Git e Docker com Compose, além de ter um navegador. Java, Maven, MySQL e Nginx locais
não são necessários. Não é preciso configurar VPS, domínio, HTTPS ou GitHub Actions.

### 1. Prepare o Docker e obtenha o projeto

No Windows/macOS, instale e abra o [Docker Desktop](https://www.docker.com/products/docker-desktop/).
No Linux, use Docker Engine com o plugin Docker Compose. Use containers Linux e confirme:

```sh
docker info
docker compose version
```

Se `docker info` falhar, resolva o acesso ao Docker antes dos próximos passos. O primeiro build precisa de internet
para baixar imagens e dependências. Use PowerShell no Windows e Bash no Linux/macOS.

```sh
git clone https://github.com/matheus-vsm/SistemaSalgadosDaLucia.git
cd SistemaSalgadosDaLucia
```

Todos os comandos seguintes partem dessa pasta, que contém `compose.yaml`.

### 2. Copie e preencha .env

Somente se ainda não houver `.env`, copie o exemplo:

**PowerShell:**

```powershell
Copy-Item .env.example .env
```

**Bash:**

```bash
cp .env.example .env
```

Abra `.env` em um editor e preencha `DB_PASSWORD`, `DB_ROOT_PASSWORD` e `JWT_HMC256` com valores próprios.
As duas primeiras são senhas do banco; a terceira é um segredo longo e aleatório para os tokens.
Para simplificar o teste local, use valores sem espaços, `$` ou `#`. Não versione nem compartilhe esse arquivo.

| Variável | Configuração para testar localmente |
| --- | --- |
| `DB_NAME` | Mantenha `salgados_lucia` |
| `DB_USER` | Mantenha `salgados_app`; não use `root` |
| `DB_PASSWORD` | Preencha a senha do usuário da aplicação |
| `DB_ROOT_PASSWORD` | Preencha outra senha para o administrador do MySQL |
| `JWT_HMC256` | Preencha um segredo longo e aleatório |
| `JWT_ISSUER` | Mantenha `salgados-da-lucia-kojima` |
| `BACKEND_URL` | Mantenha `http://backend:8080`, endereço interno da API |
| `FRONTEND_PORT` | Mantenha `5500`, porta para abrir no navegador |

O Compose carrega `.env` automaticamente. Não execute o carregador de variáveis do fluxo manual do README.
Variáveis já exportadas no terminal têm prioridade sobre `.env`; remova do ambiente as de mesmo nome antes de continuar.
O Compose repassa `DB_ROOT_PASSWORD` como `MYSQL_ROOT_PASSWORD` ao MySQL e configura `DB_HOST=db` para a API.

### 3. Construa e inicie os containers

```sh
docker compose config --quiet
docker compose up -d --build --wait
docker compose ps
```

A validação com `--quiet` não imprime nada no sucesso. Se falhar, corrija a variável indicada antes de subir.
O primeiro build pode demorar vários minutos. Aguarde o término com sucesso; `--wait` espera os healthchecks.
A listagem deve mostrar `db`, `backend` e `frontend` com estado `healthy`.
O MySQL cria o banco e o usuário no primeiro uso; o Flyway prepara as tabelas automaticamente.

## Primeiro administrador

Não existe usuário ou senha padrão. Crie seu administrador **uma única vez**, depois que a subida terminar.
O bootstrap abaixo é a opção recomendada. Se preferir SQL, siga a [alternativa com INSERT](#alternativa-criar-o-primeiro-usuário-com-insert) em vez de executar o bootstrap.
Escolha nome, username e senha nos prompts; não são as credenciais do banco configuradas no `.env`.
Execute o bloco correspondente ao seu terminal, ainda na raiz do projeto.

**Windows — PowerShell:**

```powershell
$env:BOOTSTRAP_ADMIN_NAME = Read-Host 'Nome do administrador'
$env:BOOTSTRAP_ADMIN_USERNAME = Read-Host 'Username para login'
$adminPassword = Read-Host 'Senha para login' -AsSecureString
$env:BOOTSTRAP_ADMIN_PASSWORD = [System.Net.NetworkCredential]::new('', $adminPassword).Password
try {
    docker compose run --rm --no-deps -e "SPRING_PROFILES_ACTIVE=prod,bootstrap-admin" -e BOOTSTRAP_ADMIN_NAME -e BOOTSTRAP_ADMIN_USERNAME -e BOOTSTRAP_ADMIN_PASSWORD backend
} finally {
    Remove-Item Env:BOOTSTRAP_ADMIN_NAME, Env:BOOTSTRAP_ADMIN_USERNAME, Env:BOOTSTRAP_ADMIN_PASSWORD
    $adminPassword = $null
}
```

**Linux/macOS — Bash** (se estiver usando outro shell, abra `bash` antes):

```bash
(
    read -r -p 'Nome do administrador: ' BOOTSTRAP_ADMIN_NAME
    read -r -p 'Username para login: ' BOOTSTRAP_ADMIN_USERNAME
    read -r -s -p 'Senha para login: ' BOOTSTRAP_ADMIN_PASSWORD
    printf '\n'
    export BOOTSTRAP_ADMIN_NAME BOOTSTRAP_ADMIN_USERNAME BOOTSTRAP_ADMIN_PASSWORD
    docker compose run --rm --no-deps -e SPRING_PROFILES_ACTIVE=prod,bootstrap-admin -e BOOTSTRAP_ADMIN_NAME -e BOOTSTRAP_ADMIN_USERNAME -e BOOTSTRAP_ADMIN_PASSWORD backend
)
```

A senha não aparece enquanto é digitada. No PowerShell, as variáveis temporárias são removidas ao final;
no Bash, ficam restritas ao subshell entre parênteses e desaparecem quando ele termina.
Aguarde a mensagem **Administrador criado**. O comando cria o usuário com perfil `ADMIN` e encerra;
não é outro servidor para deixar aberto. Uma nova execução com o mesmo username falha e não redefine a senha.
Use nome de até 100 caracteres, username de até 50 e senha não vazia de até 72 bytes UTF-8.

### Alternativa: criar o primeiro usuário com INSERT

Se preferir executar SQL, use esta opção **no lugar do bootstrap**, após a subida dos containers.
O usuário precisa estar ativo, ter senha em **BCrypt** e estar associado ao perfil `ADMIN`.
Não grave a senha em texto puro nem use `MD5`, `SHA` ou `PASSWORD()` do MySQL.

1. Gere o hash localmente com um container auxiliar (o comando funciona em PowerShell e Bash):

```sh
docker run --rm -it httpd:2.4-alpine htpasswd -nBC 10 admin_sql
```

Digite e confirme a senha de login (até 72 bytes UTF-8). A imagem é baixada no primeiro uso; o container termina depois de gerar o hash.
Da saída `admin_sql:$2y$10$...`, copie **somente o hash completo depois de `admin_sql:`**, incluindo os `$`.

2. Abra o MySQL do projeto, ainda na raiz do repositório:

```sh
docker compose exec db sh -c 'exec mysql -u"$MYSQL_USER" -p "$MYSQL_DATABASE"'
```

Quando pedir a senha, informe `DB_PASSWORD` do `.env`. Não é a senha de login que você acabou de escolher.
O comando usa o cliente dentro do container; não precisa instalar MySQL nem publicar a porta 3306.

3. No prompt `mysql>`, substitua `<HASH_BCRYPT_DA_SUA_SENHA>` pelo hash gerado e execute:

```sql
START TRANSACTION;

INSERT INTO usuarios (nome, username, senha, ativo)
VALUES ('Administrador', 'admin_sql', '<HASH_BCRYPT_DA_SUA_SENHA>', TRUE);

SET @novo_usuario_id = LAST_INSERT_ID();

INSERT INTO usuarios_perfis (usuario_id, perfil_id)
SELECT @novo_usuario_id, id FROM perfis WHERE nome = 'ADMIN';

SELECT u.id, u.username, u.ativo, p.nome AS perfil
FROM usuarios u
JOIN usuarios_perfis up ON up.usuario_id = u.id
JOIN perfis p ON p.id = up.perfil_id
WHERE u.id = @novo_usuario_id;
```

Você pode trocar `Administrador` e `admin_sql` pelo nome e username desejados, respeitando os limites de 100 e 50 caracteres.
O perfil `ADMIN` já é criado pelas migrações. Se as duas inserções terminarem sem erro e a consulta mostrar o username escolhido,
`ativo = 1` e `perfil = ADMIN`, confirme:

```sql
COMMIT;
```

Se houver qualquer erro ou a conferência não corresponder, execute `ROLLBACK;` em vez de `COMMIT;` e corrija os valores.
Não repita a inserção de um username já cadastrado. Saia com `exit;` e faça login com o username escolhido e a senha original,
**não com o hash**.

O container auxiliar usa a [imagem oficial httpd](https://hub.docker.com/_/httpd) e o [htpasswd](https://httpd.apache.org/docs/2.4/programs/htpasswd.html): `-B` seleciona BCrypt, `-C 10` define o custo e `-n` imprime o resultado sem criar arquivo. Ele não altera os serviços do Compose.

### Entre no sistema

Abra [http://127.0.0.1:5500](http://127.0.0.1:5500) e use o username e a senha escolhidos no bootstrap ou na alternativa por INSERT.
Não use a senha do MySQL no login. O banco começa sem dados de negócio: cadastre clientes e salgados para testar.
Não repita a criação do administrador ao reiniciar os containers.

## Uso diário e preservação dos dados

Execute na raiz do mesmo clone, mantendo o mesmo `.env`:

| Objetivo | Comando |
| --- | --- |
| Ver o estado | `docker compose ps` |
| Parar | `docker compose stop` |
| Iniciar novamente | `docker compose start --wait` |
| Recriar após atualizar o código | `docker compose up -d --build --wait` |
| Remover containers e redes, preservando o banco | `docker compose down` |
| Subir novamente depois de `down` | `docker compose up -d --build --wait` |

O volume `mysql-data` mantém os cadastros e o administrador. **Não use `down -v` para parar ou atualizar:**
a opção `-v` remove o volume e apaga os dados. Reconstruir imagens não substitui migrações Flyway.
As senhas de inicialização do MySQL só são aplicadas quando o volume está vazio; editar `.env` não altera a senha
já gravada em um banco existente. Preserve os valores originais para continuar usando esse banco.

## Solução de problemas

| Sintoma | O que fazer |
| --- | --- |
| Docker indisponível ou erro de conexão com o daemon | Abra o Docker Desktop, aguarde iniciar e confirme containers Linux. No Linux, confira o serviço Docker e a permissão do usuário. Teste `docker info`. |
| Comando `docker compose` inexistente | Instale/atualize Docker com o plugin Compose; o guia usa `docker compose`, sem hífen. |
| Erro `Defina ...` | Confira se `.env` está na pasta de `compose.yaml`, se as três linhas foram preenchidas e se o arquivo não foi salvo como `.env.txt`. Rode novamente `docker compose config --quiet`. |
| Porta 5500 ocupada | Pare o servidor que já usa a porta ou altere `FRONTEND_PORT=5501` em `.env`, execute novamente a subida e abra `http://127.0.0.1:5501`. |
| Subida falha ou serviço não fica `healthy` | Execute `docker compose ps -a` e os logs abaixo. Corrija o erro antes de repetir a subida; confira também internet disponível para o build. |
| MySQL rejeita as credenciais depois de editar `.env` | Restaure as credenciais usadas na criação do volume e remova variáveis antigas exportadas no terminal. Editar `.env` não redefine senhas existentes. Não apague o volume como tentativa de correção. |
| Bootstrap informa username já cadastrado | O usuário já existe; entre com a senha escolhida anteriormente. Repetir o bootstrap não troca a senha. |
| Login falha | Confirme a mensagem `Administrador criado` no bootstrap ou o `COMMIT` e o perfil `ADMIN` na alternativa SQL. Use seu username e senha de login, não o hash ou as credenciais do banco. |
| Swagger ou Actuator não abre no navegador | Isso é esperado no Compose padrão; veja a seção técnica abaixo. |

```sh
docker compose logs --tail 100 db
docker compose logs --tail 100 backend
docker compose logs --tail 100 frontend
```

## Detalhes técnicos e operação avançada

O frontend publica somente `127.0.0.1:5500` por padrão. API e MySQL ficam na rede Docker, sem publicar `8080` ou `3306`.
O navegador acessa `/api/` pela mesma origem do frontend; o Nginx encaminha para `http://backend:8080`.
Não troque esse endereço interno por `localhost`, que dentro do container apontaria para o próprio Nginx.

Os containers usam o perfil `prod`, com Flyway habilitado e SQL detalhado, Swagger e H2 desabilitados.
Os healthchecks verificam MySQL, readiness da API e frontend. O Nginx bloqueia o Actuator.
Tokens expiram por instante UTC; `TZ=America/Sao_Paulo` configura o horário local da API.
As versões e digests das imagens estão nos Dockerfiles e no Compose; atualizações exigem novo build e validação.
Para desenvolver sem containers, veja a [alternativa manual no README](https://github.com/matheus-vsm/SistemaSalgadosDaLucia#1-configure-o-backend).
Para hospedagem, consulte [publicação e operação na VPS](11-publicacao-e-operacao-na-vps.md).

## Acesso ao Swagger e ao Actuator

### Swagger / OpenAPI

Com o backend executado diretamente na porta `8080`, sem o perfil `prod`:

- [Swagger UI](http://localhost:8080/api/salgados-da-lucia-kojima/swagger-ui/index.html)
- [Especificação OpenAPI](http://localhost:8080/api/salgados-da-lucia-kojima/v3/api-docs)

Use o token de acesso no botão **Authorize** para experimentar os endpoints protegidos.

Pelo Nginx local, com `BACKEND_URL` apontando para esse backend sem o perfil `prod`, os mesmos caminhos ficam em:

- [Swagger UI pelo Nginx](http://127.0.0.1:5500/api/salgados-da-lucia-kojima/swagger-ui/index.html)
- [OpenAPI JSON pelo Nginx](http://127.0.0.1:5500/api/salgados-da-lucia-kojima/v3/api-docs)

O Compose usa o perfil `prod`, que desabilita Swagger UI e OpenAPI. Nesse fluxo, esses links não ficam disponíveis.
O backend do Compose não publica a porta `8080` no host; os links diretos acima se aplicam ao backend iniciado fora
dos containers. Ajuste host e porta se tiver alterado os padrões.

### Actuator: saúde da aplicação

O prefixo completo é `/api/salgados-da-lucia-kojima/actuator`. Os caminhos de saúde são:

| Caminho | Finalidade | Disponibilidade |
| --- | --- | --- |
| `/actuator/health` | Estado geral da aplicação | Padrão e `prod` |
| `/actuator/health/liveness` | Verifica se a aplicação está viva | Habilitado explicitamente em `prod` |
| `/actuator/health/readiness` | Verifica se a aplicação está pronta, incluindo conexão com o banco | Habilitado explicitamente em `prod`; usado pelo healthcheck do Compose |

Os caminhos da tabela são relativos a `/api/salgados-da-lucia-kojima`. Fora de `prod`, não presuma que os grupos
`liveness` e `readiness` estejam habilitados. No perfil `bootstrap-admin`, não há servidor HTTP nem essas rotas.

Com o backend executado diretamente na porta `8080`, consulte a [saúde geral](http://localhost:8080/api/salgados-da-lucia-kojima/actuator/health).
Se ele estiver com o perfil `prod`, também estão disponíveis [liveness](http://localhost:8080/api/salgados-da-lucia-kojima/actuator/health/liveness)
e [readiness](http://localhost:8080/api/salgados-da-lucia-kojima/actuator/health/readiness).

Com Docker Compose, consulte por dentro do container, a partir da raiz do projeto:

```powershell
docker compose exec -T backend curl --fail --silent --show-error http://127.0.0.1:8080/api/salgados-da-lucia-kojima/actuator/health
docker compose exec -T backend curl --fail --silent --show-error http://127.0.0.1:8080/api/salgados-da-lucia-kojima/actuator/health/liveness
docker compose exec -T backend curl --fail --silent --show-error http://127.0.0.1:8080/api/salgados-da-lucia-kojima/actuator/health/readiness
```

O Nginx bloqueia todo o prefixo Actuator com `404`, inclusive em `http://127.0.0.1:5500`; use o acesso direto local
ou o comando interno acima. Em `prod`, somente o endpoint `health` e seus grupos são expostos, sem detalhes internos.
Uma resposta `{"status":"UP"}` indica saúde; `DOWN` normalmente retorna HTTP `503` e faz o `curl --fail` falhar.

## Pendências da aplicação antes da publicação

Esta entrega prepara a implantação, mas não substitui a revisão de regras e segurança da aplicação.
O controle de autenticação de usuário inativo segue acompanhado em [#92](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/issues/92).
Historicamente, editar pedido sem `enderecoEntrega` retornava 500 por acesso a DTO nulo no mapper (#112). A correção no PR #122 aceita endereço nulo em RETIRADA e rejeita sua ausência em ENTREGA com HTTP 400, no cadastro e na edição. O smoke existente cobre edição com endereço completo; a integração HTTP dos cenários sem endereço ainda deve ser validada antes da liberação.

## CI/CD e versões

O workflow CI testa Maven/Node, scripts shell e o conjunto Docker com MySQL real e banco descartável.
Executa em pull requests (incluindo bases encadeadas), pushes na main e chamadas do workflow de publicação.
As credenciais de CI são aleatórias e temporárias; não são credenciais de implantação.

Após integrar e revisar a sequência de PRs, uma tag `vX.Y.Z` cujo commit pertença ao histórico da main dispara
novamente os testes e publica imagens linux/amd64 no GHCR. As referências de deploy usam digest, não tags mutáveis.
Não há criação automática de GitHub Release nem de tags. Nenhuma imagem é publicada em push de branch comum.

O deploy SSH só é executado quando a variável de repositório `PRODUCTION_DEPLOY_ENABLED` estiver exatamente `true`.
Mantenha-a ausente/desabilitada até concluir a infraestrutura, HTTPS, backup e restauração de teste.
O ambiente GitHub `production` deverá conter:

- `PRODUCTION_SSH_HOST`, `PRODUCTION_SSH_USER` e, opcionalmente, `PRODUCTION_SSH_PORT` (padrão 22).
- `PRODUCTION_SSH_KEY`: chave dedicada ao deploy.
- `PRODUCTION_SSH_KNOWN_HOSTS`: chave pública do servidor, conferida por canal independente. Não desabilite a verificação SSH.

A VPS precisará de acesso de leitura às imagens no GHCR caso os pacotes sejam privados. O workflow usa GITHUB_TOKEN
somente para publicar; não copia esse token para a VPS. Segredos de banco/JWT ficam em `/opt/salgados/shared/app.env`,
fora das imagens e do arquivo de release. Diretórios e arquivos operacionais terão acesso restrito ao usuário responsável.

As releases ficam em `/opt/salgados/releases/<commit>`. Os scripts recebem as imagens exatas, validam o Compose,
executam backup antes de migrar e aguardam healthchecks. `current`, `previous` e `candidate` registram o estado da atualização.
Uma falha não dispara rollback de banco nem remove volumes. A aplicação pode ter breve indisponibilidade durante a atualização.

```bash
# Na VPS, após a preparação da infraestrutura da próxima etapa:
bash /opt/salgados/releases/COMMIT/infra/deploy/deploy.sh --check /opt/salgados/releases/COMMIT
bash /opt/salgados/current/infra/deploy/rollback.sh
```

Só use rollback se a migração aplicada mantiver compatibilidade com a versão anterior. Uma migração destrutiva exige
plano específico e restauração explicitamente supervisionada. Os arquivos em `infra/production` e o [guia da VPS](11-publicacao-e-operacao-na-vps.md)
contêm configuração de certificados, backup e procedimentos de ativação. O deploy permanece desabilitado enquanto
servidor, domínio, HTTPS e recuperação externa não forem configurados e validados.
