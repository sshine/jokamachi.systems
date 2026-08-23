default:
    @just --list

# Format all files (Nix, Markdown, etc.)
fmt:
    treefmt

# Check formatting without writing
fmt-check:
    treefmt --fail-on-change --no-cache

# Print the Hugo version available in the devshell
hugo-version:
    hugo version

# Serve the site at http://127.0.0.1:1313 (drafts included)
serve:
    hugo server -D

# Build the site once with minification
build:
    hugo --minify

# Build the site via the Nix flake
build-nix:
    nix build .# --out-link public-result

# Create a new chapter
chapter NAME:
    hugo new content "content/chapters/{{ NAME }}.md"

# Remove generated artifacts
clean:
    rm -rf public resources .hugo_build.lock

deploy DIR='public/' SERVER='feng' REMOTE_DIR='/var/www/jokamachi.systems':
    just build
    tar cfz public.tgz {{ DIR }}
    scp public.tgz {{ SERVER }}:{{ REMOTE_DIR }}
    ssh {{ SERVER }} 'cd {{ REMOTE_DIR }} && tar xfz public.tgz'
