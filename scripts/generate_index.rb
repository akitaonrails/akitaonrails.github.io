#!/usr/bin/env ruby
# frozen_string_literal: true

require 'yaml'
require 'date'
require 'cgi'

CONTENT_DIR = 'content'
INDEX_FILE = "#{CONTENT_DIR}/_index.md"
INDEX_FILE_EN = "#{CONTENT_DIR}/_index.en.md"
ARCHIVES_DIR = "#{CONTENT_DIR}/archives"
ARCHIVES_FILE = "#{ARCHIVES_DIR}/_index.md"
ARCHIVES_FILE_EN = "#{ARCHIVES_DIR}/_index.en.md"
AKITANDO_DIR = "#{CONTENT_DIR}/akitando"
AKITANDO_FILE = "#{AKITANDO_DIR}/_index.md"
OFF_TOPIC_DIR = "#{CONTENT_DIR}/off-topic"
OFF_TOPIC_FILE = "#{OFF_TOPIC_DIR}/_index.md"
OFF_TOPIC_FILE_EN = "#{OFF_TOPIC_DIR}/_index.en.md"
FRONTMATTER_DELIMITER = '---'
TAG_TAXONOMY = YAML.safe_load_file('data/tag_taxonomy.yml')
ALLOWED_TAGS = {
  pt: TAG_TAXONOMY.fetch('tags').values.map { |values| values.fetch('pt') } +
      TAG_TAXONOMY.fetch('event_series').keys +
      TAG_TAXONOMY.fetch('special_tags').values.map { |values| values.fetch('pt') },
  en: TAG_TAXONOMY.fetch('tags').values.map { |values| values.fetch('en') } +
      TAG_TAXONOMY.fetch('event_series').keys +
      TAG_TAXONOMY.fetch('special_tags').values.map { |values| values.fetch('en') }
}.transform_values(&:freeze).freeze

FEATURED_POSTS = [
  ['2026-12-20', 'Minha Retrospectiva 2026: IA como se não houvesse amanhã', '/2026/12/20/minha-retrospectiva-2026-ia-como-se-nao-houvesse-amanha/'],
  ['2026-12-20', 'Frank Mega, de Ruby on Rails a Rust/Topcoat: Lições Aprendidas', '/2026/12/20/frank-mega-de-ruby-on-rails-a-rust-topcoat-licoes-aprendidas/'],
  ['2026-12-19', 'Muse Glimmer 1.5: o novo topo dos Open Weight locais', '/2026/12/19/muse-glimmer-1-5-o-novo-topo-dos-open-weight-locais/'],
  ['2026-12-15', 'Orchestrando com Claude/GPT e delegando pra Qwen 4 35bi: Vale a pena?', '/2026/12/15/orchestrando-com-claude-gpt-e-delegando-pra-qwen-4-35bi-vale-a-pena/'],
  ['2026-12-10', 'Reescrevi meu Frank Mega, de Rails pra Rust/Topcoat', '/2026/12/10/reescrevi-meu-frank-mega-de-rails-pra-rust-topcoat/'],
  ['2026-12-09', 'Frank Media Generation: Fiz um mini-Nano Banana self-hosted', '/2026/12/09/frank-media-generation-fiz-um-mini-nano-banana-self-hosted/'],
  ['2026-12-07', 'Tentando usar Qwen 4 35Bi num projeto de engenharia reversa com REA', '/2026/12/07/tentando-usar-qwen-4-35bi-num-projeto-de-engenharia-reversa-com-rea/'],
  ['2026-12-07', 'Como Dario ameaça o mundo pra conseguir seu controle', '/2026/12/07/como-dario-ameaca-o-mundo-pra-conseguir-seu-controle/'],
  ['2026-12-04', 'LLM Open Source Benchmark: Qwen 4 35B, o novo campeão', '/2026/12/04/llm-open-source-benchmark-qwen-4-35b-o-novo-campeao/'],
  ['2026-12-03', 'Checando segurança de seus web apps com ARTEX', '/2026/12/03/checando-seguranca-de-seus-web-apps-com-artex/'],
  ['2026-12-01', 'Como fazer recomp de jogos com REA?', '/2026/12/01/como-fazer-recomp-de-jogos-com-rea/'],
  ['2026-11-27', 'Novo competidor do Qwen 3.8 27bi: Inkling 2 Mini', '/2026/11/27/novo-competidor-do-qwen-3-8-27bi-inkling-2-mini/'],
  ['2026-11-25', 'Por que eu não gosto do Jensen Huang', '/2026/11/25/por-que-eu-nao-gosto-do-jensen-huang/'],
  ['2026-11-20', 'LLM Benchmark v5: Quanto Custa ser Competente o Suficiente?', '/2026/11/20/llm-benchmark-v5-quanto-custa-ser-competente-o-suficiente/'],
  ['2026-11-06', 'Adicionando segurança de verdade nos seus apps GUI de Linux vibecoded', '/2026/11/06/adicionando-seguranca-de-verdade-nos-seus-apps-gui-linux-vibecoded/'],
  ['2026-11-02', 'Criando um framework para IA com IA: REA Launcher SDK', '/2026/11/02/criando-um-framework-para-ia-com-ia-rea-launcher-sdk/'],
  ['2026-10-28', 'LLM Benchmark v4: Gemini 4 Argon, GPT Sol 6.1 Terra, Kimi K3.1 Pro, Claude Sonnet 5.5', '/2026/10/28/llm-benchmark-v4-gemini-4-argon-gpt-sol-6-1-terra-kimi-k3-1-pro-claude-sonnet-5-5/'],
  ['2026-10-27', 'LLM Benchmark: Quais as melhores LLMs open source pra hardware caseiro?', '/2026/10/27/llm-benchmark-melhores-llms-open-source-hardware-caseiro/'],
  ['2026-10-27', 'LLM Benchmark para Contadores e Advogados (Experimental - LLMs Open Source)', '/2026/10/27/llm-benchmark-para-contadores-e-advogados-experimental/'],
  ['2026-10-22', 'LLM Benchmark v4: o veredito de open source (até out/2026)', '/2026/10/22/llm-benchmark-v4-o-veredito-de-open-source-ate-out-2026/'],
  ['2026-10-16', 'Estamos no Futuro: Carros voam e não temos mais que fazer HTML/CSS', '/2026/10/16/estamos-no-futuro-carros-voam-e-nao-temos-mais-que-fazer-html-css/'],
  ['2026-10-14', 'Treinei meu próprio modelo de IA (Spoiler: é só pra estudo)', '/2026/10/14/treinei-meu-proprio-modelo-de-ia-spoiler-e-so-pra-estudo/'],
  ['2026-10-13', 'Auto-publiquei meu próprio Livro/e-book: Competente o Suficiente', '/2026/10/13/auto-publiquei-meu-proprio-livro-ebook-competente-o-suficiente/'],
  ['2026-10-13', 'Engenharia Reversa com IA: a Adobe morreu?', '/2026/10/13/engenharia-reversa-com-ia-a-adobe-morreu/'],
  ['2026-10-12', 'LLMs + Agentes = competente o suficiente', '/2026/10/12/llms-agentes-competente-o-suficiente/'],
  ['2026-09-28', 'Os Limites das LLMs: Boas em reproduzir o que existe. Caras pro que não existe', '/2026/09/28/llms-sao-boas-em-reproduzir-o-que-existe-e-coisas-novas/'],
  ['2026-09-22', 'Cuidado! Pseudo-Techcrunch tentou me pegar em golpe! E Calendly é uma MERDA', '/2026/09/22/pseudo-techcrunch-tentou-me-pegar-em-golpe-calendly-e-uma-merda/'],
  ['2026-09-22', 'Parem de inventar desculpas e façam mais deploy! Com a IA, a premissa mudou. Entendam.', '/2026/09/22/parem-de-inventar-desculpas-e-facam-mais-deploy-a-premissa-mudou/'],
  ['2026-09-17', 'A IA desmascarou a histeria das mudanças climáticas', '/2026/09/17/ia-desmascarou-histeria-mudancas-climaticas/'],
  ['2026-09-17', 'Falando um pouco sobre minhas Skills de IA', '/2026/09/17/falando-um-pouco-sobre-minhas-skills-de-ia/'],
  ['2026-09-09', 'Você é um idiota se acredita nas propagandas enganosas da OpenAI, Anthropic, NVIDIA. Entenda', '/2026/09/09/propagandas-enganosas-da-openai-anthropic-nvidia/'],
  ['2026-09-07', 'Desafio pra IA: converter ROMs de NES pra Master System/SMS', '/2026/09/07/desafio-pra-ia-converter-roms-de-nes-pra-master-system-sms/'],
  ['2026-09-02', 'AI-MEMORY 2.0 - o melhor sistema de memória para agentes e times', '/2026/09/02/ai-memory-2-0-melhor-sistema-memoria-agentes-e-times/'],
  ['2026-08-18', 'Hot take: Harness, Loop Engineering, Graph Engineering são Bullshit', '/2026/08/18/hot-take-harness-loop-engineering-graph-engineering-sao-bullshit/'],
  ['2026-07-12', 'Notícias Quânticas: Majorana 2 e entendendo Shor', '/2026/07/12/noticias-quanticas-majorana-2-e-entendendo-shor/'],
  ['2026-07-12', 'Usando IA pra resolver meus probleminhas do dia-a-dia', '/2026/07/12/usando-ia-pra-resolver-meus-probleminhas-do-dia-a-dia/'],
  ['2026-07-11', 'Como me precaver pros meus agentes não apagarem minhas coisas?', '/2026/07/11/como-me-precaver-pros-meus-agentes-nao-apagarem-minhas-coisas/'],
  ['2026-06-24', 'Por que LLMs vão falhar na Sua Empresa?', '/2026/06/24/por-que-llms-vao-falhar-na-sua-empresa/'],
  ['2026-06-05', 'Controvérsia de IA em contribuições de projetos de código aberto - minha opinião', '/2026/06/05/controversia-ia-contribuicoes-projetos-codigo-aberto-minha-opiniao/'],
  ['2026-05-30', 'Boas práticas de projetos de código aberto com LLM - O Mínimo', '/2026/05/30/boas-praticas-projetos-codigo-aberto-llm-o-minimo/'],
  ['2026-04-20', 'Clean Code pra Agentes de IA', '/2026/04/20/clean-code-para-agentes-de-ia/'],
  ['2026-04-11', 'VS Code é o novo Cartão Perfurado', '/2026/04/11/vs-code-e-o-novo-cartao-perfurado/'],
  ['2026-02-24', 'RANT: o Akita abriu as pernas pra IA??', '/2026/02/24/rant-o-akita-abriu-as-pernas-pra-ia/'],
  ['2026-02-16', 'Vibe Code: Do Zero à Produção em 6 DIAS | The M.Akita Chronicles', '/2026/02/16/vibe-code-do-zero-a-producao-em-6-dias-the-m-akita-chronicles/'],
  ['2026-02-08', 'RANT: IA acabou com os programadores?', '/2026/02/08/rant-ia-acabou-com-programadores/'],
  ['2025-06-18', 'AGI ou Skynet não vão chegar tão cedo', '/2025/06/18/agi-ou-skynet-nao-vai-chegar-tao-cedo/'],
  ['2025-05-02', 'RANT - LLMs são LOOT BOXES!', '/2025/05/02/rant-llms-sao-loot-boxes/']
].freeze

FEATURED_POSTS_EN = [
  ['2026-12-20', 'My 2026 Retrospective: AI Like There Was No Tomorrow', '/en/2026/12/20/my-2026-retrospective-ai-like-there-was-no-tomorrow/'],
  ['2026-12-20', 'Frank Mega, from Ruby on Rails to Rust/Topcoat: Lessons Learned', '/en/2026/12/20/frank-mega-from-ruby-on-rails-to-rust-topcoat-lessons-learned/'],
  ['2026-12-19', 'Muse Glimmer 1.5: The New King of Local Open-Weight Models', '/en/2026/12/19/muse-glimmer-1-5-the-new-king-of-local-open-weight-models/'],
  ['2026-12-15', 'Orchestrating with Claude/GPT and Delegating to Qwen 4 35B: Is It Worth It?', '/en/2026/12/15/orchestrating-with-claude-gpt-and-delegating-to-qwen-4-35b-is-it-worth-it/'],
  ['2026-12-10', 'I Rewrote My Frank Mega, from Rails to Rust/Topcoat', '/en/2026/12/10/i-rewrote-my-frank-mega-from-rails-to-rust-topcoat/'],
  ['2026-12-09', 'Frank Media Generation: I Built a Self-Hosted Mini-Nano Banana', '/en/2026/12/09/frank-media-generation-i-built-a-self-hosted-mini-nano-banana/'],
  ['2026-12-07', 'Trying to Use Qwen 4 35B on a Reverse Engineering Project with REA', '/en/2026/12/07/trying-qwen-4-35b-on-a-reverse-engineering-project-with-rea/'],
  ['2026-12-07', 'How Dario Threatens the World to Get His Control', '/en/2026/12/07/how-dario-threatens-the-world-to-get-his-control/'],
  ['2026-12-04', 'LLM Open Source Benchmark: Qwen 4 35B, the New Champion', '/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/'],
  ['2026-12-03', "Checking Your Web Apps' Security with ARTEX", '/en/2026/12/03/checking-your-web-apps-security-with-artex/'],
  ['2026-12-01', 'How to Recomp Retro Games with REA?', '/en/2026/12/01/how-to-recomp-retro-games-with-rea/'],
  ['2026-11-27', 'A New Challenger to Qwen 3.8 27B: Inkling 2 Mini', '/en/2026/11/27/a-new-challenger-to-qwen-3-8-27b-inkling-2-mini/'],
  ['2026-11-25', "Why I Don't Like Jensen Huang", '/en/2026/11/25/why-i-dont-like-jensen-huang/'],
  ['2026-11-20', 'LLM Benchmark v5: How Much Does It Cost to Be Competent Enough?', '/en/2026/11/20/llm-benchmark-v5-how-much-does-it-cost-to-be-competent-enough/'],
  ['2026-11-06', 'Adding proper security to your vibecoded Linux GUI apps', '/en/2026/11/06/adding-proper-security-to-your-vibecoded-linux-gui-apps/'],
  ['2026-11-02', 'Creating a Framework for AI with AI: REA Launcher SDK', '/en/2026/11/02/creating-a-framework-for-ai-with-ai-rea-launcher-sdk/'],
  ['2026-10-28', 'LLM Benchmark v4: Gemini 4 Argon, GPT-6.1 Sol and Terra, Kimi K3.1 Pro, Claude Sonnet 5.5', '/en/2026/10/28/llm-benchmark-v4-gemini-4-argon-gpt-6-1-sol-terra-kimi-k3-1-pro-claude-sonnet-5-5/'],
  ['2026-10-27', 'LLM Benchmark: What Are the Best Open Source LLMs for Home Hardware?', '/en/2026/10/27/llm-benchmark-best-open-source-llms-for-home-hardware/'],
  ['2026-10-27', 'LLM Benchmark for Accountants and Lawyers (Experimental - Open Source LLMs)', '/en/2026/10/27/llm-benchmark-for-accountants-and-lawyers-experimental/'],
  ['2026-10-22', 'LLM Benchmark v4: the open source verdict (as of Oct 2026)', '/en/2026/10/22/llm-benchmark-v4-the-open-source-verdict-as-of-oct-2026/'],
  ['2026-10-16', "We're Living in the Future: Cars Fly and We Don't Have to Write HTML/CSS Anymore", '/en/2026/10/16/living-in-the-future-cars-fly-no-more-html-css/'],
  ['2026-10-14', "I Trained My Own AI Model (Spoiler: It's Just for Study)", '/en/2026/10/14/i-trained-my-own-ai-model-spoiler-its-just-for-study/'],
  ['2026-10-13', 'I Self-Published My Own Book/e-book: Competent Enough', '/en/2026/10/13/i-self-published-my-own-book-ebook-competent-enough/'],
  ['2026-10-13', 'AI Reverse Engineering: Is Adobe Dead?', '/en/2026/10/13/ai-reverse-engineering-is-adobe-dead/'],
  ['2026-10-12', 'LLMs + Agents = competent enough', '/en/2026/10/12/llms-agents-competent-enough/'],
  ['2026-09-28', "The Limits of LLMs: Good at Reproducing What Exists. Expensive for What Doesn't", '/en/2026/09/28/llms-are-good-at-reproducing-what-exists-what-about-new-things/'],
  ['2026-09-22', 'Watch Out! A Pseudo-TechCrunch Tried to Scam Me! And Calendly Is SHIT', '/en/2026/09/22/pseudo-techcrunch-tried-to-scam-me-calendly-is-shit/'],
  ['2026-09-22', 'Stop Making Excuses and Ship More! With AI, the Premise Changed. Get It.', '/en/2026/09/22/stop-making-excuses-and-ship-more-the-premise-changed/'],
  ['2026-09-17', 'AI Unmasked the Climate Change Hysteria', '/en/2026/09/17/ai-unmasked-climate-hysteria/'],
  ['2026-09-17', 'Talking a Bit About My AI Skills', '/en/2026/09/17/talking-about-my-ai-skills/'],
  ['2026-09-09', "You're an Idiot if You Believe the Misleading Ads from OpenAI, Anthropic, NVIDIA. Here's Why", '/en/2026/09/09/propagandas-enganosas-da-openai-anthropic-nvidia/'],
  ['2026-09-07', 'AI Challenge: Converting NES ROMs to the Master System/SMS', '/en/2026/09/07/ai-challenge-converting-nes-roms-to-master-system-sms/'],
  ['2026-09-02', 'AI-MEMORY 2.0 - The Best Memory System for Agents and Teams', '/en/2026/09/02/ai-memory-2-0-best-memory-system-for-agents-and-teams/'],
  ['2026-08-18', 'Hot Take: Harness, Loop Engineering, Graph Engineering Are Bullshit', '/en/2026/08/18/hot-take-harness-loop-engineering-graph-engineering-are-bullshit/'],
  ['2026-07-12', 'Quantum News: Majorana 2 and Understanding Shor', '/en/2026/07/12/quantum-news-majorana-2-and-understanding-shor/'],
  ['2026-07-12', 'Using AI to Solve My Little Day-to-Day Problems', '/en/2026/07/12/using-ai-to-solve-my-little-day-to-day-problems/'],
  ['2026-07-11', 'How Do I Protect Myself From My Agents Deleting My Stuff?', '/en/2026/07/11/how-to-protect-yourself-from-agents-deleting-your-stuff/'],
  ['2026-06-24', 'Why LLMs Will Fail at Your Company', '/en/2026/06/24/why-llms-will-fail-at-your-company/'],
  ['2026-06-05', 'AI Controversy in Open Source Project Contributions - My Take', '/en/2026/06/05/ai-controversy-open-source-project-contributions-my-take/'],
  ['2026-05-30', 'Open Source Best Practices with LLMs - The Bare Minimum', '/en/2026/05/30/open-source-best-practices-llm-the-minimum/'],
  ['2026-04-20', 'Clean Code for AI Agents', '/en/2026/04/20/clean-code-for-ai-agents/'],
  ['2026-04-11', 'VS Code Is the New Punch Card', '/en/2026/04/11/vs-code-is-the-new-punch-card/'],
  ['2026-02-24', 'RANT: Did Akita Bend Over for AI??', '/en/2026/02/24/rant-akita-caved-to-ai/'],
  ['2026-02-16', 'Vibe Code: From Zero to Production in 6 DAYS | The M.Akita Chronicles', '/en/2026/02/16/vibe-code-zero-to-production-in-6-days-the-m-akita-chronicles/'],
  ['2026-02-08', 'RANT: Did AI Kill Programmers?', '/en/2026/02/08/rant-ai-killed-programmers/'],
  ['2025-06-18', "AGI or Skynet Isn't Coming Anytime Soon", '/en/2025/06/18/agi-or-skynet-isnt-coming-anytime-soon/'],
  ['2025-05-02', 'RANT - LLMs are LOOT BOXES!', '/en/2025/05/02/rant-llms-are-loot-boxes/']
].freeze

# Posts from January of last year onward appear on the main index.
# Everything older goes to the archives page.
CUTOFF_YEAR = Date.today.year - 1

def escape_markdown(text)
  text.to_s.gsub('[', '\\[').gsub(']', '\\]')
end

def escape_html(text)
  CGI.escapeHTML(text.to_s)
end

def tag_url(tag, lang: :pt)
  prefix = lang == :en ? '/en' : ''
  "#{prefix}/tags/#{CGI.escape(tag).gsub('+', '%20')}/"
end

def render_tag_links(tags, lang:, modifier:)
  links = tags.map do |tag|
    %(<a class="aor-tag-link" href="#{escape_html(tag_url(tag, lang: lang))}">##{escape_html(tag)}</a>)
  end
  return '' if links.empty?

  %(<span class="aor-post-tags aor-post-tags--#{modifier}">#{links.join}</span>)
end

def extract_frontmatter(content)
  return nil unless content.start_with?("#{FRONTMATTER_DELIMITER}\n")

  end_index = content.index("\n#{FRONTMATTER_DELIMITER}\n", 4)
  return nil unless end_index

  yaml_content = content[4..end_index]
  YAML.safe_load(yaml_content, permitted_classes: [Date, Time])
end

def parse_post(path, lang: :pt, include_drafts: false)
  content = File.read(path)
  frontmatter = extract_frontmatter(content)
  return nil unless frontmatter&.dig('title') && frontmatter&.dig('date')
  return nil if frontmatter['draft'] == true && !include_drafts

  date = DateTime.parse(frontmatter['date'].to_s)
  base_path = path.sub(%r{/index(\.en)?\.md\z}, '')
  dir_url = base_path.delete_prefix("#{CONTENT_DIR}/") # e.g. 2026/04/06/rag-esta-morto-contexto-longo

  # Honor a `slug:` frontmatter override (used by EN translations to get a
  # translated URL while keeping the original PT directory name on disk).
  if frontmatter['slug'] && !frontmatter['slug'].to_s.empty?
    slug = frontmatter['slug'].to_s
    parts = dir_url.split('/')
    parts[-1] = slug
    dir_url = parts.join('/')
  end

  url = '/' + dir_url + '/'
  url = '/en' + url if lang == :en

  has_en = File.exist?("#{base_path}/index.en.md")
  tags = Array(frontmatter['tags']).map(&:to_s)
  unknown_tags = tags - ALLOWED_TAGS.fetch(lang)
  unless unknown_tags.empty?
    raise "#{path}: unknown #{lang.to_s.upcase} tag(s): #{unknown_tags.join(', ')}. Run scripts/tag_catalog.rb --search QUERY."
  end

  {
    title: frontmatter['title'],
    description: frontmatter['description'].to_s,
    url: url,
    date: date,
    has_en: has_en,
    lang: lang,
    tags: tags
  }
rescue ArgumentError, Psych::SyntaxError => e
  warn "Error parsing #{path}: #{e.message}"
  nil
end

def akitando_post?(post)
  post[:tags].include?('akitando')
end

def off_topic_post?(post)
  post[:tags].include?('off-topic')
end

def collect_posts(include_future: false, include_drafts: false)
  now = DateTime.now
  Dir.glob("#{CONTENT_DIR}/**/index.md")
     .reject { |path| path == "#{CONTENT_DIR}/index.md" || path == "#{CONTENT_DIR}/_index.md" }
     .reject { |path| path.start_with?("#{ARCHIVES_DIR}/") }
     .reject { |path| path.start_with?("#{AKITANDO_DIR}/") }
     .reject { |path| path.start_with?("#{OFF_TOPIC_DIR}/") }
     .filter_map { |path| parse_post(path, lang: :pt, include_drafts: include_drafts) }
     .reject { |post| akitando_post?(post) }
     .select { |post| include_future || post[:date] <= now }
end

def collect_posts_en(include_future: false, include_drafts: false)
  now = DateTime.now
  Dir.glob("#{CONTENT_DIR}/**/index.en.md")
     .reject { |path| path.start_with?("#{ARCHIVES_DIR}/") }
     .reject { |path| path.start_with?("#{AKITANDO_DIR}/") }
     .reject { |path| path.start_with?("#{OFF_TOPIC_DIR}/") }
     .filter_map { |path| parse_post(path, lang: :en, include_drafts: include_drafts) }
     .reject { |post| akitando_post?(post) }
     .select { |post| include_future || post[:date] <= now }
end

def collect_off_topic_posts(include_future: false, include_drafts: false)
  now = DateTime.now
  Dir.glob("#{CONTENT_DIR}/**/index.md")
     .reject { |path| path == "#{CONTENT_DIR}/index.md" || path == "#{CONTENT_DIR}/_index.md" }
     .reject { |path| path.start_with?("#{ARCHIVES_DIR}/") }
     .reject { |path| path.start_with?("#{AKITANDO_DIR}/") }
     .reject { |path| path.start_with?("#{OFF_TOPIC_DIR}/") }
     .filter_map { |path| parse_post(path, lang: :pt, include_drafts: include_drafts) }
     .reject { |post| akitando_post?(post) }
     .select { |post| off_topic_post?(post) }
     .select { |post| include_future || post[:date] <= now }
end

def collect_off_topic_posts_en(include_future: false, include_drafts: false)
  now = DateTime.now
  Dir.glob("#{CONTENT_DIR}/**/index.en.md")
     .reject { |path| path.start_with?("#{ARCHIVES_DIR}/") }
     .reject { |path| path.start_with?("#{AKITANDO_DIR}/") }
     .reject { |path| path.start_with?("#{OFF_TOPIC_DIR}/") }
     .filter_map { |path| parse_post(path, lang: :en, include_drafts: include_drafts) }
     .reject { |post| akitando_post?(post) }
     .select { |post| off_topic_post?(post) }
     .select { |post| include_future || post[:date] <= now }
end

def collect_akitando_posts(include_future: false, include_drafts: false)
  now = DateTime.now
  Dir.glob("#{CONTENT_DIR}/**/index.md")
     .reject { |path| path == "#{CONTENT_DIR}/index.md" || path == "#{CONTENT_DIR}/_index.md" }
     .reject { |path| path.start_with?("#{ARCHIVES_DIR}/") }
     .reject { |path| path.start_with?("#{OFF_TOPIC_DIR}/") }
     .filter_map { |path| parse_post(path, lang: :pt, include_drafts: include_drafts) }
     .select { |post| akitando_post?(post) }
     .select { |post| include_future || post[:date] <= now }
end

def group_by_month(posts)
  posts
    .sort_by { |post| post[:date] }
    .reverse
    .group_by { |post| [post[:date].year, post[:date].month] }
end

PT_MONTHNAMES = [nil, 'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
                 'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro'].freeze

def render_months(grouped_posts, lang: :pt, show_tags: false)
  sorted_months = grouped_posts.keys.sort.reverse
  lines = []

  sorted_months.each do |(year, month)|
    month_name = lang == :pt ? PT_MONTHNAMES[month] : Date::MONTHNAMES[month]
    posts = grouped_posts[[year, month]]
    count_word = if lang == :pt
                   posts.length == 1 ? 'artigo' : 'artigos'
                 else
                   posts.length == 1 ? 'article' : 'articles'
                 end
    heading_id = "aor-list-#{year}-#{format('%02d', month)}"
    lines << <<~HTML.chomp
      <section class="aor-index-month" aria-labelledby="#{heading_id}">
        <div class="aor-index-month__header">
          <h2 id="#{heading_id}">#{escape_html("#{month_name} #{year}")}</h2>
          <span>#{posts.length} #{count_word}</span>
        </div>
        <div class="aor-index-list-group">
    HTML

    posts.each do |post|
      date_label = post[:date].strftime('%b %d')
      tags = show_tags ? render_tag_links(post[:tags], lang: lang, modifier: 'index-list') : ''
      lines << <<~HTML.chomp
        <article class="aor-index-row" title="#{escape_html(post[:description])}">
          <time datetime="#{post[:date].to_date.iso8601}">#{escape_html(date_label)}</time>
          <div class="aor-index-row__body">
            <h3><a class="aor-index-list__main-link" href="#{escape_html(post[:url])}">#{escape_html(post[:title])}</a></h3>
            <p>#{escape_html(post[:description])}</p>
          </div>
          #{tags}
        </article>
      HTML
    end

    lines << '  </div>'
    lines << '</section>'
    lines << ''
  end

  lines
end

def render_post_card(post, lang: :pt)
  date_label = if lang == :pt
                 post[:date].strftime('%d/%m/%Y')
               else
                 post[:date].strftime('%b %-d, %Y')
               end

  <<~HTML.chomp
    <article class="aor-post-card" title="#{escape_html(post[:description])}">
      <time class="aor-post-card__date" datetime="#{post[:date].to_date.iso8601}">#{escape_html(date_label)}</time>
      <h3 class="aor-post-card__title"><a class="aor-post-card__title-link" href="#{escape_html(post[:url])}">#{escape_html(post[:title])}</a></h3>
      #{render_tag_links(post[:tags], lang: lang, modifier: 'card')}
      <p class="aor-post-card__description">#{escape_html(post[:description])}</p>
    </article>
  HTML
end

def render_grid_months(grouped_posts, lang: :pt)
  sorted_months = grouped_posts.keys.sort.reverse
  lines = ['<div id="aor-index-grid" class="aor-index-grid" data-index-view="grid">']

  sorted_months.each do |(year, month)|
    month_name = lang == :pt ? PT_MONTHNAMES[month] : Date::MONTHNAMES[month]
    posts = grouped_posts[[year, month]]
    count_label = "#{posts.length} #{posts.length == 1 ? 'post' : 'posts'}"
    heading_id = "aor-grid-#{year}-#{format('%02d', month)}"

    lines << <<~HTML.chomp
      <section class="aor-index-month" aria-labelledby="#{heading_id}">
        <div class="aor-index-month__header">
          <h2 id="#{heading_id}">#{escape_html("#{year} - #{month_name}")}</h2>
          <span>#{escape_html(count_label)}</span>
        </div>
        <div class="aor-post-grid">
    HTML

    posts.each { |post| lines << render_post_card(post, lang: lang) }

    lines << <<~HTML.chomp
        </div>
      </section>
    HTML
  end

  lines << '</div>'
  lines << ''
  lines
end

def index_view_labels(lang)
  if lang == :pt
    { list: 'Lista', grid: 'Grade', group: 'Visualização dos posts' }
  else
    { list: 'List', grid: 'Grid', group: 'Post view' }
  end
end

def render_index_view_toggle(lang: :pt)
  labels = index_view_labels(lang)

  [
    %({{< index-view-toggle list="#{labels[:list]}" grid="#{labels[:grid]}" label="#{labels[:group]}" >}}),
    ''
  ]
end

def render_index_views(grouped_posts, lang: :pt)
  lines = []

  lines << '{{% index-list %}}'
  lines.concat(render_months(grouped_posts, lang: lang, show_tags: true))
  lines << '{{% /index-list %}}'
  lines
end

def render_featured_posts(grouped_posts)
  render_featured_section(
    id: 'aor-featured-posts',
    title: 'Destaques',
    button_open: 'Esconder',
    button_closed: 'Mostrar',
    posts: FEATURED_POSTS,
    available_posts: grouped_posts.values.flatten,
    lang: :pt
  )
end

def render_featured_posts_en(grouped_posts)
  render_featured_section(
    id: 'aor-featured-posts-en',
    title: 'Featured',
    button_open: 'Hide',
    button_closed: 'Show',
    posts: FEATURED_POSTS_EN,
    available_posts: grouped_posts.values.flatten,
    lang: :en
  )
end

def render_featured_section(id:, title:, button_open:, button_closed:, posts:, available_posts:, lang:)
  lines = []
  post_lookup = available_posts.to_h { |post| [post[:url], post] }
  featured = posts.filter_map { |_date, _post_title, url| post_lookup[url] }
  total = featured.length
  visible = [3, total].min
  counter = lang == :pt ? "1–#{visible} de #{total}" : "1–#{visible} of #{total}"

  lines << <<~HTML.chomp
    <section id="#{id}" class="aor-featured" data-featured-carousel data-featured-lang="#{lang}">
      <div class="aor-featured__header">
        <h2>#{title}</h2>
        <div class="aor-featured__controls">
          <span class="aor-featured__counter" aria-live="polite">#{counter}</span>
          <div class="aor-featured__buttons">
            <button type="button" data-featured-prev aria-label="#{lang == :pt ? 'Destaques anteriores' : 'Previous featured posts'}">&#8249;</button>
            <button type="button" data-featured-next aria-label="#{lang == :pt ? 'Próximos destaques' : 'Next featured posts'}">&#8250;</button>
          </div>
        </div>
      </div>
      <div class="aor-featured__track">
  HTML

  featured.each_with_index do |post, index|
    date_label = post[:date].strftime('%b %d, %Y')
    lines << <<~HTML.chomp
      <article class="aor-featured-card" data-featured-item data-featured-index="#{index}">
        <time datetime="#{post[:date].to_date.iso8601}">#{escape_html(date_label)}</time>
        <h3><a href="#{escape_html(post[:url])}">#{escape_html(post[:title])}</a></h3>
        <p>#{escape_html(post[:description])}</p>
        #{render_tag_links(post[:tags], lang: lang, modifier: 'featured-card')}
      </article>
    HTML
  end

  lines << <<~HTML.chomp
      </div>
    </section>
  HTML

  lines << ''
  lines
end

def generate_index(grouped_posts)
  lines = ["#{FRONTMATTER_DELIMITER}\ntitle: AkitaOnRails Blog\n#{FRONTMATTER_DELIMITER}\n"]
  lines.concat(render_featured_posts(grouped_posts))
  lines << '<div class="aor-recent-header">'
  lines << '<h2>Artigos recentes</h2>'
  lines.concat(render_index_view_toggle(lang: :pt))
  lines << '</div>'
  lines.concat(render_index_views(grouped_posts, lang: :pt))
  lines << '<div class="aor-archive-link"><span>2006–2026</span><a href="/archives/">Ver arquivo completo →</a></div>'
  lines.join("\n")
end

def generate_archives(grouped_posts)
  lines = ["#{FRONTMATTER_DELIMITER}\ntitle: Arquivo\n#{FRONTMATTER_DELIMITER}\n"]
  lines << '<p class="aor-listing-intro">Posts anteriores a 2026. Veja também <a href="/akitando/">Akitando</a> e <a href="/off-topic/">Off-Topic</a>.</p>'
  lines.concat(render_index_views(grouped_posts, lang: :pt))
  lines.join("\n")
end

def generate_index_en(grouped_posts)
  lines = ["#{FRONTMATTER_DELIMITER}\ntitle: AkitaOnRails Blog\n#{FRONTMATTER_DELIMITER}\n"]
  if grouped_posts.empty?
    lines << "_No posts translated to English yet. Check back soon._\n"
  else
    lines.concat(render_featured_posts_en(grouped_posts))
    lines << '<div class="aor-recent-header">'
    lines << '<h2>Recent articles</h2>'
    lines.concat(render_index_view_toggle(lang: :en))
    lines << '</div>'
    lines.concat(render_index_views(grouped_posts, lang: :en))
  end
  lines << '<div class="aor-archive-link"><span>2006–2026</span><a href="/en/archives/">Browse the full archive →</a></div>'
  lines.join("\n")
end

def generate_archives_en(grouped_posts)
  lines = ["#{FRONTMATTER_DELIMITER}\ntitle: Archives\n#{FRONTMATTER_DELIMITER}\n"]
  lines << '<p class="aor-listing-intro">Posts before 2026. See also <a href="/akitando/">Akitando</a> and <a href="/en/off-topic/">Off-Topic</a>.</p>'
  if grouped_posts.empty?
    lines << "_Older posts are only available in Portuguese. Visit the [Portuguese archive](/archives/) to browse them._\n"
  else
    lines.concat(render_index_views(grouped_posts, lang: :en))
  end
  lines.join("\n")
end

def generate_akitando(grouped_posts)
  lines = ["#{FRONTMATTER_DELIMITER}\ntitle: Akitando - Transcrições\n#{FRONTMATTER_DELIMITER}\n"]
  lines << ''
  lines << 'Transcrições dos episódios do canal [Akitando](https://www.youtube.com/@Akitando/) no YouTube.'
  lines << ''
  lines.concat(render_index_views(grouped_posts, lang: :pt))
  lines.join("\n")
end

def generate_off_topic(grouped_posts)
  lines = ["#{FRONTMATTER_DELIMITER}\ntitle: Off-Topic\n#{FRONTMATTER_DELIMITER}\n"]
  lines << 'Todos os posts Off-Topic do blog — filosofia, carreira, gerenciamento, e outros assuntos fora da programação do dia a dia.'
  lines << ''
  lines.concat(render_index_views(grouped_posts, lang: :pt))
  lines.join("\n")
end

def generate_off_topic_en(grouped_posts)
  lines = ["#{FRONTMATTER_DELIMITER}\ntitle: Off-Topic\n#{FRONTMATTER_DELIMITER}\n"]
  lines << "All Off-Topic posts from the blog — philosophy, career, management, and other topics outside of day-to-day programming."
  lines << ''
  if grouped_posts.empty?
    lines << "_No Off-Topic posts translated to English yet. Visit the [Portuguese Off-Topic page](/off-topic/) to browse them._\n"
  else
    lines.concat(render_index_views(grouped_posts, lang: :en))
  end
  lines.join("\n")
end

include_future = ARGV.include?('--future')
include_drafts = ARGV.include?('--drafts')
suffix_parts = []
suffix_parts << 'future posts' if include_future
suffix_parts << 'drafts' if include_drafts
suffix = suffix_parts.empty? ? '' : " (including #{suffix_parts.join(' + ')})"

if include_drafts || include_future
  flags = []
  flags << '--drafts' if include_drafts
  flags << '--future' if include_future
  verb = flags.one? ? 'is a' : 'are'
  noun = flags.one? ? 'flag' : 'flags'
  warn "*** #{flags.join(' and ')} #{verb} local preview #{noun} only. Unpublished posts will"
  warn '*** appear in the generated _index.md files below. Do NOT commit these files'
  warn "*** while #{flags.join('/')} is on — re-run this script WITHOUT them before"
  warn '*** committing, or you will leak unpublished posts (title, URL, description)'
  warn '*** onto the live homepage/archive.'
end

posts = collect_posts(include_future: include_future, include_drafts: include_drafts)
grouped = group_by_month(posts)

recent = grouped.select { |(year, _month), _| year >= CUTOFF_YEAR }
archived = grouped.select { |(year, _month), _| year < CUTOFF_YEAR }

Dir.mkdir(ARCHIVES_DIR) unless Dir.exist?(ARCHIVES_DIR)

File.write(INDEX_FILE, generate_index(recent))
recent_count = recent.values.flatten.size
puts "Generated #{INDEX_FILE} with #{recent_count} posts (#{CUTOFF_YEAR}+).#{suffix}"

File.write(ARCHIVES_FILE, generate_archives(archived))
archived_count = archived.values.flatten.size
puts "Generated #{ARCHIVES_FILE} with #{archived_count} posts (before #{CUTOFF_YEAR}).#{suffix}"

# English index — only posts with index.en.md siblings
posts_en = collect_posts_en(include_future: include_future, include_drafts: include_drafts)
grouped_en = group_by_month(posts_en)
recent_en = grouped_en.select { |(year, _month), _| year >= CUTOFF_YEAR }

File.write(INDEX_FILE_EN, generate_index_en(recent_en))
recent_en_count = recent_en.values.flatten.size
puts "Generated #{INDEX_FILE_EN} with #{recent_en_count} posts.#{suffix}"

archived_en = grouped_en.select { |(year, _month), _| year < CUTOFF_YEAR }
File.write(ARCHIVES_FILE_EN, generate_archives_en(archived_en))
archived_en_count = archived_en.values.flatten.size
puts "Generated #{ARCHIVES_FILE_EN} with #{archived_en_count} posts (before #{CUTOFF_YEAR}).#{suffix}"

# Akitando transcripts page (PT only — no EN translation, EN sidebar links to /akitando/)
Dir.mkdir(AKITANDO_DIR) unless Dir.exist?(AKITANDO_DIR)
akitando_posts = collect_akitando_posts(include_future: include_future, include_drafts: include_drafts)
grouped_akitando = group_by_month(akitando_posts)
File.write(AKITANDO_FILE, generate_akitando(grouped_akitando))
puts "Generated #{AKITANDO_FILE} with #{akitando_posts.size} posts.#{suffix}"

# Off-Topic page (PT + EN)
Dir.mkdir(OFF_TOPIC_DIR) unless Dir.exist?(OFF_TOPIC_DIR)
off_topic_posts = collect_off_topic_posts(include_future: include_future, include_drafts: include_drafts)
grouped_off_topic = group_by_month(off_topic_posts)
File.write(OFF_TOPIC_FILE, generate_off_topic(grouped_off_topic))
puts "Generated #{OFF_TOPIC_FILE} with #{off_topic_posts.size} posts.#{suffix}"

off_topic_posts_en = collect_off_topic_posts_en(include_future: include_future, include_drafts: include_drafts)
grouped_off_topic_en = group_by_month(off_topic_posts_en)
File.write(OFF_TOPIC_FILE_EN, generate_off_topic_en(grouped_off_topic_en))
puts "Generated #{OFF_TOPIC_FILE_EN} with #{off_topic_posts_en.size} posts.#{suffix}"

if include_drafts || include_future
  warn ''
  warn "*** Reminder: #{[INDEX_FILE, ARCHIVES_FILE, INDEX_FILE_EN, ARCHIVES_FILE_EN, AKITANDO_FILE, OFF_TOPIC_FILE, OFF_TOPIC_FILE_EN].join(', ')}"
  warn '*** were just regenerated WITH unpublished posts. Re-run without the preview'
  warn '*** flags before committing.'
end
