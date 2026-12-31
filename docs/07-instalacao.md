> Revisão de 04/11/2026, baseada no código [d839002](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/d83900216befc41039b6525fe7bcd46f623bec1d). Status descrevem o código revisado; itens futuros continuam previstos.

# Como Instalar e Executar

## Recomendado: testar com Docker

Para experimentar o sistema, siga o [guia Docker: do clone ao primeiro login](10-docker-e-operacao-do-mvp.md#primeiro-uso-do-clone-ao-login).
Ele inclui Windows/PowerShell e Linux/macOS/Bash, configuração do `.env`, subida dos containers e criação do administrador.
Você não precisa instalar Java, Maven, MySQL ou Nginx separadamente. Não existe usuário/senha padrão.

O fluxo abaixo é a **alternativa manual para desenvolvimento**, com as dependências instaladas na máquina.
Revisão localizada em 20/11/2026, baseada no commit [59072a3](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/59072a3d24a5eb6add2f03f957e1a8ee8f4e5b64);
a referência anterior no topo se aplica ao restante da revisão histórica.

## Pré-requisitos da execução manual

Git, JDK 21 e MySQL local (perfil padrão). Maven pode ser baixado pelo wrapper; esse primeiro uso requer rede. O frontend exige navegador e Nginx para servir os arquivos e encaminhar `/api/` à API. No Windows, use PowerShell e o auxiliar Nginx do repositório. Não exige instalação npm.

## 1. Obter o projeto e configurar o banco

```powershell
git clone https://github.com/matheus-vsm/SistemaSalgadosDaLucia.git
cd SistemaSalgadosDaLucia
$env:DB_NAME="salgados_lucia"
$env:DB_USER="seu_usuario_mysql"
$env:DB_PASSWORD="sua_senha_mysql"
$env:JWT_HMC256="substitua-por-um-segredo-local"
$env:JWT_ISSUER="salgados-da-lucia-kojima"
```

Variáveis são exemplos locais; não versionar valores reais. A configuração conecta ao MySQL em localhost:3306 com createDatabaseIfNotExist=true. O usuário deve poder criar o banco (ou ele deve existir) e aplicar DDL das migrações. Flyway é responsável pelo esquema; ddl-auto=none no perfil padrão.

O `TokenService` usa `JWT_HMC256` na assinatura e verificação dos tokens e `JWT_ISSUER` como emissor. Alterar o segredo invalida os tokens anteriores. Veja [API e segurança](08-api-e-seguranca.md).

## 2. Rodar o backend

```powershell
cd backend
.\mvnw.cmd spring-boot:run
```

Em Linux/macOS, usar ./mvnw; com Maven já instalado, mvn spring-boot:run. As variáveis devem estar no terminal/processo que inicia a API.

Base: `http://localhost:8080/api/salgados-da-lucia-kojima`.

- [Swagger UI](http://localhost:8080/api/salgados-da-lucia-kojima/swagger-ui/index.html)
- [OpenAPI](http://localhost:8080/api/salgados-da-lucia-kojima/v3/api-docs)

O Flyway aplica V1–V14 na inicialização. Não copiar SQL da wiki para substituir esse processo. Banco existente com versões anteriores deve ter backup e associações de perfis conferidas: V13 remove a coluna antiga e V14 não converte seus valores em associações.

## 3. Provisionar o primeiro administrador

Para Docker, escolha bootstrap ou INSERT no [guia do primeiro administrador](10-docker-e-operacao-do-mvp.md#primeiro-administrador). No fluxo manual abaixo, não existe usuário/senha padrão ou endpoint público de cadastro. Após as migrações, provisionar um usuário ativo com senha codificada em BCrypt e associação ao perfil ADMIN. O cadastro normal exige ADMIN autenticado.

Gere o hash localmente usando BCryptPasswordEncoder da aplicação (por exemplo, Evaluate Expression no depurador: `new org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder().encode("SUA_SENHA_LOCAL")`). Não inserir senha em texto puro nem usar serviços externos para gerar hash de senha real.

Modelo SQL para banco MySQL recém-migrado; substituir username e hash pelos valores locais antes de executar:

```sql
START TRANSACTION;
INSERT INTO usuarios (nome, username, senha, ativo)
VALUES ('Administrador', 'admin_local', '<HASH_BCRYPT_GERADO_LOCALMENTE>', TRUE);
SET @novo_admin_id = LAST_INSERT_ID();
INSERT INTO usuarios_perfis (usuario_id, perfil_id)
SELECT @novo_admin_id, id FROM perfis WHERE nome = 'ADMIN';
COMMIT;
```

V14 já insere ADMIN e FUNCIONARIO no MySQL. Confirmar a associação criada antes do login; não repetir o INSERT de usuário em banco já provisionado.

## 4. Rodar o frontend

No Windows, baixe e extraia o Nginx e siga os comandos do [fluxo manual no README](https://github.com/matheus-vsm/SistemaSalgadosDaLucia#4-inicie-o-frontend),
que validam e iniciam o proxy usando `infra/nginx/nginx.ps1`. Abra [o painel local](http://127.0.0.1:5500).

O frontend usa `/api/salgados-da-lucia-kojima` na mesma origem. O Nginx encaminha `/api/` ao backend;
no fluxo manual, `BACKEND_URL` tem padrão `http://127.0.0.1:8080`. Não é necessário editar `API_BASE_URL`.
Python e Live Server, sozinhos, não encaminham a API e não substituem o proxy. Não abra `index.html` por `file://`,
pois os templates usam `fetch`. Os tokens ficam no `localStorage`; se expirarem, faça login novamente.

## Alternativa: perfil fora com H2

Com variáveis JWT definidas, dentro de backend:

```powershell
.\mvnw.cmd spring-boot:run "-Dspring-boot.run.profiles=fora"
```

Usa `jdbc:h2:mem:salgados_lucia;DB_CLOSE_DELAY=-1;MODE=MySQL`, usuário sa e senha vazia. Hibernate cria/remove as tabelas; dados são temporários e Flyway desabilitado. É necessário criar os perfis ADMIN/FUNCIONARIO e provisionar o administrador **na mesma instância H2 da aplicação**, via conexão interna/depurador; uma conexão de outro processo não acessa automaticamente esse banco em memória.

O console está habilitado em /api/salgados-da-lucia-kojima/h2-console na configuração H2, mas SecurityConfig não libera a rota nem os frames; não é um caminho de bootstrap garantido na versão atual. Para um primeiro acesso reproduzível sem ajustes de código, usar o perfil MySQL acima.

## Testes e solução de problemas

```powershell
cd backend
.\mvnw.cmd test
```

Ver [resultado da suíte e limites da verificação](09-testes-e-rastreabilidade.md). Falha de conexão MySQL: conferir serviço, porta, credenciais e privilégios. Placeholder JWT não resolvido: definir as duas variáveis no processo da API. 403 em operação administrativa: conferir ADMIN em usuarios_perfis. Erro de templates ou API: servir o frontend por HTTP com o proxy Nginx configurado. Token expirado: fazer login novamente; o front não renova automaticamente.


**Evidências:** [application.yaml](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/application.yaml), [application-fora.yaml](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/application-fora.yaml), [TokenService.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/autenticacao/TokenService.java), [api.js](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/frontend/js/api.js), [SecurityConfig.java](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/java/br/com/salgadosdalucia/api/security/SecurityConfig.java).
