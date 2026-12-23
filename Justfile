# Roulibrr website tasks. `just` lists them.

# Hugo from PATH, or from nixpkgs when it isn't installed
hugo := if `command -v hugo || true` == "" { "nix run nixpkgs#hugo --" } else { "hugo" }
# Checkout of the Roulibrr app repository
app := "../cyckling-project"

default:
    @just --list

# Dev server with live reload on http://localhost:1313/
dev:
    {{hugo}} server --buildDrafts --disableFastRender --baseURL http://localhost:1313/

# Production build into public/
build:
    {{hugo}} --gc --minify --panicOnWarning

# Copy the app's screenshots (docs/screenshots) and icon into the site
screenshots:
    cp {{app}}/docs/screenshots/*.jpg static/img/
    cp {{app}}/icon.svg static/img/icon.svg
    cp {{app}}/icon.svg static/favicon.svg
