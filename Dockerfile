# Stage 1: Generate CV PDFs from markdown using pandoc + LaTeX
FROM pandoc/latex@sha256:f5e8002f6cdec21dcd000b23817fd385d4db8234fbbbb54c43c2c173d9fa2d71 AS pdf-builder
WORKDIR /data
COPY cv.markdown cv-pt.markdown ./

# Strip Jekyll front matter then convert to PDF (runs for both files)
RUN awk 'NR==1&&/^---$/{f=1;next} f&&/^---$/{f=0;next} f{next} /^---$/{print"";print"---";print"";next} {print}' cv.markdown | pandoc \
    --from commonmark \
    --pdf-engine=xelatex \
    -V geometry:margin=2cm \
    -V fontsize=11pt \
    -V colorlinks=true \
    -V linkcolor=blue \
    -V urlcolor=blue \
    -V title="Curriculum Vitae" \
    -o cv-en.pdf

RUN awk 'NR==1&&/^---$/{f=1;next} f&&/^---$/{f=0;next} f{next} /^---$/{print"";print"---";print"";next} {print}' cv-pt.markdown | pandoc \
    --from commonmark \
    --pdf-engine=xelatex \
    -V geometry:margin=2cm \
    -V fontsize=11pt \
    -V colorlinks=true \
    -V linkcolor=blue \
    -V urlcolor=blue \
    -V title="Currículo" \
    -o cv-pt.pdf

# Stage 2: Build the static site with the generated PDFs available as assets
FROM ruby:3.3.12-slim-trixie@sha256:005ed5a2d39180f571c1a6041513803651b68269ee1e735ae7f2f29d983f87b0 AS site-builder
WORKDIR /srv/jekyll
RUN apt-get update && apt-get install -y --no-install-recommends build-essential git && rm -rf /var/lib/apt/lists/*
COPY Gemfile Gemfile.lock ./
RUN bundle config set deployment true && bundle install
COPY . .
COPY --from=pdf-builder /data/cv-en.pdf assets/cv-en.pdf
COPY --from=pdf-builder /data/cv-pt.pdf assets/cv-pt.pdf
RUN JEKYLL_ENV=production bundle exec jekyll build --destination /tmp/site

# Stage 3: Serve only generated static files as a non-root nginx.
# Imagem oficial, nao a nginxinc/nginx-unprivileged: a unprivileged parou no
# 1.30.6 e a CVE-2026-123634 (use-after-free no resolver, que o
# `location = /api/github-views` alcanca) so tem correcao a partir do 1.30.7.
# O nginx.conf deste repositorio faz o papel que a unprivileged fazia.
FROM nginx:1.30.9-alpine@sha256:f4d899d80aace5e118306956588eb256be0a1bcac97058d98e4788cd1c9082d5

# O digest acima congela a imagem, o que torna o build reproduzivel e tambem
# impede que ela receba correcao de pacote. A imagem de 2026-11-25 ja saiu com
# libexpat e zlib atrasados, com correcao esperando no Alpine 3.24/main. Este
# upgrade pega o que entrou no repositorio depois do build da base; rode o
# trivy depois de mexer aqui, porque o resultado depende da data.
RUN apk upgrade --no-cache

# Cinco modulos dinamicos que a imagem oficial traz e que este site nao carrega
# (nenhum `load_module` em nginx.conf nem em conf.d). Eles arrastam 31 pacotes
# -- libgd, libx11, libxcb, libxml2, libxslt, tiff, libpng, libwebp,
# libjpeg-turbo, freetype, libexpat e companhia -- e eram a origem de quase toda
# CVE do scan anterior. Sem eles o zero do trivy dura em vez de voltar no
# proximo boletim. Se algum dia for preciso image_filter, xslt, geoip, njs ou
# acme, apague a linha correspondente aqui antes de por o `load_module`.
RUN apk del --no-cache \
      nginx-module-image-filter \
      nginx-module-xslt \
      nginx-module-geoip \
      nginx-module-njs \
      nginx-module-acme

COPY --chown=101:101 nginx.conf /etc/nginx/nginx.conf
COPY --chown=101:101 nginx-default.conf /etc/nginx/conf.d/default.conf
COPY --chown=101:101 nginx-security-headers.conf /etc/nginx/security-headers.conf
COPY --from=site-builder --chown=101:101 /tmp/site /usr/share/nginx/html

# Pre-compressao para o `gzip_static on` do nginx-default.conf. Comprimir no
# build sai de graca e usa gzip -9, que o servidor nao usaria por requisicao.
# So texto: png, jpg, mp4 e pdf ja estao comprimidos e gzip neles so gasta
# espaco. O three.min.js, que domina as paginas de /ci/, cai de 589 KB para
# 145 KB. O -k mantem o original, que o nginx ainda serve para cliente sem
# Accept-Encoding: gzip.
RUN find /usr/share/nginx/html -type f \
      \( -name '*.html' -o -name '*.css' -o -name '*.js' -o -name '*.xml' \
      -o -name '*.json' -o -name '*.svg' -o -name '*.txt' \) \
      -size +511c -exec gzip -9 -k {} + \
 && chown -R 101:101 /usr/share/nginx/html

USER 101:101
EXPOSE 8080
ENTRYPOINT []
CMD ["nginx", "-g", "daemon off;"]
