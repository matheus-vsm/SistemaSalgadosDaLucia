---
name: salgados-atualizar-card-pr
description: "Revisar o escopo de cards e preencher metadados no GitHub Projects e preparar títulos e descrições de PRs do Sistema Salgados da Lúcia a partir de tarefas, branches e commits. Usar para redação ou atualização solicitada de cards e PRs."
---

# Atualizar cards e PRs do Salgados

## Fontes de contexto

Não usar o Notion durante este procedimento: não consultar páginas, memórias ou skills, nem criar ou atualizar registros. Obter contexto no repositório, na conversa e, quando pertinente, no GitHub. Entregar os resultados na conversa ou no destino solicitado pelo usuário. Se faltar informação, indicar a lacuna ou perguntar ao usuário.

## Análise do escopo

Ao propor ou criar uma branch de trabalho, nunca use `codex/`. Use os prefixos principais conforme a finalidade: `feature/` (funcionalidade ou capacidade nova), `bugfix/` (correção), `hotfix/` (correção urgente em produção), `docs/` (documentação), `refactor/` (refatoração), `test/` (testes) ou `chore/` (manutenção). Complete com uma descrição curta em minúsculas separada por hífens. Esta convenção não autoriza criar ou renomear branches durante um pedido apenas de redação.

1. Leia o `AGENTS.md` na raiz e a tarefa ou PR existente, quando fornecidos. Identifique branch de trabalho, base e período solicitado. Prefira a base declarada no PR; na ausência de PR, confirme a branch de destino pelo contexto e referências Git. Se permanecer ambígua, esclareça antes de atribuir mudanças ao trabalho.
2. Examine commits e o diff a partir do ancestral comum com a base, incluindo arquivos pertinentes para entender o comportamento final. Um título de commit isolado não comprova a entrega. Respeite filtros de data pedidos e diferencie alterações locais não commitadas das alterações da branch.
3. Separe objetivos principais, ajustes incidentais e pendências. Use correções explícitas do usuário para decidir o escopo. Uma correção incidental pode constar como observação no PR sem se tornar objetivo ou critério de aceite do card.

## Status inicial de novas tarefas

Ao receber um pedido para criar uma tarefa/card, identifique se o trabalho ainda será iniciado, já está em andamento ou já foi implementado. Use as informações explícitas da conversa e confira o código, as alterações locais, os commits e os PRs pertinentes; a ausência de um card ou de um PR não comprova que o trabalho não começou.

- Trabalho ainda não iniciado: crie a tarefa com status **Ready**.
- Trabalho já iniciado, parcialmente implementado ou já implementado: crie a tarefa mesmo assim e configure pelo menos **In Progress**. Use uma etapa posterior do fluxo apenas quando houver evidências e os critérios dessa etapa estiverem satisfeitos; código implementado, isoladamente, não comprova conclusão do fluxo.
- Se as evidências não permitirem distinguir os casos, esclareça o estado com o usuário antes de definir o status; não presuma **Ready** só porque a tarefa está sendo criada agora.

Na criação autorizada, configurar esse status inicial faz parte da criação do card. Consulte as opções existentes do campo Status no Project de destino e use **Ready**, **In Progress** ou seus equivalentes no fluxo, sem criar opções ou alterar o esquema. Se faltar acesso ou não houver uma opção equivalente identificável, informe o status pretendido e a pendência. Depois da criação, confira o status efetivamente salvo no item do Project; mencionar o status no corpo da issue não substitui configurar o campo.

Em pedidos apenas de redação ou de prompt para outro agente, indique o status inicial recomendado e a evidência que justifica a escolha, sem realizar escritas externas. Esta regra se aplica à criação de novas tarefas; preserve o status de cards existentes em pedidos apenas de reescrita, salvo solicitação explícita de mudança.

## Redação

Consulte [modelos de card e PR](references/modelos.md) para a estrutura. Adapte ao conteúdo existente e ao pedido:

- Card: descreva o trabalho a realizar com Objetivo, Requisitos e Critérios de aceite. Use requisitos no nível do resultado esperado; não transforme cada seletor, campo reposicionado ou detalhe já implementado em requisito. Nomeie entidades específicas quando a diferença entre elas for relevante para o escopo.
- PR: descreva o comportamento entregue e a razão das mudanças, com validações reais e limitações. Identifique correções complementares sem confundi-las com os objetivos principais.
- Use o [GitHub Projects](https://github.com/users/matheus-vsm/projects/3) para acompanhar as tarefas. Preserve identificadores, vínculos com issues e PRs, hierarquia, metadados e histórico relevante dos cards migrados e novos. Não altere status ou relações apenas por reescrever título e descrição. Para os demais campos, aplique as regras abaixo sem remover valores existentes.
- Não atribua resultados antigos de testes à revisão atual. Se citar evidência de uma execução anterior, identifique sua origem e não a apresente como execução própria.

## Preenchimento dos campos

Nas criações e atualizações autorizadas, consulte os campos, valores atuais e opções disponíveis na origem e no item vinculado do [Project do Salgados](https://github.com/users/matheus-vsm/projects/3). Use a integração do GitHub e, se ela não expuser algum campo, confira pela interface do GitHub ou pela CLI autenticada quando disponível. Preencha os campos aplicáveis em branco e preserve os já definidos, salvo correção solicitada. Não crie campos, opções ou vínculos para completar o cadastro.

| Campo | Como preencher |
| --- | --- |
| Assignees e Labels | Na issue ou no PR, inclua `matheus-vsm` e as classificações existentes pertinentes, conforme as regras abaixo. |
| Type | Use o tipo da issue que corresponde ao objetivo principal, como Feature, Bug ou Task, se disponível. Se o quadro tiver um campo próprio de tipo, confira suas opções separadamente. Não aplique o tipo nativo de issue a PRs. |
| Start date | Use a data de início informada ou registrada. Na ausência dela, aceite como referência a primeira evidência de execução específica da tarefa, como o primeiro commit pertinente. Informe a origem da estimativa. Para trabalho ainda não iniciado, só preencha se houver início planejado explícito. |
| Target date e demais datas | Use prazos e marcos confirmados. Não deduza entrega ou conclusão da abertura do PR. |
| Status | Aplique a regra de novas tarefas acima. Preserve o status de itens existentes em atualizações de texto ou metadados. |
| Priority, Size, Estimate, Iteration, Milestone e outros campos | Use apenas valores sustentados pelo planejamento, por decisão explícita ou por critérios documentados do projeto. Respeite o formato e as opções de cada campo. |

Após salvar, releia a origem e o item do Project. Confira cada valor e informe campos aplicáveis pendentes por falta de evidência, opção ou permissão. Diferencie campos indisponíveis de campos verificados em branco. Em propostas sem publicação, indique os valores sugeridos e as pendências.

## Entrega e edição externa

Quando o pedido for gerar texto, entregue título e descrição na conversa. Edite ou publique no GitHub apenas quando solicitado; criar PR, fazer merge e atualizar o card são ações distintas.

Nas criações e atualizações solicitadas de issues/cards e PRs, sempre inclua o usuário `matheus-vsm` em **Assignees** e preencha **Labels** conforme o tipo e a área do trabalho. Isso significa atribuir responsabilidade, não assinar commits nem solicitar revisão. Consulte as labels disponíveis e o padrão dos itens semelhantes; use nomes existentes e pertinentes, sem inventar classificações ou criar labels automaticamente. Preserve os responsáveis e labels atuais ao acrescentar valores, preferindo operações aditivas. Se a ferramenta substituir o conjunto inteiro, releia o item antes e envie a união dos valores.

Para cards de Projects vinculados a issues ou PRs, aplique e confira Assignees e Labels na issue ou PR de origem. Se o card for um rascunho sem esses campos, informe a limitação; não converta seu tipo sem autorização. Se não houver acesso aos campos ou label adequada, informe a pendência em vez de considerar a tarefa completamente configurada. Não altere itens fora do pedido nem tente atribuir responsabilidade a comentários, branches ou outros objetos sem Assignees/Labels.

Em pedidos apenas de redação ou de prompt para outro agente, inclua `matheus-vsm` como responsável e a orientação para selecionar labels existentes pertinentes, sem realizar escritas externas.

Antes de uma edição autorizada, releia o conteúdo vigente e preserve alterações concorrentes. Depois, confira título, corpo, vínculos, inclusão de `matheus-vsm` em Assignees e Labels preenchidas adequadamente. Se faltar acesso, entregue os textos e diga o que não foi publicado. Evite repetir uma escrita sem conferir o estado após uma resposta incerta.
