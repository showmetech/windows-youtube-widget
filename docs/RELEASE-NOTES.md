# SMT Video Widget 1.9.3

Nome atualizado por aprovação do titular, preservando identidade do pacote, dados e conexão do navegador. Atalhos antigos próprios são substituídos pelos novos. Remove a DLL legada de diagnóstico identificada na atualização anterior.

Nova submissão da Microsoft Store depende da revisão do nome e da capacidade unvirtualizedResources. Publicação ainda não aprovada. Windows 10 build 19041+ e Windows 11; x64, x86 e ARM64. Execução física ARM64/Windows 10 separado ainda não validada.

---
# 1.9.2

- Usa seletores de tema e opacidade em configurações estreitas ou com texto ampliado, mantendo rótulos legíveis e foco visível.
- Aplica switches às preferências de efeito imediato, incluindo o popup da extensão 1.7.1, sem novas permissões.
- Amplia a regressão das quatro páginas para 320 px e valida os seletores compactos.
- Evita reter árvores de configurações já fechadas no cache de escala de texto.

# 1.9.1

- Preserva o viewport mínimo de 200 × 200 px exigido pelo YouTube em telas estreitas; o player oficial mantém a proporção do vídeo com barras quando necessário.
- Adiciona regressão para o tamanho mínimo, além das verificações de encaixe e sobreposição.

# 1.9.0

- Adapta o tamanho do player ao espaço útil mantendo 16:9; reorganiza controles quando a largura é insuficiente.
- Configurações com navegação superior compacta em janelas estreitas, legendas legíveis e transição curta que respeita movimento reduzido.
- Destaca a ação Reproduzir, preservando transporte centralizado, pin, opacidade e identidade de bandeja.
- Simplifica o popup da extensão, com temas do sistema, foco visível e detalhes de privacidade recolhíveis; extensão 1.7.0, sem novas permissões.
- Alinha nomes visíveis a SMT YouTube Widget, preservando identidades técnicas e caminhos de atualização.
- A publicação na Microsoft Store continua sujeita ao relatório e à certificação; este release não representa aprovação.

# 1.8.4

- Remove metadados de depuração dos binários de produção e bloqueia pacotes que contenham caminhos de perfil nos executáveis e DLLs do aplicativo.
- Mantém o bundle de x86, x64 e ARM64, isolamento por usuário e sessão, startup preservado e proteção contra dados locais na distribuição.

# 1.8.3

- Consolida a distribuição para Microsoft Store em um bundle de x86, x64 e ARM64, com identidade oficial e versão única para o conteúdo final.
- Inclui o isolamento por usuário e sessão, a proteção contra dados privados nos pacotes e a preservação da escolha de startup da versão 1.8.2.

# 1.8.2

- Associa os pacotes MSIX à identidade oficial Showmetech.YouTubeWidget, reservada no Microsoft Partner Center.
- Isola a conexão local de recomendações por usuário e sessão do Windows, evitando conflitos em computadores compartilhados.
- Bloqueia pacotes que contenham perfis de navegador, preferências locais, logs, arquivos de teste ou marcadores de credenciais.
- Mantém a escolha de inicialização automática do usuário durante atualizações; novas instalações começam com startup ativado.
- A publicação inicial na Microsoft Store permanece sujeita à submissão e certificação; preserva as funções da versão 1.8.1.

# 1.8.1

- Recolhe o widget em clique fora quando o pin estiver desmarcado, incluindo cliques na área de trabalho que não alteram o foco.
- Cliques dentro do vídeo, nas configurações e no menu continuam disponíveis; operações de carregamento não impedem o recolhimento por clique externo.

# 1.8.0

- Aplica a linguagem Fluent 2 ao tema WPF: superfícies, tipografia, cartões, controles e estados de interação.
- Melhora foco de teclado e contraste do texto sobre a cor de destaque.
- Preserva player compacto, temas claro/escuro/sistema, opacidade padrão de 100% e configurações sem rolagem.

# 1.7.8

- Atualizador remove a própria pasta temporária em finally, inclusive após falhas.
- Instalador remove ícones versionados obsoletos e relatórios de diagnóstico conhecidos antes de copiar a versão nova.
- Preserva dados do usuário, extensões, manifestos ativos e arquivos não reconhecidos.

# 1.7.6

- Configurações reorganizadas em Geral, Aparência, Reprodução e Biblioteca, com ícones e textos essenciais.
- Janela ajustada à área útil do monitor, independente do tamanho do player e sem rolagem de página.
- Fila e favoritos paginados para manter todos os itens acessíveis sem barras de rolagem.
- Mantém a opacidade padrão em 100% e as preferências existentes.

# 1.7.5

- A opção padrão de aparência agora é Opaco · 100%, no widget e nas configurações.
- Mantém as opções de transparência suave e intensa para escolha manual.
- Verifica opacidade total nos temas claro, escuro e do sistema.

# 1.7.4

- Remove o cabeçalho do widget: o vídeo começa no topo, sem o nome YouTube.
- Agrupa configurações, fixar e tamanho à esquerda da base; reprodução centralizada; som e recolher à direita.
- Reduz a altura e verifica alinhamento sem sobreposição nos dois tamanhos e com escala de texto de até 200%.
- Mantém avisos de reprodução em uma linha temporária, sem título permanente.

YouTube Widget 1.7.3

- Play now requests an explicit playback state, waits for actual video progress, and retries a missed command up to three times. Requests during player loading wait for readiness instead of silently doing nothing.
- Hiding, changing videos, or an error cancels pending playback, preventing delayed playback after closing the widget. Playback failures produce visible feedback.
- Allows only media autoplay requests from the embedded app/YouTube origins, without saving permissions in the profile. Other permission kinds remain denied.
- Added real unmuted playback checks and a lost-first-command fault-injection regression. Native mouse retesting was interrupted by Windows access denial; simulated failure coverage does not prove its underlying cause.

- Restores the app-folder native-host registration for unpackaged Windows installations after a reproduced Chrome "host not found" failure. Paused and playing transfers were verified against Chrome; the page pauses before the widget starts.
- MSIX keeps its declared shared AppData registration; Microsoft Store certification is still pending.

- Handles GitHub checksum downloads correctly when PowerShell returns binary response content. Installer hashes are always verified before execution.

- Self-contained x64, x86 and ARM64 distributions, with the official Microsoft WebView2 runtime included.
- Matching application/tray/desktop icons and startup in the notification area.
- Refreshes Chrome/Edge native-host registration on first launch and after updates.
- MSIX packaging uses Windows startup tasks and declares the native-host interoperability it requires.
- Repeatable build, test, GitHub release and gated Microsoft Store submission workflow.

Microsoft Store publication is blocked while the existing Showmetech company account is under Microsoft business verification. store-submission.json reports the actual state; a GitHub release does not imply Microsoft certification.

Chrome recommendations/handoff require the companion extension and the user's own signed-in YouTube session. Private videos, age/region restrictions, videos that disallow embedding and Windows S mode are not supported by this embedded player.

The GitHub EXE installer is not Authenticode-signed. Store MSIX packages require the exact existing Partner Center product identity and Microsoft certification.





