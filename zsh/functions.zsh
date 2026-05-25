# ============================================================
# Shell functions — sourced from ~/.zshrc.
# Add muscle-memory one-liners here. Anything you'd otherwise
# write three lines of copy-paste for belongs in this file.
# ============================================================


# ─── Network ────────────────────────────────────────────────

# port <PORT> — show what's listening on a port (read-only).
# Usage:  port 3000
port() {
  if [[ -z $1 ]]; then echo "usage: port <PORT>" >&2; return 2; fi
  lsof -nP -iTCP:"$1" -sTCP:LISTEN
}

# killport <PORT> [PORT ...] — kill processes listening on the given port(s).
# Sends TERM first, escalates to KILL after 2s if still alive.
# Usage:  killport 3000        killport 3000 5432 8080
killport() {
  if [[ $# -eq 0 ]]; then echo "usage: killport <PORT> [PORT ...]" >&2; return 2; fi
  local p pids
  for p in "$@"; do
    pids=$(lsof -ti :"$p" 2>/dev/null)
    if [[ -z $pids ]]; then
      echo "port $p: nothing listening"
      continue
    fi
    echo "port $p: TERM → $pids"
    echo "$pids" | xargs kill 2>/dev/null
    sleep 2
    pids=$(lsof -ti :"$p" 2>/dev/null)
    if [[ -n $pids ]]; then
      echo "port $p: still alive, KILL → $pids"
      echo "$pids" | xargs kill -9 2>/dev/null
    fi
  done
}

# listening — all TCP listeners on this machine.
listening() {
  lsof -nP -iTCP -sTCP:LISTEN
}

# myip — public IP via icanhazip (works behind NAT, shows what the world sees).
myip() {
  curl -s https://ipinfo.io/ip && echo
  echo "local:  $(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1)"
}

# serve [PORT] — quick HTTP server in current directory. Default port 8000.
serve() {
  local port=${1:-8000}
  echo "serving $(pwd) on http://localhost:$port"
  python3 -m http.server "$port"
}


# ─── Filesystem / navigation ────────────────────────────────

# mkcd <DIR> — mkdir -p then cd in one move.
mkcd() {
  if [[ -z $1 ]]; then echo "usage: mkcd <DIR>" >&2; return 2; fi
  mkdir -p "$1" && cd "$1"
}

# extract <FILE> — universal archive extractor. Handles tar/gz/bz2/xz/zip/7z/rar.
extract() {
  if [[ -z $1 || ! -f $1 ]]; then echo "usage: extract <archive>" >&2; return 2; fi
  case "$1" in
    *.tar.bz2|*.tbz2) tar xjf  "$1" ;;
    *.tar.gz|*.tgz)   tar xzf  "$1" ;;
    *.tar.xz)         tar xJf  "$1" ;;
    *.tar)            tar xf   "$1" ;;
    *.bz2)            bunzip2  "$1" ;;
    *.gz)             gunzip   "$1" ;;
    *.zip)            unzip    "$1" ;;
    *.rar)            unrar x  "$1" ;;
    *.7z)             7z x     "$1" ;;
    *.Z)              uncompress "$1" ;;
    *) echo "extract: unsupported format: $1" >&2; return 1 ;;
  esac
}

# fkill — interactive process killer via fzf. Pick a process, sends TERM.
fkill() {
  local pid
  pid=$(ps -ef | sed 1d | fzf -m --prompt='kill ❯ ' --height=50% --reverse | awk '{print $2}')
  if [[ -n $pid ]]; then
    echo "$pid" | xargs kill -"${1:-15}"
  fi
}


# ─── Git ────────────────────────────────────────────────────

# gwip — quick "WIP" commit, no staging needed. Use to stash work mid-flight.
gwip() {
  git add -A && git commit --no-verify --no-gpg-sign -m "wip [skip ci]"
}

# gunwip — undo the last commit IF it's a wip (safety check).
gunwip() {
  local last
  last=$(git log -1 --format=%s 2>/dev/null)
  if [[ $last == wip* ]]; then
    git reset HEAD~1
  else
    echo "gunwip: last commit is not a wip ('$last') — refusing. Use 'git reset HEAD~1' manually." >&2
    return 1
  fi
}

# gbclean — delete local branches whose remote is gone.
gbclean() {
  git fetch --prune
  git branch -vv | awk '/: gone]/ {print $1}' | xargs -r git branch -D
}


# ─── Container / podman (aliased as docker) ─────────────────

# dclean — prune stopped containers, dangling images, unused volumes.
dclean() {
  echo "Pruning stopped containers..."
  docker container prune -f
  echo "Pruning dangling images..."
  docker image prune -f
  echo "Pruning unused volumes..."
  docker volume prune -f
}

# dnuke — full reset: rm all containers, all images, all volumes. ASKS FIRST.
dnuke() {
  echo "This will REMOVE all containers, images, and volumes. Type 'yes' to confirm:"
  read -r confirm
  if [[ $confirm != "yes" ]]; then echo "aborted"; return 1; fi
  docker ps -aq    | xargs -r docker rm -f
  docker images -q | xargs -r docker rmi -f
  docker volume ls -q | xargs -r docker volume rm -f
}

# dsh <CONTAINER> — exec into a running container with a shell.
dsh() {
  if [[ -z $1 ]]; then echo "usage: dsh <container>" >&2; return 2; fi
  docker exec -it "$1" /bin/sh -c '[ -x /bin/bash ] && exec /bin/bash || exec /bin/sh'
}


# ─── Misc ───────────────────────────────────────────────────

# weather [CITY] — quick weather forecast from wttr.in (default: auto-locate).
weather() {
  curl -s "https://wttr.in/${1:-}?format=3"
}

# cheat — open the personal cheatsheet (~/notes/cheatsheet.md) in nvim.
cheat() {
  ${EDITOR:-nvim} ~/notes/cheatsheet.md
}
