# ~/.bashrc — personal, portable Bash configuration

# Run the rest only in interactive shells.
[[ $- == *i* ]] || return

# ---------------------------------------------------------------------------
# Environment variables — Bash is the only owner of these values.
# ---------------------------------------------------------------------------
# General
export EDITOR="${EDITOR:-vim}"
export VISUAL="${VISUAL:-$EDITOR}"
export BAT_THEME="${BAT_THEME:-ansi}"
export BAT_STYLE="${BAT_STYLE:-plain}"
export USER_TOOLS_DIR="${USER_TOOLS_DIR:-$HOME/tools}"
export TOOLS_DIR="${TOOLS_DIR:-$USER_TOOLS_DIR}"

# Projects — change only these variables for a new machine.
export PROJECTS_ROOT="${PROJECTS_ROOT:-$HOME/projects}"
export PROJECT_SCRIPTS_DIR="${PROJECT_SCRIPTS_DIR:-$PROJECTS_ROOT/scripts}"
export PROJECT_DIR="${PROJECT_DIR:-$PROJECTS_ROOT}"

# Compatibility names used by the merged project shortcuts below. Change the
# three variables above rather than editing individual aliases/functions.
export WORK="${WORK:-$PROJECTS_ROOT}"
export SCRIPTS_HOME="${SCRIPTS_HOME:-$PROJECT_SCRIPTS_DIR}"

# Project-relative locations used by the navigation shortcuts below.
export sub_cpu="dv/env/Subsystems/cpu"
export sub_avp="dv/env/Subsystems/cpu/asm/avp"
export sub_fc="dv/env/fullchip"
export sub_raven="dv/env/Subsystems/cpu/asm/raven"
export sub_ack="dv/env/Subsystems/cpu/asm/ack"
export sub_svcpu="dv/lib/Subsystems/cpu/sv"
export sub_dv_pqt="dv/lib/Subsystems/pxt/sv"
export sub_svccm4="dv/lib/Subsystems/ccm4/sv"
export sub_svcpu_mtx="dv/lib/Subsystems/matrix"
export sub_pqt="dv/env/Subsystems/pxt/pqt"
export sub_pxt="dv/env/Subsystems/pxt"
export sub_regr="etc/regr"
export sub_dies="dv/env/Dies/compute"
export cpu_tb="dv/env/Subsystems/cpu/tb"
export dv_main="dv/env/Subsystems"
export sv_main="dv/lib/Subsystems"
export sub_elfs="elfs"
export sub_elfs_iss="elfs_iss"
export sub_ete_checker="ete_checker"
export sub_ete_checker_iss="ete_checker_iss"

# Optional internal-tool locations. Leave empty on a clean machine; commands
# that require them will be unavailable until you set appropriate values.
export AEM_EXECUTABLE="${AEM_EXECUTABLE:-}"
export AEM_TBAL_LIBRARY="${AEM_TBAL_LIBRARY:-}"
export AEM_RSG_LIBRARY="${AEM_RSG_LIBRARY:-}"
export MSC_COVERAGE_DIR="${MSC_COVERAGE_DIR:-}"
export SQ_WORK_ROOT="${SQ_WORK_ROOT:-$PROJECT_DIR/sq/fe/work/$USER}"
export ARMVIP_WORK_ROOT="${ARMVIP_WORK_ROOT:-$PROJECT_DIR/sq/fe/work/$USER}"
export SCRATCH_ROOT="${SCRATCH_ROOT:-$HOME/scratch}"
export ISS_ROOT="${ISS_ROOT:-$PROJECTS_ROOT/iss}"
export ACS_ROOT="${ACS_ROOT:-$PROJECT_DIR/domino/fe/release/arm_acs_connor_v9}"

# Set AVP_ROOT only when working with that project. Vim uses it for the
# optional :Avp, :Spytests, :Ctests, :Avpcfg and :Avptools commands.
# export AVP_ROOT="$PROJECTS_ROOT/arm_avp"

# ---------------------------------------------------------------------------
# Helpers and tool paths
# ---------------------------------------------------------------------------
path_prepend() {
  [ -d "$1" ] || return 0
  case ":${PATH:-}:" in
    *":$1:"*) ;;
    *) PATH="$1${PATH:+:$PATH}" ;;
  esac
}

path_append() {
  [ -d "$1" ] || return 0
  case ":${PATH:-}:" in
    *":$1:"*) ;;
    *) PATH="${PATH:+$PATH:}$1" ;;
  esac
}

source_if_readable() {
  [ -r "$1" ] && . "$1"
}

path_prepend "$HOME/.local/bin"
path_prepend "$HOME/bin"
path_prepend "$USER_TOOLS_DIR/bin"
path_append "$HOME/.cargo/bin"
path_append "$HOME/go/bin"
export PATH

# ---------------------------------------------------------------------------
# Shell behaviour and optional integrations
# ---------------------------------------------------------------------------
shopt -s autocd
set -o noclobber
HISTSIZE=6000
HISTFILESIZE=12000

if ! shopt -oq posix; then
  source_if_readable /usr/share/bash-completion/bash_completion
  source_if_readable /etc/bash_completion
fi
source_if_readable "$HOME/.cargo/env"

# Avoid Ctrl-S freezing an interactive terminal; harmless when unavailable.
if [ -t 0 ]; then
  stty -ixon 2>/dev/null || true
fi
bind 'set completion-ignore-case off'

# Display a shallow tree only when explicitly requested in a Screen pane.
if [[ "${SCREEN_TREE_PANE:-}" == "1" ]] && command -v tree >/dev/null 2>&1; then
  clear
  tree -C -L 2
fi
_BLACK=$(tput setaf 0)
_RED=$(tput setaf 1)
_GREEN=$(tput setaf 2)
_YELLOW=$(tput setaf 3)
_BLUE=$(tput setaf 4)
_MAGENTA=$(tput setaf 5)
_CYAN=$(tput setaf 6)
_WHITE=$(tput setaf 7)
_RESET=$(tput sgr0)
_BOLD=$(tput bold)

export PS1="\[${_YELLOW}\]*•.¸♡ SENDRI ♡¸.•* \[${_RED}\]IS HERE \[${_BLUE}\](ﾉ◕ヮ◕)ﾉ*:･ﾟ✧ ✧ﾟ･: *ヽ(◕ヮ◕ヽ)\n\[${_RED}\]( ╬◣ 益◢  )┌∩┐-=≡≡卍 \[${_GREEN}\]\w/\n\[${_MAGENTA}\](づ｡◕‿‿◕｡)づ \[${_GREEN}\]\W \[${_MAGENTA}\]»»——⍟——► \[${_RESET}\]"
export PS2="continue-> "
# ---------------------------------------------------------------------------
# General configuration shortcuts
# ---------------------------------------------------------------------------
myv()         { drop $HOME/.vimrc; }
myn()        { drop $HOME/.config/nvim/init.vim; }
mynd()        { z $HOME/.config/nvim; }
inputrc()     { drop $HOME/.inputrc; }
fzfrc()       { drop $HOME/.fzf.bash; }
cshrc()       { drop $HOME/.cshrc; }
bashrc()      { drop $HOME/.bashrc; }
myc()         { drop $HOME/.aliases.csh; }
myb()         { drop "$HOME/.bashrc"; }
myf()         { drop $HOME/.fzf.bash; }
myg()         { drop $HOME/.gitconfig; }
mys()         { drop $HOME/.screenrc; }

z() {
  if test -d "$1"; then
    cd "$1" && advanced_ls;
  elif test -f "$1"; then
    cd "$(dirname $1)" && advanced_ls;
  else
    zloc=$(find . -maxdepth 1 -name "*$1*")
    ztotal=$(find . -maxdepth 1 -name "*$1*" | wc -l)
    echo $ztotal
    if [ $ztotal -eq 1 ]; then
      cd $zloc && advanced_ls;
    elif [ $ztotal -eq 0 ]; then
      cd $(pwd)
    else
      cd $(find . -maxdepth 1 -name "*$1*" | fzf --reverse --height 80% --preview 'eza --icons --grid --classify --color=always --sort=Name --group-directories-first -TL=1 $(dirname {})' --preview-window=right:40% --height 80%) && advanced_ls;
    fi
  fi
}
drop()      { $SCRIPTS_HOME/05_drop.sh $1; }
hm()        { z $HOME; }
apps()      { z "$USER_TOOLS_DIR"; }
scrls()     { screen -ls; }
scrcont()   { screen -x -r $1; }
scrinit()   { screen -S $1 -c $HOME/.screenrc; }
scrkill()   { screen -X -S $1 quit; }
gitshare() { git format-patch "$@"; }
gitconflict() { git diff --name-only --diff-filter=U; }
gitreset() {
  if [ $# -eq 0 ]; then
    git reset --hard
  else
    git reset --hard "$1"
  fi
}
gitrestore() { git restore --staged "$@" && git restore "$@" && git st; }
gitst()      { git st; }
gitlg()      { git lg "$@"; }

# ---------------------------------------------------------------------------
# Project shortcuts — these consume only the exported values above.
# ---------------------------------------------------------------------------
cproj() {
  if [ -n "${1:-}" ]; then
    cd "$PROJECTS_ROOT/$1"
  else
    cd "$PROJECTS_ROOT"
  fi
}

cscripts() {
  cd "$PROJECT_SCRIPTS_DIR"
}

if command -v vl >/dev/null 2>&1; then
  MAIN="$(vl printenv VL_PROJECT_ROOT 2>/dev/null)"
fi
verdicover() {
  input_path=$1
  shift
  if [[ "$input_path" == *.vdb* ]]; then
    vdb_file="$input_path"
  else
    vdb_file=$(fd --glob *.vdb "$input_path")
  fi
  vl fet verdicov +fet.verdicov.covdir="$vdb_file" $@ &
}
#verdi() {
#  if [ $# -eq 0 ]; then
#    vl fet debugwaves +waves.verdi +waves.run_dir=$1 +fet.debugwaves.ignore_time_check +verdi.extra_args="-rcFile $HOME/novas.rc -ssv -ssy -ssz" $@ &
#  else
#    vl fet debugwaves +waves.verdi +fet.debugwaves.ignore_time_check +verdi.extra_args="-rcFile $HOME/novas.rc -ssv -ssy -ssz" +fet.run_dir=$1 &
#  fi
#}
verdi() {
  bsub -q interactive -R "span[hosts=1] rusage[mem=16000]" -Is vl fet debugwaves +waves.verdi +verdi.extra_args="-rcFile $HOME/novas.rc -ssv -ssy -ssz" +fet.run_dir=$1 +waves.run_dir=$1 +verdi.fast=1;
}
regrhistory()         { vl regr history +regr.limit=20; }
regrkill()            { vl regr kill +regr.regrid=$1; }
gen()                 { vl $WORK/01_script/gen; }
uvm_src()             { z $WORK/02playGround/uvm-1.2/; }
result()              { vl python3 $WORK/01scripts/13_result.py $@; }
getcommitlog()        { vl python3 $WORK/01scripts/29_get_commit_inst.py; }
getdbglog()           { vl python3 $WORK/01scripts/23_get_dbg.py; }
getetecheckerdebug()  { vl python3 $WORK/01scripts/29_get_commit_inst.py && vl python3 $WORK/01scripts/23_get_dbg.py; }
metadatainfo()        { vl python3 $WORK/01scripts/28_analyze_metadata.py; }
getetmcheckerdebug2() { vl python3 $WORK/01scripts/07_get_etm_checker_d2_log.py; }
ackrun()              { vl python3 $WORK/01scripts/02_ack_regr_run.py $@; }
gloss()               { vl $WORK/01scripts/08_gloss.py $@; }
acktrace()            { vl python3 $WORK/01scripts/03_trace_ack_run.py; }
killallregressions()  { bash $WORK/01scripts/09_kill_all_running_regresssions.sh; }
monitor()             { vl regr monitor +regr.regrid=$1; }
14_splitline()        { vl python3 $WORK/01scripts/14_split_line.py $1; }
p4auto()              { $WORK/01scripts/32_p4_auto_edit.sh; }
myscratch()           { z /scratch/den_scratch/$(whoami)/;  }
md2pdf()              { python3 $WORK/01scripts/convert_markdown_to_pdf.py $@; }
# tmux
tls() { tmux ls; }
tinit() { tmux new -s $1; }
tcont() { tmux attach -t $1; }
tkill() { tmux kill-session -t $1 && tls;}
myt()   { drop "$HOME/.screenrc"; }

cinema()    { z $WORK; }
avp()     { z $WORK/arm_avp_git_$1/;                       MAIN=$(vl printenv VL_PROJECT_ROOT);is_git=1; }
raven()   { z $WORK/arm_raven_$1/projects/arm_raven/MAIN/; MAIN=$(vl printenv VL_PROJECT_ROOT);is_git=0; }
dvtools() { z $WORK/dvtools_$1/;                           MAIN=$(vl printenv VL_PROJECT_ROOT);is_git=1; }
dm()      { z $WORK/domino_fe_$1/;                         MAIN=$(vl printenv VL_PROJECT_ROOT);          is_git=1; }
kt()      { z $WORK/kestrel_fe_$1/;                        MAIN=$(vl printenv VL_PROJECT_ROOT);          is_git=1; }
# SEQUIOA
sqip() { z "$PROJECT_DIR/sq/ip/"; }
sq() {
  if (( $# == 0 )); then
    z "$SQ_WORK_ROOT/sq_fe_1"; MAIN=$(vl printenv VL_PROJECT_ROOT); is_git=1;
  else
    z "$SQ_WORK_ROOT/sq_fe_$1"; MAIN=$(vl printenv VL_PROJECT_ROOT); is_git=1;
  fi
}
armvip() {
  if (( $# == 0  )); then
    z "$ARMVIP_WORK_ROOT/sq_arm_vip_1"; MAIN=$(vl printenv VL_PROJECT_ROOT); is_git=1;
  else
    z "$ARMVIP_WORK_ROOT/sq_arm_vip_$1"; MAIN=$(vl printenv VL_PROJECT_ROOT); is_git=1;
  fi
}
avcvip() {
  if (( $# == 0 )); then
    z $WORK/avc_vip_1;  MAIN=$(vl printenv VL_PROJECT_ROOT); is_git=1;
  else
    z $WORK/avc_vip_$1;  MAIN=$(vl printenv VL_PROJECT_ROOT); is_git=1;
  fi
}

compute_moduleThinhl() {
  if [[ "$is_git" == 1  ]]; then
    drop ${MAIN}/lib/modules/compute.module
  else
    drop ${MAIN}/compute.module
  fi
}
avpto() {
  KEEP=""
  POS_ARGS=()
  while [[ $# -gt 0  ]]; do
    case $1 in
      -k|--keep)
        KEEP=YES
        shift
        ;;
      *)
        POS_ARGS+=("$1")
        shift
        ;;
    esac
  done
  echo "Change arm_avp to $WORK/arm_avp_git_${POS_ARGS[0]}/dev/load.me"

  if [[ "$is_git" == 1  ]]; then
    echo "$KEEP"
    if [ "$KEEP" != "YES" ]; then
      git restore --staged ${MAIN}/lib/modules/compute.module && git restore ${MAIN}/lib/modules/compute.module
    fi
    sed -e "/^.*module.*load.*release\/arm_avp_git.*$/s/^/#/g" -i ${MAIN}/lib/modules/compute.module
    sed "/^.*module.*load.*release\/arm_avp_git.*$/a\module load \/work\/$(whoami)\/cinema\/arm_avp_git_""${POS_ARGS[0]}""\/dev\/load.me" -i ${MAIN}/lib/modules/compute.module
    git diff ${MAIN}/lib/modules/compute.module
  else
    if [ "$KEEP" != "YES" ]; then
      p4 edit ${MAIN}/compute.module && p4 revert ${MAIN}/compute.module && p4 edit ${MAIN}/compute.module
    fi
    sed -e "/^.*module.*load.*release\/arm_avp_git.*$/s/^/#/g" -i ${MAIN}/compute.module
    sed "/^.*module.*load.*release\/arm_avp_git.*$/a\module load \/work\/$(whoami)\/cinema\/arm_avp_git_""${POS_ARGS[0]}""\/dev\/load.me"-i ${MAIN}/compute.module
  fi
}
ackto() {
  KEEP=""
  POS_ARGS=()
  while [[ $# -gt 0  ]]; do
    case $1 in
      -k|--keep)
        KEEP=YES
        shift
        ;;
      *)
        POS_ARGS+=("$1")
        shift
        ;;
    esac
  done

  if [[ "$is_git" == 1  ]]; then
    echo "$KEEP"
    if [ "$KEEP" != "YES" ]; then
      git restore --staged ${MAIN}/lib/modules/compute.module && git restore ${MAIN}/lib/modules/compute.module
    fi
    sed -e '/^.*module.*load.*release\/arm_acs_connor_v9.*$/s/^/#/g' -i ${MAIN}/lib/modules/compute.module
    sed '/^.*module.*load.*release\/arm_acs_connor_v9.*$/a\module load release\/arm_acs_connor_v9\/'"${POS_ARGS[0]}"'' -i ${MAIN}/lib/modules/compute.module
    git diff ${MAIN}/lib/modules/compute.module
  else
    if [ "$KEEP" != "YES" ]; then
      p4 edit ${MAIN}/compute.module && p4 revert ${MAIN}/compute.module && p4 edit ${MAIN}/compute.module
    fi
    sed -e '/^.*module.*load.*release\/arm_acs_connor_v9.*$/s/^/#/g' -i ${MAIN}/compute.module
    sed '/^.*module.*load.*release\/arm_acs_connor_v9.*$/a\module load release\/arm_acs_connor_v9\/'"${POS_ARGS[0]}"'' -i ${MAIN}/compute.module
  fi
}
main()           { z "$(vl printenv VL_PROJECT_ROOT)"; }
dvmainThinhl()   { z $MAIN/$dv_main; }
svmainThinhl()   { z $MAIN/$sv_main; }
tbcpuThinhl()    { z $MAIN/$cpu_tb; }
rtlcpuThinhl()   { z $MAIN/rtl/Subsystems/Cpu; }
rtlmtxThinhl()   { z $MAIN/rtl/Subsystems/Matrix; }
regcpuThinhl()   { z ${MAIN}/uarch/reg/Subsystems/Cpu; }
tbpqtThinhl()    { z ${MAIN}/$sub_pxt; }
dvcpuThinhl()    { z ${MAIN}/$sub_cpu; }
sveteThinhl()    { z ${MAIN}/$sub_svcpu/dpi/ete_checker; }
myeteThinhl()    { z $WORK/02playGround/my_ete_checker/; }
dvavpThinhl()    { z $MAIN/$sub_avp; }
dvaiceThinhl()   { z $MAIN/dv/env/Subsystems/tile/aice/archdv; }
dvfcThinhl()     { z $MAIN/$sub_fc; }
dvravenThinhl()  { z $MAIN/$sub_raven; }
dvackThinhl()    { z $MAIN/$sub_ack; }
svcpuThinhl()    { z $MAIN/$sub_svcpu; }
svcommonThinhl() { z $MAIN/dv/lib/common/sv; }
svfcThinhl()     { z $MAIN/dv/lib/fullchip/sv/; }
svmznThinhl()   { z $MAIN/dv/lib/fullchip/sv/units/fc_mizani; }
dvgpussThinhl()  { z $MAIN/dv/env/Subsystems/gpuss; }
svgpussThinhl()  { z $MAIN/dv/env/Subsystems/gpuss; }
svaicpussThinhl() { z $MAIN/dv/env/Subsystems/aicpuss; }
svpqtThinhl()    { z $MAIN/$sub_dv_pqt; }
dvmainThinhl()   { z $MAIN/dv; }
svccm4Thinhl()   { z $MAIN/$sub_svccm4; }
svmtxThinhl()    { z $MAIN/$sub_svcpu_mtx; }
mscThinhl()      { z $MAIN/$sub_svcpu/units/msc; }
mmaThinhl()      { z $MAIN/$sub_svcpu/units/mma; }
dvpqtThinhl()    { z $MAIN/$sub_pqt; }
dvpxtThinhl()    { z $MAIN/$sub_pqt/..; }
regrsThinhl()    { z $MAIN/REGRS; }
tlistThinhl()    { z $MAIN/$sub_regr; }
dvdiesThinhl()   { z $MAIN/$sub_dies; }
csscThinhl()     { z $MAIN/spy/oapp/cssc; }
rprfmThinhl()    { z $MAIN/spy/oapp/feat_rprfm;  }
nnsThinhl()      { z $MAIN/spy/osys/nns; }
aprsandboxThinhl()  { z $MAIN/spy/imp_def/ampere_sandbox; }
etetestThinhl()  { z $MAIN/spy/trace/ete; }
sprresetThinhl() { z $MAIN/spy/osys/reset; }
trbetestThinhl() { z $MAIN/spy/trace/trbe; }
binavpThinhl()   { drop ${MAIN}/bin/avp; }
vlconfigThinhl() { drop ${MAIN}/vlconfig; }
elfs()           { z ${MAIN}/$sub_elfs; }
elfsiss()        { z ${MAIN}/$sub_elfs_iss; }
ackete()         { z ${MAIN}/$sub_ete_checker; }
acketeiss()      { z ${MAIN}/$sub_ete_checker_iss; }
makeavp()        { drop ${MAIN}/c/Makefile; }
vm()             { drop ${MAIN}/$1; }
02playGround()   { z $WORK/02playGround; }
01scripts()      { z $WORK/01scripts; }
tt() {
  if  test -d "$1"; then
    if [[ $1 == *"run"*"dir"* ]]; then
      /bin/tree -I '*flex*|run.log.*' -fL 1 --dirsfirst $1
    else
      /bin/tree -I '*flex*|run.log.*' -fL 3 --dirsfirst $1
    fi
  else
    if [[ $(dirname $1) == *"run"*"dir"* ]]; then
      /bin/tree -I '*flex*|run.log.*' -fL 1 --dirsfirst $(dirname $1)
    else
      /bin/tree -I '*flex*|run.log.*' -fL 3 --dirsfirst $(dirname $1)
    fi
  fi

}
advanced_ls() {
  if ! command -v eza >/dev/null 2>&1; then
    command ls -la -- "$PWD"
    return
  fi
  local file_count
  file_count=$(command ls -1q "$PWD" | wc -l)
  if [[ "$PWD" == "$HOME/.dotfiles"* ]]; then
    eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -l -a "$PWD"
  else
    if [ $file_count -le 40  ]
    then
      eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -lg "$PWD"
    else
      eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first "$PWD"
    fi
  fi
}
export -f advanced_ls

lazycp() { yes | cp -irf $WORK/domino_fe_ete/$1 $WORK/domino_fe_ete2/$1; }
Color_Off='\033[0m'
Yellow='\033[0;33m'
ackete_run() {
  if ! command -v vl >/dev/null 2>&1 || [ -z "${AVP_ROOT:-}" ] || [ -z "$AEM_EXECUTABLE" ] || [ -z "$AEM_TBAL_LIBRARY" ] || [ -z "$AEM_RSG_LIBRARY" ]; then
    echo 'ackete_run requires vl, AVP_ROOT, AEM_EXECUTABLE, AEM_TBAL_LIBRARY and AEM_RSG_LIBRARY' >&2
    return 1
  fi
  rm -rf run_dir_$1
  echo "make run_dir_$1"
  mkdir run_dir_$1
  echo "make trace_files"
  mkdir run_dir_$1/trace_files
  cp $1 run_dir_$1/$1
  cd run_dir_$1
  echo -e "${Yellow}vl python3 $AVP_ROOT/bin/gen_test_bin_cpu_ini --elf $1${Color_Off}"
  vl python3 "$AVP_ROOT/bin/gen_test_bin_cpu_ini" --elf "$1"
  vl -c "$(vl printenv ETE_CONF)" "$AEM_EXECUTABLE" -t -F -P "$AEM_TBAL_LIBRARY" -F -P "$AEM_RSG_LIBRARY" -f "$HOME/222.conf" -C "elfloader.elf=$1" -C "TRACE.tarmac.trace-file=./$1.tarmac.trace"
  echo -e "${Yellow}vl gloss -e $1 $1.tarmac.trace -f8${Color_Off}"
  vl gloss -e $1 $1.tarmac.trace -f8
  cd ..
}
p4revertall() { p4 opened | sed 's/#.*//g' | xargs -n 1 p4 revert; }
p4default() { p4 opened | sed 's/#.*//g' | xargs -n 1 p4 reopen -c default; }
p4removeshelve() { p4 shelve -d -c $1 && p4 change -d $1; }
p4pending() { p4 changes -u $(whoami) -s pending; }
p4reshelve() { vl python3 "$SCRIPTS_HOME/18_p4_re_shelve.py"; }
p4rshelveall() { p4 opened | sed 's/#.*//g' | xargs -n 1 p4reshelve -s $1 -f; }
p4notedit() { p4 diff -f -sa; }
p4notadd() { find . -type f | while read f ; do p4 add -f -n "$f" | grep -e '- opened for add' >/dev/null && echo "A $f"; done; }
image64elf() { gunzip -c $1 > image64.elf; }
acslate_thinhl() {
  z "$ACS_ROOT"
  is_git=0
}
rc() { python3 $WORK/01scripts/24_register_check.py $@; }
#urg() { vl containerize --container rhel8 urg $@; }
vd() {
  filename=$1
  if [ $# -eq 1 ]; then
    vimdiff $1 $(basename $1)
  else
    vimdiff $@
  fi
}
buildArmAcs() {
  vl python3 $WORK/01scripts/27_acs_ack_build.py
}


nv() {
  fl=""
  if [ $# -eq 0 ]; then
    nvim
  else
    for file in "$@"; do
      if [[ $file =~ ^spy\/.*\.(spy) ]] || [[ $file =~ ^c\/.*\.(c)  ]]; then
        loc_file=$(vl printenv AVP_ROOT)/$file
      elif [[ $file =~ ^dv\/env\/Subsystems\/.*  ]] || [[ $file =~ ^dv\/lib\/Subsystems/\.* ]]; then
        loc_file=$(vl printenv VL_PROJECT_ROOT)/$file
      else
        loc_file=$file
      fi
      fl+="$loc_file "
    done;
    nvim -O $fl
  fi
}
v() {
  fl=""
  if [ $# -eq 0 ]; then
    vim
  else
    for file in "$@"; do
      if [[ $file =~ ^spy\/.*\.(spy) ]] || [[ $file =~ ^c\/.*\.(c)  ]]; then
        loc_file=$(vl printenv AVP_ROOT)/$file
      elif [[ $file =~ ^dv\/env\/Subsystems\/.*  ]] || [[ $file =~ ^dv\/lib\/Subsystems/\.* ]]; then
        loc_file=$(vl printenv VL_PROJECT_ROOT)/$file
      else
        loc_file=$file
      fi
      fl+="$loc_file "
    done;
    vim -O $fl
  fi
}

aem()                   { vl VAL_VAL_AEMvA $@; }
avptools()                { z $(vl printenv AVP_ROOT)/lib/python3/ampere/avptools; }
bj()                    { bjobs -w $@; }
bundle()                { z $HOME/.vim/bundle/ $@; }
c()                     { clear; advanced_ls $@; }
chuanhoa()              { python3 "$SCRIPTS_HOME/17_chuan_hoa_command.py" "$@"; }
fdg()                   { fd -g "*$1*" ${@:2}; }
gl()                    { readlink -f $@; }
gwc()                   { grep -niE --color=always $@; }
gz()                    { tar -xvf $@; }
iss()                   { z "$ISS_ROOT" "$@"; }
libtree()               { libtree -p $@; }
manaem()                { vl man VAL_VAL_AEMvA; }
mem()                   { du -sh $@; }
msccover()              { [ -n "$MSC_COVERAGE_DIR" ] || { echo 'Set MSC_COVERAGE_DIR first' >&2; return 1; }; vl fet verdicov +fet.verdicov.covdir="$MSC_COVERAGE_DIR/$1.vdb" & }
my_ete_checker()        { $WORK/01scripts/ete_checker.sh $@; }
my_trc_trc_pkt_lister() { $WORK/01scripts/trc_pkt_lister.sh $@; }
myval()                 { z $WORK/arm/validation/ $@; }
p4st()                  { $WORK/01scripts/p4status.sh $@; }
py()                    { python3 $@; }
tree()                  { /bin/tree -f $@; }
valthinhl()             { z $WORK/arm/validation/ $@; }
zz()                    { z .. $@; }
alias cc="cd - && ll"
alias avp2="avpto"
alias gr="rg --glob !tags --no-heading"
alias gri="rg --glob !tags --ignore-case --no-heading"
alias head="head -n 20"
alias ll="advanced_ls"
if command -v eza >/dev/null 2>&1; then
  alias la="eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -l -a"
  alias ld="eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -l -d */"
  alias ls="eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first"
  alias lt="eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -l --sort=newest"
  alias lx="eza --hyperlink --show-symlinks --no-filesize --icons=always --color=always --sort=Name --group-directories-first -lX"
else
  alias la='ls -la'
  alias ld='ls -ld */'
  alias lt='ls -lt'
  alias lx='ls -lX'
fi
alias mkdir="mkdir -p"
alias mv=" mv -i"
alias rm="rm -I"  # safer: ask once before removing many files
alias tail="tail -n 25"
genautorun() { bash $WORK/01scripts/34_select_autogen_run_script.sh; }
regrlink() { echo 'https://den-web.amperecomputing.com/regrdb-tool/regrdetail?id='$(echo "$1" | sed 's/[^0-9]//g'); }
refinecmd() { python3 $WORK/01scripts/35_refine_cmd.py $@; }
spydiff() { vd $WORK/arm_avp_git_$2/$1 $WORK/arm_avp_git_$3/$1; }
catat() { $WORK/01scripts/catat.sh $@; }
vimManager() { z $HOME/.vim; }
rtl() { z ./build_dir/rtl/Subsystems/; }
f() {
  FZF_F_CMD="fzf --reverse --height 80% --preview-window=right:40% --height 80%"
  where="$@"
  if [[ "$where" == "tbcpuThinhl" ]]; then
    open_f=$(find $MAIN/$cpu_tb -type f | $FZF_F_CMD)
  elif [[ "$where" == "dvcpuThinhl" ]]; then
    open_f=$(find ${MAIN}/$sub_cpu -type f | $FZF_F_CMD)
  elif [[ "$where" == "svcpuThinhl" ]]; then
    open_f=$(find ${MAIN}/$sub_svcpu -type f | $FZF_F_CMD)
  fi
  v $open_f
}
complete -W "tbcpuThinhl svcpuThinhl dvcpuThinhl" f
alias chatgpt="bsub -q interactive -Is codex --model gpt-5.6-terra"
