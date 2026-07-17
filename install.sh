#!/bin/bash
clear

RED='\033[1;31m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
WHITE='\033[1;37m'
DIM='\033[2m'
BOLD='\033[1m'
NC='\033[0m'

spinner() {
    local pid=$1
    local msg=$2
    local spin='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏'
    local i=0

    while kill -0 $pid 2>/dev/null; do
        printf "\r  ${CYAN}${spin:$i:1}${NC}  ${DIM}$msg${NC}"
        i=$(( (i+1) % 10 ))
        sleep 0.08
    done

    printf "\r"
}

progress_bar() {
    local current=$1
    local total=$2
    local label=$3
    local width=30

    local filled=$(( current * width / total ))
    local empty=$(( width - filled ))
    local pct=$(( current * 100 / total ))

    local bar="${GREEN}"

    for ((i=0; i<filled; i++)); do
        bar+="█"
    done

    bar+="${DIM}"

    for ((i=0; i<empty; i++)); do
        bar+="░"
    done

    bar+="${NC}"

    printf "  [${bar}] ${BOLD}%3d%%${NC}  ${DIM}%s${NC}\n" $pct "$label"
}

print_banner() {
    clear
    echo -e "${RED}  ╔══════════════════════════════════════════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${RED}  ║${NC}                                                                                               ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${WHITE}░█████╗░██╗░░██╗███████╗████████╗░█████╗░███╗░░██║${NC}                                      ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${WHITE}██╔══██╗██║░░██║██╔════╝╚══██╔══╝██╔══██╗████╗░██║${NC}                                      ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${WHITE}██║░░╚═╝███████║█████╗░░░░░██║░░░███████║██╔██╗██║${NC}                                      ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${WHITE}██║░░██╗██╔══██║██╔══╝░░░░░██║░░░██╔══██║██║╚████║${NC}                                      ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${WHITE}╚█████╔╝██║░░██║███████╗░░░██║░░░██║░░██║██║░╚███║${NC}                                      ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${WHITE}░╚════╝░╚═╝░░╚═╝╚══════╝░░░╚═╝░░░╚═╝░░╚═╝╚═╝░░╚══╝${NC}                                      ${RED}║${NC}"
    echo -e "${RED}  ║${NC}                                                                                               ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${YELLOW}██████╗░░█████╗░░██╗░░░░░░░██╗███████╗██████╗░${NC}                                         ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${YELLOW}██╔══██╗██╔══██╗░██║░░██╗░░██║██╔════╝██╔══██╗${NC}                                         ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${YELLOW}██████╔╝██║░░██║░╚██╗████╗██╔╝█████╗░░██████╔╝${NC}                                         ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${YELLOW}██╔═══╝░██║░░██║░░████╔═████║░██╔══╝░░██╔══██╗${NC}                                         ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${YELLOW}██║░░░░░╚█████╔╝░░╚██╔╝░╚██╔╝░███████╗██║░░██║${NC}                                         ${RED}║${NC}"
    echo -e "${RED}  ║${NC}  ${YELLOW}╚═╝░░░░░░╚════╝░░░░╚═╝░░░╚═╝░░╚══════╝╚═╝░░╚═╝${NC}                                         ${RED}║${NC}"
    echo -e "${RED}  ║${NC}                                                                                               ${RED}║${NC}"
    echo -e "${RED}  ║${NC}              ${CYAN}CHETAN TOOL ${RED}⚡ POWER EDITION ⚡${CYAN} v2.0${NC}                            ${RED}║${NC}"
    echo -e "${RED}  ║${NC}              ${DIM}Ultimate Modding Power by Chetan${NC}                                         ${RED}║${NC}"
    echo -e "${RED}  ║${NC}                                                                                               ${RED}║${NC}"
    echo -e "${RED}  ╚══════════════════════════════════════════════════════════════════════════════════════════════════════╝${NC}"
    echo
}

section() {
    echo
    echo -e "  ${BLUE}┌─────────────────────────────────────┐${NC}"
    echo -e "  ${BLUE}│${NC}  ${BOLD}${WHITE}$1${NC}"
    echo -e "  ${BLUE}└─────────────────────────────────────┘${NC}"
}

log_ok()   { echo -e "  ${GREEN}[✔]${NC}  $1"; }
log_info() { echo -e "  ${CYAN}[➤]${NC}  $1"; }
log_warn() { echo -e "  ${YELLOW}[!]${NC}  $1"; }
log_err()  { echo -e "  ${RED}[✘]${NC}  $1"; }
divider()  { echo -e "  ${DIM}──────────────────────────────────────${NC}"; }

print_final_box() {
    echo
    echo -e "${GREEN}  ╔══════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}  ║                                          ║${NC}"
    echo -e "${GREEN}  ║   ${YELLOW}✔  CHETAN TOOL INSTALLED!${GREEN}             ║${NC}"
    echo -e "${GREEN}  ║                                          ║${NC}"
    echo -e "${GREEN}  ╠══════════════════════════════════════════╣${NC}"
    echo -e "${GREEN}  ║                                          ║${NC}"
    echo -e "${GREEN}  ║   ${WHITE}HOW TO RUN:${GREEN}                           ║${NC}"
    echo -e "${GREEN}  ║                                          ║${NC}"
    echo -e "${GREEN}  ║   ${CYAN}❯  CHETAN_TOOL1${GREEN}                        ║${NC}"
    echo -e "${GREEN}  ║                                          ║${NC}"
    echo -e "${GREEN}  ╠══════════════════════════════════════════╣${NC}"
    echo -e "${GREEN}  ║                                          ║${NC}"
    echo -e "${GREEN}  ║   ${WHITE}INSTALLED AT:${GREEN}                         ║${NC}"
    echo -e "${GREEN}  ║   ${DIM}~/CHETAN_TOOL1/${NC}${GREEN}                       ║${NC}"
    echo -e "${GREEN}  ║                                          ║${NC}"
    echo -e "${GREEN}  ║   ${WHITE}GLOBAL CMD:${GREEN}                           ║${NC}"
    echo -e "${GREEN}  ║   ${DIM}\$PREFIX/bin/CHETAN_TOOL1${NC}${GREEN}              ║${NC}"
    echo -e "${GREEN}  ║                                          ║${NC}"
    echo -e "${GREEN}  ╠══════════════════════════════════════════╣${NC}"
    echo -e "${GREEN}  ║                                          ║${NC}"
    echo -e "${GREEN}  ║   ${RED}⚠  Do NOT run via curl | bash${GREEN}         ║${NC}"
    echo -e "${GREEN}  ║   ${DIM}Interactive login required${NC}${GREEN}            ║${NC}"
    echo -e "${GREEN}  ║                                          ║${NC}"
    echo -e "${GREEN}  ╚══════════════════════════════════════════╝${NC}"
    echo
}

# ═══════════════════════════════════════════

print_banner
sleep 0.5

# STEP 1
section "STEP 1/6 — PYTHON CHECK"

if ! command -v python &>/dev/null; then
    log_err "Python not found. Install Python first."
    exit 1
fi

PY_VER=$(python --version 2>&1 | awk '{print $2}')

log_ok "Python ${BOLD}$PY_VER${NC} found"

progress_bar 1 6 "Python verified"

sleep 0.3

# STEP 2
section "STEP 2/6 — PIP SETUP"

if ! command -v pip &>/dev/null; then
    log_info "Installing pip..."

    python -m ensurepip --upgrade &>/dev/null &
    spinner $! "Installing pip..."
fi

PIP_VER=$(pip --version 2>&1 | awk '{print $2}')

log_info "Upgrading pip..."

pip install --upgrade pip &>/dev/null &
spinner $! "Upgrading pip..."

log_ok "pip ${BOLD}$PIP_VER${NC} ready"

progress_bar 2 6 "pip ready"

sleep 0.3

# STEP 3
section "STEP 3/6 — GIT CHECK"

if ! command -v git &>/dev/null; then
    log_info "Installing git..."

    (pkg install git -y 2>/dev/null || apt install git -y 2>/dev/null) &
    spinner $! "Installing git..."
fi

GIT_VER=$(git --version 2>&1 | awk '{print $3}')

log_ok "git ${BOLD}$GIT_VER${NC} ready"

progress_bar 3 6 "git ready"

sleep 0.3

# STEP 4
section "STEP 4/6 — PYTHON MODULES"

MODULES=(
    requests
    rich
    zstd
    colorama
    pyfiglet
    pycryptodome
    zstandard
    gmalg
)

TOTAL=${#MODULES[@]}

for mod in "${MODULES[@]}"; do

    printf "  ${CYAN}[➤]${NC}  Installing ${BOLD}%-16s${NC} " "$mod..."

    pip install "$mod" &>/dev/null &
    PID=$!

    sp='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏'
    i=0

    while kill -0 $PID 2>/dev/null; do
        printf "\b${CYAN}${sp:$i:1}${NC}"
        i=$(( (i+1) % 10 ))
        sleep 0.07
    done

    wait $PID && printf "\b${GREEN}✔${NC}\n" || {
        printf "\b${RED}✘${NC}\n"
        log_err "Failed: $mod"
        exit 1
    }

done

divider

log_ok "All ${BOLD}$TOTAL${NC} modules installed"

progress_bar 4 6 "Modules ready"

sleep 0.3

# STEP 5
section "STEP 5/6 — CLONE REPO"

# Old folder delete
if [ -d "$HOME/CHETAN_TOOL1" ]; then

    log_warn "Old CHETAN_TOOL1 found"

    log_info "Deleting old folder..."

    rm -rf "$HOME/CHETAN_TOOL1" &
    spinner $! "Removing old CHETAN_TOOL1..."

    wait $!

    log_ok "Old Tool Deleted"
fi

# Fresh clone
log_info "Installing New Tool ...."

git clone https://github.com/sellvinay68-star/CHETAN_TOOL.git "$HOME/CHETAN_TOOL1" 2>&1 | \
while IFS= read -r line; do
    echo -e "  ${DIM}$line${NC}"
done

if [ ${PIPESTATUS[0]} -ne 0 ]; then
    log_err "Git clone failed"
    exit 1
fi

log_ok "CHETAN_TOOL1 ready at ${CYAN}~/CHETAN_TOOL1${NC}"

cd "$HOME/CHETAN_TOOL1" || exit 1

chmod +x *

log_ok "Executable permissions set"

progress_bar 5 6 "Repo cloned"

sleep 0.3

# STEP 6
section "STEP 6/6 — GLOBAL COMMAND"

CMD_PATH="${PREFIX:-/usr/local}/bin/CHETAN_TOOL1"

cat > "$CMD_PATH" << 'EOF'
#!/bin/bash
cd "$HOME/CHETAN_TOOL1" && ./CHETAN_TOOL1
EOF

chmod +x "$CMD_PATH"

log_ok "Global command created: ${CYAN}CHETAN_TOOL1${NC}"

progress_bar 6 6 "Installation complete"

sleep 0.3

# FINAL BOX
print_final_box