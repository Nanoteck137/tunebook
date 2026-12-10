default:
    air

gen:
    go run ./cmd/internal gen

web-dev:
    cd web && npm run dev -- --host

web-build:
    cd web && npm run build

web-check:
    cd web && npm run check

render-css:
    tailwindcss -i apis/render/css/style.css -o apis/render/static/style.css

run-search port="7700" key="dev-key":
    mkdir -p work/meilisearch
    meilisearch --config-file-path /dev/null --env development --db-path work/meilisearch --http-addr 127.0.0.1:{{port}} --master-key {{key}}

test-build:
    nix build --no-link .#backend
    nix build --no-link .#web

clean:
    rm -rf work
    rm -rf tmp
    rm -f result
