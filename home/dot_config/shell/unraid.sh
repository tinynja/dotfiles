# Unraid only (bash). Loaded by rc.sh.

# Print the first line (header) as is, run the rest through a command: `... | body sort`.
body() { IFS= read -r header; printf '%s\n' "$header"; "$@"; }
alias docker-ps='docker ps -a --format "table {{.ID}}\t{{.Names}}\t{{.State}}\t{{.Status}}\t{{.Image}}" | body sort -k2'
alias docker-pss='docker ps -a --format "table {{.ID}}\t{{.Names}}\t{{.Size}}\t{{.State}}\t{{.Status}}\t{{.Image}}" | sed "s/^\(.*virtual \)\(.*\)$/\2~~\1/" | body sort -rhk1 | sed "s/^\(.*\)~~\(.*\)$/\2\1/"'

# Shell into a container, with bash if it has it.
docker-shell() {
    docker exec -it $* $(if docker exec -it $* [ -e /bin/bash ]; then echo '/bin/bash'; else echo '/bin/sh'; fi);
}

alias beet='docker exec -u abc -it beets beet'
beet-import() {
    local owner
    if [ $# -gt 0 ]; then
        owner=--set=owner=$1
    fi
    docker exec -u abc -it beets beet import $owner /downloads
}

# Give files to nobody:users, world-writable, the way Unraid shares expect.
fixperm() {
    for file in "$@"; do
        chown -Rc nobody:users "$file"
        find "$file" -type d -exec chmod 777 -c -- {} +
        find "$file" -type f -exec chmod 666 -c -- {} +
    done
}

# /boot can't hold executables: copy my scripts into RAM.
reload-scripts() {
    cp /boot/config/scripts/* /usr/local/bin/
    chmod +x /usr/local/bin/*
}
