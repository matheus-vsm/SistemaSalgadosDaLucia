> Revisão de 04/11/2026, baseada no código [d839002](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/commit/d83900216befc41039b6525fe7bcd46f623bec1d). Status descrevem o código revisado; itens futuros continuam previstos.

## Backend

| Tecnologia | Uso atual |
|---|---|
| Java 21 | Linguagem e nível de compilação |
| Spring Boot 3.5.15 | Aplicação, Web MVC e DevTools |
| Spring Data JPA / Hibernate | Persistência e repositórios |
| Spring Security / BCrypt | Autenticação, autorização por método e hash de senhas |
| Auth0 java-jwt 4.5.2 | Tokens JWT |
| Bean Validation / Lombok | Validação de DTOs e geração de código Java |
| Flyway | Migrações MySQL V1–V14 |
| Springdoc OpenAPI 2.8.17 | Especificação e Swagger UI |

## Banco de Dados

MySQL no perfil padrão; H2 em memória no perfil fora, com Hibernate create-drop e Flyway desabilitado. O perfil test tem configuração H2, mas os testes de serviço atuais usam mocks e não comprovam compatibilidade de migrações ou consultas reais.

## Frontend

HTML5, CSS3 e JavaScript puro. Fetch API para JSON e templates; localStorage para tokens; ViaCEP para consulta de endereço. Não há dependência de Angular/React nem build npm no projeto atual. As referências antigas a esses frameworks não representam a implementação; eventual adoção futura depende de decisão posterior.

## Ferramentas

Maven Wrapper com Maven 3.9.12; Git/GitHub para versionamento; [GitHub Projects](https://github.com/users/matheus-vsm/projects/3) para acompanhamento das tarefas. IntelliJ IDEA e Cursor são ferramentas citadas no histórico do projeto, não requisitos de execução. Spring Boot Test, JUnit Jupiter, Mockito e Spring Security Test estão nas dependências de teste; a suíte atual cobre serviços com mocks.

## Arquitetura

Backend organizado por funcionalidade (cliente, salgado, estoque, pedido, compra, usuario, perfil, autenticacao, enums), com controllers, services, repositories, entidades, DTOs e mappers. Há infraestrutura compartilhada de segurança, endereços, exceções e configuração.

```mermaid
flowchart LR
    Browser[HTML CSS JavaScript] -->|JSON e Bearer JWT| API[Controllers e Spring Security]
    API --> Services[Services e regras]
    Services --> Repo[Spring Data JPA]
    Repo --> MySQL[(MySQL)]
    Flyway[Flyway V1 a V14] --> MySQL
    Browser --> ViaCEP[ViaCEP]
```

O menu carrega HTML/CSS/JS dos módulos sem recarregar toda a página. Scripts carregados são reutilizados e o evento pagina:carregada inicializa cada módulo. Cards e modais usam templates; o modal compartilhado fecha pelo botão, fundo ou Esc. Há prévias de valores em formato brasileiro e ajustes de CSS para telas menores, sem homologação completa de acessibilidade/responsividade nesta revisão.

## Estratégia de Deploy

| Componente | Proposta existente | Status |
|---|---|---|
| Backend Spring Boot | Railway | Em avaliação |
| Frontend estático | Railway | Em avaliação |
| MySQL | Railway | Em avaliação |
| Containerização | Docker | Em avaliação |

Nenhum deploy, container ou pipeline de publicação foi comprovado pelos arquivos do repositório. As propostas são preservadas e devem priorizar simplicidade e baixo custo; não representam infraestrutura já disponível.


**Evidências:** [pom.xml](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/pom.xml), [maven-wrapper.properties](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/.mvn/wrapper/maven-wrapper.properties), [app.js](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/frontend/app.js), [api.js](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/frontend/js/api.js), [application-fora.yaml](https://github.com/matheus-vsm/SistemaSalgadosDaLucia/blob/d83900216befc41039b6525fe7bcd46f623bec1d/backend/src/main/resources/application-fora.yaml).
