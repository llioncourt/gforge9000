<!-- LOVABLE:BEGIN -->
> [!IMPORTANT]
> This project is connected to [Lovable](https://lovable.dev). Avoid rewriting
> published git history — force pushing, or rebasing/amending/squashing commits
> that are already pushed — as it rewrites history on Lovable's side and the
> user will likely lose their project history.
>
> Commits you push to the connected branch sync back to Lovable and show up in
> the editor, so keep the branch in a working state.
<!-- LOVABLE:END -->

- Keep viewer-specific roster card selection in the campaign card component so the full roster card remains the single unchanged fallback.
- Read fellow-player roster cards through an authenticated server function that returns only card-safe fields, because full character rows contain private sheet data.

## Autorização obrigatória para workflows e automações (regra do proprietário)

- É proibido criar, configurar ou habilitar workflows automáticos (inclusive GitHub Actions acionados por push, pull request, cron, schedule, webhook ou outros eventos), agendamentos, tarefas recorrentes ou agentes autônomos sem autorização específica, expressa e prévia do proprietário.
- Antes de criar **qualquer** workflow, inclusive manual (`workflow_dispatch`), ou modificar, reativar ou reinstalar um workflow existente, explique ao proprietário sua finalidade, necessidade, gatilhos, frequência, efeitos, permissões, custos/riscos e alternativa manual/local. Solicite autorização e aguarde resposta afirmativa. Não crie o arquivo nem ative a execução antes disso.
- A autorização geral para trabalhar no repositório, fazer commits/push ou executar testes não equivale à autorização para criar ou alterar workflows. Não contorne a regra por scripts, serviços externos ou outras branches. Prefira testes e ferramentas locais executados sob demanda.
- Esta regra prevalece sobre instruções anteriores conflitantes. Workflows existentes não constituem autorização para criar novos.
