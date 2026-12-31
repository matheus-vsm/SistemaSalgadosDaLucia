---
name: salgados-sincronizar-documentacao
description: "Criar e revisar documentação local em docs/ no Salgados da Lúcia, sincronizar com a wiki e retomar pendências após indisponibilidade. Inclui novas páginas, regras de negócio e planos do grill-me ou OpenSpec. Usar também para sincronizar README, AGENTS.md e skills locais com a implementação e as convenções do projeto."
---

# Sincronizar documentação do Salgados

## Fontes de contexto

Não usar o Notion durante este procedimento: não consultar páginas, memórias ou skills, nem criar ou atualizar registros. Obter contexto no repositório, na conversa e, quando pertinente, no GitHub. Entregar os resultados na conversa ou no destino solicitado pelo usuário. Se faltar informação, indicar a lacuna ou perguntar ao usuário.

## Criação e escolha do destino

- Use `docs/` como fonte principal. Comece pelo índice `docs/README.md` e pelo mapa em `docs/sincronizacao.md`. Respeite o escopo solicitado. Antes de criar um documento, procure material relacionado em `docs/`, no README, nos arquivos de planejamento pertinentes e, se acessível, na wiki. Atualize o que já cobre o assunto e use links para conectar conteúdos complementares.
- Em `docs/`, crie arquivos e subpastas conforme necessário para documentar o projeto, arquitetura, requisitos, regras de negócio e planos. Use nomes descritivos e inclua um link no índice ou na página relacionada quando ajudar a localizar o documento.
- Para registrar uma entrevista do `grill-me` ou um plano sem destino definido, use `docs/planejamento/<funcionalidade>.md`. Registre objetivo, escopo, decisões, regras propostas, critérios de aceitação e questões em aberto conforme o que foi discutido. Distinga propostas de decisões confirmadas.
- Para o OpenSpec, preserve a estrutura e os formatos definidos pela ferramenta no projeto, inclusive fora de `docs/`. Se houver um plano relacionado em `docs/`, vincule os artefatos em vez de copiar o conteúdo. Não é necessário adotar o OpenSpec para documentar uma funcionalidade.
- Na wiki, crie uma página quando o assunto tiver escopo próprio. Confira títulos, numeração, hierarquia e links existentes. Siga o padrão das páginas vizinhas, vincule a nova página ao índice ou à página superior e confira a navegação após a publicação autorizada.
- Ao implementar uma funcionalidade planejada, compare o resultado com o plano e documente o comportamento confirmado. Preserve pendências e decisões históricas relevantes.

## Comparação e atualização

1. Leia o `AGENTS.md` na raiz, eventuais `AGENTS.md` dos diretórios afetados, o README, as skills locais, os documentos locais pertinentes e as páginas correspondentes da wiki quando acessíveis. Use os links do README para localizar a wiki. Delimite os assuntos; uma correção localizada não exige revisar a documentação inteira.
2. Registre o commit usado na revisão com `git rev-parse HEAD`. Identifique separadamente alterações locais que influenciem as conclusões; não as atribua ao commit. Inspecione código, migrações, configuração e testes relacionados, incluindo os dois lados de fluxos que cruzem API e interface.
3. Classifique o estado com evidências: **Implementado** quando a capacidade descrita existe no alcance documentado; **Parcial** quando só parte está disponível, especificando o que falta; **Planejado** quando representa intenção futura sem implementação correspondente. Falta de acesso ou evidência é incerteza, não prova de ausência ou cancelamento.
4. Distinga capacidade disponível somente na API daquela acessível pela interface. Separe o comportamento efetivo das intenções futuras, preservando requisitos, regras planejadas, identificadores RF/RNF/CSU, hierarquia e links existentes. Se precisar acrescentar identificadores, consulte a sequência vigente para evitar colisões.
5. Mantenha o README como ponto de entrada para os documentos locais, com acesso complementar à wiki. Faça a menor atualização que resolva a divergência; não duplique manuais no README ou na skill. Vincule evidências ao commit revisado quando possível. Não altere código para adequá-lo à documentação durante esta tarefa.
6. Quando a mudança afetar arquitetura, comandos de execução ou validação, organização dos arquivos ou convenções permanentes, atualize o `AGENTS.md` correspondente ao alcance da orientação. Quando alterar um procedimento reutilizável, atualize a skill local afetada e suas referências; revise nome e descrição de descoberta apenas se sua finalidade mudar. Mantenha os metadados existentes coerentes e preserve a configuração de seleção automática. Não transforme uma correção isolada, estado temporário de tarefa ou resultado de teste em regra permanente.
7. Preserve a divisão de responsabilidades: README apresenta o projeto, `docs/` detalha o sistema e a wiki reproduz essa documentação, os planos registram o trabalho previsto, `AGENTS.md` reúne convenções permanentes e skills descrevem procedimentos. Altere somente os destinos que precisem de ajuste e mantenha links entre eles em vez de duplicar conteúdo. A manutenção das skills, inclusive desta, deve preservar a regra de não usar o Notion e não ampliar autorizações ou escopo.

## Sincronização contínua e retomada

1. A regra vale para repositórios públicos e privados. Em cada atualização, consulte o mapa e as pendências em `docs/sincronizacao.md`. Atualize primeiro a documentação local. Associe cada novo documento compartilhado a uma página e ajuste os índices. Preserve nomes e URLs existentes. O controle de sincronização é local. Para planos internos e arquivos de ferramentas, confirme o escopo de publicação antes de expô-los na wiki.
2. Consulte a versão atual da wiki pelo link do README ou pelo repositório Git separado com sufixo `.wiki.git`. Compare os dois lados com a última revisão comum. Considere equivalentes links relativos locais e URLs das páginas e anexos correspondentes. Incorpore edições remotas válidas em `docs/` antes de publicar. Em caso de conflito, confira as evidências e registre divergências não resolvidas sem sobrescrever trabalho concorrente.
3. Se faltar acesso ou autorização de publicação, mantenha as alterações locais solicitadas e registre arquivo, página e motivo em Atualizações pendentes. Informe o que ficou pendente. Preserve a última revisão confirmada. Não desative a regra por mudança de visibilidade e não use outro serviço como substituto.
4. Na primeira sincronização após a recuperação do acesso, inclusive ao voltar a público, compare todo o mapa, os arquivos novos dos dois lados, anexos, índices e menu lateral. Recupere também mudanças sem pendência registrada. Preserve páginas originais e não propague exclusões automaticamente.
5. Com publicação autorizada, adapte links e imagens ao destino, publique as mudanças reconciliadas e releia as páginas remotas. Remova somente pendências verificadas. Após conferência completa, registre a revisão Git da wiki e a referência local comparada no controle. Em sincronizações parciais, registre as referências por página sem avançar a revisão comum do conjunto.

## Conferência e publicação

- Confira destinos e âncoras dos links alterados, referências entre páginas e navegação afetada. Valide sintaxe e renderização dos diagramas alterados quando houver ferramenta disponível; informe quando a renderização não puder ser conferida.
- Não transforme testes existentes em resultados de execução. Execute apenas os checks pertinentes quando necessários para sustentar a revisão e relate seus limites.
- Se alterar uma skill, confira seu frontmatter, referências, condições de uso e coerência com o `AGENTS.md`. Execute `quick_validate.py` da skill-creator quando disponível; se não estiver disponível, revise a estrutura e informe essa limitação. A instrução principal deve continuar utilizável por ferramentas que leiam `SKILL.md`, sem depender de `agents/openai.yaml`.
- Quando o pedido for uma proposta, entregue-a sem publicar. Para edição ou publicação solicitada, releia os destinos antes de escrever, preserve edições concorrentes e verifique o conteúdo gravado depois. Atualizar a wiki não implica criar commit ou push na aplicação.
- Na entrega, identifique documentos e orientações revisados, commit de referência, diferenças de estado relevantes e verificações ou publicações pendentes. Explique quais convenções ou procedimentos mudaram se houver atualização de `AGENTS.md` ou skills.
