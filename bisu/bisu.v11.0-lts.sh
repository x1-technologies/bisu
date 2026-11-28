#!/usr/bin/env bash
# shellcheck shell=bash
# shellcheck disable=SC2071,SC1087,SC2159,SC2070,SC2155,SC2046,SC2206,SC2154,SC2157,SC2128,SC2120,SC2178,SC2086,SC2009,SC2015,SC2004,SC2005,SC1003,SC1091,SC2034
# shellcheck disable=SC2207,SC2181,SC2018,SC2019,SC2059,SC2317,SC2064,SC2188,SC1090,SC2106,SC2329,SC2235,SC1091,SC2153,SC2076,SC2102,SC2324,SC2283,SC2179,SC2162
# shellcheck disable=SC2170,SC2219,SC2090,SC2190,SC2145,SC2294,SC2124,SC2139,SC2163,SC2043,SC2292,SC2250,SC2088
########################################################## BISU_START: Bash Internal Simple Utils ##############################################################
## Official Web Site: https://bisu.x1-tech.com
## Recommended BISU PATH: /usr/local/bin/bisu
## Have a fresh installation of BISU by copying and pasting the command below
## curl -sL https://g.x1-tech.com/bisu-file -o ./bisu && chmod +x ./bisu && sudo ./bisu -f install
# Define BISU VERSION
readonly BISU_VERSION="11.0.10000"
export BISU_VERSION
# Set BISU's last release date
readonly BISU_LAST_RELEASE_DATE="2026-11-28Z"
export BISU_LAST_RELEASE_DATE
# Minimal Bash Version
readonly BISU_MINIMAL_BASH_VERSION="5.0.0"
export BISU_MINIMAL_BASH_VERSION
# BISU info uri
readonly BISU_INFO_URI="https://bisu.x1-tech.com"
export BISU_INFO_URI
# Default title
export BISU_DEFAULT_TITLE="-bash"
# Auto line-break length
export BISU_LINE_BREAK_LENGTH=240
# Required external commands list
export BISU_REQUIRED_EXTERNAL_COMMANDS=(
    'awk' 'sed' 'grep' 'head' 'cut' 'tr' 'od' 'xxd' 'bc' 'uuidgen' 'md5sum' 'tee' 'sort' 'uniq' 'date'
)
# Read-only actions avoiding AML lock
export BISU_ACTIONS_RO=(
    'version' 'v' 'info' 'usage' 'doc' 'help' 'h' 'callfunc' 'installed' 'alive'
)
# Auto run commands
export BISU_AUTORUN=()
# Required scripts
export BISU_REQUIRED_SCRIPTS=()
# Exit with commands
export BISU_EXIT_WITH_COMMANDS=()
# fork limit for per process
export BISU_SAFE_FORK_LIMIT=16
# BISU Signature verification switch
export BISU_VERIFY_SIG=${BISU_VERIFY_SIG:-"true"}
# Specific Empty Expression
readonly BISU_EMPTY_EXPR="0x00"
export BISU_EMPTY_EXPR
# Set a critical point for big specs (default value is 1048576(bytes), 1M)
readonly BISU_BIG_SPEC_CRITICAL_POINT=1048576
export BISU_BIG_SPEC_CRITICAL_POINT
# Error message prefix
export BISU_ERROR_MSG_PREFIX="[<fg_orange>Error</fg_orange>] "
# BISU File URL
readonly BISU_FILE_URL="https://g.x1-tech.com/bisu-file"
export BISU_FILE_URL
# BISU ASC File URL
readonly BISU_ASC_FILE_URL="https://g.x1-tech.com/bisu-asc-file"
export BISU_ASC_FILE_URL
# Global Variables
TMPDIR="/tmp" && [ -w "$TMPDIR" ] || TMPDIR="$(dirname $(mktemp -d))" && readonly TMPDIR && export TMPDIR
HOME=${HOME:-$(getent passwd $(id -u) 2>/dev/null | cut -d: -f6)} && readonly HOME && export HOME
export PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
export PS4='+${BASH_SOURCE}:${LINENO}:${FUNCNAME[0]:+${FUNCNAME[0]}(): }'
export BISU_CURRENT_LOG_FILE_DIR=""                                         # Current Log file dir
export BISU_ROOT_LOG_FILE_DIR="/var/log"                                    # Root Log file dir
export BISU_USER_LOG_FILE_DIR="$HOME/.local/var/log"                        # User Log file dir
export BISU_TARGET_PATH_PREFIX="/usr/local/bin"                             # Default target path for moving scripts
export BISU_TERMUX_TARGET_PATH_PREFIX="/data/data/com.termux/files/usr/bin" # Android Termux target path for moving scripts
export BISU_ROOT_LOCK_FILE_DIR="/var/run"
export BISU_USER_LOCK_FILE_DIR="$HOME/.local/var/run"
export BISU_LOCK_FILE_DIR="$TMPDIR"
export BISU_LOCK_ID=""
export BISU_LOCK_FILE=""
export BISU_FIFO_DIR="$TMPDIR/bisu_fifo"
export BISU_KERNEL_INFO=""
export BISU_KERNEL_NAME=""
export BISU_KERNEL_VERSION=""
export BISU_OS_INFO=""
export BISU_OS_NAME=""
export BISU_OS_VERSION=""
export BISU_LOG_BUFFER=()
export BISU_START_TIME="$EPOCHREALTIME"
# BISU path
readonly BISU_FILE_PATH="${BASH_SOURCE[0]}"
export BISU_FILE_PATH
# The user's config dir
export BISU_USER_CONF_DIR=""
# BISU start flag
export BISU_START_FLAG=0
# Lock held
export BISU_LOCK_HELD=0
# Machine's current username
export BISU_UNIX_USERNAME=""
# Machine's hostname
export BISU_UNIX_HOSTNAME=""
# The current process id
readonly BISU_CU_PID=$$
export BISU_CU_PID
# The current file path
readonly BISU_CU_FILE_PATH=$(eval printf '%s' "$0")
export BISU_CU_FILE_PATH
# The current file name
readonly BISU_CU_FILE_NAME=$(basename "$BISU_CU_FILE_PATH")
export BISU_CU_FILE_NAME
# The current args by the actual script
readonly BISU_CU_ARGS=("$@")
export BISU_CU_ARGS
# The current command by the actual script
export BISU_CU_COMMAND=""
# The action currently specified
export BISU_CU_ACTION=""
# Required external commands list
BISU_CU_REQUIRED_COMMANDS=(${BISU_CU_REQUIRED_COMMANDS[@]:-})
# Read-only actions avoiding AML lock for user definitions
BISU_CU_ACTIONS_RO=(${BISU_CU_ACTIONS_RO[@]:-})
# Auto run commands
BISU_CU_AUTORUN_COMMANDS=(${BISU_CU_AUTORUN_COMMANDS[@]:-})
# Required scripts
BISU_CU_REQUIRED_SCRIPTS=(${BISU_CU_REQUIRED_SCRIPTS[@]:-})
# Exit with commands
BISU_CU_EXIT_WITH_COMMANDS=(${BISU_CU_EXIT_WITH_COMMANDS[@]:-})
# Set this utility's name
BISU_CU_NAME=${BISU_CU_NAME:-}
# Set this utility's version number
BISU_CU_VERSION=${BISU_CU_VERSION:-"1.0"}
# Set this utility's last release date
BISU_CU_LAST_RELEASE_DATE=${BISU_CU_LAST_RELEASE_DATE:-}
# Set this utility's doc URI
BISU_CU_INFO_URI=${BISU_CU_INFO_URI:-}
# Set this utility's asc sig file URL
BISU_CU_ASC_FILE_URL=${BISU_CU_ASC_FILE_URL:-}
# Signature verification switch
BISU_CU_VERIFY_SIG=${BISU_CU_VERIFY_SIG:-"false"}
# GPG Signature algorithm set
BISU_CU_GPG_SIG_ALGO=${BISU_CU_GPG_SIG_ALGO:-"sha256"}
# Installation target dir
BISU_CU_TARGET_DIR=${BISU_CU_TARGET_DIR:-}
# Atomic mutex lock switch for single-threaded utilities
BISU_USE_AML_LOCK=${BISU_USE_AML_LOCK:-"true"}
# Style code injection function
BISU_STYLE_CODE_INJECTION_FUNC=${BISU_STYLE_CODE_INJECTION_FUNC:-"__style_code_injection"}
# Debug Switch
BISU_DEBUG_MODE=${BISU_DEBUG_MODE:-"false"}

# Robust and POSIX-compliant isset function
Bisu::isset() {
    local name index pattern
    for arg in "$@"; do
        # Parse "name[index]" vs "name"
        case "$arg" in
        *\[*\]*)
            name="${arg%%\[*}"
            index="${arg#*\[}"
            index="${index%\]*}"
            # Strip quotes from index if present
            if [[ $index == \"*\" ]]; then
                index="${index#\"}"
                index="${index%\"}"
            fi
            ;;
        *)
            name="$arg"
            index=""
            ;;
        esac
        # Check if base variable exists
        if ! declare -p "$name" >/dev/null 2>&1; then
            return 1
        fi
        # If an index/key is given, verify it exists in the array
        if [ -n "$index" ]; then
            pattern='\["?'"$index"'"]='
            if ! [[ $(declare -p "$name" 2>/dev/null) =~ $pattern ]]; then
                return 1
            fi
        fi
    done
    return 0
}

# Method: Bisu::is_big_spec v1
Bisu::is_big_spec() {
    declare -n ref="$1" 2>/dev/null
    case "$2" in
    string)
        ((${#ref} >= BISU_BIG_SPEC_CRITICAL_POINT)) || return 1
        ;;
    array)
        ((${#ref[@]} >= BISU_BIG_SPEC_CRITICAL_POINT)) || return 1
        ;;
    auto | *)
        case $(declare -p -- "$1" 2>/dev/null) in
        "declare -a "* | "declare -A "*) ((${#ref[@]} >= BISU_BIG_SPEC_CRITICAL_POINT)) || return 1 ;;
        "declare -- "*) ((${#ref} >= BISU_BIG_SPEC_CRITICAL_POINT)) || return 1 ;;
        *) return 1 ;;
        esac
        ;;
    esac
    return 0
}

# Method: Bisu::trim v3
# Adaptive, POSIX-aware trim function (UTF-8 friendly, high-performance)
# Usage: Bisu::trim "string" [chars] [case_insensitive]
#   chars: characters to trim (default: POSIX space class)
#   case_insensitive: "true"|"false"
# Behavior: adaptive threshold controlled by BISU_BIG_SPEC_CRITICAL_POINT (non-negative int, default 4096).
#           For inputs >= threshold the function uses awk (robust for large/UTF-8 data).
#           For smaller inputs it uses pure-Bash paths for best performance.
Bisu::trim() {
    local str="$1"
    local chars="${2:-}"
    local raw_ci="${3:-false}"
    local endpoints="${4:-3}"
    local len ci

    # Validate and normalize parameters
    [[ "$raw_ci" =~ ^(true|false)$ ]] || raw_ci="false"
    [[ "$raw_ci" == "true" ]] && ci=1 || ci=0
    [[ "$endpoints" =~ ^[123]$ ]] || endpoints=3

    # Read from stdin if no arguments
    [[ $# -eq 0 ]] && str=$(</dev/stdin)

    local is_big_spec="false"
    Bisu::is_big_spec "str" "string" && is_big_spec="true"

    # ---- whitespace default fast-path ----
    if [[ "$chars" =~ ^[[:space:]]*$ ]]; then
        if [[ "$is_big_spec" == "false" ]]; then
            # Pure Bash trimming for small strings (UTF-8 safe)
            ((endpoints == 1 || endpoints == 3)) && str="${str#"${str%%[![:space:]]*}"}"
            ((endpoints == 2 || endpoints == 3)) && str="${str%"${str##*[![:space:]]}"}"
            printf '%s\n' "$str"
            return 0
        else
            # Large input: robust awk path
            if ((endpoints == 1)); then
                str=$(awk -v chars='[[:space:]]' -v IGNORECASE="$ci" '{ gsub("^" chars "+",""); print }' <<<"$str" 2>/dev/null)
            elif ((endpoints == 2)); then
                str=$(awk -v chars='[[:space:]]' -v IGNORECASE="$ci" '{ gsub(chars "+$",""); print }' <<<"$str" 2>/dev/null)
            else
                str=$(awk -v chars='[[:space:]]' -v IGNORECASE="$ci" '{ gsub("^" chars "+",""); gsub(chars "+$",""); print }' <<<"$str" 2>/dev/null)
            fi
            printf '%s\n' "$str"
            return 0
        fi
    fi

    # ---- custom characters branch ----
    if [[ "$is_big_spec" == "true" ]]; then
        # Large input: awk path, robust UTF-8
        local awk_chars_class=$chars
        awk_chars_class=${awk_chars_class//\\/\\\\}
        awk_chars_class=${awk_chars_class//]/\\]}
        awk_chars_class=${awk_chars_class//^/\\^}
        awk_chars_class=${awk_chars_class//-/\\-}
        awk_chars_class=${awk_chars_class//[/\\[}
        awk_chars_class="[$awk_chars_class]"

        case $endpoints in
        1) str=$(awk -v chars="$awk_chars_class" -v IGNORECASE="$ci" '{ gsub("^" chars "+",""); print }' <<<"$str" 2>/dev/null) ;;
        2) str=$(awk -v chars="$awk_chars_class" -v IGNORECASE="$ci" '{ gsub(chars "+$",""); print }' <<<"$str" 2>/dev/null) ;;
        3) str=$(awk -v chars="$awk_chars_class" -v IGNORECASE="$ci" '{ gsub("^" chars "+",""); gsub(chars "+$",""); print }' <<<"$str" 2>/dev/null) ;;
        esac
        printf '%s\n' "$str"
        return 0
    fi

    # Small input & custom chars: pure Bash trimming
    local -A trim_map=()
    local ch chkey
    while IFS= read -r -n1 ch; do
        [ -z "$ch" ] && continue
        if ((ci)); then
            chkey=${ch,,}
        else
            chkey=$ch
        fi
        trim_map["$chkey"]=1
    done <<<"$chars"

    # Left Bisu::trim
    if ((endpoints == 1 || endpoints == 3)); then
        while [ -n "$str" ]; do
            ch="${str:0:1}"
            if ((ci)); then
                chkey=${ch,,}
            else
                chkey=$ch
            fi
            [[ ${trim_map[$chkey]+_} ]] || break
            str=${str#?}
        done
    fi

    # Right Bisu::trim
    if ((endpoints == 2 || endpoints == 3)); then
        while [ -n "$str" ]; do
            ch="${str: -1}"
            if ((ci)); then
                chkey=${ch,,}
            else
                chkey=$ch
            fi
            [[ ${trim_map[$chkey]+_} ]] || break
            str=${str%?}
        done
    fi

    printf '%s\n' "$str"
    return 0
}

# Adaptive, POSIX-aware Bisu::ltrim function (UTF-8 friendly, high-performance)
# Usage: Bisu::ltrim "string" [chars] [case_insensitive]
#   chars: characters to Bisu::trim (default: POSIX space class)
#   case_insensitive: "true"|"false" (validated via Bisu::in_array; default "false")
Bisu::ltrim() {
    Bisu::trim "$1" "$2" "$3" "1" || return 1
    return 0
}

# Adaptive, POSIX-aware Bisu::rtrim function (UTF-8 friendly, high-performance)
# Usage: Bisu::rtrim "string" [chars] [case_insensitive]
#   chars: characters to Bisu::trim (default: POSIX space class)
#   case_insensitive: "true"|"false" (validated via Bisu::in_array; default "false")
Bisu::rtrim() {
    Bisu::trim "$1" "$2" "$3" "2" || return 1
    return 0
}

# Function to validate a variable name
Bisu::is_valid_var_name() {
    local var_name="$1"
    var_name="${var_name#"${var_name%%[![:space:]]*}"}" # Bisu::ltrim
    var_name="${var_name%"${var_name##*[![:space:]]}"}" # Bisu::rtrim
    if [[ -z "$var_name" || ! "$var_name" =~ ^[a-zA-Z_][a-zA-Z0-9_]*$ ]]; then
        return 1
    fi
    return 0
}

# Function to validate a function name
Bisu::is_valid_func_name() {
    local func_name="$1"
    func_name="${func_name#"${func_name%%[![:space:]]*}"}" # Bisu::ltrim
    func_name="${func_name%"${func_name##*[![:space:]]}"}" # Bisu::rtrim
    if [[ -z "$func_name" || ! "$func_name" =~ ^[a-zA-Z_][a-zA-Z0-9_:]*$ ]]; then
        return 1
    fi
    return 0
}

# Set a variable with validation.
Bisu::set() {
    local name=$(Bisu::trim "$1")
    shift
    Bisu::is_valid_var_name "$name" || return 1
    printf -v "$name" '%s' "$@" 2>/dev/null || return 1
    return 0
}

# BISU file path
Bisu::bisu_file_path() {
    printf '%s' "$BISU_FILE_PATH"
}

# BISU file name
Bisu::bisu_filename() {
    printf '%s' $(basename $(Bisu::bisu_file_path))
}

# Bisu::output
# Description:
#   Outputs a message with optional style tags, optional newline, and optional logging-only mode.
#   Unknown tags are treated literally. Style tags use an associative map of ANSI codes.
#   No nested functions/sub-functions are used — logic is inlined to comply with constraints.
# Dependencies (assumed to exist and behave correctly):
#   Bisu::trim, Bisu::in_array, Bisu::is_func, Bisu::safe_callfunc, Bisu::assoc_array_merge,
#   Bisu::current_log_file
Bisu::output() {
    # args
    local message="$1"
    local use_newline
    use_newline="$(Bisu::trim "$2")"
    Bisu::in_array "$use_newline" "true" "false" || use_newline="true"
    local log_only
    log_only="$(Bisu::trim "$3")"
    Bisu::in_array "$log_only" "true" "false" || log_only="false"

    # Only attempt tag parsing if message appears to contain '<' and '>'
    if [[ $message == *\<*\>* ]]; then
        # Predefined style codes (associative array)
        declare -A style_codes=(
            [reset]=$'\033[0m' [bold]=$'\033[1m' [dim]=$'\033[2m' [underline]=$'\033[4m'
            [blink]=$'\033[5m' [reverse]=$'\033[7m' [hidden]=$'\033[8m'
            [fg_black]=$'\033[30m' [fg_red]=$'\033[31m' [fg_green]=$'\033[32m' [fg_yellow]=$'\033[33m'
            [fg_orange]=$'\033[38;5;166m' [fg_blue]=$'\033[34m' [fg_magenta]=$'\033[35m'
            [fg_cyan]=$'\033[36m' [fg_white]=$'\033[37m' [fg_bright_black]=$'\033[90m'
            [fg_bright_red]=$'\033[91m' [fg_bright_green]=$'\033[92m' [fg_bright_yellow]=$'\033[93m'
            [fg_bright_blue]=$'\033[94m' [fg_bright_magenta]=$'\033[95m' [fg_bright_cyan]=$'\033[96m'
            [fg_bright_white]=$'\033[97m' [bg_black]=$'\033[40m' [bg_red]=$'\033[41m' [bg_green]=$'\033[42m'
            [bg_yellow]=$'\033[43m' [bg_blue]=$'\033[44m' [bg_magenta]=$'\033[45m' [bg_cyan]=$'\033[46m'
            [bg_white]=$'\033[47m' [bg_bright_black]=$'\033[100m' [bg_bright_red]=$'\033[101m'
            [bg_bright_green]=$'\033[102m' [bg_bright_yellow]=$'\033[103m' [bg_bright_blue]=$'\033[104m'
            [bg_bright_magenta]=$'\033[105m' [bg_bright_cyan]=$'\033[106m' [bg_bright_white]=$'\033[107m'
        )

        # Inject custom style codes if injection function exists
        if Bisu::is_func "$BISU_STYLE_CODE_INJECTION_FUNC"; then
            local injected
            injected="$(Bisu::safe_callfunc "$BISU_STYLE_CODE_INJECTION_FUNC" $(printf '%s ' "$@"))"
            injected="$(Bisu::trim "$injected")"
            if [ -n "$injected" ]; then
                # Put injected into an array of one element, then merge into style_codes via assumed helper
                injected=("$injected")
                Bisu::assoc_array_merge "style_codes" "injected" "style_codes"
            fi
        fi

        # Tag stack holds entries like: "<type>:<name>:<start_index>"
        # type is one of "fx" (effects), "fg" (foreground), "bg" (background)
        declare -a tag_stack=()
        local result="" # final output string (with ANSI codes inserted)
        local seg=""    # accumulated literal characters between tags
        local i=0
        local len=${#message}

        # Inline helper: compute outer prefix from current tag_stack
        # (no nested function; computed where needed)
        # Loop through message characters
        while ((i < len)); do
            local ch="${message:i:1}"

            # Normal character accumulation (not a tag start)
            if [[ "$ch" != "<" ]]; then
                seg+="$ch"
                ((i++))
                continue
            fi

            # Potential tag: collect until next '>' (or end)
            local j=$((i + 1))
            local tag_content=""
            while ((j < len)) && [[ "${message:j:1}" != ">" ]]; do
                tag_content+="${message:j:1}"
                ((j++))
            done

            # If we reached end without finding '>', treat '<' as literal
            if ((j >= len)); then
                seg+="$ch"
                ((i++))
                continue
            fi

            # We found a tag candidate; build full tag and advance i past it
            local full_tag="<${tag_content}>"
            i=$((j + 1))

            # Flush accumulated plain segment with appropriate outer prefix
            # Compute outer prefix from tag_stack inline
            local outer_prefix=""
            {
                local found_fx="" found_fg="" found_bg=""
                local entry t n rest
                for entry in "${tag_stack[@]}"; do
                    t="${entry%%:*}"
                    rest="${entry#*:}"
                    n="${rest%%:*}"
                    case "$t" in
                    fx) found_fx="$n" ;;
                    fg) found_fg="$n" ;;
                    bg) found_bg="$n" ;;
                    esac
                done
                [ -n "$found_fx" ] && outer_prefix+="${style_codes[$found_fx]}"
                [ -n "$found_fg" ] && outer_prefix+="${style_codes[$found_fg]}"
                [ -n "$found_bg" ] && outer_prefix+="${style_codes[$found_bg]}"
            }
            if [ -n "$seg" ]; then
                if [ -n "$outer_prefix" ]; then
                    result+="${outer_prefix}${seg}${style_codes[reset]}"
                else
                    result+="$seg"
                fi
                seg=""
            fi

            # Normalize tag whitespace
            local raw_tag="${tag_content#"${tag_content%%[![:space:]]*}"}"
            raw_tag="${raw_tag%"${raw_tag##*[![:space:]]}"}"
            if [ -z "$raw_tag" ]; then
                # empty tag like "<   >", treat literally
                seg+="$full_tag"
                continue
            fi

            # Closing tag handling: starts with '/'
            if [[ "${raw_tag:0:1}" == "/" ]]; then
                local close_name="${raw_tag:1}"
                # If stack empty, treat as literal
                if ((${#tag_stack[@]} == 0)); then
                    seg+="$full_tag"
                    continue
                fi

                # Pop top entry from stack
                local last_idx=$((${#tag_stack[@]} - 1))
                local top="${tag_stack[last_idx]}"
                unset 'tag_stack[last_idx]'
                tag_stack=("${tag_stack[@]}") # reindex

                # Parse top entry: type:name:start_idx
                local ttype rest name start_idx
                ttype="${top%%:*}"
                rest="${top#*:}"
                name="${rest%%:*}"
                start_idx="${rest#*:}"

                # If closing name matches the tag name of the popped entry
                if [[ "$name" == "$close_name" ]]; then
                    local inner_len=$((${#result} - start_idx))
                    if ((inner_len < 0)); then
                        inner_len=0
                    fi
                    local inner="${result:start_idx:inner_len}"
                    result="${result:0:start_idx}"

                    # If we have a known style code for this name and a recognized type, wrap
                    if [[ -n "${style_codes[$name]}" && -n "$ttype" ]]; then
                        # Recompute outer prefix after popping (inline)
                        local outer_after=""
                        {
                            local found_fx="" found_fg="" found_bg=""
                            local entry t n rest2
                            for entry in "${tag_stack[@]}"; do
                                t="${entry%%:*}"
                                rest2="${entry#*:}"
                                n="${rest2%%:*}"
                                case "$t" in
                                fx) found_fx="$n" ;;
                                fg) found_fg="$n" ;;
                                bg) found_bg="$n" ;;
                                esac
                            done
                            [ -n "$found_fx" ] && outer_after+="${style_codes[$found_fx]}"
                            [ -n "$found_fg" ] && outer_after+="${style_codes[$found_fg]}"
                            [ -n "$found_bg" ] && outer_after+="${style_codes[$found_bg]}"
                        }
                        result+="${style_codes[$name]}${inner}${style_codes[reset]}${outer_after}"
                    else
                        # Unknown style name at runtime or no type: just re-insert inner unstyled
                        result+="$inner"
                    fi
                else
                    # Mismatched closing tag: we don't honor ordering; just append inner content back as literal
                    local inner_len=$((${#result} - start_idx))
                    if ((inner_len < 0)); then
                        inner_len=0
                    fi
                    local inner="${result:start_idx:inner_len}"
                    result="${result:0:start_idx}${inner}"
                fi
                continue
            fi

            # Opening tag handling: take first token as tag name
            local tag_name="${raw_tag%%[[:space:]]*}"
            # Determine tag type inline (no helper): fx, fg, bg, or empty
            local ttype=""
            case "$tag_name" in
            fg_*) ttype="fg" ;;
            bg_*) ttype="bg" ;;
            bold | dim | underline | blink | reverse | hidden) ttype="fx" ;;
            *) ttype="" ;;
            esac

            # If known type or known explicit code, push to stack with current result length index
            if [[ -n "$ttype" || -n "${style_codes[$tag_name]}" ]]; then
                tag_stack+=("${ttype}:${tag_name}:${#result}")
            else
                # Unknown tag: treat literally
                result+="$full_tag"
            fi
        done

        # Flush any remaining segment after loop with current outer prefix
        local outer_prefix=""
        {
            local found_fx="" found_fg="" found_bg=""
            local entry t n rest
            for entry in "${tag_stack[@]}"; do
                t="${entry%%:*}"
                rest="${entry#*:}"
                n="${rest%%:*}"
                case "$t" in
                fx) found_fx="$n" ;;
                fg) found_fg="$n" ;;
                bg) found_bg="$n" ;;
                esac
            done
            [ -n "$found_fx" ] && outer_prefix+="${style_codes[$found_fx]}"
            [ -n "$found_fg" ] && outer_prefix+="${style_codes[$found_fg]}"
            [ -n "$found_bg" ] && outer_prefix+="${style_codes[$found_bg]}"
        }
        if [ -n "$seg" ]; then
            if [ -n "$outer_prefix" ]; then
                result+="${outer_prefix}${seg}${style_codes[reset]}"
            else
                result+="$seg"
            fi
        fi

        # The prepared message becomes result
        message="$result"
    fi

    # Choose printf command according to newline flag
    local command
    if [[ "$use_newline" == "true" ]]; then
        command="printf '%b\\n' \"$message\""
    else
        command="printf '%b' \"$message\""
    fi

    # Execute with folding and logging. Keep behavior: when log_only, suppress stdout.
    if [[ "$log_only" == "true" ]]; then
        eval "$command" 2>/dev/null |
            { fold -s -w "${BISU_LINE_BREAK_LENGTH:-160}" 2>/dev/null; } |
            tee -a -- "$(Bisu::current_log_file)" >/dev/null 2>&1 || return 1
    else
        eval "$command" 2>/dev/null |
            { fold -s -w "${BISU_LINE_BREAK_LENGTH:-160}" 2>/dev/null; } |
            tee -a -- "$(Bisu::current_log_file)" || return 1
    fi

    return 0
}

# Function to check if a command is existent
Bisu::command_exists() {
    local command=$(Bisu::trim "${1:-}")
    local strict_mode=$(Bisu::trim "${2:-false}")
    Bisu::in_array "$strict_mode" "true" "false" || strict_mode="false"
    [ -n "$command" ] || return 1
    eval "command -v \"$command\"" >/dev/null 2>&1 &
    local pid=$!
    wait "$pid"
    local status=$?
    [ "$status" -eq 0 ] || {
        [[ "$strict_mode" == "true" ]] && Bisu::error_exit "$command: command not found"
        return 1
    }
    return 0
}

# Function to check if commands are existent
Bisu::command_exists_async() {
    declare -A results # Associative array to store exit statuses keyed by command
    local cmds=("$@") pids=() pid i

    # Validate input: if no commands given, print warning and return
    if [ "${#cmds[@]}" -eq 0 ]; then
        return 0
    fi

    {
        # Launch async existence checks for each command
        for i in "${!cmds[@]}"; do
            local c
            c=$(Bisu::trim "${cmds[i]}")
            # Validate trimmed command and check existence
            Bisu::command_exists "$c" &
            pid=$!
            pids[i]=$pid
        done

        wait "$pid"
        # Wait for all background jobs and collect their exit codes reliably
        for i in "${!pids[@]}"; do
            wait "${pids[i]}"
            results["${cmds[i]}"]=$?
        done

        local inexistent_commands=()
        # Output results in original order
        for cmd in "${cmds[@]}"; do
            if [ "${results[$cmd]}" -ne 0 ]; then
                eval "inexistent_commands+=(\"$cmd\")"
            fi
        done

        printf '%s ' "${inexistent_commands[@]}"
        return 0
    } &
}

# Function to check if a func is defined
Bisu::is_func() {
    local command=$(Bisu::trim "$1")
    [ -n "$command" ] || return 1
    declare -F "$command" >/dev/null 2>&1 || return 1

    return 0
}

# Function to check if the command is executable
Bisu::command_executable() {
    local command=$(Bisu::trim "$1")
    [ -n "$command" ] || return 1
    if ! Bisu::is_func "$command" && ! Bisu::command_exists "$command"; then
        return 1
    fi

    return 0
}

# Function to check if the process is running
Bisu::process_is_running() {
    local pid="$1"
    pid="${pid#"${pid%%[![:space:]]*}"}" # Bisu::ltrim
    pid="${pid%"${pid##*[![:space:]]}"}" # Bisu::rtrim
    [[ "$pid" =~ ^[1-9][0-9]*$ ]] || exit_code=0
    kill -0 "$pid" >/dev/null 2>&1 || return 1
    return 0
}

# count processes number by running command
Bisu::processes_count() {
    local cmd=$(Bisu::trim "$1")
    local count=$(ps aux | grep -c "$cmd" 2>/dev/null) || {
        printf '0'
        return 1
    }
    count=$(Bisu::trim "$count")
    Bisu::is_nn_int "$count" || count=0
    printf '%s' "$count"
    return 0
}

# Quit the current command with a protocol-based signal
Bisu::quit() {
    local original_sigterm=$(trap -p SIGTERM)

    local exit_code=$1
    local pid="$2"
    pid="${pid#"${pid%%[![:space:]]*}"}" # Bisu::ltrim
    pid="${pid%"${pid##*[![:space:]]}"}" # Bisu::rtrim
    local quit_group="$3"
    quit_group="${quit_group#"${quit_group%%[![:space:]]*}"}" # Bisu::ltrim
    quit_group="${quit_group%"${quit_group##*[![:space:]]}"}" # Bisu::rtrim
    local force="$4"
    force="${force#"${force%%[![:space:]]*}"}" # Bisu::ltrim
    force="${force%"${force##*[![:space:]]}"}" # Bisu::rtrim

    local command=""
    local signal="TERM"

    if [[ "$pid" == "" ]]; then
        pid=$BISU_CU_PID
    fi

    Bisu::is_posi_int "$pid" || {
        Bisu::error_log "Can not terminate the specified process, incorrect pid of '${pid}'" "⚠️"
        return 1
    }

    [[ "$pid" =~ ^[1-9][0-9]*$ ]] || exit 1
    [[ "$exit_code" =~ ^[1-9][0-9]*$ ]] || exit_code=0
    [[ "$quit_group" == "true" || "$quit_group" == "false" ]] || quit_group="true"
    [[ "$force" == "true" || "$force" == "false" ]] || force="false"

    if [[ "$force" == "true" ]]; then
        signal="9"
    fi

    if [[ "$exit_code" != 0 ]]; then
        exit_code=1
    fi

    if Bisu::process_is_running "$pid"; then
        Bisu::execution_time
        if [[ "$pid" == "$BISU_CU_PID" ]]; then
            exit $exit_code
        fi

        trap '' SIGTERM 2>/dev/null
        if [[ "$quit_group" == "true" ]]; then
            command="kill -${signal} -- $pid"
        else
            command="kill -${signal} $pid"
        fi
        Bisu::exec_command "$command" "true"
        trap "$original_sigterm" SIGTERM 2>/dev/null
    fi

    exit $exit_code
}

# Dump
Bisu::dump() {
    echo "$@" >&1
    kill -TERM $BISU_CU_PID >/dev/null 2>&1 &
    disown %+ >/dev/null 2>&1
    exit 0
}

# Method: Bisu::current_command
# Description: According to its naming
Bisu::current_command() {
    if [ -z "$BISU_CU_COMMAND" ]; then
        printf '%s\n' "Invalid current command"
        kill -TERM $BISU_CU_PID >/dev/null 2>&1 &
        disown %+ >/dev/null 2>&1
        exit 1
    fi
    printf '%s' "$BISU_CU_COMMAND"
}

# Method: Bisu::current_args
# Description: According to its naming
Bisu::current_args() {
    local array_count=$(Bisu::array_count "BISU_CU_ARGS")
    [ $array_count -gt 0 ] || printf ''
    printf '%s\n' "${BISU_CU_ARGS[@]}"
}

# Method: Bisu::current_file_path
# Description: According to its naming
Bisu::current_file_path() {
    if [ -z $BISU_CU_FILE_PATH ] || ! Bisu::is_file "$BISU_CU_FILE_PATH"; then
        printf '%s\n' "Invalid current file path: $BISU_CU_FILE_PATH"
        kill -TERM $BISU_CU_PID >/dev/null 2>&1 &
        disown %+ >/dev/null 2>&1
        exit 1
    fi
    printf '%s' "$BISU_CU_FILE_PATH"
}

# Method: Bisu::current_filename
# Description: According to its naming
Bisu::current_filename() {
    if [ -z $BISU_CU_FILE_NAME ]; then
        printf '%s\n' "Invalid current file name"
        kill -TERM $BISU_CU_PID >/dev/null 2>&1 &
        disown %+ >/dev/null 2>&1
        exit 1
    fi
    printf '%s' "$BISU_CU_FILE_NAME"
}

# Method: Bisu::user_conf_dir
# Description: According to its naming
Bisu::user_conf_dir() {
    if [ -z $BISU_USER_CONF_DIR ]; then
        printf '%s\n' "Invalid user conf dir"
        kill -TERM $BISU_CU_PID >/dev/null 2>&1 &
        disown %+ >/dev/null 2>&1
        exit 1
    fi
    printf '%s' "$BISU_USER_CONF_DIR"
}

# Method: Bisu::user_backup_dir
# Description: According to its naming
Bisu::user_backup_dir() {
    printf '%s' "$(Bisu::user_conf_dir)/backup"
}

# Method: Bisu::current_dir
# Description: According to its naming
Bisu::current_dir() {
    printf '%s' $(dirname $(Bisu::current_file_path))
}

# The current log file
Bisu::current_log_file() {
    local log_file_dir=""
    local log_file=""
    local filename="$(Bisu::current_filename)"

    [ -n "$filename" ] || {
        printf '%s' "/dev/null"
        return
    }

    if [ -z "$BISU_CURRENT_LOG_FILE_DIR" ]; then
        if Bisu::is_root_user; then
            log_file_dir="$BISU_ROOT_LOG_FILE_DIR"
        else
            log_file_dir="$BISU_USER_LOG_FILE_DIR"
        fi

        log_file_dir=$(Bisu::trim "$log_file_dir")

        [ -n "$log_file_dir" ] || {
            log_file_dir="$HOME/.local/var/run"
        }

        BISU_CURRENT_LOG_FILE_DIR="$log_file_dir"
    fi

    log_file_dir="$BISU_CURRENT_LOG_FILE_DIR"
    Bisu::string_starts_with "$log_file_dir" "$BISU_USER_LOG_FILE_DIR" || Bisu::string_starts_with "$log_file_dir" "$BISU_ROOT_LOG_FILE_DIR" || {
        Bisu::error_log "Failed to mkdir: $log_file_dir"
        printf '%s' "/dev/null"
        return
    }

    local date_str="$(date +'%Y%m%d')"
    Bisu::is_valid_datetime "$date_str" || {
        printf '%s' "/dev/null"
        return
    }

    local month_str=$(Bisu::substr "$date_str" 0 6)
    local day_str=$(Bisu::substr "$date_str" 6 2)
    log_file_dir="$log_file_dir/$filename/$month_str"
    log_file="$log_file_dir/$day_str.log"

    Bisu::is_dir "$log_file_dir" || {
        command mkdir -p -- "$log_file_dir" >/dev/null 2>&1 || {
            printf '%s' "/dev/null"
            return
        }
        command chmod -R 755 -- "$log_file_dir" >/dev/null 2>&1 || {
            printf '%s' "/dev/null"
            return
        }
    }

    Bisu::is_file "$log_file" || {
        touch "$log_file" >/dev/null 2>&1 || {
            printf '%s' "/dev/null"
            return
        }
    }

    Bisu::is_file "$log_file" && [ -w "$log_file" ] || {
        printf '%s' "/dev/null"
        return
    }

    printf '%s' "$log_file"
}

# Method: Bisu::current_tmpdir
# Description: According to its naming
Bisu::tmpdir() {
    if [ -z $TMPDIR ]; then
        printf '%s\n' "Invalid tmpdir"
        kill -TERM $BISU_CU_PID >/dev/null 2>&1 &
        disown %+ >/dev/null 2>&1
        exit 1
    fi
    printf '%s' "$TMPDIR"
}

# Add a log record to buffer
Bisu::log_add() {
    Bisu::is_array "BISU_LOG_BUFFER" || {
        Bisu::log_msg "${BISU_ERROR_MSG_PREFIX}Illegal log buffer array."
        return 1
    }

    local msg="$1"
    local display_time=$(Bisu::trim "$2")
    Bisu::in_array "$display_time" "true" "false" || display_time="false"

    if [[ "$display_time" == "true" ]]; then
        Bisu::array_push "BISU_LOG_BUFFER" "$(date +'%Y-%m-%d %H:%M:%S') - $msg" || return 1
    else
        Bisu::array_push "BISU_LOG_BUFFER" "$msg" || return 1
    fi

    return 0
}

# Flush the log buffer to the log file
Bisu::log_flush() {
    Bisu::is_array "BISU_LOG_BUFFER" || {
        Bisu::log_msg "${BISU_ERROR_MSG_PREFIX}Illegal log buffer array."
        return 1
    }

    local output_buffer=$(Bisu::trim "${1:-true}")
    Bisu::in_array "${output_buffer}" "true" "false" || output_buffer="true"
    local log_only=$(Bisu::trim "${2:-false}")
    Bisu::in_array "${log_only}" "true" "false" || log_only="false"
    local array_count=$(Bisu::array_count "BISU_LOG_BUFFER")

    if [[ "$output_buffer" == "true" ]] && [ "$array_count" -gt 0 ]; then
        local content=""
        for log_record in "${BISU_LOG_BUFFER[@]}"; do
            content+="${log_record}\n"
        done

        Bisu::output "$content" "false" "$log_only"
    fi

    BISU_LOG_BUFFER=()
    return 0
}

# Method: Bisu::log_msg
# Description: Log messages with timestamps to a specified log file, with fallback options.
Bisu::log_msg() {
    local msg="$1"
    local log_only=$(Bisu::trim "$2")
    Bisu::in_array "${log_only}" "true" "false" || log_only="false"
    local display_time=$(Bisu::trim "$3")
    Bisu::in_array "${display_time}" "true" "false" || display_time="true"
    [[ "$display_time" == "true" ]] && msg="$(date +'%Y-%m-%d %H:%M:%S') - $msg"
    Bisu::output "$msg" "true" "$log_only"
}

# Method: Bisu::log_pipe
Bisu::log_pipe() {
    local log_only=$(Bisu::trim "$1")
    Bisu::in_array "${log_only}" "true" "false" || log_only="false"
    local display_time=$(Bisu::trim "$2")
    Bisu::in_array "${display_time}" "true" "false" || display_time="true"
    #local msg=$(cat)
    #msg="$(date +'%Y-%m-%d %H:%M:%S') - $msg"
    # tee -a -- "$(Bisu::current_log_file)"
    #Bisu::output "$msg" "true" "$log_only"
    while read -r msg; do
        [[ "$display_time" == "true" ]] && msg="$(date +'%Y-%m-%d %H:%M:%S') - $msg"
        Bisu::output "$msg" "true" "$log_only"
    done
}

# Emoji verification
Bisu::is_emoji() {
    local char=$(Bisu::trim "$1")

    # Empty or multi-char string is not emoji
    [ -z "$char" ] && return 1

    # Single-char emojis (general ranges)
    case "$char" in
    # Emoticons block
    [$'\U1F600'-$'\U1F64F']) return 0 ;;
    # Misc Symbols and Pictographs
    [$'\U1F300'-$'\U1F5FF']) return 0 ;;
    # Transport and Map symbols
    [$'\U1F680'-$'\U1F6FF']) return 0 ;;
    # Supplemental Symbols and Pictographs
    [$'\U1F900'-$'\U1F9FF']) return 0 ;;
    # Symbols & Dingbats
    [$'\U2600'-$'\U26FF']) return 0 ;;
    [$'\U2700'-$'\U27BF']) return 0 ;;
    esac

    # Flag emojis (regional indicator pairs) -> 2 chars: U+1F1E6–U+1F1FF
    if [[ ${#char} -eq 8 ]]; then # each RI is 4-byte UTF-8
        local c1=${char:0:4} c2=${char:4:4}
        case "$c1$c2" in
        [$'\U1F1E6'-$'\U1F1FF'][$'\U1F1E6'-$'\U1F1FF']) return 0 ;;
        esac
    fi

    # Family/skin-tone sequences (joined with U+200D, variation selectors)
    # Detect presence of key emoji parts + ZWJ
    if [[ "$char" == *$'\u200d'* ]]; then
        return 0
    fi

    return 1
}

# Method: Bisu::error_log
Bisu::error_log() {
    local error_msg="$1"
    local emoji_label=$(Bisu::trim "$2")
    Bisu::is_emoji "$emoji_label" || emoji_label="❗️"
    # Read from stdin if no arguments
    [[ $# -eq 0 ]] && error_msg=$(cat)
    error_msg="${emoji_label} ${error_msg}"
    Bisu::log_msg "$error_msg" "true" || return 1
    return 0
}

# Method: forcefully terminate and show errors
Bisu::error_exit() {
    local msg=$(Bisu::trim "$1")
    local status_code=$(Bisu::trim "$2")
    Bisu::is_posi_int "${status_code}" || status_code=1
    local emoji_label=$(Bisu::trim "$3")
    Bisu::is_emoji "$emoji_label" || emoji_label="❗️"
    msg="${emoji_label} ${msg}"

    [ -n "$msg" ] && {
        Bisu::log_add "${BISU_ERROR_MSG_PREFIX}$msg" "true"
        Bisu::debug_mode_on && {
            # Determine parent and current
            local parent_file="${BASH_SOURCE[0]}"
            local parent_lineno="${BASH_LINENO[0]}"

            local current_file_path=""
            local current_lineno=""

            for i in "${!BASH_SOURCE[@]}"; do
                src="${BASH_SOURCE[i]}"
                if [[ "$src" != "$parent_file" ]]; then
                    current_file_path="$src"
                    current_lineno="${BASH_LINENO[i - 1]:-?}"
                    break
                fi
            done

            [ -z "$current_file_path" ] && current_file_path="$parent_file" && current_lineno="$parent_lineno"

            # For parent file
            local parent_line_text
            parent_line_text=$(sed "${parent_lineno}q;d" "$parent_file" 2>/dev/null)
            local parent_charno
            parent_charno=$(awk '{match($0,/[^[:space:]]/); print (RSTART?RSTART:1)}' <<<"$parent_line_text")
            # For current file
            local current_line_text
            current_line_text=$(sed "${current_lineno}q;d" "$current_file_path" 2>/dev/null)
            local current_charno
            current_charno=$(awk '{match($0,/[^[:space:]]/); print (RSTART?RSTART:1)}' <<<"$current_line_text")
            Bisu::log_add "<fg_bright_yellow>Quitted ${status_code}:\n \
    ${current_file_path}:${current_lineno}:${current_charno}\n \
    ${parent_file}:${parent_lineno}:${parent_charno}</fg_bright_yellow>"
        }
        Bisu::log_flush
    }

    Bisu::quit $status_code
}

# The current file's run lock by signed md5 of full path
Bisu::current_lock_file() {
    if [ -z "$BISU_LOCK_ID" ]; then
        local lock_file_dir="$BISU_LOCK_FILE_DIR"
        if ! Bisu::is_dir "$lock_file_dir"; then
            if Bisu::is_root_user; then
                lock_file_dir="$BISU_ROOT_LOCK_FILE_DIR"
            else
                lock_file_dir="$BISU_USER_LOCK_FILE_DIR"
            fi
        fi

        if ! Bisu::is_dir "$lock_file_dir"; then
            lock_file_dir=$(Bisu::tmpdir)
            Bisu::mkdir_p "$lock_file_dir"
        fi

        if ! Bisu::is_dir "$lock_file_dir"; then
            Bisu::error_exit "Failed to create 🔒 lock_file_dir: ${lock_file_dir}."
        fi

        if Bisu::string_ends_with "$lock_file_dir" "/"; then
            lock_file_dir=$(Bisu::substr "$lock_file_dir" 0 -1)
        fi

        BISU_LOCK_FILE_DIR="$lock_file_dir"
        BISU_LOCK_ID=$(Bisu::hash_content_md5 "$(Bisu::current_command)")
        BISU_LOCK_FILE="$BISU_LOCK_FILE_DIR/$(Bisu::current_filename)_$BISU_LOCK_ID.lock" || {
            Bisu::error_exit "Failed to set 🔒 lock_file: ${BISU_LOCK_FILE}"
        }
    fi

    if [ -z "$BISU_LOCK_ID" ]; then
        Bisu::error_exit "Could not set 🔒 lock_id."
    fi

    printf '%s' "$BISU_LOCK_FILE"
    return 0
}

# Get the variable for requirements if it is set.
Bisu::get_importer_var() {
    local var_name=$(Bisu::str_replace $(Bisu::strtoupper $(Bisu::trim "$1")) "-" "_")
    Bisu::isset "$var_name" || Bisu::error_exit "Undefined importer variable: $var_name; Please define it in the importer block <user-customized-variables>."
    printf '%s' "${!var_name}"
}

# Method: Bisu::target_dir
# Description: Installation Bisu::target_dir
Bisu::target_dir() {
    local target_dir="$BISU_TARGET_PATH_PREFIX"
    local os_name=$(Bisu::get_os_name)

    if [[ "$os_name" == "android" ]]; then
        target_dir="$BISU_TERMUX_TARGET_PATH_PREFIX"
    fi

    target_dir=$(Bisu::normalize_path "$target_dir")
    printf '%s' "$target_dir"
}

# Method: Bisu::target_path
# Description: Installation Bisu::target_path
Bisu::target_path() {
    printf '%s' "$(Bisu::target_dir)/$(Bisu::current_filename)"
}

# Method: Bisu::strtolower
# Description: According to its naming
Bisu::strtolower() {
    printf '%s' "${*,,}"
}

# Method: Bisu::strtoupper
# Description: According to its naming
Bisu::strtoupper() {
    printf '%s' "${*^^}"
}

# Method: Bisu::substr
# Description: According to its naming
Bisu::substr() {
    local string="$1"
    local offset=$(Bisu::trim "$2")
    local length=$(Bisu::trim "$3")
    local strlen="${#string}"

    [ -z "$length" ] && length="$strlen"

    # Validate integers
    if [[ "$strlen" -eq 0 ]] || ! Bisu::is_int "$offset" || ! Bisu::is_int "$length" ||
        [[ "$length" -eq 0 || $(Bisu::abs "$offset") -gt "$strlen" || $(Bisu::abs "$length") -gt "$strlen" ]]; then
        return 1
    fi

    # Handle negative offset
    ((offset < 0)) && offset=$((strlen + offset))

    # Handle negative length
    ((length < 0)) && length=$((strlen - offset + length))

    # Bounds check
    ((offset + length > strlen)) && length=$((strlen - offset))

    # Extract substring
    echo "${string:offset:length}"
    return 0
}

# Method: Bisu::normalize_string v1
# Bisu::normalize_string - collapse whitespace, Bisu::trim leading/trailing spaces
# Usage: Bisu::normalize_string "  foo   bar   "
Bisu::normalize_string() {
    local input
    if [ $# -eq 0 ]; then
        input="$(cat)"
    else
        input="$*"
    fi

    local is_big_spec="false"
    Bisu::is_big_spec "input" "string" && is_big_spec="true"

    if [[ "$is_big_spec" == "true" ]]; then
        # Original awk algorithm as spec reference
        awk '{
            sub(/[ \t]+$/, "")
            gsub(/[ \t]+/, " ")
            print
        }' <<<"$input" 2>/dev/null || {
            printf ''
            return 1
        }
    else
        # Pure Bash5 internal patterns, faster
        input="${input#"${input%%[![:space:]]*}"}" # Bisu::trim leading
        input="${input%"${input##*[![:space:]]}"}" # Bisu::trim trailing
        while [[ $input == *"  "* ]]; do
            input="${input//  / }" # collapse runs of spaces
        done
        # collapse tabs as well
        input="${input//$'\t'/ }"
        printf '%s\n' "$input"
    fi

    return 0
}

# string to boolean result with a candidate value
Bisu::normalize_bool() {
    local var_name=$(Bisu::trim "$1")
    Bisu::isset "$var_name" || Bisu::error_exit "Got an invalid varname when normalizing a bool value"
    local str="${!var_name}"
    local candidate=$(Bisu::trim "${2:-}")
    local strict_mode=$(Bisu::trim "${3:-true}")
    Bisu::in_array "$strict_mode" "true" "false" "0" "1" || strict_mode="true"
    local result="$str"
    Bisu::in_array "$result" "true" "false" "0" "1" || result="$candidate"
    Bisu::in_array "$result" "true" "false" "0" "1" || {
        Bisu::in_array "$strict_mode" "true" "1" && Bisu::error_exit "Invalid bool candidate value"
        return 1
    }
    if [[ "$result" == "1" ]]; then
        result="true"
    elif [[ "$result" == "0" ]]; then
        result="false"
    fi
    Bisu::set "$var_name" "$result" || return 1
    return 0
}

# Bisu::string_join
# Description:
#   Join array elements into a single string with a separator.
#   Preferred signature: Bisu::string_join "array_name" "receiver_var" "sep"
#   Backward-compatible signature: Bisu::string_join "array_name" "sep"
# Params:
#   $1 - source array variable name (required)
#   $2 - either receiver variable name (preferred) OR separator (legacy)
#   $3 - separator (preferred, legacy)
# Notes:
#   - If receiver_var is provided and valid, the joined string is assigned to it.
#   - If no receiver_var, result is printed to stdout (legacy behavior).
#   - Respects Bisu helper functions: Bisu::trim, Bisu::is_valid_var_name,
#     Bisu::array_is_available, Bisu::in_array, Bisu::set
Bisu::string_join() {
    local src_name raw2_orig raw2_trim sep receiver joined

    src_name="$(Bisu::trim "$1")"
    raw2_orig="$2"                 # preserve original (untrimmed) second arg (used as sep in legacy mode)
    raw2_trim="$(Bisu::trim "$2")" # trimmed version used only to detect receiver var name

    # Determine whether raw2_trim is a valid receiver var name.
    if [ -n "$raw2_trim" ] && Bisu::is_valid_var_name "$raw2_trim"; then
        # Preferred mode: $2 (trimmed) is receiver var name
        receiver="$raw2_trim"
        sep="${3-}" # use raw $3 as separator (do NOT trim)
    else
        # Legacy mode: $2 is separator — use original untrimmed value
        receiver=""
        sep="${raw2_orig-}"
    fi

    # Validate source array availability
    declare -n arr_ref="$src_name" 2>/dev/null
    Bisu::array_is_available "$src_name" || {
        # If receiver specified, set it to empty (robust assignment), then fail
        if [ -n "$receiver" ]; then
            if declare -n out_ref="$receiver" 2>/dev/null; then
                out_ref=""
            else
                eval "declare -g ${receiver}=\"\"" 2>/dev/null || true
            fi
        else
            printf ''
        fi
        return 1
    }

    local is_big_spec="false"
    Bisu::is_big_spec "$src_name" "array" && is_big_spec="true"

    # Build joined string using chosen algorithm
    if [[ "$is_big_spec" == "true" ]]; then
        # Use awk for potentially very large data sets.
        # Pass sep verbatim to awk (-v sep="...") so spaces/comma+space are preserved.
        joined="$(printf '%s\n' "${arr_ref[@]}" | awk -v ORS="" -v sep="$sep" '
        {
            if (NR == 1) out = $0;
            else out = out sep $0;
        }
        END { if (NR == 0) print ""; else print out }' 2>/dev/null)" || {
            # On awk failure, set joined to empty and fail
            joined=""
            if [ -n "$receiver" ]; then
                if declare -n out_ref="$receiver" 2>/dev/null; then
                    out_ref="$joined"
                else
                    eval "declare -g ${receiver}=\"\$joined\"" 2>/dev/null || true
                fi
            else
                printf '%s\n' "$joined"
            fi
            return 1
        }
    else
        # Pure Bash join (fast and stable)
        local out="" first=1 elem
        for elem in "${arr_ref[@]}"; do
            if ((first)); then
                out="$elem"
                first=0
            else
                out+="$sep$elem"
            fi
        done
        joined="$out"
    fi

    # Materialize result: if receiver provided, assign to it.
    if [ -n "$receiver" ]; then
        if declare -n out_ref="$receiver" 2>/dev/null; then
            out_ref="$joined"
        else
            eval "declare -g ${receiver}=\"\$joined\"" 2>/dev/null || true
        fi
        return 0
    fi

    # Legacy behavior: print to stdout
    printf '%s\n' "$joined"
    return 0
}

# Method: Bisu::normalize_number
# Description: Normalizes a number string by removing unnecessary leading zeros,
#              trailing zeros after decimal point, and unnecessary decimal point
# Usage: Bisu::normalize_number "number_string"
# Returns: Normalized number string, or empty string on failure
# Exit status: 0 on success, 1 on failure
Bisu::normalize_number() {
    # Validate number of arguments
    if [[ $# -ne 1 ]]; then
        printf ''
        return 1
    fi

    local input=$(Bisu::trim "$1")
    local result=""

    # Handle empty input
    if [ -z "$input" ]; then
        printf ''
        return 1
    fi

    # Check if input is a valid number
    if ! [[ "$input" =~ ^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)$ ]]; then
        printf ''
        return 1
    fi

    # Use awk for precise number formatting
    result=$(awk -v num="$input" '
        BEGIN {
            # Handle special case where input is just a decimal point
            if (num == ".") {
                print "0";
                exit 0;
            }
            
            # Convert input to a number to normalize it
            numeric_val = num + 0;
            
            # Handle integer case specially to avoid decimal point
            if (int(numeric_val) == numeric_val) {
                printf "%d", numeric_val;
            } else {
                # For decimal numbers, use sprintf to convert to string
                # and then remove trailing zeros
                str = sprintf("%.16f", numeric_val);
                
                # Remove trailing zeros after decimal point
                sub(/\.?0+$/, "", str);
                
                # Special handling for numbers like .5 to become 0.5
                if (match(str, /^\./)) {
                    str = "0" str;
                }
                
                print str;
            }
        }
    ' 2>/dev/null) || {
        printf ''
        return 1
    }

    # Output the normalized number
    printf '%s' "$result"
    return 0
}

# Method: Bisu::hash v1
# Description: Hash file or content
Bisu::hash() {
    local algo command input mode hash
    input="$1"

    algo=$(Bisu::trim "$2")
    Bisu::in_array "$algo" "md5" "sha1" "sha224" "sha256" "sha384" "sha512" || {
        printf ''
        return 1
    }
    command="${algo}sum"
    Bisu::command_exists "$command" "true"

    mode="${3:-auto}"
    case "$mode" in
    file)
        Bisu::test_path_attrs "$input" "fr" || {
            printf ''
            return 1
        }
        hash=$("$command" -- "$input" 2>/dev/null) || {
            printf ''
            return 1
        }
        ;;
    content)
        hash=$(printf '%s' "$input" | "$command" 2>/dev/null) || {
            printf ''
            return 1
        }
        ;;
    *)
        if Bisu::test_path_attrs "$input" "fr"; then
            hash=$("$command" -- "$input" 2>/dev/null) || {
                printf ''
                return 1
            }
        else
            hash=$(printf '%s' "$input" | "$command" 2>/dev/null) || {
                printf ''
                return 1
            }
        fi
        ;;
    esac

    hash=${hash%% *}
    printf '%s\n' "$hash"
    return 0
}

# Method: Bisu::hash_content_md5
# Description: Compute SHA1 hash of a string, robust and consistent with Bisu::hash_content_md5
Bisu::hash_content_md5() {
    local algo="md5"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "content"
    else
        Bisu::hash "$1" "$algo" "content"
    fi
}

# Method: Bisu::hash_content_sha1
# Description: Compute SHA1 hash of a string, robust and consistent with Bisu::hash_content_sha1
Bisu::hash_content_sha1() {
    local algo="sha1"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "content"
    else
        Bisu::hash "$1" "$algo" "content"
    fi
}

# Method: Bisu::hash_content_sha224
# Description: Compute SHA224 hash of a string, robust and consistent with Bisu::hash_content_sha224
Bisu::hash_content_sha224() {
    local algo="sha224"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "content"
    else
        Bisu::hash "$1" "$algo" "content"
    fi
}

# Method: Bisu::hash_content_sha256
# Description: Compute SHA256 hash of a string, robust and consistent with Bisu::hash_content_sha256
Bisu::hash_content_sha256() {
    local algo="sha256"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "content"
    else
        Bisu::hash "$1" "$algo" "content"
    fi
}

# Method: Bisu::hash_content_sha384
# Description: Compute SHA384 hash of a string, robust and consistent with Bisu::hash_content_sha384
Bisu::hash_content_sha384() {
    local algo="sha384"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "content"
    else
        Bisu::hash "$1" "$algo" "content"
    fi
}

# Method: Bisu::hash_content_sha512
# Description: Compute SHA512 hash of a string, robust and consistent with Bisu::hash_content_sha512
Bisu::hash_content_sha512() {
    local algo="sha512"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "content"
    else
        Bisu::hash "$1" "$algo" "content"
    fi
}

# Method: Bisu::hash_file_md5
# Description: Sign a md5 hash for a file
Bisu::hash_file_md5() {
    local algo="md5"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "file"
    else
        Bisu::hash "$1" "$algo" "file"
    fi
}

# Method: Bisu::hash_file_sha1
# Description: Generate SHA-1 hash for a file
Bisu::hash_file_sha1() {
    local algo="sha1"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "file"
    else
        Bisu::hash "$1" "$algo" "file"
    fi
}

# Method: Bisu::hash_file_sha224
# Description: Generate SHA-224 hash for a file
Bisu::hash_file_sha224() {
    local algo="sha224"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "file"
    else
        Bisu::hash "$1" "$algo" "file"
    fi
}

# Method: Bisu::hash_file_sha256
# Description: Generate SHA-256 hash for a file
Bisu::hash_file_sha256() {
    local algo="sha256"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "file"
    else
        Bisu::hash "$1" "$algo" "file"
    fi
}

# Method: Bisu::hash_file_sha384
# Description: Generate SHA-384 hash for a file
Bisu::hash_file_sha384() {
    local algo="sha384"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "file"
    else
        Bisu::hash "$1" "$algo" "file"
    fi
}

# Method: Bisu::hash_file_sha512
# Description: Generate SHA-512 hash for a file
Bisu::hash_file_sha512() {
    local algo="sha512"
    if [ $# -eq 0 ]; then
        Bisu::hash "$(cat)" "$algo" "file"
    else
        Bisu::hash "$1" "$algo" "file"
    fi
}

# PHP-like function as its naming
Bisu::strpos() {
    # Assign core args
    local haystack="$1"
    local needle="$2"
    local offset="${3:-0}"
    local ci=$(Bisu::trim "$4")
    Bisu::in_array "$ci" "true" "false" || ci="false"
    local reverse=$(Bisu::trim "$5")
    Bisu::in_array "$reverse" "true" "false" || reverse="false"

    [ -n "$haystack" ] && [ -n "$needle" ] || {
        printf '%s' "false"
        return 1
    }
    Bisu::is_nn_int "$offset" || {
        printf '%s' "false"
        return 1
    }

    [ "$offset" -gt 0 ] && haystack=${haystack:$offset}

    local grep_opt=""
    [[ "$ci" == "true" ]] && grep_opt="-i"

    pos=$(printf '%s' "$haystack" |
        grep -abo $grep_opt -- "$needle" 2>/dev/null |
        cut -d: -f1 |
        { [[ "$reverse" == "true" ]] && tail -n1 || head -n1; })

    Bisu::is_nn_int "$pos" || {
        printf '%s' "false"
        return 1
    }

    [ "$offset" -gt 0 ] && pos=$((pos + offset))

    printf '%s' "$pos"
    return 0
}

# PHP-like function as its naming
Bisu::stripos() {
    Bisu::strpos "$1" "$2" "$3" "true" "false" || return 1
    return 0
}

# PHP-like function as its naming
Bisu::strrpos() {
    Bisu::strpos "$1" "$2" "$3" "false" "true" || return 1
    return 0
}

# PHP-like function as its naming
Bisu::strripos() {
    Bisu::strpos "$1" "$2" "$3" "true" "true" || return 1
    return 0
}

# PHP-like function as its naming
Bisu::strlen() {
    local input="$1"
    local length=""

    # Check if input is provided
    if [ -z "$input" ]; then
        # Empty or unset input is valid, return 0 length
        length=0
    else
        # Use parameter expansion to count characters, POSIX-compliant
        length=${#input} 2>/dev/null
    fi

    Bisu::is_nn_int "$length" || {
        printf '%s' "0"
        return 1
    }

    # Output length or empty string on failure
    printf '%s' "$length"
    return 0
}

# PHP-like function as its naming
Bisu::strstr() {
    local haystack="$1"
    local needle="$2"
    local result=""

    # Check if inputs are provided and valid
    if [ -z "$needle" ]; then
        printf '%s' "false"
        return 1
    fi

    # If haystack is empty and needle is non-empty, no match possible
    if [ -z "$haystack" ]; then
        printf '%s' "false"
        return 1
    fi

    # Use awk to find the substring, POSIX-compliant and robust
    result=$(printf '%s\n' "$haystack" | awk -v needle="$needle" '{
        pos = index($0, needle)
        if (pos > 0) {
            print substr($0, pos)
        }
    }' 2>/dev/null)

    # If no match found, result will be empty
    if [ -z "$result" ]; then
        printf '%s' "false"
        return 1
    fi

    # Output the result
    printf '%s' "$result"
    return 0
}

# PHP-like function as its naming
Bisu::stristr() {
    local haystack="$1"
    local needle="$2"
    local result=""

    # Check if inputs are provided and valid
    if [ -z "$needle" ]; then
        Bisu::output "Needle cannot be empty"
        printf '%s' "false"
        return 1
    fi

    # If haystack is empty and needle is non-empty, no match possible
    if [ -z "$haystack" ]; then
        printf '%s' "false"
        return 1
    fi

    # Use awk for case-insensitive search, POSIX-compliant and robust
    result=$(printf '%s\n' "$haystack" | awk -v needle="$needle" '
        BEGIN {
            # Convert needle to lowercase for case-insensitive comparison
            needle_lower = tolower(needle)
        }
        {
            # Convert current line to lowercase for comparison
            haystack_lower = tolower($0)
            pos = index(haystack_lower, needle_lower)
            if (pos > 0) {
                # Return original string from matched position
                print substr($0, pos)
            }
        }
    ' 2>/dev/null)

    # If no match found, result will be empty
    if [ -z "$result" ]; then
        printf '%s' "false"
        return 1
    fi

    # Output the result
    printf '%s' "$result"
    return 0
}

# Check string start with
Bisu::string_starts_with() {
    local string=$1
    local phrase=$2
    local ignore_case=$(Bisu::trim "$3")
    Bisu::in_array "${ignore_case}" "true" "false" || ignore_case="false"
    local pos

    if [[ "$ignore_case" == "true" ]]; then
        pos=$(Bisu::stripos "$string" "$phrase")
    else
        pos=$(Bisu::strpos "$string" "$phrase")
    fi

    if [[ "$pos" != "0" ]]; then
        return 1
    fi

    return 0
}

# Check string end with
Bisu::string_ends_with() {
    local string=$1
    local phrase=$2
    local ignore_case=$(Bisu::trim "$3")
    Bisu::in_array "${ignore_case}" "true" "false" || ignore_case="false"
    local pos strlen phraselen

    if [[ "$ignore_case" == "true" ]]; then
        pos=$(Bisu::strripos "$string" "$phrase")
    else
        pos=$(Bisu::strrpos "$string" "$phrase")
    fi

    strlen=$(Bisu::strlen "$string")
    phraselen=$(Bisu::strlen "$phrase")
    if [[ "$pos" != $(($strlen - $phraselen)) ]]; then
        return 1
    fi

    return 0
}

# continuous spaces count
Bisu::cspaces_count() {
    local input="$1"
    [[ "$input" =~ [[:space:]]+ ]] || {
        printf '0'
        return 1
    }
    local count=$(printf '%s' "$input" | grep -o ' ' | wc -l 2>/dev/null) || {
        printf '0'
        return 1
    }
    count=$(Bisu::trim "$count")
    Bisu::is_nn_int "$count" || count=0
    printf '%s' "$count"
    return 0
}

# Method: Bisu::str_replace v1
# Replace all occurrences of a string with another string.
# Usage:
#   Bisu::str_replace <string> <search> <replace>
# Returns:
#   0 if successful, 1 if an error occurs.
Bisu::str_replace() {
    [ "$#" -lt 2 ] && {
        printf ''
        return 1
    }

    if [ "$#" -lt 3 ]; then
        local haystack
        haystack=$(cat)
    else
        local haystack="$1"
        shift
    fi

    local cspaces=""
    while [ "$#" -gt 1 ]; do
        local needle="$1" replace="$2"
        shift 2
        [ -z "$needle" ] && continue
        local cspaces_count=$(Bisu::cspaces_count "$replace")
        cspaces=$(printf '%*s' $cspaces_count '')

        haystack=$(awk -v needle="$needle" -v replace="$replace" -v ORS="$cspaces" '
            BEGIN { IGNORECASE=0 }
            { gsub(needle, replace); print }
        ' <<<"$haystack" 2>/dev/null)
    done

    printf '%s' "$haystack"
    return 0
}

# Bisu::str_ireplace v1
# Replace all occurrences of a string with another string, case-insensitively.
# Usage:
#   Bisu::str_ireplace <string> <search> <replace>
# Returns:
#   0 if successful, 1 if an error occurs.
Bisu::str_ireplace() {
    [ "$#" -lt 2 ] && {
        printf ''
        return 1
    }

    if [ "$#" -lt 3 ]; then
        local haystack
        haystack=$(cat)
    else
        local haystack="$1"
        shift
    fi

    local cspaces=""
    while [ "$#" -gt 1 ]; do
        local needle="$1" replace="$2"
        shift 2
        [ -z "$needle" ] && continue
        local cspaces_count=$(Bisu::cspaces_count "$replace")
        cspaces=$(printf '%*s' $cspaces_count '')

        haystack=$(awk -v needle="$needle" -v replace="$replace" -v ORS="$cspaces" '
            BEGIN { IGNORECASE=0 }
            { gsub(needle, replace); print }
        ' <<<"$haystack" 2>/dev/null)
    done

    printf '%s' "$haystack"
    return 0
}

# Bisu::string_to_array
# Description:
#   Convert an input string into a global array (indexed or associative) using the
#   Bisu-style ref-processing pattern: stage -> dump -> set -> rehydrate.
# Usage:
#   Bisu::string_to_array "<input>" "receiver_array_name" [delim]
# Params:
#   $1 - input string (trimmed). Empty/blank -> return 0 (empty array).
#   $2 - receiver array variable name (required, validated via Bisu::is_valid_var_name).
#   $3 - delimiter for splitting when not newline-delimited (default: single space).
Bisu::string_to_array() {
    local input="$1"
    local array_name=$(Bisu::trim "$2")
    Bisu::is_valid_var_name "$array_name" || return 1

    declare -n arr_ref="$array_name"
    arr_ref=()

    # Empty input -> nothing
    input=$(Bisu::trim "$input" "() ")
    [ -n "$input" ] || return 0

    # Matched assoc supplement
    if [[ "$input" =~ ^[[:space:]]*([A-Za-z_][A-Za-z0-9_]*)[[:space:]]*=[[:space:]]*(.*)$ ]]; then
        Bisu::set "arr_ref" "$input" || return 1
        eval "declare -gA ${array_name}=($arr_ref)" 2>/dev/null || return 1
        return 0
    fi

    # If input contains newline (from Bisu::current_args), use mapfile directly
    if [[ "$input" == *$'\n'* ]]; then
        mapfile -t arr_ref <<<"$input"
        return 0
    fi

    # Else split by delimiter (default = space, can be customized)
    local delim="${3:-" "}"
    local delim_awk
    case "$delim" in
    '.' | '[' | ']' | '\\' | '^' | '$' | '*' | '+' | '?' | '(' | ')' | '|') delim_awk="\\$delim" ;;
    $'\t') delim_awk="\\t" ;;
    *) delim_awk="$delim" ;;
    esac

    mapfile -t arr_ref < <(
        printf '%s\n' "$input" |
            awk -v FS="$delim_awk" '{
            for (i = 1; i <= NF; i++) print $i;
            if (length($0) > 0 && substr($0, length($0), 1) == FS) print "";
        }'
    ) 2>/dev/null || return 1

    return 0
}

# compare 2 files, if they have identical contents then return 0
Bisu::compare_files() {
    local file1=$(Bisu::trim "$1")
    local file2=$(Bisu::trim "$2")
    Bisu::is_file "$file1" || return 1
    Bisu::is_file "$file2" || return 1
    Bisu::exec_command "cmp -s \"$file1\" \"$file2\"" || return 1
    return 0
}

# Remove lines matching a pattern from a specified file (robust and efficient)
Bisu::remove_matched_lines() {
    local file=$(Bisu::trim "$1") # The file to modify
    local pattern="$2"            # The pattern to match and remove
    local tmp_file                # Temporary file for processing

    # Ensure file and pattern are provided
    [ -n "$file" ] && [ -n "$pattern" ] || return 1

    # Ensure file exists
    Bisu::is_file "$file" || return 1

    # Create a temporary file for Bisu::output
    tmp_file=$(mktemp) || return 1

    # Remove matched lines using a while loop with awk to process each line
    while IFS= read -r line; do
        # Using awk to check if the line matches the pattern
        printf '%s\n' "$line" | awk -v pat="$pattern" '{if ($0 !~ pat) print $0}' 2>/dev/null >>"$tmp_file"
    done <"$file" || return 1

    # Check if any changes were made, and compare the files
    if Bisu::compare_files "$file" "$tmp_file"; then
        local base_dir=$(dirname "$tmp_file")
        Bisu::is_file "$tmp_file" || return 0
        Bisu::saferm "$tmp_file" "$base_dir" || return 1
    else
        Bisu::move_file "$tmp_file" "$file" || return 1
    fi

    return 0
}

# Check if the current user is root (UID 0)
Bisu::is_root_user() {
    if [[ "$(id -u)" != 0 ]]; then
        return 1
    fi
    return 0
}

# debug mode switch checker
Bisu::debug_mode_on() {
    Bisu::in_array "$BISU_DEBUG_MODE" "true" "false" || BISU_DEBUG_MODE="false"
    [[ "$BISU_DEBUG_MODE" == "true" ]] || return 1
    return 0
}

# Execute command
Bisu::exec_command() {
    local phrase=$(Bisu::trim "$1")
    Bisu::string_to_array "$phrase" "phrase"
    Bisu::array_shift "phrase" "cmd"
    local args=$(Bisu::trim "$(printf '%s ' "${phrase[@]}")")
    phrase="$(printf '%s\n' "${cmd} ${args}")"
    Bisu::command_executable "$cmd" || return 1
    local run_in_bg=$(Bisu::trim "$2")
    Bisu::in_array "${run_in_bg}" "true" "false" || run_in_bg="false"
    local display_errors=$(Bisu::trim "$3")
    Bisu::in_array "${display_errors}" "true" "false" || display_errors="false"

    Bisu::log_msg "🕒 Command executing: $phrase" "true"
    if [[ "$run_in_bg" == "false" ]]; then
        if [[ "$display_errors" == "true" ]] || Bisu::debug_mode_on; then
            eval "$(printf '%s\n' "$phrase")" 2>/dev/null || {
                eval "$(printf '%s\n' "$phrase")" | Bisu::log_pipe
                Bisu::error_log "Last execution failure was from: $phrase"
                return 1
            }
        else
            eval "$(printf '%s\n' "$phrase")" 2>/dev/null || {
                Bisu::error_log "Last execution failure was from: $phrase"
                return 1
            }
        fi
    else
        pid=$(Bisu::safe_fork "$phrase" "true") || {
            Bisu::error_log "Last execution failure was from: $phrase"
            return 1
        }
    fi

    Bisu::log_msg "✅ Command execution done: $phrase" "true"
    return 0
}

# To save input to the specified path from param1 or the pipe
Bisu::save_content_as() {
    (($# >= 1)) || return 1
    local content="$1"
    local target_path=$(Bisu::trim "$2")
    local parent_dir
    if [ -n "$target_path" ]; then
        target_path=$(Bisu::normalize_path "$target_path")
        parent_dir=$(Bisu::get_parent_dir "$target_path")
        Bisu::is_top_dir "$parent_dir" "false" && ! Bisu::is_dir "$parent_dir" && {
            printf ''
            Bisu::error_log "save_content_as: can not save to non-existing top dir"
            return 1
        }
    else
        target_path="$(Bisu::tmpdir)/bisu/$(Bisu::uuidv4)"
        parent_dir="$(Bisu::tmpdir)/bisu"
    fi
    # Atomic write with minimal overhead
    if ! {
        printf '%s' "$content" &&
            [ -n "$content" ] || printf '' # Handle empty content
    } >|"$target_path" 2>/dev/null; then
        Bisu::mkdir_p "$parent_dir" || {
            printf ''
            return 1
        }
    fi
    printf '%s' "$target_path"
    return 0
}

# Confirmation method
Bisu::confirm() {
    local message=$(Bisu::trim "$1")
    local default=$(Bisu::trim "$2")
    local prompt="[y/n]"

    case "$default" in
    [Yy]*) prompt="[Y/n]" ;; # Default Yes (uppercase Y)
    [Nn]*) prompt="[y/N]" ;; # Default No (uppercase N)
    esac

    while [ 0 ]; do
        Bisu::log_msg "$message" "true"

        #read -p "- ${message} ${prompt} " -r input
        # [ -t 0 ] && IFS= read -r -p "- ${message} ${prompt} " input || { [ -r /dev/tty ] && {
        #     printf '%s' "- ${message} ${prompt} " >/dev/tty
        #     IFS= read -r input </dev/tty
        #  } || input=''; }
        # if [ -r /dev/tty ]; then
        #    printf '%s' "- ${message} ${prompt} " >/dev/tty
        #    IFS= read -r input </dev/tty
        # else input=n; fi
        if [ -r /dev/tty ] && [ -w /dev/tty ]; then printf '%s' "- ${message} ${prompt} " >/dev/tty && IFS= read -r input </dev/tty || input=n; else input=n; fi

        # If user just presses Enter, use default
        input=$(Bisu::trim "$input")
        if [ -z "$input" ]; then
            input="$default"
        fi

        case "$input" in
        [Yy]) return 0 ;; # Yes
        [Nn]) return 1 ;; # No
        *) return 1 ;;    # No
        esac
    done
}

# Method: Bisu::normalize_path v8
# Normalize a filesystem path string and optionally verify the base folder exists.
#
# Parameters:
#   $1  - input path (string). If empty after trim -> returns empty string.
#   $2  - preserve_relative_path ("true" or "false").
#         - "true"  => keep relative paths relative, but still normalize them.
#         - "false" => convert relative paths to an absolute path using pwd.
#   $3  - check_base_existence ("true" or "false").
#         - "true"  => print the normalized path only when its base directory exists.
#         - "false" => print the normalized path regardless of existence.
#
# Behavior:
#   - Expands leading "~" and shell-style variables anywhere in the path:
#       $HOME, ${HOME}, $PWD, ${VAR}, etc.
#   - Normalizes path segments safely:
#       repeated slashes, ".", ".."
#   - Removes trailing slash except for "/"
#   - Uses cd -P only when it can improve physical resolution of an existing base directory
#     and only when preserve_relative_path is "false".
#   - Returns 0 on success and prints the normalized path to stdout.
Bisu::normalize_path() {
    local input normalized segment prefix rest varname varvalue
    local preserve_relative_path check_base_existence
    local had_trailing_slash=false
    local is_absolute=false
    local base_dir real_dir parent_dir leaf_dir

    input="$(Bisu::trim "$1")"
    preserve_relative_path="$(Bisu::trim "$2")"
    check_base_existence="$(Bisu::trim "$3")"

    Bisu::in_array "$preserve_relative_path" "true" "false" || preserve_relative_path="false"
    Bisu::in_array "$check_base_existence" "true" "false" || check_base_existence="false"

    # Empty input stays empty.
    if [ -z "$input" ]; then
        printf ''
        return 0
    fi

    # Remember whether the caller passed a directory-like path.
    case "$input" in
    */) had_trailing_slash=true ;;
    esac

    # Expand leading "~" safely.
    case "$input" in
    "~")
        if [ "$preserve_relative_path" != "true" ]; then
            input="$HOME"
        fi
        ;;
    "~/"*)
        if [ "$preserve_relative_path" != "true" ]; then
            input="$HOME/${input#\~/}"
        fi
        ;;
    esac

    # Expand shell-style variables anywhere in the path, safely and without eval.
    # Supported forms:
    #   $VAR
    #   ${VAR}
    # Unknown variables expand to an empty string, matching shell behavior.
    normalized=''
    while :; do
        case "$input" in
        *'$'*)
            prefix=${input%%\$*}
            normalized+="$prefix"
            rest=${input:${#prefix}}

            if [[ $rest =~ ^\$\{([A-Za-z_][A-Za-z0-9_]*)\}(.*)$ ]]; then
                varname=${BASH_REMATCH[1]}
                varvalue=${!varname-}
                normalized+="$varvalue"
                input=${BASH_REMATCH[2]}
            elif [[ $rest =~ ^\$([A-Za-z_][A-Za-z0-9_]*)(.*)$ ]]; then
                varname=${BASH_REMATCH[1]}
                varvalue=${!varname-}
                normalized+="$varvalue"
                input=${BASH_REMATCH[2]}
            else
                # Lone "$" or non-variable token: keep it literally.
                normalized+='$'
                input=${rest#\$}
            fi
            ;;
        *)
            normalized+="$input"
            break
            ;;
        esac
    done
    input="$normalized"

    # Expand leading "~" again after substitutions.
    case "$input" in
    "~")
        if [ "$preserve_relative_path" != "true" ]; then
            input="$HOME"
        fi
        ;;
    "~/"*)
        if [ "$preserve_relative_path" != "true" ]; then
            input="$HOME/${input#\~/}"
        fi
        ;;
    esac

    # Decide whether the path is absolute.
    case "$input" in
    /*) is_absolute=true ;;
    esac

    # Convert relative paths to absolute unless preserve_relative_path is requested.
    if [ "$preserve_relative_path" != "true" ] && [ "$is_absolute" != "true" ]; then
        input="$(pwd -P)/$input"
        is_absolute=true
    fi

    # Logical path normalization:
    #   - remove empty segments
    #   - remove "."
    #   - resolve ".."
    #   - keep "/" as root
    normalized=''
    if [ "$is_absolute" = "true" ]; then
        normalized='/'
    fi

    while :; do
        case "$input" in
        */*)
            segment=${input%%/*}
            input=${input#*/}
            ;;
        *)
            segment=$input
            input=''
            ;;
        esac

        case "$segment" in
        '' | '.') ;;
        '..')
            if [ "$normalized" = "/" ]; then
                :
            elif [ -z "$normalized" ]; then
                normalized='..'
            elif [ "$normalized" = ".." ] || [ "${normalized#../}" != "$normalized" ]; then
                normalized="${normalized}/.."
            else
                normalized=${normalized%/*}
                [ -z "$normalized" ] && [ "$is_absolute" = "true" ] && normalized='/'
            fi
            ;;
        *)
            if [ -z "$normalized" ] || [ "$normalized" = "/" ]; then
                normalized="${normalized}${segment}"
            else
                normalized="${normalized}/${segment}"
            fi
            ;;
        esac

        [ -z "$input" ] && break
    done

    # Relative paths that normalize to "current directory" should return ".".
    if [ "$preserve_relative_path" = "true" ] && [ -z "$normalized" ]; then
        normalized='.'
    fi

    # Optional physical canonicalization of an existing base directory.
    if [ "$preserve_relative_path" != "true" ]; then
        if [ "$normalized" = "/" ]; then
            :
        elif [ -d "$normalized" ]; then
            real_dir="$(cd -P -- "$normalized" >/dev/null 2>&1 && pwd -P)" || real_dir="$normalized"
            normalized="$real_dir"
        else
            parent_dir=${normalized%/*}
            leaf_dir=${normalized##*/}

            [ "$parent_dir" = "$normalized" ] && parent_dir='.'

            if [ -d "$parent_dir" ]; then
                real_dir="$(cd -P -- "$parent_dir" >/dev/null 2>&1 && pwd -P)" || real_dir="$parent_dir"
                if [ "$real_dir" = "/" ]; then
                    normalized="/$leaf_dir"
                else
                    normalized="$real_dir/$leaf_dir"
                fi
            fi
        fi
    fi

    # Check the base directory only.
    if [ "$check_base_existence" = "true" ]; then
        if [ "$normalized" = "/" ]; then
            base_dir='/'
        elif [ -d "$normalized" ]; then
            base_dir="$normalized"
        else
            base_dir=${normalized%/*}
            [ "$base_dir" = "$normalized" ] && base_dir='.'
        fi

        if [ ! -d "$base_dir" ]; then
            printf ''
            return 0
        fi
    fi

    # Final polish.
    if [ "$normalized" != "/" ]; then
        while [ "${normalized%/}" != "$normalized" ]; do
            normalized=${normalized%/}
        done
    fi

    printf '%s' "$normalized"
    return 0
}

# Compute relative path from base to target
# Usage: Bisu::relative_path <target> <base>
# Prints the relative path (single newline).
Bisu::relative_path() {
    local target="$1" base="$2"
    local abs_target abs_base rel IFS_bak
    local -a tparts=() bparts=() tstack=() bstack=() result_parts=()
    local common_len min_len up i part

    # default base
    [ -z "$base" ] && base="."

    # absolute paths (no symlink resolution)
    case "$target" in /*) abs_target="$target" ;; *) abs_target="$PWD/$target" ;; esac
    case "$base" in /*) abs_base="$base" ;; *) abs_base="$PWD/$base" ;; esac

    # remove trailing slash (except root)
    [ "${abs_target%/}" != "/" ] && abs_target="${abs_target%/}"
    [ "${abs_base%/}" != "/" ] && abs_base="${abs_base%/}"

    # split components
    IFS_bak=$IFS
    IFS='/'
    read -ra tparts <<<"$abs_target"
    read -ra bparts <<<"$abs_base"
    IFS=$IFS_bak

    # normalize target
    for part in "${tparts[@]}"; do
        case "$part" in
        "" | ".") continue ;;
        "..")
            [ ${#tstack[@]} -gt 0 ] && unset 'tstack[${#tstack[@]}-1]'
            continue
            ;;
        esac
        tstack+=("$part")
    done

    # normalize base
    for part in "${bparts[@]}"; do
        case "$part" in
        "" | ".") continue ;;
        "..")
            [ ${#bstack[@]} -gt 0 ] && unset 'bstack[${#bstack[@]}-1]'
            continue
            ;;
        esac
        bstack+=("$part")
    done

    # identical paths
    if [ ${#tstack[@]} -eq ${#bstack[@]} ]; then
        local same=1
        for ((i = 0; i < ${#tstack[@]}; i++)); do
            [ "${tstack[i]}" != "${bstack[i]}" ] && same=0 && break
        done
        [ $same -eq 1 ] && printf '.\n' && return 0
    fi

    # find common prefix
    min_len=${#tstack[@]}
    [ ${#bstack[@]} -lt $min_len ] && min_len=${#bstack[@]}
    common_len=0
    for ((i = 0; i < min_len; i++)); do
        [ "${tstack[i]}" != "${bstack[i]}" ] && break
        common_len=$((common_len + 1))
    done

    # assemble result
    up=$((${#bstack[@]} - common_len))
    for ((i = 0; i < up; i++)); do result_parts+=(".."); done
    for ((i = common_len; i < ${#tstack[@]}; i++)); do result_parts+=("${tstack[i]}"); done

    # join or fall back to "."
    if [ ${#result_parts[@]} -eq 0 ]; then
        rel='.'
    else
        IFS_bak=$IFS
        IFS='/'
        rel="${result_parts[*]}"
        IFS=$IFS_bak
    fi

    printf '%s\n' "$rel"
    return 0
}

# Method: Bisu::add_env_path
# Description: To robustly add new path to append
Bisu::add_env_path() {
    local new_path=$(Bisu::trim "$1")

    # Check if the directory exists
    Bisu::is_dir "$new_path" || {
        Bisu::error_log "The directory '${new_path}' does not exist."
        return 1
    }

    # Convert to absolute path
    new_path=$(cd "$new_path" && pwd -P)

    # Check if the path is already in PATH to avoid duplicates
    if [[ ":$PATH:" != *":$new_path:"* ]]; then
        # Prepend colon if PATH is not empty to ensure correct parsing
        if [ -n "$PATH" ]; then
            PATH="$PATH:$new_path"
        else
            PATH="$new_path"
        fi
        export PATH
    fi
}

# Bisu::is_numeric - validate Go-style numeric literals (pure Bash5)
# Returns 0 when legal, 1 otherwise. Relies on Bisu::trim "$1".
Bisu::is_numeric() {
    local raw s imag
    raw=$(Bisu::trim "$1")
    [ -n $raw ] || return 1

    # strip trailing imaginary 'i'
    if [[ ${raw: -1} == i ]]; then
        imag=1
        s=${raw:0:-1}
    else
        imag=0
        s=$raw
    fi

    # strip leading sign
    if [[ ${s:0:1} == '+' || ${s:0:1} == '-' ]]; then
        s=${s:1}
    fi
    [ -n $s ] || return 1

    # digit-group patterns (underscores allowed only between digits)
    local DEC='[0-9]+(_[0-9]+)*'
    local BIN='[01]+(_[01]+)*'
    local OCT='[0-7]+(_[0-7]+)*'
    local HEX='[0-9A-Fa-f]+(_[0-9A-Fa-f]+)*'

    # exponent patterns (digits may contain underscores between digits)
    local DEC_EXP='[eE][+-]?'$DEC
    local HEX_EXP='[pP][+-]?'$DEC

    # decimal anchors
    local re_dec_int="^(${DEC})$"
    local re_dec_flt_a="^(${DEC})\\.(${DEC})?(${DEC_EXP})?$"
    local re_dec_flt_b="^(${DEC})(${DEC_EXP})$"
    local re_dec_flt_c="^\\.(${DEC})(${DEC_EXP})?$"

    # ----- Branch by prefix/format ----- #
    if [[ $s =~ ^0[xX] ]]; then
        # hex integer or hex float (0x...p...)
        [[ $s =~ ^0[xX]_[0-9A-Fa-f] ]] && return 1
        [[ $s =~ ^0[xX](${HEX}(\.${HEX})?|\.${HEX})${HEX_EXP}$ ]] && return 0
        [[ $s =~ ^0[xX]${HEX}$ ]] && return 0
        return 1
    fi

    if [[ $s =~ ^0[bB] ]]; then
        [[ $s =~ ^0[bB]_[01] ]] && return 1
        [[ $s =~ ^0[bB]${BIN}$ ]] && return 0 || return 1
    fi

    if [[ $s =~ ^0[oO] ]]; then
        [[ $s =~ ^0[oO]_[0-7] ]] && return 1
        [[ $s =~ ^0[oO]${OCT}$ ]] && return 0 || return 1
    fi

    # legacy leading-zero octal: only when it's an integer (no dot, no exponent/prefix)
    if [[ ${#s} -gt 1 && $s =~ ^0 && ! $s =~ [.\'eEpP] && ! $s =~ ^0[xXbBoO] ]]; then
        local rest="${s:1}"
        [[ ${rest:0:1} == "_" ]] && return 1
        [[ $rest =~ ^${OCT}$ ]] && return 0 || return 1
    fi

    # decimal integer or float (including forms like 0.625, .5, 1e3)
    if [[ $s =~ $re_dec_int || $s =~ $re_dec_flt_a || $s =~ $re_dec_flt_b || $s =~ $re_dec_flt_c ]]; then
        return 0
    fi

    return 1
}

# positive numeric validator
Bisu::is_posi_numeric() {
    local num=$(Bisu::trim "$1")
    Bisu::is_numeric "$num" || return 1
    [[ "$num" > 0 ]] || return 1
    return 0
}

# natural number validator
Bisu::is_nn() {
    local num=$(Bisu::trim "$1")
    Bisu::is_numeric "$num" || return 1
    [[ "$num" > 0 || "$num" == 0 ]] || return 1
    return 0
}

# negative numeric validator
Bisu::is_nega_numeric() {
    local num=$(Bisu::trim "$1")
    Bisu::is_numeric "$num" || return 1
    [[ "$num" < 0 ]] || return 1
    return 0
}

# get a number's absolute value (Go-spec compliant)
Bisu::abs() {
    local num
    num=$(Bisu::trim "$1")
    [ -n $num ] || {
        printf ''
        return 1
    }

    # Ensure number is valid Go numeric literal
    Bisu::is_numeric "$num" || {
        printf ''
        return 1
    }

    # Strip leading + or -
    [[ ${num:0:1} == '+' || ${num:0:1} == '-' ]] && num=${num:1}

    printf '%s' "$num"
    return 0
}

# Check if it's int
Bisu::is_int() {
    local num=$(Bisu::trim "$1")
    [ -n "$num" ] || return 1
    [[ "$num" =~ ^(0|-?[1-9][0-9]*)$ ]] || return 1
    return 0
}

# positive int validator
Bisu::is_posi_int() {
    local num=$(Bisu::trim "$1")
    Bisu::is_int "$num" || return 1
    [ "$num" -gt 0 ] || return 1
    return 0
}

# natural int validator
Bisu::is_nn_int() {
    local num=$(Bisu::trim "$1")
    Bisu::is_int "$num" || return 1
    [ "$num" -ge 0 ] || return 1
    return 0
}

# negative int validator
Bisu::is_nega_int() {
    local num=$(Bisu::trim "$1")
    Bisu::is_int "$num" || return 1
    [ "$num" -lt 0 ] || return 1
    return 0
}

# positive int validator
Bisu::is_unsigned_int() {
    Bisu::is_posi_int "$1" || return 1
    return 0
}

# Check if it's int
Bisu::is_float() {
    local num=$(Bisu::trim "$1")
    [ -n "$num" ] || return 1
    [[ "$num" =~ ^-?[1-9]?[0-9]*\.[0-9]+$ ]] || return 1
    return 0
}

# positive float validator
Bisu::is_posi_float() {
    local num=$(Bisu::trim "$1")
    Bisu::is_float "$num" || return 1
    [ "$num" -gt 0 ] || return 1
    return 0
}

# natural float validator
Bisu::is_nn_float() {
    local num=$(Bisu::trim "$1")
    Bisu::is_float "$num" || return 1
    [ "$num" -ge 0 ] || return 1
    return 0
}

# negative float validator
Bisu::is_nega_float() {
    local num=$(Bisu::trim "$1")
    Bisu::is_float "$num" || return 1
    [ "$num" -lt 0 ] || return 1
    return 0
}

# positive float validator
Bisu::is_unsigned_float() {
    Bisu::is_posi_float "$1" || return 1
    return 0
}

# Increase a number to the next integer (ceiling)
# Usage: Bisu::ceil "<number>"
# Returns: prints the ceil and returns 0 on success; prints '' and returns 1 on error.
Bisu::ceil() {
    local input result

    input=$(Bisu::trim "$1")
    [ -n $input ] || {
        printf ''
        return 1
    }

    # reject imaginary numbers (not supported)
    if [[ ${input: -1} == i ]]; then
        printf ''
        return 1
    fi

    # split sign for fast path handling
    local s sign abs_nounders intpart frac
    s=$input
    sign=''
    if [[ ${s:0:1} == '+' || ${s:0:1} == '-' ]]; then
        sign=${s:0:1}
        s=${s:1}
    fi
    [ -n $s ] || {
        printf ''
        return 1
    }

    local is_big_spec="false"
    Bisu::is_big_spec "input" "string" && is_big_spec="true"

    # If complex numeric forms present or backup requested -> use awk backup
    if [[ "$is_big_spec" == "true" || $s =~ [pP] || $s =~ [eE] || $s =~ ^0[xX] || $s =~ ^0[bB] || $s =~ ^0[oO] ]]; then
        result=$(printf '%s\n' "$input" | awk '{
            v = $0 + 0
            if (v != v) { exit 1 }
            if (v == int(v)) { printf "%d", int(v); exit 0 }
            if (v > 0) { printf "%d", int(v) + 1; exit 0 }
            printf "%d", int(v); exit 0
        }' 2>/dev/null)
        [ -n $result ] && {
            printf '%s' "$result"
            return 0
        }
        printf ''
        return 1
    fi

    # Fast Bash decimal handling (common cases)
    abs_nounders=${s//_/}

    if [[ $abs_nounders == *.* ]]; then
        intpart=${abs_nounders%%.*}
        frac=${abs_nounders#*.}
        [ -z $intpart ] && intpart=0
        [ -z $frac ] && frac=""

        # exact integer (fraction empty or all zeros)
        if [[ -z $frac || $frac =~ ^0+$ ]]; then
            if [[ $sign == '-' && $intpart != 0 ]]; then
                printf '%s' "-$intpart"
                return 0
            else
                printf '%s' "$intpart"
                return 0
            fi
        fi

        # non-integer with fractional part
        if [[ $sign == '-' ]]; then
            # ceil(negative non-integer) => -intpart (except -0 -> 0)
            if [[ $intpart == 0 ]]; then
                printf '0'
                return 0
            else
                printf '%s' "-$intpart"
                return 0
            fi
        else
            # positive non-integer: intpart + 1
            result=$((intpart + 1))
            printf '%s' "$result"
            return 0
        fi
    else
        # integer (no dot)
        if [[ $abs_nounders =~ ^0+$ ]]; then
            printf '0'
            return 0
        fi
        if [[ $sign == '-' ]]; then
            printf '%s' "-$abs_nounders"
            return 0
        else
            printf '%s' "$abs_nounders"
            return 0
        fi
    fi
}

# Decrease a number to the previous integer (floor)
# Usage: Bisu::floor "<number>"
# Returns: prints the floor and returns 0 on success; prints '' and returns 1 on error.
Bisu::floor() {
    local input result

    input=$(Bisu::trim "$1")
    [ -n $input ] || {
        printf ''
        return 1
    }

    # Reject imaginary numbers (not supported)
    if [[ ${input: -1} == i ]]; then
        printf ''
        return 1
    fi

    # Validate numeric (relies on existing Bisu::is_numeric)
    if ! Bisu::is_numeric "$input"; then
        printf ''
        return 1
    fi

    # Split sign for fast path handling
    local s sign abs_nounders intpart frac
    s=$input
    sign=''
    if [[ ${s:0:1} == '+' || ${s:0:1} == '-' ]]; then
        sign=${s:0:1}
        s=${s:1}
    fi
    [ -n $s ] || {
        printf ''
        return 1
    }

    local is_big_spec="false"
    Bisu::is_big_spec "input" "string" && is_big_spec="true"

    # If complex numeric forms present or backup requested -> use awk backup
    if [[ "$is_big_spec" == "true" || $s =~ [pP] || $s =~ [eE] || $s =~ ^0[xX] || $s =~ ^0[bB] || $s =~ ^0[oO] ]]; then
        result=$(printf '%s\n' "$input" | awk '{
            v = $0 + 0
            if (v != v) { exit 1 }                           # not a number for awk
            if (v == int(v)) { printf "%d", int(v); exit 0 } # exact integer
            if (v >= 0) { printf "%d", int(v); exit 0 }      # positive non-integer -> trunc toward 0 is floor
            printf "%d", int(v) - 1; exit 0                  # negative non-integer -> floor is int(v)-1
        }' 2>/dev/null)
        [ -n $result ] && {
            printf '%s' "$result"
            return 0
        }
        printf ''
        return 1
    fi

    # ---------- Fast Bash internal mode (common decimal cases) ----------
    abs_nounders=${s//_/}

    if [[ $abs_nounders == *.* ]]; then
        intpart=${abs_nounders%%.*}
        frac=${abs_nounders#*.}
        [ -z $intpart ] && intpart=0
        [ -z $frac ] && frac=""

        # exact integer (fraction empty or all zeros)
        if [[ -z $frac || $frac =~ ^0+$ ]]; then
            # respect sign except treat "-0" as "0"
            if [[ $sign == '-' && $intpart != 0 ]]; then
                printf '%s' "-$intpart"
                return 0
            else
                printf '%s' "$intpart"
                return 0
            fi
        fi

        # non-integer with fractional part
        if [[ $sign == '-' ]]; then
            # negative non-integer -> floor = -(intpart + 1)
            result=$((intpart + 1))
            printf '%s' "-$result"
            return 0
        else
            # positive non-integer -> floor is integer part
            printf '%s' "$intpart"
            return 0
        fi
    else
        # No dot -> integer already (remove leading-zero groups gracefully)
        if [[ $abs_nounders =~ ^0+$ ]]; then
            printf '0'
            return 0
        fi
        if [[ $sign == '-' ]]; then
            printf '%s' "-$abs_nounders"
            return 0
        else
            printf '%s' "$abs_nounders"
            return 0
        fi
    fi
}

# Method: Bisu::is_file
# Description: According to its naming
Bisu::is_file() {
    local filepath=$(Bisu::trim "$1")
    [[ -n "$filepath" && -f "$filepath" ]] || return 1
    return 0
}

# Method: Bisu::is_dir
# Description: According to its naming
Bisu::is_dir() {
    local dirpath=$(Bisu::trim "$1")
    [[ -n "$dirpath" && -d "$dirpath" ]] || return 1
    return 0
}

# Check if a directory is empty, excluding '.' and '..', with robust handling
Bisu::is_empty_dir() {
    local dirpath=$(Bisu::trim "$1")
    Bisu::is_dir "$dirpath" || return 1
    # Use find and awk with while IFS to check if directory is empty
    if ! find "$dirpath" -mindepth 1 -print | while IFS= read -r; do
        return 1
    done; then
        return 0
    fi
}

# Check if a folder is a sub-folder of another folder
Bisu::is_sub_dir_of() {
    local sub_folder=$(Bisu::trim "$1")
    local parent_folder=$(Bisu::trim "$2")
    # Ensure both parent and sub folder are valid directories
    if [ -z "$sub_folder" ] || [ -z "$parent_folder" ]; then
        return 1
    fi
    # Check if the sub_folder starts with the parent_folder path
    if [[ "$sub_folder" != "$parent_folder"* ]]; then
        return 1
    fi
    return 0
}

# Method: Bisu::get_parent_dir
# param1: dirpath
# param2: preserve_relative_path=false
# param3: check_existence=false
# Description: According to its naming
Bisu::get_parent_dir() {
    printf '%s' "${1%/*}"
}

# Method: Bisu::is_top_dir
# Description: According to its naming
Bisu::is_top_dir() {
    local dirpath=$(Bisu::get_parent_dir "$1")
    local check_existence=$(Bisu::trim "$2")
    Bisu::in_array "$check_existence" "true" "false" || check_existence="true"
    [[ "$dirpath" == "/" ]] || return 1
    [[ "$check_existence" == "true" ]] && Bisu::is_dir "$dirpath" || return 1
    return 0
}

# Method: Bisu::path_exists
# Description: According to its naming
Bisu::path_exists() {
    local filepath=$(Bisu::trim "$1")
    [[ -n "$filepath" && -e "$filepath" ]] || return 1
    return 0
}

# Method: Bisu::file_exists
# Description: Alias of Bisu::path_exists
Bisu::file_exists() {
    Bisu::path_exists || return 1
    return 0
}

# Method: Bisu::hard_links_count
# Description: According to its naming
Bisu::hard_links_count() {
    local filepath=$(Bisu::trim "$1")
    [[ -n "$filepath" && -e "$filepath" && ! -L "$filepath" ]] || {
        printf '0'
        return 1
    }
    Bisu::command_exists "stat" || Bisu::error_exit "Met unsupported system when stating hard links"
    local link_count
    local kernel_name=$(Bisu::get_kernel_name)
    if [[ "$kernel_name" == "linux" ]]; then
        link_count=$(stat -c %h "$filepath" 2>/dev/null)
    elif [[ "$kernel_name" == "darwin" ]] || Bisu::string_ends_with "$kernel_name" "bsd"; then
        link_count=$(stat -f %l "$filepath" 2>/dev/null)
    else
        Bisu::error_exit "Met unsupported system when stating hard links"
    fi
    Bisu::is_posi_int || link_count=0
    printf '%s' "$link_count"
    return 0
}

# Method: Bisu::get_path_mode
# Description: According to its naming
Bisu::get_path_mode() {
    local filepath=$(Bisu::trim "$1")
    local kernel_name=$(Bisu::get_kernel_name)
    local mode
    case "$kernel_name" in
    linux)
        mode=$(stat -c "%a" "$filepath" 2>/dev/null)
        ;;
    darwin | *bsd)
        if ! mode=$(stat -f '%Lp' -- "$filepath" 2>/dev/null) || [[ ! "$mode" =~ ^[0-7]{3,4}$ ]]; then
            if ! mode=$(stat -f '%Op' -- "$filepath" 2>/dev/null) || [[ ! "$mode" =~ ^[0-7]{3,4}$ ]]; then
                printf ''
                return 1
            fi
        fi
        ;;
    *)
        printf ''
        return 1
        ;;
    esac
    printf '%s' "$mode"
    return 0
}

# Method: Bisu::test_path_attrs
# Description: According to its naming
Bisu::test_path_attrs() {
    local filepath=$(Bisu::trim "$1")
    local perms=$(Bisu::strtolower "$2")
    local b c d e f l p s r w x
    b="false"
    c="false"
    d="false"
    e="false"
    f="false"
    l="false"
    p="false"
    s="false"
    r="false"
    w="false"
    x="false"
    [[ $(Bisu::stripos "$perms" "b") == "false" ]] || b="true"
    [[ $(Bisu::stripos "$perms" "c") == "false" ]] || c="true"
    [[ $(Bisu::stripos "$perms" "d") == "false" ]] || d="true"
    [[ $(Bisu::stripos "$perms" "e") == "false" ]] || e="true"
    [[ $(Bisu::stripos "$perms" "f") == "false" ]] || f="true"
    [[ $(Bisu::stripos "$perms" "l") == "false" ]] || l="true"
    [[ $(Bisu::stripos "$perms" "p") == "false" ]] || p="true"
    [[ $(Bisu::stripos "$perms" "s") == "false" ]] || s="true"
    [[ $(Bisu::stripos "$perms" "r") == "false" ]] || r="true"
    [[ $(Bisu::stripos "$perms" "w") == "false" ]] || w="true"
    [[ $(Bisu::stripos "$perms" "x") == "false" ]] || x="true"
    if [[ "$b" == "true" ]] && [ ! -b "$filepath" ]; then
        return 1
    fi
    if [[ "$c" == "true" ]] && [ ! -c "$filepath" ]; then
        return 1
    fi
    if [[ "$d" == "true" ]] && [ ! -d "$filepath" ]; then
        return 1
    fi
    if [[ "$e" == "true" ]] && [ ! -e "$filepath" ]; then
        return 1
    fi
    if [[ "$f" == "true" ]] && [ ! -f "$filepath" ]; then
        return 1
    fi
    if [[ "$l" == "true" ]] && [ ! -L "$filepath" ]; then
        return 1
    fi
    if [[ "$p" == "true" ]] && [ ! -p "$filepath" ]; then
        return 1
    fi
    if [[ "$s" == "true" ]] && [ ! -S "$filepath" ]; then
        return 1
    fi
    if [[ "$r" == "true" ]] && [ ! -r "$filepath" ]; then
        return 1
    fi
    if [[ "$w" == "true" ]] && [ ! -w "$filepath" ]; then
        return 1
    fi
    if [[ "$x" == "true" ]] && [ ! -x "$filepath" ]; then
        return 1
    fi
    return 0
}

# Get file's extension
Bisu::file_ext() {
    # Ensure the input is a valid filename
    local filename=$(Bisu::trim "$1")

    # Check if the filename is empty
    if [ -z "$filename" ]; then
        printf ''
        return 1
    fi

    # Extract the file extension using POSIX awk
    local ext
    ext=$(printf '%s\n' "$filename" | awk -F. '{if (NF > 1) {print $NF}}' 2>/dev/null)
    ext=$(Bisu::trim "$ext")

    # Output the extension, or an empty string if no extension is found
    if [ -z "$ext" ]; then
        printf ''
    fi

    printf '%s' "$ext"
    return 0
}

# Get file info
Bisu::extract_file_info() {
    local file_path=$(Bisu::trim "$1")
    file_path=$(Bisu::normalize_path "$file_path")
    [ -n "$file_path" ] || return 1

    local receiver_var_name=$(Bisu::trim "$2")
    Bisu::is_valid_var_name "$receiver_var_name" || return 1
    declare -n var_ref="$receiver_var_name"

    local filename=""
    local file_ext=""
    local file_dir=""
    local path_exists="false"
    local file_is_dir="false"
    local file_is_file="false"
    local file_has_ext="false"

    if [ -d "$file_path" ]; then
        file_is_dir="true"
        path_exists="true"
    elif [ -f "$file_path" ]; then
        file_is_file="true"
        path_exists="true"
    fi

    filename=$(basename "$file_path")
    file_dir=$(dirname "$file_path")
    file_ext=$(Bisu::file_ext "$file_path")

    if [ -n "$file_ext" ]; then
        file_has_ext="true"
    fi

    local rs=()
    Bisu::array_set "rs" "filename" "$filename"
    Bisu::array_set "rs" "file_ext" "$file_ext"
    Bisu::array_set "rs" "file_path" "$file_path"
    Bisu::array_set "rs" "file_dir" "$file_dir"
    Bisu::array_set "rs" "path_exists" "$path_exists"
    Bisu::array_set "rs" "is_dir" "$file_is_dir"
    Bisu::array_set "rs" "is_file" "$file_is_file"
    Bisu::array_set "rs" "file_has_ext" "$file_has_ext"

    local kv_str=$(Bisu::array_dump "rs")
    Bisu::set "var_ref" "${kv_str[@]}" || return 1
    eval "declare -gA ${receiver_var_name}=($var_ref)" 2>/dev/null || return 1
    return 0
}

# files count
Bisu::files_count() {
    local file_dir=$(Bisu::trim "$1")
    local pattern=$(Bisu::trim "${2:-*}")
    local files_count=$(find "$file_dir" -type p -name "$pattern" 2>/dev/null | wc -l)
    files_count=$(Bisu::trim "$files_count")
    Bisu::is_nn_int "$files_count" || files_count=0
    printf '%s' "$files_count"
    return 0
}

# Bisu::mkdir v1
# Description:
#   Creates a directory safely, with optional parent-directory creation.
# Params:
#   $1 (string) dir          - Directory path to create
#   $2 (string) is_recursive - "true" to create parents, otherwise "false"
# Returns:
#   0 on success, 1 on failure
# Notes:
#   - Rejects paths that already exist as non-directories
#   - Avoids unsafe shell evaluation
#   - Applies mode 755 to the created directory
Bisu::mkdir() {
    local dir mode is_recursive
    dir=$(Bisu::trim "${1:-}") || return 1
    [ -n "$dir" ] || {
        Bisu::error_log "Directory path is empty."
        return 1
    }

    mode=$(Bisu::trim "${2:-755}")
    is_recursive=$(Bisu::trim "${3:-false}")
    Bisu::in_array "$is_recursive" "true" "false" || is_recursive="false"
    dir=$(Bisu::normalize_path "$dir") || return 1

    [[ -e $dir && ! -d $dir ]] && {
        Bisu::error_log "Path exists and is not a directory: '${dir}'."
        return 1
    }

    [ -d "$dir" ] || {
        if [[ $is_recursive == "true" ]]; then
            command mkdir -p -- "$dir" >/dev/null 2>&1 || {
                Bisu::error_log "Failed to create directory: '${dir}'."
                return 1
            }
        else
            command mkdir -- "$dir" >/dev/null 2>&1 || {
                Bisu::error_log "Failed to create directory: '${dir}'."
                return 1
            }
        fi
    }

    [ -d "$dir" ] || return 1

    local original_mode=$(Bisu::get_path_mode "$dir")
    [[ "$original_mode" == "$mode" ]] || {
        command chmod $mode -- "$dir" >/dev/null 2>&1 || {
            Bisu::error_log "Failed to change permissions for '${dir}'."
            return 1
        }
    }

    return 0
}

# Bisu::mkdir_p
Bisu::mkdir_p() {
    Bisu::mkdir "$1" "$2" "true" || return 1
    return 0
}

# Bisu::cp v1
# Description:
#   Copies or moves a file/directory from source to target with optional overwrite
#   and auto-directory creation. Handles spaces safely and supports both files
#   and directories.
# Params:
#   $1 (string) source_path       - Path to source file or directory
#   $2 (string) target_path       - Destination path (file or directory)
#   $3 (string) force_override    - "true" | "false" (default: true)
#   $4 (string) keep_origin       - "true" (copy) | "false" (move) (default: true)
#   $5 (string) is_recursive  - "true" | "false" (default: false)
# Returns:
#   0 on success, 1 on failure
# Notes:
#   - Uses cp -a for safe recursive copy with attributes
#   - Uses mv for move operations
#   - Avoids unsafe shell evaluation (no bash -c)
#   - Supports paths with spaces and special characters
# Usage:
#   Bisu::cp "/tmp/a.txt" "/tmp/b.txt"
#   Bisu::cp "/tmp/dir" "/backup/dir" true true true
#   Bisu::cp "/tmp/a.txt" "/tmp/b.txt" false false
Bisu::cp() {
    local source_path target_path force_override keep_origin is_recursive
    local source_name target_dir dest_path op
    local -a cmd

    source_path=$(Bisu::trim "${1-}")
    target_path=$(Bisu::trim "${2:-.}")
    force_override=$(Bisu::trim "${3:-true}")
    keep_origin=$(Bisu::trim "${4:-true}")
    is_recursive=$(Bisu::trim "${5:-false}")

    [ -n "$source_path" ] || {
        Bisu::error_log "cp: source path is empty."
        return 1
    }
    [ -n "$target_path" ] || {
        Bisu::error_log "cp: target path is empty."
        return 1
    }

    Bisu::in_array "$force_override" "true" "false" || force_override="true"
    Bisu::in_array "$keep_origin" "true" "false" || keep_origin="true"
    Bisu::in_array "$is_recursive" "true" "false" || is_recursive="false"

    [[ -e "$source_path" || -L "$source_path" ]] || {
        Bisu::error_log "Source path '${source_path}' does not exist."
        return 1
    }
    [[ -L "$source_path" || -r "$source_path" ]] || {
        Bisu::error_log "Permission denied on source path: '${source_path}'."
        return 1
    }
    [[ ! -d "$source_path" || -x "$source_path" ]] || {
        Bisu::error_log "Permission denied on source path: '${source_path}'."
        return 1
    }

    source_name=${source_path%/}
    while [[ "$source_name" == */ && "$source_name" != / ]]; do
        source_name=${source_name%/}
    done
    source_name=${source_name##*/}
    [ -n "$source_name" ] || source_name="/"

    if [ -d "$target_path" ]; then
        target_dir="$target_path"
        dest_path="${target_path}/${source_name}"
    elif [[ "$target_path" == */ ]]; then
        target_dir=${target_path%/}
        [ -n "$target_dir" ] || target_dir="/"
        dest_path="${target_path}/${source_name}"
    else
        dest_path="$target_path"
        target_dir=${target_path%/*}
        [[ -n "$target_dir" && "$target_dir" != "$target_path" ]] || {
            [[ "$target_path" == /* ]] && target_dir="/" || target_dir="."
        }
    fi

    [[ -e "$dest_path" || -L "$dest_path" ]] && [[ "$source_path" -ef "$dest_path" ]] && return 0

    if [[ "$is_recursive" == "true" && ! -d "$target_dir" ]]; then
        command mkdir -p -- "$target_dir" >/dev/null 2>&1 || {
            Bisu::error_log "Failed to create target directory '${target_dir}'."
            return 1
        }
    fi

    if [[ "$keep_origin" == "true" ]]; then
        op="copy"
        cmd=(cp -a)
    else
        op="move"
        cmd=(mv)
    fi

    [[ "$force_override" == "true" ]] && cmd+=(-f) || cmd+=(-n)

    command "${cmd[@]}" -- "$source_path" "$target_path" >/dev/null 2>&1 || {
        Bisu::error_log "Failed to ${op} '${source_path}' to '${target_path}'."
        return 1
    }

    return 0
}

# Bisu::cp_p
Bisu::cp_p() {
    Bisu::cp "$1" "$2" "$3" "$4" "true" || return 1
    return 0
}

# Method: Bisu::move_file
# Description: Moves any file to the specified target path.
# Arguments:
#   $1 - Source to move (source path).
#   $2 - Target path (destination directory).
#   $3 - Force override (optional), if set to "true", will overwrite the target file if it exists.
# Returns: 0 if successful, 1 if failure.
Bisu::move_file() {
    local force_override=$(Bisu::trim "$3")
    Bisu::in_array "${force_override}" "true" "false" || force_override="true"
    Bisu::cp_p "$1" "$2" "$force_override" "false" || return 1
    return 0
}

# function to remove a target safely
Bisu::saferm() {
    local path=$(Bisu::trim "$1")
    local parent_dir=$(Bisu::trim "$2")
    [ -n "$parent_dir" ] || parent_dir=$(Bisu::tmpdir)
    local timing=$(Bisu::trim "$3")
    timing=${timing:-"immediately"}
    local rm_command=""

    path=$(Bisu::normalize_path "$path" "true")
    parent_dir=$(Bisu::normalize_path "$parent_dir" "true")

    if [ -z "$path" ] || [ -z "$parent_dir" ]; then
        Bisu::error_log "Path or parent_dir does not exist"
        return 1
    fi

    Bisu::is_top_dir "$path" && {
        Bisu::error_log "Is top folder, can not be removed"
        return 1
    }

    if Bisu::is_sub_dir_of "$path" "$parent_dir"; then
        if Bisu::is_file "$path"; then
            rm_command="rm -f"
        elif Bisu::is_empty_dir "$path"; then
            rm_command="rm -r"
        fi
    else
        return 1
    fi
    rm_command="$rm_command \"$path\""

    case "$timing" in
    "immediately")
        Bisu::exec_command "$rm_command" "true" || {
            Bisu::error_log "Failed to run removal command: '${rm_command}'"
            return 1
        }
        ;;
    "when_quit")
        Bisu::exec_when_quit "$rm_command" || {
            Bisu::error_log "Failed to run removal command: '${rm_command}'"
            return 1
        }
        ;;
    *)
        return 1
        ;;
    esac

    return 0
}

# Function to check if a variable is an indexed array
Bisu::is_indexed_array() {
    local var=$(Bisu::trim "$1")
    Bisu::is_valid_var_name "$var" || return 1
    local decl
    decl=$(declare -p "$var" 2>/dev/null) || return 1
    case $decl in
    declare\ -a*) return 0 ;;
    *) return 1 ;;
    esac
}

# Function to check if a variable is an assoc array
Bisu::is_assoc_array() {
    local var=$(Bisu::trim "$1")
    Bisu::is_valid_var_name "$var" || return 1
    local decl
    decl=$(declare -p "$var" 2>/dev/null) || return 1
    case $decl in
    declare\ -A*) return 0 ;;
    *) return 1 ;;
    esac
}

# Function to check if a variable is an array
Bisu::is_array() {
    Bisu::is_indexed_array "$1" || Bisu::is_assoc_array "$1" || return 1
    return 0
}

# Function to check if an array is available
Bisu::array_is_available() {
    local array_name=$(Bisu::trim "$1")
    Bisu::is_array "$array_name" || return 1
    declare -n arr_ref="$array_name"
    [ ${#arr_ref[@]} -gt 0 ] || return 1
    return 0
}

# Bisu::sign_array
# Description:
#   Compute a deterministic MD5 signature of a Bisu-managed array (indexed or associative)
#   based on its canonical dumped contents.
# Usage:
#   Bisu::sign_array "array_name"
Bisu::sign_array() {
    local array_name trimmed_contents array_md5

    # Normalize array name
    array_name="$(Bisu::trim "$1")"

    # Safely copy the array into a local variable using canonical ref-processing
    Bisu::array_copy "$array_name" "trimmed_contents" || {
        printf ''
        return 1
    }

    # If the array is empty, return empty
    [[ ${#trimmed_contents[@]} -eq 0 ]] && {
        printf ''
        return 1
    }

    # Compute MD5 hash from canonical array contents
    array_md5=$(printf '%s\0' "${trimmed_contents[@]}" | md5sum 2>/dev/null) || return 1
    array_md5=${array_md5%% *}

    # If MD5 computation failed, return empty
    [ -z "$array_md5" ] && {
        printf ''
        return 1
    }

    # Output the array signature
    printf '%s' "$array_md5"
    return 0
}

# Function to count an array's element number
Bisu::array_count() {
    local array_name=$(Bisu::trim "$1")
    Bisu::is_array "$array_name" || {
        printf '%s' "0"
        return 1
    }

    declare -n ref="$array_name" 2>/dev/null || {
        printf '%s' "0"
        return 1
    }

    local is_big_spec="false"
    Bisu::is_big_spec "$array_name" "array" && is_big_spec="true"

    local array_count=0
    if [[ "$is_big_spec" == "true" ]]; then
        array_count=$(awk -v n="${#ref[@]}" 'BEGIN { print n }' 2>/dev/null)
    else
        declare -n arr_ref="$array_name"
        array_count=${#arr_ref[@]}
    fi

    Bisu::is_nn_int "$array_count" || array_count=0
    printf '%s' "$array_count"
    return 0
}

# Function to check if a value is in an array
Bisu::in_array() {
    # Ensure there are at least 2 arguments (needle and at least one haystack item)
    if [ $# -lt 2 ]; then
        return 1
    fi

    local needle="$1"
    shift

    # Ensure the needle is not empty
    if [ -z "$needle" ]; then
        return 1
    fi

    # Use awk to check if the needle exists in the arguments
    # We use awk's pattern matching to compare each argument to the needle
    printf '%s\n' "$@" | awk -v needle="$needle" '
        BEGIN { found = 0 }
        $0 == needle { found = 1; exit }
        END { exit found ? 0 : 1 }
    ' 2>/dev/null || return 1

    return 0
}

# Bisu::array_dump v2
# Description:
#   Serialize a Bisu-managed array (indexed or associative) into a canonical string representation.
#   Supports Bash5 indexed arrays and associative arrays.
# Usage:
#   kv_str=$(Bisu::array_dump "array_name")
Bisu::array_dump() {
    local array_name kv_str declare_out

    # Normalize the input array name
    array_name=$(Bisu::trim "$1")
    [ -n "$array_name" ] || {
        printf ''
        return 1
    }

    # Determine if array is indexed or associative
    if Bisu::is_indexed_array "$array_name"; then
        # Indexed array
        local -a temp_array
        # Attempt robust element extraction
        if ! eval "mapfile -t temp_array < <(printf '%s\0' \"\${${array_name}[@]}\" 2>/dev/null | xargs -0 -n1 printf '%s\n' 2>/dev/null)"; then
            # Fallback if streaming fails
            eval "temp_array=(\"\${${array_name}[@]}\")" >/dev/null 2>&1 || {
                printf ''
                return 1
            }
        fi

        # Canonical quoting of elements
        local IFS=$' '
        kv_str=$(printf '%s\n' "${temp_array[@]}" |
            awk '{
                gsub(/'\''/, "'\''\\'\'''\''");  # Escape single quotes
                printf "'\''%s'\'' ", $0
            }
            END {
                if (NR > 0) printf "\n"
            }' 2>/dev/null)

        printf '%s\n' "$(Bisu::trim "$kv_str")"
        return 0
    elif Bisu::is_assoc_array "$array_name"; then
        # Associative array
        local p kv
        if p="$(declare -p "$array_name" 2>/dev/null)"; then
            # Extract literal payload after '='
            kv="${p#*=}"
            # Strip top-level quotes if present
            case "$kv" in
            \'*\') kv="${kv:1:-1}" ;;
            \"*\") kv="${kv:1:-1}" ;;
            esac
            kv=$(Bisu::trim "$kv" "() ")
            printf '%s\n' "$kv"
            return 0
        fi
    fi

    # If not an array or extraction fails, return empty
    printf ''
    return 1
}

# Bisu::array_copy v1
# Description:
#   Copy a Bisu-managed array (indexed or associative) from one variable to another.
#   Preserves array type and follows the canonical ref-processing pattern: dump -> set -> rehydrate.
# Usage:
#   Bisu::array_copy "source_array_name" "destination_array_name"
Bisu::array_copy() {
    local src dst declare_out is_assoc kv_str

    # Normalize and validate names
    src="$(Bisu::trim "$1")"
    dst="$(Bisu::trim "$2")"
    Bisu::is_valid_var_name "$dst" || return 1
    Bisu::is_array "$src" || return 1

    # Safe no-op if source and destination are the same
    [[ "$src" == "$dst" ]] && return 0

    # Determine array type: associative or indexed
    if Bisu::is_assoc_array "$src"; then
        is_assoc="true"
    else
        is_assoc="false"
    fi

    # Prepare named reference for destination and clear existing contents
    declare -n dst_ref="$dst" 2>/dev/null
    dst_ref=()

    # Obtain canonical dump of source array (Bisu pattern)
    kv_str="$(Bisu::array_dump "$src")" || return 1

    # Set the canonical representation into the reference
    Bisu::set "dst_ref" "${kv_str[@]}" || return 1

    # Rehydrate the global array, preserving type
    if [[ "$is_assoc" == "true" ]]; then
        eval "declare -gA ${dst}=($kv_str)" 2>/dev/null || return 1
    else
        eval "declare -ga ${dst}=($kv_str)" 2>/dev/null || return 1
    fi

    return 0
}

# Method: Bisu::normalize_array
Bisu::normalize_array() {
    Bisu::array_splice "$1" 0 0 || return 1
    return 0
}

# Bisu::array_splice
# Description:
#   Remove `quantity` elements from array `array_name` starting at `position`.
#   Uses Bisu ref-processing pattern: stage -> array_dump -> Bisu::set -> rehydrate.
# Usage:
#   Bisu::array_splice "array_name" "quantity"            # removes from start
#   Bisu::array_splice "array_name" "position" "quantity" # removes from position
# TODO: improve performance
Bisu::array_splice() {
    local array_name pos qty array_count i idx tmp_name kv_str

    # Normalize & validate source array
    array_name="$(Bisu::trim "$1")"
    Bisu::is_array "$array_name" || return 1

    # Name reference to source array for read access
    declare -n arr_ref="$array_name" 2>/dev/null || return 1
    array_count="$(Bisu::array_count "$array_name")"

    # If array empty, nothing to do
    [ "${#arr_ref[@]}" -gt 0 ] || return 0

    # Parse args: legacy two-arg form: (array_name, quantity)
    if [ $# -eq 2 ]; then
        pos=0
        qty="$(Bisu::trim "$2")"
    else
        pos="$(Bisu::trim "$2")"
        qty="$(Bisu::trim "$3")"
    fi

    # Validate non-negative integers for pos and qty
    if ! Bisu::is_nn_int "$pos" || ! Bisu::is_nn_int "$qty"; then
        return 1
    fi

    # If start position out of range -> nothing to remove
    [ "$pos" -ge "$array_count" ] && return 0

    # Clamp quantity so we don't exceed array bounds
    if ((pos + qty > array_count)); then
        qty=$((array_count - pos))
    fi

    # If qty is zero after clamp, nothing to do
    [ "$qty" -gt 0 ] || return 0

    # Create a low-collision temporary global indexed array to stage remaining elements
    tmp_name="bisu_splice_tmp_${$}_${RANDOM}_${RANDOM}"

    # Initialize the temporary working array globally so Bisu::array_dump can see it
    eval "declare -ga ${tmp_name}=()" 2>/dev/null || return 1

    # Use Bisu::array_set to stage kept items into the working array (preserve numeric ordering)
    idx=0
    for ((i = 0; i < array_count; i++)); do
        if ((i < pos)) || ((i >= pos + qty)); then
            # stage element at numeric index idx
            Bisu::array_set "$tmp_name" "$idx" "${arr_ref[i]}" || {
                unset -v "$tmp_name" 2>/dev/null || true
                return 1
            }
            idx=$((idx + 1))
        fi
    done

    # Obtain canonical dump of the working array
    kv_str="$(Bisu::array_dump "$tmp_name")" || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Prepare destination named reference (arr_ref) and clear existing contents (best-effort)
    declare -n dst_ref="$array_name" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }
    dst_ref=()

    # Set the dumped representation into the named reference (Bisu pattern)
    Bisu::set "dst_ref" "${kv_str[@]}" || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Rehydrate the global destination as an indexed array (type-safe rehydrate)
    eval "declare -ga ${array_name}=($kv_str)" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Cleanup temporary working array
    unset -v "$tmp_name" 2>/dev/null || true

    return 0
}

# Bisu::array_set
# Description:
#   Set key/value pairs in indexed or associative arrays.
#   Fully uses Bisu's ref-processing pattern: canonical dump -> set via nameref -> rehydrate global array.
# Usage:
#   Bisu::array_set "array_name" key1 val1 [key2 val2 ...]
# Returns 0 on success, 1 on failure
# TODO: improve performance
Bisu::array_set() {
    local arr_name key val is_assoc tmp_assoc tmp_ref num_keys sorted_idx idx i IFS_bak kv_dump

    # Trim and validate array name
    arr_name="$(Bisu::trim "$1")"
    shift
    Bisu::is_array "$arr_name" || return 1

    # Name reference to target array
    declare -n ref="$arr_name"

    # Detect if array is associative
    if Bisu::is_assoc_array "$arr_name"; then
        is_assoc=1
    else
        is_assoc=0
    fi

    # Process key/value pairs
    while (($# > 1)); do
        key="$(Bisu::trim "$1")"
        val="$2"
        shift 2

        # Skip empty keys
        [ -z "$key" ] && continue

        # Associative array fast path
        if ((is_assoc)); then
            ref["$key"]="$val"
            continue
        fi

        # Numeric key -> keep as indexed
        case "$key" in
        '' | *[!0-9]*) ;; # non-numeric -> migration
        *)
            ref["$key"]="$val"
            continue
            ;;
        esac

        # ---------- Migration: indexed -> associative ----------
        # Create unique temp associative container
        tmp_assoc="__arr_mig_${arr_name//[^a-zA-Z0-9_]/}_${BISU_CU_PID}_${RANDOM}"
        declare -gA "$tmp_assoc"
        declare -n tmp_ref="$tmp_assoc"

        # Copy existing numeric indices into temp
        num_keys=()
        for i in "${!ref[@]}"; do
            case "$i" in
            '' | *[!0-9]*) ;; # skip non-numeric
            *)
                num_keys+=("$i")
                tmp_ref["$i"]="${ref[$i]}"
                ;;
            esac
        done

        # Clear original and convert to associative
        unset -v "$arr_name"
        declare -gA "$arr_name"
        declare -n ref="$arr_name"

        # Restore numeric entries in ascending order
        if ((${#num_keys[@]})); then
            if ((${#num_keys[@]} > 1)); then
                IFS_bak=$IFS
                IFS=$'\n'
                mapfile -t sorted_idx < <(printf '%s\n' "${num_keys[@]}" | sort -n)
                IFS=$IFS_bak
            else
                sorted_idx=("${num_keys[@]}")
            fi
            for idx in "${sorted_idx[@]}"; do
                ref["$idx"]="${tmp_ref[$idx]}"
            done
        fi

        # Cleanup temporary
        unset -v tmp_ref
        unset -v "$tmp_assoc"

        # Mark as associative and set key
        is_assoc=1
        ref["$key"]="$val"
    done

    return 0
}

# Bisu::array_get
# Description:
#   Retrieve the first non-empty value for one or more keys from a Bisu-managed array
#   (indexed or associative). Fully uses Bisu's ref-processing pattern: dump -> set -> rehydrate.
# Usage:
#   Bisu::array_get "array_name" key1 [key2 ...]
# Returns 0 on success (prints value), 1 on failure (prints nothing)
# TODO: improve performance
Bisu::array_get() {
    local arr_name key val is_assoc idx

    # Normalize and validate array name
    arr_name="$(Bisu::trim "$1")"
    shift
    Bisu::is_array "$arr_name" || {
        printf ''
        return 1
    }

    # Determine array type (associative or indexed)
    if Bisu::is_assoc_array "$arr_name"; then
        is_assoc=1
    else
        is_assoc=0
    fi

    # Create nameref for target array
    declare -n ref="$arr_name"

    # Iterate keys and return the first non-empty value
    for key in "$@"; do
        [ -z "$key" ] && continue
        val=""

        if ((is_assoc)); then
            [[ -v ref["$key"] ]] || continue
            val="${ref[$key]}"
        else
            # Ensure numeric index for indexed array
            case "$key" in
            '' | *[!0-9]*) continue ;;
            *) idx=$key ;;
            esac
            [[ -v ref[$idx] ]] || continue
            val="${ref[$idx]}"
        fi

        [ -n "$val" ] && {
            printf '%s' "$val"
            return 0
        }
    done

    # No non-empty value found
    printf ''
    return 1
}

# ---------------------------------------
# Bisu::array_keys <array_name> [pattern]
# Returns all keys of the array.
# ---------------------------------------
Bisu::array_keys() {
    local arr_name=$(Bisu::trim "$1")
    local sep="${2:-'\n'}"

    Bisu::array_is_available "$arr_name" || {
        printf ''
        return 1
    }

    eval "local keys=( \${!$arr_name[@]} )" || {
        printf ''
        return 1

    }
    local IFS="$sep"
    echo "(${keys[*]})"
    return 0
}

# --------------------------------------------
# Bisu::array_values <array_name> [pattern]
# Returns all values of the array.
# --------------------------------------------
Bisu::array_values() {
    local arr_name=$(Bisu::trim "$1")
    local sep="${2:-'\n'}"

    # Check if array exists
    Bisu::array_is_available "$arr_name" || {
        printf ''
        return 1
    }

    # Get all values
    eval "local values=( \"\${$arr_name[@]}\" )" || {
        printf ''
        return 1
    }

    local IFS="$sep"
    echo "(${values[*]})"
    return 0
}

# ------------------------------------------------------------
# Bisu::array_search <array_name> <search_value>
# Returns all keys where array value matches search_value.
# ------------------------------------------------------------
Bisu::array_search() {
    local arr_name=$(Bisu::trim "$1")
    local search_value="$2"
    local strict=$(Bisu::trim "$3")
    Bisu::in_array "$strict" "true" "false" || strict="false"

    # Check if array exists
    Bisu::array_is_available "$arr_name" || {
        printf ''
        return 1
    }

    # Get all keys and values once
    local keys values key val
    eval "keys=(\"\${!$arr_name[@]}\")"
    eval "values=(\"\${$arr_name[@]}\")"

    local i=0
    local total="${#keys[@]}"

    while ((i < total)); do
        key="${keys[i]}"
        val="${values[i]}"

        if [[ "$strict" == "true" ]]; then
            # Numeric strict comparison if both are numeric
            if [[ "$val" =~ ^-?[0-9]+([.][0-9]+)?$ ]] && [[ "$search_value" =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
                ((val + 0 == search_value + 0)) && {
                    echo "$key"
                    return 0
                }
            else
                [[ "$val" == "$search_value" ]] && {
                    echo "$key"
                    return 0
                }
            fi
        else
            # Non-strict string comparison
            [[ "$val" == "$search_value" ]] && {
                echo "$key"
                return 0
            }
        fi

        ((i++))
    done

    printf ''
    return 1
}

# Bisu::array_push
# Description:
#   Append a value to a Bisu-managed array (indexed or associative) following the
#   canonical ref-processing pipeline: dump -> set -> rehydrate.
# Usage:
#   Bisu::array_push "array_name" "new_value" [type:string|int|float] [unique:false|true]
Bisu::array_push() {
    local arr_name val val_type unique
    local declare_out is_assoc kv_str
    local tmp_name tmp_ref next_index k element

    # Normalize & defaults
    arr_name="$(Bisu::trim "$1")"
    val="$2"
    val_type="$(Bisu::trim "${3:-string}")"
    unique="$(Bisu::trim "${4:-false}")"
    Bisu::in_array "$unique" "true" "false" || unique="false"
    val_type="${val_type:-string}"

    # Ensure the global array exists (do not auto-create)
    if ! Bisu::is_array "$arr_name"; then
        Bisu::error_log "Array ${arr_name} does not exist."
        return 1
    fi

    # Validate value type using existing Bisu helpers
    case "$val_type" in
    int)
        if ! Bisu::is_int "$val"; then
            Bisu::error_log "Value must be an integer."
            return 1
        fi
        ;;
    float)
        if ! Bisu::is_float "$val"; then
            Bisu::error_log "Value must be a float."
            return 1
        fi
        ;;
    string)
        # no-op
        ;;
    *)
        Bisu::error_log "Invalid type specified. Use string, int, or float."
        return 1
        ;;
    esac

    # Detect whether the array is associative (preserve original type)
    if Bisu::is_assoc_array "$arr_name"; then
        is_assoc="true"
    else
        is_assoc="false"
    fi

    # === Create a working copy using the canonical pipeline ===
    tmp_name="bisu_push_tmp_${$}_${RANDOM}_${RANDOM}"

    # 1) Dump canonical representation of source array
    kv_str="$(Bisu::array_dump "$arr_name")" || return 1

    # 2) Prepare working named reference and seed it with canonical representation
    #    so Bisu::set can populate the working variable.
    declare -n tmp_ref="$tmp_name" 2>/dev/null || true
    tmp_ref=() # initialize working ref
    Bisu::set "tmp_ref" "${kv_str[@]}" || return 1

    # 3) Rehydrate the working copy preserving original type
    if [[ "$is_assoc" == "true" ]]; then
        eval "declare -gA ${tmp_name}=($kv_str)" 2>/dev/null || {
            unset -v "$tmp_name" 2>/dev/null || true
            return 1
        }
    else
        eval "declare -ga ${tmp_name}=($kv_str)" 2>/dev/null || {
            unset -v "$tmp_name" 2>/dev/null || true
            return 1
        }
    fi

    # Re-bind tmp_ref to the rehydrated working array for safe access
    declare -n tmp_ref="$tmp_name" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # === Uniqueness check if requested ===
    if [[ "$unique" == "true" ]]; then
        for element in "${tmp_ref[@]}"; do
            if [[ "$element" == "$val" ]]; then
                # Already present; nothing to do — cleanup and return success
                unset -v "$tmp_name" 2>/dev/null || true
                return 0
            fi
        done
    fi

    # === Append the new value to the working copy ===
    if [[ "$is_assoc" == "true" ]]; then
        # For associative arrays: choose next numeric key = max_numeric_key + 1
        next_index=0
        for k in "${!tmp_ref[@]}"; do
            if [[ "$k" =~ ^-?[0-9]+$ ]]; then
                # numeric compare safely in arithmetic context
                if ((k > next_index)); then
                    next_index=$((k))
                fi
            fi
        done
        next_index=$((next_index + 1))
        # assign new value under computed numeric key on working copy
        eval "${tmp_name}[${next_index}]=\$val"
    else
        # indexed array: append value
        eval "${tmp_name}+=(\"\$val\")"
    fi

    # === write the modified working copy back to the real global array ===

    # Dump modified working copy to canonical representation
    kv_str="$(Bisu::array_dump "$tmp_name")" || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Prepare destination named reference and clear existing contents (best-effort)
    declare -n dst_ref="$arr_name" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }
    dst_ref=()

    # Set canonical representation into the destination named reference
    Bisu::set "dst_ref" "${kv_str[@]}" || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Rehydrate global destination preserving original type
    if [[ "$is_assoc" == "true" ]]; then
        eval "declare -gA ${arr_name}=($kv_str)" 2>/dev/null || {
            unset -v "$tmp_name" 2>/dev/null || true
            return 1
        }
    else
        eval "declare -ga ${arr_name}=($kv_str)" 2>/dev/null || {
            unset -v "$tmp_name" 2>/dev/null || true
            return 1
        }
    fi

    # Cleanup working temporary array
    unset -v "$tmp_name" 2>/dev/null || true

    return 0
}

# Function to add an element to a specified global array from the bottom
Bisu::array_unique_push() {
    local array_name="$1"
    local new_value="$2"
    local value_type="$3"

    Bisu::array_push "$array_name" "$new_value" "$value_type" "true" || return 1

    return 0
}

# Bisu::array_unshift
# Description:
#   Prepend a value to a Bisu-managed global array (indexed or associative).
#   Uses Bisu ref-processing: dump -> set -> rehydrate.
# Usage:
#   Bisu::array_unshift "array_name" "new_value" ["string"|"int"|"float"] [unique:false|true]
Bisu::array_unshift() {
    local array_name new_value value_type unique
    local declare_out is_assoc
    local tmp_name tmp_ref kv_str element min_key candidate

    # Normalize & defaults
    array_name="$(Bisu::trim "$1")"
    new_value="$2"
    value_type="$(Bisu::trim "${3:-string}")"
    unique="$(Bisu::trim "${4:-false}")"
    Bisu::in_array "$unique" "true" "false" || unique="false"
    value_type="${value_type:-string}"

    # Ensure the global array exists
    if ! Bisu::is_array "$array_name"; then
        Bisu::error_log "Array ${array_name} does not exist."
        return 1
    fi

    # Validate value type
    case "$value_type" in
    int)
        if ! Bisu::is_int "$new_value"; then
            Bisu::error_log "Value must be an integer."
            return 1
        fi
        ;;
    float)
        if ! Bisu::is_float "$new_value"; then
            Bisu::error_log "Value must be a float."
            return 1
        fi
        ;;
    string)
        # no-op
        ;;
    *)
        Bisu::error_log "Invalid type specified. Use string, int, or float."
        return 1
        ;;
    esac

    # Detect array type (assoc vs indexed) using same approach as array_copy
    if Bisu::is_assoc_array "$array_name"; then
        is_assoc="true"
    else
        is_assoc="false"
    fi

    # === Create working copy via canonical dump -> set -> rehydrate ===
    # Use unique temporary name to avoid collisions and ensure cleanup.
    tmp_name="bisu_unshift_tmp_${$}_${RANDOM}_${RANDOM}"

    # 1) Obtain canonical dump of source array
    kv_str="$(Bisu::array_dump "$array_name")" || return 1

    # 2) Prepare working named reference and seed it with canonical representation
    #    so Bisu::set can write the canonical fields into the working ref.
    declare -n tmp_ref="$tmp_name" 2>/dev/null || true
    tmp_ref=()
    Bisu::set "tmp_ref" "${kv_str[@]}" || return 1

    # 3) Rehydrate working copy preserving type
    if [[ "$is_assoc" == "true" ]]; then
        eval "declare -gA ${tmp_name}=($kv_str)" 2>/dev/null || return 1
    else
        eval "declare -ga ${tmp_name}=($kv_str)" 2>/dev/null || return 1
    fi

    # Re-bind tmp_ref to the rehydrated working array (safe access)
    declare -n tmp_ref="$tmp_name" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # === uniqueness check (if requested) ===
    if [[ "$unique" == "true" ]]; then
        for element in "${tmp_ref[@]}"; do
            if [[ "$element" == "$new_value" ]]; then
                # Already present; nothing to do
                unset -v "$tmp_name" 2>/dev/null || true
                return 0
            fi
        done
    fi

    # === perform unshift on working copy ===
    if [[ "$is_assoc" == "true" ]]; then
        # find minimum numeric key and use min_key - 1 to prepend
        min_key=
        for element in "${!tmp_ref[@]}"; do
            if [[ "$element" =~ ^-?[0-9]+$ ]]; then
                if [ -z "$min_key" ]; then
                    min_key="$element"
                else
                    # numeric compare
                    if ((element < min_key)); then
                        min_key="$element"
                    fi
                fi
            fi
        done
        if [ -z "$min_key" ]; then
            min_key=0
        fi
        candidate=$((min_key - 1))
        # assign new value under computed numeric key on working copy
        # use eval so variable expansions are correct and safe
        eval "${tmp_name}[${candidate}]=\$new_value"
    else
        # indexed: prepend - ensure proper quoting
        eval "${tmp_name}=(\"\$new_value\" \"\${${tmp_name}[@]}\")"
    fi

    # === write modified working copy back to the real global array ===
    kv_str="$(Bisu::array_dump "$tmp_name")" || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # prepare destination reference and clear existing contents (best-effort)
    declare -n dst_ref="$array_name" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }
    dst_ref=()

    Bisu::set "dst_ref" "${kv_str[@]}" || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Rehydrate target preserving original type
    if [[ "$is_assoc" == "true" ]]; then
        eval "declare -gA ${array_name}=($kv_str)" 2>/dev/null || {
            unset -v "$tmp_name" 2>/dev/null || true
            return 1
        }
    else
        eval "declare -ga ${array_name}=($kv_str)" 2>/dev/null || {
            unset -v "$tmp_name" 2>/dev/null || true
            return 1
        }
    fi

    # Cleanup working temporary array
    unset -v "$tmp_name" 2>/dev/null || true

    return 0
}

# Function to add an element to a specified global array from the top
Bisu::array_unique_unshift() {
    local array_name="$1"
    local new_value="$2"
    local value_type="$3"

    Bisu::array_unshift "$array_name" "$new_value" "$value_type" "true" || return 1

    return 0
}

# Bisu::indexed_array_merge
# Description:
#   Merge two indexed arrays (src1, src2) into destination array (dest_name).
#   Preserves first-appearance order, ensures uniqueness, and writes the final
#   result via Bisu's canonical pipeline: array_dump -> Bisu::set -> rehydrate.
# Usage:
#   Bisu::indexed_array_merge "src1" "src2" "dest_name"
Bisu::indexed_array_merge() {
    local src1 src2 dest_name
    local -a merged
    declare -A seen
    local item
    local tmp_name kv_str

    # Normalize arguments
    src1="$(Bisu::trim "$1")"
    src2="$(Bisu::trim "$2")"
    dest_name="$(Bisu::trim "$3")"

    # Validate inputs: both sources must be indexed arrays and dest must be a valid name
    if ! Bisu::is_indexed_array "$src1" || ! Bisu::is_indexed_array "$src2" || ! Bisu::is_valid_var_name "$dest_name"; then
        return 1
    fi

    # Read sources via namerefs for safe, efficient access (handles dest == src1/src2)
    declare -n srcA="$src1" 2>/dev/null || return 1
    declare -n srcB="$src2" 2>/dev/null || return 1

    # Build unique union preserving first-appearance order
    merged=()
    seen=()
    for item in "${srcA[@]}" "${srcB[@]}"; do
        # use existence test that handles empty-string elements correctly
        if [ -z ${seen[$item]+x} ]; then
            merged+=("$item")
            seen["$item"]=1
        fi
    done

    # Prepare a low-collision temporary working global indexed array for canonical dumping.
    # Use PID + RANDOM to make collisions extremely unlikely; cleanup guaranteed on exit paths.
    tmp_name="bisu_indexed_merge_tmp_${$}_${RANDOM}_${RANDOM}"

    # Create working indexed array globally so Bisu::array_dump can inspect it
    eval "declare -ga ${tmp_name}=()" 2>/dev/null || return 1
    declare -n work="$tmp_name" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Populate the working array with merged values
    work=("${merged[@]}")

    # Obtain canonical dump of the working array
    kv_str="$(Bisu::array_dump "$tmp_name")" || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Prepare destination named reference and clear existing contents (best-effort)
    declare -n dst_ref="$dest_name" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }
    dst_ref=()

    # Set the dumped representation into the named reference (Bisu pattern)
    Bisu::set "dst_ref" "${kv_str[@]}" || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Rehydrate the global destination as an indexed array (type-safe rehydrate)
    eval "declare -ga ${dest_name}=($kv_str)" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Cleanup working temporary array
    unset -v "$tmp_name" 2>/dev/null || true

    return 0
}

# Bisu::assoc_array_merge
# Description:
#   Merge two associative arrays (src1, src2) into destination associative array (dest_name).
#   Keys from src2 override src1. Result is written to dest using Bisu's ref-processing
#   pattern: build -> array_dump -> Bisu::set -> rehydrate (declare -gA).
# Usage:
#   Bisu::assoc_array_merge "src1" "src2" "dest_name"
Bisu::assoc_array_merge() {
    local src1 src2 dest
    local tmp kv_dump
    local key

    # Normalize args
    src1="$(Bisu::trim "$1")"
    src2="$(Bisu::trim "$2")"
    dest="$(Bisu::trim "$3")"

    # Validate inputs (same semantics as original)
    if ! Bisu::is_array "$src1" || ! Bisu::is_array "$src2" || ! Bisu::is_valid_var_name "$dest"; then
        return 1
    fi

    # Namerefs to read sources (safe when dest == src1/src2)
    declare -n a="$src1" 2>/dev/null || return 1
    declare -n b="$src2" 2>/dev/null || return 1

    # Create a low-collision temporary global associative array name (fast, deterministic)
    # Probability of collision is negligible (PID + two RANDOM components)
    tmp="bisu_merge_tmp_${$}_${RANDOM}_${RANDOM}"

    # Initialize working associative array globally so Bisu::array_dump can inspect it
    eval "declare -gA ${tmp}=()" 2>/dev/null || return 1
    declare -n work="$tmp" 2>/dev/null || {
        unset -v "$tmp" 2>/dev/null || true
        return 1
    }

    # Populate working array: copy src1 then override with src2
    for key in "${!a[@]}"; do
        work["$key"]="${a[$key]}"
    done
    for key in "${!b[@]}"; do
        work["$key"]="${b[$key]}"
    done

    # Obtain canonical dump of the working associative array
    kv_dump="$(Bisu::array_dump "$tmp")" || {
        unset -v "$tmp" 2>/dev/null || true
        return 1
    }

    # Prepare destination reference and clear (best-effort)
    declare -n dst_ref="$dest" 2>/dev/null || {
        unset -v "$tmp" 2>/dev/null || true
        return 1
    }
    dst_ref=()

    # Set dumped representation into the named reference (Bisu pattern)
    Bisu::set "dst_ref" "${kv_dump[@]}" || {
        unset -v "$tmp" 2>/dev/null || true
        return 1
    }

    # Rehydrate the global destination associative array (type-safe rehydrate)
    eval "declare -gA ${dest}=($kv_dump)" 2>/dev/null || {
        unset -v "$tmp" 2>/dev/null || true
        return 1
    }

    # Cleanup working temporary array
    unset -v "$tmp" 2>/dev/null || true

    return 0
}

# Bisu::array_unique
# Description:
#   Remove duplicate values from a global Bisu-managed array (preserve first-appearance order).
#   Final result is written back to the same named array as an indexed array.
# Usage:
#   Bisu::array_unique "array_name"
# Notes:
#   - Assumes Bisu helpers exist: Bisu::trim, Bisu::is_array, Bisu::array_dump, Bisu::set.
#   - If the array does not exist, returns non-zero. If called with only the array name, behavior
#     matches original: nothing to do and return 0.
Bisu::array_unique() {
    local arr_name="${1:+$(Bisu::trim "$1")}"
    local tmp_name kv_str
    local -a unique_vals
    declare -A seen
    local v

    # Validate input / existence
    if [ -z "$arr_name" ]; then
        return 1
    fi
    Bisu::is_array "$arr_name" || return 1

    # If caller passed only name (same as original's $# -eq 1 early-return), nothing to do.
    # The original returned 0 in that case; preserve that contract.
    if [[ $# -eq 1 ]]; then
        return 0
    fi

    # Read source array by nameref to avoid copies and to be safe if arr_name is large.
    declare -n src_ref="$arr_name" 2>/dev/null || return 1

    # Build unique list preserving first-appearance order
    unique_vals=()
    seen=()
    for v in "${src_ref[@]}"; do
        if [ -z ${seen[$v]+x} ]; then
            unique_vals+=("$v")
            seen["$v"]=1
        fi
    done

    # Prepare a low-collision temporary global indexed array to produce canonical dump
    tmp_name="bisu_unique_tmp_${$}_${RANDOM}_${RANDOM}"
    eval "declare -ga ${tmp_name}=()" 2>/dev/null || return 1
    declare -n work="$tmp_name" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Populate the temporary working array with the unique values
    work=("${unique_vals[@]}")

    # Obtain canonical dump of the working array (so Bisu::set gets canonical representation)
    kv_str="$(Bisu::array_dump "$tmp_name")" || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Prepare destination named reference and clear existing content (best-effort)
    declare -n dst_ref="$arr_name" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }
    dst_ref=()

    # Use Bisu::set to place canonical representation into the named reference
    Bisu::set "dst_ref" "${kv_str[@]}" || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Rehydrate the global destination as an indexed array (this matches original's
    # behavior which assigned via (...)= making it indexed)
    eval "declare -ga ${arr_name}=($kv_str)" 2>/dev/null || {
        unset -v "$tmp_name" 2>/dev/null || true
        return 1
    }

    # Cleanup temporary working array
    unset -v "$tmp_name" 2>/dev/null || true

    return 0
}

# Bisu::array_shift
# Description:
#   Remove the first element from a Bisu-managed array (indexed or associative)
#   and store it into an external variable via reference.
# Usage:
#   Bisu::array_shift "array_name" "value_var_name"
# Returns 0 on success, 1 if array is empty or invalid
Bisu::array_shift() {
    local arr_name val_name first_key

    # Normalize and validate array name
    arr_name="$(Bisu::trim "$1")"
    Bisu::isset "$arr_name" || return 1

    # Ensure array is not empty
    [ "$(Bisu::array_count "$arr_name")" -gt 0 ] || return 1

    # Name reference for the array and external value
    val_name="$(Bisu::trim "$2")"
    declare -n arr="$arr_name"
    declare -n val_ref="$val_name"

    # Retrieve first key in array (numeric or associative)
    read -r first_key < <(printf '%s\n' "${!arr[@]}") 2>/dev/null
    [ -n "$first_key" ] || return 1

    # Set value into external reference if valid
    Bisu::is_valid_var_name "$val_name" && val_ref="${arr[$first_key]}" 2>/dev/null

    # Remove first element
    if Bisu::is_assoc_array "$arr_name"; then
        unset 'arr[$first_key]'
    else
        arr=("${arr[@]:1}")
    fi

    return 0
}

# Bisu::array_pop
# Description:
#   Remove the last element from a Bisu-managed array (indexed or associative)
#   and store it into an external variable via reference.
# Usage:
#   Bisu::array_pop "array_name" "value_var_name"
# Returns 0 on success, 1 if array is empty or invalid
Bisu::array_pop() {
    local arr_name val_name last_key

    # Normalize and validate array name
    arr_name="$(Bisu::trim "$1")"
    Bisu::isset "$arr_name" || return 1

    # Ensure array is not empty
    [ "$(Bisu::array_count "$arr_name")" -gt 0 ] || return 1

    # Name references for array and external variable
    val_name="$(Bisu::trim "$2")"
    declare -n arr="$arr_name"
    declare -n val_ref="$val_name"

    # Determine the last key
    last_key=$(printf '%s\n' "${!arr[@]}" | tail -n1 2>/dev/null)
    [ -n "$last_key" ] || return 1

    # Assign value to external reference if valid
    Bisu::is_valid_var_name "$val_name" && val_ref="${arr[$last_key]}" 2>/dev/null

    # Remove the last element
    if Bisu::is_assoc_array "$arr_name"; then
        unset 'arr[$last_key]' 2>/dev/null
    else
        # Slice indexed array up to but excluding last index
        arr=("${arr[@]:0:$last_key}")
    fi

    return 0
}

# Bisu::current
# Description:
#   Retrieve the "current" element of a Bisu-managed array (indexed or associative),
#   similar to PHP8's current() function.
#   Maintains an external pointer variable per array (__ARRAY_PTR_<array_name>).
# Usage:
#   Bisu::current "array_name"
# Returns 0 on success (prints current value), 1 if array is empty or invalid
Bisu::current() {
    local arr_name decl _arr_ref ptrvar curkey k

    # Validate input
    [ $# -ge 1 ] || {
        printf ''
        return 1
    }
    arr_name="$(Bisu::trim "$1")"

    # Ensure array exists
    Bisu::array_is_available "$arr_name" || {
        printf ''
        return 1
    }

    # Nameref to the array for direct manipulation
    declare -n _arr_ref="$arr_name"

    # Empty array -> failure
    [ "${#_arr_ref[@]}" -gt 0 ] || {
        printf ''
        return 1
    }

    # Pointer scalar name for this array
    ptrvar="__ARRAY_PTR_${arr_name}"

    # Attempt to use existing pointer
    curkey="${!ptrvar}"
    if [ -n "$curkey" ] && [ "${_arr_ref[$curkey]+_}" ]; then
        printf '%s' "${_arr_ref[$curkey]}"
        return 0
    fi

    # Pointer missing or stale -> initialize to first key
    for k in "${!_arr_ref[@]}"; do
        curkey="$k"
        Bisu::set "$ptrvar" "$curkey" || true
        printf '%s' "${_arr_ref[$curkey]}"
        return 0
    done

    # No usable element found
    printf ''
    return 1
}

# Bisu::key
# Description:
#   Retrieve the "current" key of a Bisu-managed array (indexed or associative),
#   matching PHP8 key() semantics.
#   Uses external pointer variable "__ARRAY_PTR_<arr_name>".
# Usage:
#   Bisu::key "array_name"
# Prints key on success; prints '' and returns 1 on failure.
Bisu::key() {
    local arr_name decl curkey ptrvar k

    # Validate argument count
    [ $# -ge 1 ] || {
        printf ''
        return 1
    }

    # Normalize and validate array name
    arr_name="$(Bisu::trim "$1")"
    Bisu::array_is_available "$arr_name" || {
        printf ''
        return 1
    }

    # Nameref to array
    declare -n _arr_ref="$arr_name"

    # Empty array -> no key
    [ "${#_arr_ref[@]}" -gt 0 ] || {
        printf ''
        return 1
    }

    # Pointer variable for this array
    ptrvar="__ARRAY_PTR_${arr_name}"

    # Try using existing pointer
    curkey="${!ptrvar}"
    if [ -n "$curkey" ] && [ "${_arr_ref[$curkey]+_}" ]; then
        printf '%s' "$curkey"
        return 0
    fi

    # Pointer not set or stale -> initialize to first key
    for k in "${!_arr_ref[@]}"; do
        curkey="$k"
        Bisu::set "$ptrvar" "$curkey" || true
        printf '%s' "$curkey"
        return 0
    done

    # No usable key found (very unlikely)
    printf ''
    return 1
}

# Bisu::prev
# Description:
#   Implements PHP8's prev($array) semantics on a Bisu-managed array.
#   Moves the internal pointer one step backwards and outputs the NEW current VALUE.
#   Supports both indexed and associative arrays without modifying their order.
#
#   Pointer rules (fully consistent with existing pointer scheme):
#     - Pointer scalar name: "__ARRAY_PTR_<arr_name>"
#     - If pointer is unset -> treated as pointing at FIRST element for movement.
#       prev() will then move before-first and return failure.
#     - On moving before-first -> pointer becomes empty, representing before-first.
#     - current()/key() will auto-reinit on empty pointer as per existing behavior.
#
# Exit status:
#     0 -> success (value printed to stdout)
#     1 -> failure (before-first / empty array / invalid)
#
# Notes:
#   - No uncontrolled errors
#   - Validates array existence and type
#   - Follows Bisu's naming semantics and ref-processing behavior patterns
#   - Uses highest-performance structures where possible without sacrificing safety
#
Bisu::prev() {
    # Require array name
    if [ $# -lt 1 ]; then
        printf ''
        return 1
    fi

    # Normalize name and validate
    local arr_name
    arr_name="$(Bisu::trim "$1")"
    Bisu::array_is_available "$arr_name" || {
        printf ''
        return 1
    }

    # Nameref to the actual array
    local -n arr_ref="$arr_name"

    # Pointer scalar name
    local ptrvar="__ARRAY_PTR_${arr_name}"

    # Current pointer key (may be empty)
    local curkey="${!ptrvar}"

    # Collect keys in iteration order (required for PHP-style pointer semantics)
    local keys=()
    local k
    for k in "${!arr_ref[@]}"; do
        keys+=("$k")
    done

    # Determine position index of current pointer
    local idx=-1
    if [ -n "$curkey" ]; then
        local i
        for i in "${!keys[@]}"; do
            if [[ "${keys[$i]}" == "$curkey" ]]; then
                idx=$i
                break
            fi
        done

        # If pointer existed but key is stale, treat as at-first -> prev() moves before-first
        ((idx < 0)) && idx=0
    else
        # Pointer not set -> treat as at-first
        idx=0
    fi

    # If already at or before the first element -> prev() goes before-first -> fail
    if ((idx <= 0)); then
        # Clear pointer to represent "before-first"
        printf -v "$ptrvar" '%s' ''
        printf ''
        return 1
    fi

    # Move to previous key
    local prev_index=$((idx - 1))
    local prevkey="${keys[$prev_index]}"

    # Persist pointer using Bisu's ref-processing setter
    Bisu::set "$ptrvar" "$prevkey"

    # Output the new current value
    printf '%s' "${arr_ref[$prevkey]}"
    return 0
}

# Bisu::next
# Description:
#     Implements PHP8's next($array) semantics on a Bisu-managed array.
#     Moves the internal pointer one step forward and outputs the NEW current VALUE.
#     Supports indexed and associative arrays without altering iteration order.
#
# Pointer Rules (compatible with existing pointer scheme):
#     - Pointer scalar: "__ARRAY_PTR_<arr_name>"
#     - Pointer unset -> treated as "at first element"
#       next() then moves to second element if it exists.
#     - Stale pointer (key missing) -> treated as at-first.
#     - Moving past last element -> pointer cleared, failure returned.
#
# Exit Status:
#     0 -> success, value printed
#     1 -> failure (past-last / empty / invalid)
#
# Notes:
#     - Follows ref-processing style from Bisu::array_copy
#     - No uncontrolled errors, only safe suppressible warnings if any
#     - Graceful, deterministic, highest-performance logic
#     - No nested functions, no API signature changes
#
Bisu::next() {
    # Require array variable name
    if [ $# -lt 1 ]; then
        printf ''
        return 1
    fi

    # Normalize and validate the array name
    local arr_name
    arr_name="$(Bisu::trim "$1")"
    Bisu::array_is_available "$arr_name" || {
        printf ''
        return 1
    }

    # Nameref to actual array
    local -n arr_ref="$arr_name"

    # Pointer scalar
    local ptrvar="__ARRAY_PTR_${arr_name}"
    local curkey="${!ptrvar}"

    # Collect keys in natural iteration order
    local keys=()
    local k
    for k in "${!arr_ref[@]}"; do
        keys+=("$k")
    done

    # Locate current pointer index
    local idx=-1
    if [ -n "$curkey" ]; then
        local i
        for i in "${!keys[@]}"; do
            if [[ "${keys[$i]}" == "$curkey" ]]; then
                idx=$i
                break
            fi
        done
        # Stale pointer -> treat as first element
        ((idx < 0)) && idx=0
    else
        # Pointer unset -> treat as first element
        idx=0
    fi

    local last_index=$((${#keys[@]} - 1))

    # At or beyond last element -> moving forward becomes past-last -> fail
    if ((idx >= last_index)); then
        printf -v "$ptrvar" '%s' ''
        printf ''
        return 1
    fi

    # Advance to next key
    local next_index=$((idx + 1))
    local nextkey="${keys[$next_index]}"

    # Persist pointer using Bisu's standard ref-processing setter
    Bisu::set "$ptrvar" "$nextkey"

    # Output new current value
    printf '%s' "${arr_ref[$nextkey]}"
    return 0
}

# Bisu::end
# Description:
#   PHP8 end($array) behavior for Bisu arrays (indexed + associative).
#   Moves pointer to the last element (in real order guarantees):
#       - Associative arrays: Bash preserves insertion order for iteration.
#       - Indexed arrays: natural numeric order for "${!arr[@]}".
#   Outputs the last element's value.
#   Returns:
#       0 on success
#       1 on failure (invalid name, not array, empty, missing key)
#
# Notes:
#   - Uses Bisu pointer pattern via Bisu::set
#   - Avoids uncontrolled errors; only safe, suppressible failures
#   - Zero modifications to other Bisu APIs
#   - All logic graceful, stable, deterministic
Bisu::end() {
    # --- arg validation ---
    if [[ $# -lt 1 ]]; then
        printf ''
        return 1
    fi

    local name ptr_decl decl key last_key
    name="$(Bisu::trim "$1")"

    Bisu::array_is_available "$name" || {
        printf ''
        return 1
    }

    # --- controlled nameref creation ---
    local -n arr="$name"

    # --- capture last key deterministically ---
    last_key=""
    for key in "${!arr[@]}"; do
        last_key="$key"
    done

    # if still empty -> invalid/failure
    [ -z "$last_key" ] && {
        printf ''
        return 1
    }

    # --- store pointer ---
    ptr_decl="__ARRAY_PTR_${name}"
    Bisu::set "$ptr_decl" "$last_key"

    # --- output the value ---
    printf '%s' "${arr[$last_key]}"
    return 0
}

# Bisu::reset
# Description:
#   PHP8 reset($array) semantics for Bisu-managed arrays.
#   Points the internal pointer to the first element (indexed or associative).
#   Prints the first element's value; returns 0 on success, 1 on failure.
# Notes:
#   - Uses Bisu::trim, Bisu::is_valid_var_name, Bisu::set for pointer control.
#   - Avoids uncontrolled errors; failures are clean and suppressible.
#   - Fully consistent with Bisu::array_copy and Bisu::end design philosophy.
Bisu::reset() {
    # --- argument validation ---
    if [[ $# -lt 1 ]]; then
        printf ''
        return 1
    fi

    local name decl first_key key ptr_name

    # normalize name
    name="$(Bisu::trim "$1")"
    Bisu::array_is_available "$name" || {
        printf ''
        return 1
    }

    # --- create safe nameref ---
    local -n arr="$name"

    # --- find the first key in deterministic iteration order ---
    first_key=""
    for key in "${!arr[@]}"; do
        first_key="$key"
        break
    done

    # no key -> fail
    [ -z "$first_key" ] && {
        printf ''
        return 1
    }

    # --- pointer update (Bisu-style scalar ref) ---
    ptr_name="__ARRAY_PTR_${name}"
    Bisu::set "$ptr_name" "$first_key"

    # --- output first element's value ---
    printf '%s' "${arr[$first_key]}"
    return 0
}

# Bisu::array_to_json
# Description:
#   Convert a Bisu-managed associative array into a JSON object string.
#   Supports:
#       - Direct array conversion (array_name provided)
#       - Private-array mode using _ASSOC_KEYS and _ASSOC_VALUES
#   Returns:
#       0 on success with JSON printed
#       1 on failure (invalid array, invalid json formation, empty)
#
# Notes:
#   - Uses Bisu::trim, Bisu::is_array, Bisu::array_dump, Bisu::set, Bisu::string_ends_with
#   - All failures are clean and suppressible.
#   - Unified behavior across all Bisu array utilities.
Bisu::array_to_json() {
    local data raw private_flag name dump k v json first

    # normalize flags and names
    data="$(Bisu::trim "$1")"
    private_flag="$(Bisu::trim "$2")"
    name="$(Bisu::trim "$3")"

    # validate boolean flag
    Bisu::in_array "$private_flag" "true" "false" || private_flag="false"

    # ----------------------------------------------------------------------
    # Private-mode (use _ASSOC_KEYS + _ASSOC_VALUES)
    # ----------------------------------------------------------------------
    if [[ "$private_flag" == "true" ]]; then
        name="_ASSOC_VALUES"

        # ensure private array exists
        if ! Bisu::is_array "$name"; then
            printf ''
            return 1
        fi

        # build canonical array content via dump
        dump="$(Bisu::array_dump "$name")" || {
            printf ''
            return 1
        }
    else
        # ------------------------------------------------------------------
        # Normal mode — array_name provided or defaulted
        # ------------------------------------------------------------------
        name="${name:-_ASSOC_VALUES}"

        if ! Bisu::is_array "$name"; then
            printf ''
            return 1
        fi

        dump="$(Bisu::array_dump "$name")" || {
            printf ''
            return 1
        }
    fi

    # ----------------------------------------------------------------------
    # Convert canonical dump (key=value pairs) -> JSON
    # dump format is assumed:  KEY="VALUE"  KEY2="VALUE2"  ...  (safe canonical)
    # ----------------------------------------------------------------------

    json="{"
    first=1

    # iterate pairwise: dump is a sequence like: key=value key="two" ...
    for kv in $dump; do
        # split KEY=VALUE
        k="${kv%%=*}"
        v="${kv#*=}"

        # trim possible quotes
        k="${k%\"}"
        k="${k#\"}"
        v="${v%\"}"
        v="${v#\"}"

        # escape JSON quotes
        k="${k//\"/\\\"}"
        v="${v//\"/\\\"}"

        if [[ $first -eq 0 ]]; then
            json+=","
        fi

        json+="\"$k\": \"$v\""
        first=0
    done

    json+="}"

    # validate JSON ending
    Bisu::string_ends_with "$json" "}" || {
        printf ''
        return 1
    }

    printf '%s' "$json"
    return 0
}

# Method: Bisu::is_valid_version
# Description: Validates a version number in formats vX.Y.Z, X.Y.Z, X.Y, or X/Y/Z.
# Arguments:
# $1 - Version number to validate.
# Returns: 0 if valid, 1 if invalid.
Bisu::is_valid_version() {
    local version
    version=$(Bisu::trim "$1")

    # Check for valid version formats: optional leading space, optional 'v', followed by numbers and dots
    if ! [[ "$version" =~ ^[[:space:]]*v?[0-9]+(\.[0-9]+)*$ ]]; then
        return 1
    fi

    return 0
}

# Method: Bisu::compare_version
# Purpose: Compares two version strings following Composer versioning rules, supporting complex constraints.
# Usage: Bisu::compare_version <constraint> <version>
# Returns:
#   - 1 if version satisfies the constraint
#   - 0 if version does not satisfy the constraint
Bisu::compare_version() {
    local constraint=$(Bisu::trim "$1")
    local version=$(Bisu::trim "$2")

    # Normalize version input (strip leading 'v' or spaces)
    version="${version//v/}" # Remove 'v' prefix if it exists
    version="${version// /}" # Remove any spaces

    # Extract operator and version part from constraint
    local operator="="
    if [[ "$constraint" =~ ^([<>!=~^]+)([0-9].*)$ ]]; then
        operator="${BASH_REMATCH[1]}"
        constraint="${BASH_REMATCH[2]}"
        constraint="${constraint//v/}" # Remove 'v' prefix if it exists
        constraint="${constraint// /}" # Remove any spaces
    fi

    # --- Inline: compare_raw_versions (first use) ---
    local verA verB cmp_result
    verA="$version"
    verB="$constraint"

    # Define version labels for pre-release versions (associative array)
    declare -A version_labels
    version_labels=(
        [dev]=-3 [alpha]=-2 [a]=-2 [beta]=-1 [b]=-1 [rc]=0 [RC]=0
        [stable]=1 [final]=1 [pl]=2 [p]=2 [snapshot]=3 [milestone]=4 [pre]=0
        [v]=0 [release]=5
    )

    # Normalize version parts (replace '~' with '0.' and remove '^' since they're not part of the actual version)
    verA="${verA//~/0.}"
    verA="${verA//^/}"
    verB="${verB//~/0.}"
    verB="${verB//^/}"

    local IFS_bak="$IFS"
    IFS='.-' read -ra v1parts <<<"$verA"
    IFS='.-' read -ra v2parts <<<"$verB"
    IFS="$IFS_bak"

    local i=0
    cmp_result=
    while [[ $i -lt ${#v1parts[@]} || $i -lt ${#v2parts[@]} ]]; do
        local s1="${v1parts[i]:-}"
        local s2="${v2parts[i]:-}"
        [ -z "$s1" ] && s1=0
        [ -z "$s2" ] && s2=0

        # Numeric comparison of each segment
        if [[ "$s1" =~ ^[0-9]+$ && "$s2" =~ ^[0-9]+$ ]]; then
            if ((10#$s1 > 10#$s2)); then
                cmp_result="1"
                break
            fi
            if ((10#$s1 < 10#$s2)); then
                cmp_result="-1"
                break
            fi
        else
            # Compare pre-release versions (like alpha, beta)
            s1=${version_labels[$s1]:-$s1}
            s2=${version_labels[$s2]:-$s2}

            if [[ "$s1" > "$s2" ]]; then
                cmp_result="1"
                break
            fi
            if [[ "$s1" < "$s2" ]]; then
                cmp_result="-1"
                break
            fi
        fi

        ((i++))
    done
    cmp_result=${cmp_result:-0}
    # --- end inline compare_raw_versions (first use) ---

    # Perform comparison based on operator
    case "$operator" in
    "=")
        if [[ "$cmp_result" =~ ^-?[0-9]+$ ]]; then
            [ "$cmp_result" -eq 0 ] && printf '%s' "1" || printf '%s' "0"
        else
            printf '%s' "0"
        fi
        ;;
    "!=")
        if [[ "$cmp_result" =~ ^-?[0-9]+$ ]]; then
            [ "$cmp_result" -ne 0 ] && printf '%s' "1" || printf '%s' "0"
        else
            printf '%s' "0"
        fi
        ;;
    "<")
        if [[ "$cmp_result" =~ ^-?[0-9]+$ ]]; then
            [ "$cmp_result" -lt 0 ] && printf '%s' "1" || printf '%s' "0"
        else
            printf '%s' "0"
        fi
        ;;
    "<=")
        if [[ "$cmp_result" =~ ^-?[0-9]+$ ]]; then
            [ "$cmp_result" -le 0 ] && printf '%s' "1" || printf '%s' "0"
        else
            printf '%s' "0"
        fi
        ;;
    ">")
        if [[ "$cmp_result" =~ ^-?[0-9]+$ ]]; then
            [ "$cmp_result" -gt 0 ] && printf '%s' "1" || printf '%s' "0"
        else
            printf '%s' "0"
        fi
        ;;
    ">=")
        if [[ "$cmp_result" =~ ^-?[0-9]+$ ]]; then
            [ "$cmp_result" -ge 0 ] && printf '%s' "1" || printf '%s' "0"
        else
            printf '%s' "0"
        fi
        ;;
    "~" | "^")
        if [[ "$cmp_result" =~ ^-?[0-9]+$ ]]; then
            # --- Inline: compare_raw_versions (second use) to compute version_check ---
            local verC verD version_check
            verC="$version"
            verD="${constraint%.*}.999999"

            verC="${verC//~/0.}"
            verC="${verC//^/}"
            verD="${verD//~/0.}"
            verD="${verD//^/}"

            IFS_bak="$IFS"
            IFS='.-' read -ra v1parts <<<"$verC"
            IFS='.-' read -ra v2parts <<<"$verD"
            IFS="$IFS_bak"

            i=0
            version_check=
            while [[ $i -lt ${#v1parts[@]} || $i -lt ${#v2parts[@]} ]]; do
                local t1="${v1parts[i]}"
                local t2="${v2parts[i]}"
                [ -z "$t1" ] && t1=0
                [ -z "$t2" ] && t2=0

                if [[ "$t1" =~ ^[0-9]+$ && "$t2" =~ ^[0-9]+$ ]]; then
                    if ((10#$t1 > 10#$t2)); then
                        version_check="1"
                        break
                    fi
                    if ((10#$t1 < 10#$t2)); then
                        version_check="-1"
                        break
                    fi
                else
                    t1=${version_labels[$t1]:-$t1}
                    t2=${version_labels[$t2]:-$t2}
                    if [[ "$t1" > "$t2" ]]; then
                        version_check="1"
                        break
                    fi
                    if [[ "$t1" < "$t2" ]]; then
                        version_check="-1"
                        break
                    fi
                fi

                ((i++))
            done
            version_check=${version_check:-0}
            # --- end inline compare_raw_versions (second use) ---

            if [[ "$version_check" =~ ^-?[0-9]+$ ]]; then
                if [ "$cmp_result" -ge 0 ] && [ "$version_check" -le 0 ]; then
                    printf '%s' "1"
                else
                    printf '%s' "0"
                fi
            else
                printf '%s' "0"
            fi
        else
            printf '%s' "0"
        fi
        ;;
    *)
        printf '%s' "0"
        ;;
    esac
}

# Method: Bisu::bash_version v2
# Get bash version
Bisu::bash_version() {
    version_string="${BASH_VERSION-}"

    case "$version_string" in
    "")
        Bisu::error_exit "Bash version format not recognized"
        ;;
    esac

    version="${version_string%%[^0-9.]*}"

    case "$version" in
    *.*.*)
        comp1="${version%%.*}"
        rest="${version#*.}"
        comp2="${rest%%.*}"
        comp3="${rest#*.}"
        case "$comp3" in
        *.*)
            Bisu::error_exit "Bash version format not recognized"
            ;;
        esac
        ;;
    *)
        Bisu::error_exit "Bash version format not recognized"
        ;;
    esac

    case "$comp1" in
    "" | *[!0-9]*)
        Bisu::error_exit "Bash version format not recognized"
        ;;
    esac
    case "$comp2" in
    "" | *[!0-9]*)
        Bisu::error_exit "Bash version format not recognized"
        ;;
    esac
    case "$comp3" in
    "" | *[!0-9]*)
        Bisu::error_exit "Bash version format not recognized"
        ;;
    esac

    printf '%s' "v${version}"
}

# Method: Bisu::check_bash_version
# Description: Verifies that the installed Bash version is greater than or equal to the specified required version.
Bisu::check_bash_version() {
    if ! Bisu::is_valid_version "$BISU_MINIMAL_BASH_VERSION"; then
        Bisu::error_exit "Illegal version number of required Bash"
    fi

    local expr=">=$BISU_MINIMAL_BASH_VERSION"
    local bash_version=$(Bisu::bash_version)

    local result=$(Bisu::compare_version "$expr" "$bash_version")
    if [[ $result == 0 ]]; then
        Bisu::error_exit "Bash version (${bash_version}) is not compatible with the version requirement (${expr})."
    fi
}

# Method: Bisu::check_bisu_version
# Description: Verifies that the installed BISU version is greater than or equal to the specified required version.
Bisu::check_bisu_version() {
    local expr="${BISU_VERSION_REQUIREMENT:-}"
    local result=$(Bisu::compare_version "$expr" "$BISU_VERSION")
    local current_filename="$(Bisu::current_filename)"
    local bisu_filename="$(Bisu::bisu_filename)"
    if [[ $result == 0 ]] && [[ "$current_filename" != "$bisu_filename" ]]; then
        Bisu::error_exit "BISU version ($BISU_VERSION) is not as the satisfactory ($BISU_VERSION_REQUIREMENT)."
    fi
}

# Check if it's BISU's file or not
Bisu::is_bisu_file() {
    local current_filename=$(Bisu::current_filename)
    local bisu_filename=$(Bisu::bisu_filename)
    [[ "$current_filename" == "$bisu_filename" ]] || return 1
    return 0
}

# Method: Bisu::normalize_iso_datetime v4
Bisu::normalize_iso_datetime() {
    local s d

    s=${1-}
    [ -n "$s" ] || return 1

    s=${s#"${s%%[![:space:]]*}"}
    s=${s%"${s##*[![:space:]]}"}

    case $s in
    ????-??-??[Tt][0-9]*) s=${s:0:10}T${s:11} ;;
    ????-??-??[0-9]*) s=${s:0:10}" ${s:10}" ;;
    esac

    local date_command="date"
    if LC_ALL=C date -u -d '1970-01-01 00:00:00' +%s >/dev/null 2>&1; then
        date_command="date"
    elif command -v gdate >/dev/null 2>&1 && LC_ALL=C gdate -u -d '1970-01-01 00:00:00' +%s >/dev/null 2>&1; then
        date_command="gdate"
    else
        return 1
    fi

    LC_ALL=C "$date_command" -u -d "$s" +%Y-%m-%dT%H:%M:%SZ 2>/dev/null || return 1
    return 0
}

# Method: Bisu::is_valid_datetime v2
# Description: Check if the given string is a valid adaptive datetime
Bisu::is_valid_datetime() {
    datetime="$(Bisu::normalize_iso_datetime "$1")"
    case "$datetime" in
    [0-9][0-9][0-9][0-9]-[0-1][0-9]-[0-3][0-9]T[0-2][0-9]:[0-5][0-9]:[0-5][0-9]) ;;
    [0-9][0-9][0-9][0-9]-[0-1][0-9]-[0-3][0-9]T[0-2][0-9]:[0-5][0-9]:[0-5][0-9]Z) ;;
    *)
        return 1
        ;;
    esac

    datetime="${datetime%Z}"
    date_part="${datetime%%T*}"
    time_part="${datetime#*T}"

    y="${date_part%%-*}"
    rest="${date_part#*-}"
    m="${rest%%-*}"
    d="${rest#*-}"

    h="${time_part%%:*}"
    rest="${time_part#*:}"
    min="${rest%%:*}"
    s="${rest#*:}"

    case "$y" in
    1[0-9][0-9][0-9] | [2-9][0-9][0-9][0-9]) ;;
    *) return 1 ;;
    esac

    case "$m" in
    01 | 02 | 03 | 04 | 05 | 06 | 07 | 08 | 09 | 10 | 11 | 12) ;;
    *) return 1 ;;
    esac

    case "$d" in
    01 | 02 | 03 | 04 | 05 | 06 | 07 | 08 | 09 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 | 26 | 27 | 28 | 29 | 30 | 31) ;;
    *) return 1 ;;
    esac

    case "$h" in
    00 | 01 | 02 | 03 | 04 | 05 | 06 | 07 | 08 | 09 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23) ;;
    *) return 1 ;;
    esac

    case "$min" in
    [0-5][0-9]) ;;
    *) return 1 ;;
    esac

    case "$s" in
    [0-5][0-9]) ;;
    *) return 1 ;;
    esac

    case "$m" in
    04 | 06 | 09 | 11)
        case "$d" in
        31) return 1 ;;
        esac
        ;;
    02)
        is_leap="false"
        case "$y" in
        *00)
            case "${y%??}" in
            12 | 16 | 20 | 24 | 28 | 32 | 36 | 40 | 44 | 48 | 52 | 56 | 60 | 64 | 68 | 72 | 76 | 80 | 84 | 88 | 92 | 96)
                is_leap="true"
                ;;
            esac
            ;;
        *)
            case "${y#??}" in
            00 | 04 | 08 | 12 | 16 | 20 | 24 | 28 | 32 | 36 | 40 | 44 | 48 | 52 | 56 | 60 | 64 | 68 | 72 | 76 | 80 | 84 | 88 | 92 | 96)
                is_leap="true"
                ;;
            esac
            ;;
        esac

        if [ "$is_leap" = "true" ]; then
            case "$d" in
            30 | 31) return 1 ;;
            esac
        else
            case "$d" in
            29 | 30 | 31) return 1 ;;
            esac
        fi
        ;;
    esac

    return 0
}

# To generate a UNIX timestamp
# Usage:
#   Bisu::timestamp
#   Bisu::timestamp <unit>
#
# Units:
#   seconds
#   milliseconds
#   microseconds
#   nanoseconds
Bisu::timestamp() {
    unit=${1:-seconds}

    case "$unit" in
    seconds | s)
        if [ -n "${EPOCHSECONDS-}" ]; then
            printf '%s\n' "$EPOCHSECONDS"
        else
            date '+%s'
        fi
        return 0
        ;;

    milliseconds | ms)
        if [ -n "${EPOCHREALTIME-}" ]; then
            sec=${EPOCHREALTIME%%.*}
            frac=${EPOCHREALTIME#*.}

            case $frac in
            "$EPOCHREALTIME") frac=000000 ;;
            esac

            frac=${frac}000000
            frac=${frac:0:6}

            case $frac in
            '' | *[!0-9]*)
                printf ''
                return 1
                ;;
            esac

            printf '%s%03d\n' "$sec" "$((10#$frac / 1000))"
            return 0
        fi

        timestamp=$(date '+%s%3N' 2>/dev/null)
        case $timestamp in
        *N* | '')
            printf ''
            return 1
            ;;
        esac

        printf '%s\n' "$timestamp"
        return 0
        ;;

    microseconds | us)
        if [ -n "${EPOCHREALTIME-}" ]; then
            sec=${EPOCHREALTIME%%.*}
            frac=${EPOCHREALTIME#*.}

            case $frac in
            "$EPOCHREALTIME") frac=000000 ;;
            esac

            frac=${frac}000000
            frac=${frac:0:6}

            case $frac in
            '' | *[!0-9]*)
                printf ''
                return 1
                ;;
            esac

            printf '%s%06d\n' "$sec" "$((10#$frac))"
            return 0
        fi

        timestamp=$(date '+%s%6N' 2>/dev/null)
        case $timestamp in
        *N* | '')
            printf ''
            return 1
            ;;
        esac

        printf '%s\n' "$timestamp"
        return 0
        ;;

    nanoseconds | ns)
        timestamp=$(date '+%s%N' 2>/dev/null)
        case $timestamp in
        *N* | '')
            printf ''
            return 1
            ;;
        esac

        printf '%s\n' "$timestamp"
        return 0
        ;;

    *)
        printf ''
        return 1
        ;;
    esac
}

# alias of Bisu::timestamp
Bisu::now() {
    Bisu::timestamp "$1"
}

# To convert a UNIX timestamp into datetime
# Usage:
#   Bisu::datetime <timestamp> [use_iso8601]
#
# Examples:
#   Bisu::datetime 1717699200
#   Bisu::datetime 1717699200 true
#
# Outputs:
#   2024-06-06 00:00:00
#   2024-06-06T00:00:00Z
Bisu::datetime() {
    local timestamp
    local use_iso8601
    local formatted_time

    use_iso8601=$(Bisu::trim "${2:-false}")
    Bisu::normalize_bool "use_iso8601" 0

    timestamp=$(Bisu::trim "${2:-}")
    [[ "$timestamp" == '' ]] && timestamp=$(Bisu::timestamp)
    Bisu::is_posi_int "$timestamp" || {
        printf ''
        return 1
    }

    formatted_time="$(printf '%(%Y-%m-%d %H:%M:%S)T' "$timestamp" 2>/dev/null)"
    if [ -z "$formatted_time" ]; then
        printf ''
        return 1
    fi

    case "$use_iso8601" in
    true)
        formatted_time="${formatted_time% *}T${formatted_time#* }Z"
        ;;
    esac

    printf '%s' "$formatted_time"
    return 0
}

# To generate a static ISO-like date
# Usage:
#   Bisu::date [timestamp]
#
# Examples:
#   Bisu::date
#   Bisu::date 1717699200
#
# Outputs:
#   2024-06-06
Bisu::date() {
    local timestamp
    local formatted_date

    timestamp=$(Bisu::trim "${1:-}")
    [[ "$timestamp" == '' ]] && timestamp=$(Bisu::timestamp)
    Bisu::is_posi_int "$timestamp" || {
        printf ''
        return 1
    }

    formatted_date="$(printf '%(%Y-%m-%d)T' "$timestamp" 2>/dev/null)"
    if [ -z "$formatted_date" ]; then
        printf ''
        return 1
    fi

    printf '%s' "$formatted_date"
    return 0
}

# To generate a static 24-hour formatted time
# Usage:
#   Bisu::time [timestamp]
#
# Examples:
#   Bisu::time
#   Bisu::time 1717699200
#
# Outputs:
#   15:26:30
Bisu::time() {
    local show_sec
    local timestamp
    local formatted_time

    show_sec=$(Bisu::trim "$1")
    Bisu::normalize_bool "show_sec" 1

    timestamp=$(Bisu::trim "${2:-}")
    [[ "$timestamp" == '' ]] && timestamp=$(Bisu::timestamp)
    Bisu::is_posi_int "$timestamp" || {
        printf ''
        return 1
    }

    if [[ "$show_sec" == "true" ]]; then
        formatted_time="$(printf '%(%H:%M:%S)T' "$timestamp" 2>/dev/null)"
    else
        formatted_time="$(printf '%(%H:%M)T' "$timestamp" 2>/dev/null)"
    fi

    if [ -z "$formatted_time" ]; then
        printf ''
        return 1
    fi

    printf '%s' "$formatted_time"
    return 0
}

# Method: Bisu::gdate
# Description: function for converting ISO8601 time format to natural language format
Bisu::gdate() {
    local raw fmt compact input datepart timepart tzpart timecore
    local Y M D h m s
    local len sep rem hh mm ss frac signpos
    local days era yoe doy doe days_since_epoch ts weekday
    local out token

    # get normalized input; return failure on empty
    input=$(Bisu::normalize_iso_datetime "$1")
    [ -n "$input" ] || {
        printf ''
        return 1
    }

    fmt=$(Bisu::trim "$2")
    fmt="${fmt:-+%a %b %-e %H:%M:%S %Z %Y}"
    compact=$(Bisu::trim "$3")
    Bisu::in_array "$compact" "true" "false" || compact="true"

    # remove leading '+' like date(1) style
    [[ "${fmt}" == +* ]] && fmt="${fmt:1}"

    # Split date and time on first 'T' or space
    datepart=${input%%[T ]*}
    rem=${input#"$datepart"}
    if [[ "$rem" == "$input" ]]; then
        # no separator, only date
        timepart=''
    else
        # rem begins with separator char
        timepart=${rem#?}
    fi

    # strip timezone suffix from timepart (Z or +hh[:mm] or -hh[:mm])
    if [ -z "$timepart" ]; then
        timecore=''
    else
        # find position of 'Z' or '+' or '-' in timepart (if any)
        signpos=''
        # search for Z
        if [[ "$timepart" == *Z ]]; then
            timecore="${timepart%Z}"
        else
            # find first + or - (timezone), but avoid a leading hyphen if time missing - not expected
            if [[ "$timepart" =~ [+\-] ]]; then
                # remove timezone part starting at first + or -
                local tmp="${timepart%%[+-]*}"
                timecore="$tmp"
            else
                timecore="$timepart"
            fi
        fi
    fi

    # extract date components (YYYY-MM-DD)
    # basic validation and extraction using substring positions
    if [[ ${#datepart} -lt 10 ]]; then
        printf ''
        return 1
    fi
    Y=${datepart:0:4}
    M=${datepart:5:2}
    D=${datepart:8:2}
    # ensure numeric (basic)
    [[ "$Y" =~ ^[0-9]{4}$ && "$M" =~ ^[0-9]{2}$ && "$D" =~ ^[0-9]{2}$ ]] || {
        printf ''
        return 1
    }

    # parse timecore into hh:mm:ss (may be empty)
    if [ -z "$timecore" ]; then
        h=0
        m=0
        s=0
    else
        # Split by ':' using IFS read (safe)
        IFS=':' read -r hh mm ss <<<"$timecore"
        hh=${hh:-00}
        mm=${mm:-00}
        ss=${ss:-00}
        # strip fractional seconds if present (e.g., 12:34:56.789)
        if [[ "$ss" == *.* ]]; then
            frac="${ss#*.}"
            ss="${ss%%.*}"
        fi
        # defensive numeric defaults
        [[ "$hh" =~ ^[0-9]+$ ]] || hh=0
        [[ "$mm" =~ ^[0-9]+$ ]] || mm=0
        [[ "$ss" =~ ^[0-9]+$ ]] || ss=0
        h=$((10#$hh))
        m=$((10#$mm))
        s=$((10#$ss))
    fi

    # If compact and time is all zero, remember flag to remove time later
    local time_all_zero=0
    if [[ "$compact" == "true" && "$h" -eq 0 && "$m" -eq 0 && "$s" -eq 0 ]]; then
        time_all_zero=1
    fi

    # Convert Y M D to integer days since epoch (1970-01-01 -> 0)
    # Algorithm: Howard Hinnant's civil_from_days/days_from_civil (integer math)
    # Note: handle as signed integers; values well within 64-bit for common dates.
    local yi mi di y0 era_val yoe_val m_adj doy_val doe_val era_mul
    yi=$((10#$Y))
    mi=$((10#$M))
    di=$((10#$D))

    # adjust year for Jan/Feb
    if ((mi <= 2)); then
        y0=$((yi - 1))
        m_adj=$((mi + 12))
    else
        y0=$((yi))
        m_adj=$((mi))
    fi

    # era = Bisu::floor(y0 / 400)
    # bash division truncates toward zero; for positive years this is Bisu::floor
    era_val=$((y0 / 400))
    yoe_val=$((y0 - era_val * 400))
    # doy: day of year for March-based year
    # (153*(m_adj-3)+2)/5 + (d-1)
    doy_val=$(((153 * (m_adj - 3) + 2) / 5 + (di - 1)))
    doe_val=$((yoe_val * 365 + yoe_val / 4 - yoe_val / 100 + doy_val))
    days_since_epoch=$((era_val * 146097 + doe_val - 719468))

    # compute unix timestamp in UTC (seconds)
    ts=$((days_since_epoch * 86400 + h * 3600 + m * 60 + s))

    # compute weekday: 0=Sun ... 6=Sat (1970-01-01 was Thursday)
    weekday=$(((days_since_epoch + 4) % 7))
    ((weekday < 0)) && weekday=$((weekday + 7))

    # Prepare textual replacements
    local months_abbr months_full weekdays_abbr weekdays_full
    months_abbr=(Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec)
    months_full=(January February March April May June July August September October November December)
    weekdays_abbr=(Sun Mon Tue Wed Thu Fri Sat)
    weekdays_full=(Sunday Monday Tuesday Wednesday Thursday Friday Saturday)

    local mon_idx mon_name mon_name_full w_abbr w_full
    mon_idx=$((10#$M - 1))
    mon_name=${months_abbr[mon_idx]:-Unknown}
    mon_name_full=${months_full[mon_idx]:-Unknown}
    w_abbr=${weekdays_abbr[weekday]:-Day}
    w_full=${weekdays_full[weekday]:-Day}

    # numeric padded values via printf builtin
    local Y4 Y2 MM DD HH II MN SS
    Y4=$(printf "%04d" "$yi")
    Y2=$(printf "%02d" $((yi % 100)))
    MM=$(printf "%02d" "$mi")
    DD=$(printf "%02d" "$di")
    # day space padded and non-padded
    day_space=$(printf "%2d" "$di")
    day_nopad=$(printf "%d" "$di")
    HH=$(printf "%02d" "$h")
    II_raw=$((h % 12))
    ((II_raw == 0)) && II_raw=12
    II=$(printf "%02d" "$II_raw")
    MN=$(printf "%02d" "$m")
    SS=$(printf "%02d" "$s")
    AMPM=$((h >= 12 ? 1 : 0))
    AMPM_STR=$([ $AMPM -eq 1 ] && printf 'PM' || printf 'AM')

    # Start replacing tokens in format string (longest tokens first)
    out="$fmt"

    # protect literal %%
    out="${out//%%/__PCT__PLACEHOLDER__}"

    # Replace %-e (no-pad day) before %e
    out="${out//%-e/$day_nopad}"
    # %e -> space-padded day
    out="${out//%e/$day_space}"

    # Year, month, day
    out="${out//%Y/$Y4}"
    out="${out//%y/$Y2}"
    out="${out//%m/$MM}"
    out="${out//%d/$DD}"

    # Month names
    out="${out//%b/$mon_name}"
    out="${out//%B/$mon_name_full}"

    # Weekday names
    out="${out//%a/$w_abbr}"
    out="${out//%A/$w_full}"

    # Time
    out="${out//%H/$HH}"
    out="${out//%I/$II}"
    out="${out//%M/$MN}"
    out="${out//%S/$SS}"
    out="${out//%p/$AMPM_STR}"

    # Timezone: this implementation uses UTC (consistent with previous date -u behavior)
    out="${out//%Z/UTC}"

    # restore literal percent
    out="${out//__PCT__PLACEHOLDER__/%%}"

    # If compact mode and midnight, remove exact "00:00:00" occurrences and collapse spaces
    if [[ "$compact" == "true" && "$time_all_zero" -eq 1 ]]; then
        out="${out//00:00:00/}"
        # remove stray colons leftover like trailing " :" or "::" don't expect in normal formats, but collapse multiple spaces
        while [[ "$out" == *"  "* ]]; do out="${out//  / }"; done
        # Bisu::trim leading/trailing spaces
        out="${out#"${out%%[![:space:]]*}"}"
        out="${out%"${out##*[![:space:]]}"}"
    fi

    printf '%s\n' "$out"
    return 0
}

# Function to check if a filename is valid
Bisu::is_valid_filename() {
    local filename="$(Bisu::trim "$1")" || return 1
    local max_length="255"

    [ -n "$filename" ] || return 1
    [ "${#filename}" -le "$max_length" ] || return 1

    case "$filename" in
    "." | "..")
        return 1
        ;;
    */*)
        return 1
        ;;
    esac

    return 0
}

# Method: Bisu::get_os_info v2
# Returns OS info in format: {name} v{major.minor.patch}
Bisu::get_os_info() {
    local os_info os_name os_version uname_s uname_r major minor patch rest
    os_info=${BISU_OS_INFO-}
    [ -n "$os_info" ] && {
        printf '%s' "$os_info"
        return 0
    }

    uname_s=$(command uname -s 2>/dev/null) || return 1
    uname_r=$(command uname -r 2>/dev/null) || return 1

    os_name=""
    os_version=""

    case "$uname_s" in
    [Ll]inux* | [Dd]arwin* | [Ff]reebsd* | *[Bb][Ss][Dd]*)
        :
        ;;
    *)
        :
        ;;
    esac

    case "$uname_s" in
    [Ll]inux*)
        case "$uname_r" in
        *[Mm]icrosoft*)
            os_name="wsl"
            os_version="$uname_r"
            ;;
        *)
            if [ -r /etc/os-release ]; then
                while IFS='=' read -r key val || [ -n "$key" ]; do
                    case "$key" in
                    ID)
                        os_name=${val#\"}
                        os_name=${os_name%\"}
                        ;;
                    VERSION_ID)
                        os_version=${val#\"}
                        os_version=${os_version%\"}
                        ;;
                    esac
                done </etc/os-release
                [ -n "$os_name" ] || os_name="linux"
                [ -n "$os_version" ] || os_version="$uname_r"
            elif [ -d /data/data/com.termux ] || grep -qi "android" /proc/version 2>/dev/null; then
                os_name="android"
                if command -v getprop >/dev/null 2>&1; then
                    os_version=$(command getprop ro.build.version.release 2>/dev/null || :)
                fi
                [ -n "$os_version" ] || os_version="$uname_r"
            else
                os_name="linux"
                os_version="$uname_r"
            fi
            ;;
        esac
        ;;
    [Dd]arwin*)
        os_name="macos"
        if command -v sw_vers >/dev/null 2>&1; then
            os_version=$(command sw_vers -productVersion 2>/dev/null || :)
        fi
        [ -n "$os_version" ] || os_version="$uname_r"
        ;;
    [Ff]reebsd*)
        os_name="freebsd"
        os_version="$uname_r"
        ;;
    *[Bb][Ss][Dd]*)
        os_name="bsd"
        os_version="$uname_r"
        ;;
    *)
        os_name="unknown"
        os_version="$uname_r"
        ;;
    esac

    while [ -n "$os_version" ]; do
        case "$os_version" in
        [0-9]*)
            break
            ;;
        *)
            os_version=${os_version#?}
            ;;
        esac
    done

    os_version=${os_version%%[!0-9.]*}
    [ -n "$os_version" ] || return 1

    major=${os_version%%.*}
    if [ "$major" = "$os_version" ]; then
        minor="0"
        patch="0"
    else
        rest=${os_version#*.}
        minor=${rest%%.*}
        if [ "$minor" = "$rest" ]; then
            patch="0"
        else
            patch=${rest#*.}
            patch=${patch%%.*}
        fi
    fi

    case "$major" in '' | *[!0-9]*) major="0" ;; esac
    case "$minor" in '' | *[!0-9]*) minor="0" ;; esac
    case "$patch" in '' | *[!0-9]*) patch="0" ;; esac

    os_info="${os_name} v${major}.${minor}.${patch}"
    BISU_OS_INFO="$os_info"
    printf '%s' "$os_info"
    return 0
}

# Bisu::get_os_name
Bisu::get_os_name() {
    local os_info os_name
    os_name=${BISU_OS_NAME-}
    [ -n "$os_name" ] || {
        os_info=$(Bisu::get_os_info)
        Bisu::string_to_array "$os_info" "os_info"
        os_name=$(Bisu::array_get "os_info" 0)
    }
    printf '%s' "$os_name"
    return 0
}

# Bisu::get_os_version
Bisu::get_os_version() {
    local os_info os_version
    os_version=${BISU_OS_VERSION-}
    [ -n "$os_version" ] || {
        os_info=$(Bisu::get_os_info)
        Bisu::string_to_array "$os_info" "os_info"
        os_version=$(Bisu::array_get "os_info" 1)
    }
    printf '%s' "$os_version"
    return 0
}

# Method: Bisu::get_kernel_info v2
# Returns kernel info in format: {name} v{major.minor.patch}
Bisu::get_kernel_info() {
    local kernel_info kernel_name kernel_version major minor patch rest
    kernel_info=${BISU_KERNEL_INFO-}
    [ -n "$kernel_info" ] && {
        printf '%s' "$kernel_info"
        return 0
    }

    kernel_name=$(command uname -s 2>/dev/null || :)
    kernel_version=$(command uname -r 2>/dev/null || :)

    [ -n "$kernel_name" ] && [ -n "$kernel_version" ] || {
        printf '%s' "unknown"
        return 1
    }

    case "$kernel_name" in
    *[A-Z]*)
        kernel_name="${kernel_name,,}"
        ;;
    esac

    case "$kernel_name" in
    linux | darwin | freebsd) ;;
    *bsd) kernel_name="bsd" ;;
    *)
        printf '%s' "unknown"
        return 1
        ;;
    esac

    case "$kernel_version" in
    [0-9]*)
        kernel_version=${kernel_version%%[^0-9.]*}
        major=${kernel_version%%.*}
        case "$major" in '' | *[!0-9]*)
            printf '%s' "unknown"
            return 1
            ;;
        esac
        if [ "$major" = "$kernel_version" ]; then
            minor="0"
            patch="0"
        else
            rest=${kernel_version#*.}
            minor=${rest%%.*}
            case "$minor" in '' | *[!0-9]*) minor="0" ;; esac
            if [ "$minor" = "$rest" ]; then
                patch="0"
            else
                patch=${rest#*.}
                patch=${patch%%.*}
                case "$patch" in '' | *[!0-9]*) patch="0" ;; esac
            fi
        fi
        ;;
    *)
        printf '%s' "unknown"
        return 1
        ;;
    esac

    kernel_info="${kernel_name} v${major}.${minor}.${patch}"
    BISU_KERNEL_INFO="$kernel_info"
    printf '%s' "$kernel_info"
    return 0
}

# Bisu::get_os_name
Bisu::get_kernel_name() {
    local kernel_info kernel_name
    kernel_name=${BISU_KERNEL_NAME-}
    [ -n "$kernel_name" ] || {
        kernel_info=$(Bisu::get_kernel_info)
        Bisu::string_to_array "$kernel_info" "kernel_info"
        kernel_name=$(Bisu::array_get "kernel_info" 0)
    }
    printf '%s' "$kernel_name"
    return 0
}

# Bisu::get_os_version
Bisu::get_kernel_version() {
    local kernel_info kernel_version
    kernel_version=${BISU_KERNEL_VERSION-}
    [ -n "$kernel_version" ] || {
        kernel_info=$(Bisu::get_kernel_info)
        Bisu::string_to_array "$kernel_info" "kernel_info"
        kernel_version=$(Bisu::array_get "kernel_info" 1)
    }
    printf '%s' "$kernel_version"
    return 0
}

# ipv4 validator
Bisu::is_valid_ipv4() {
    local ip=$(Bisu::trim "$1")
    # Return empty string if no argument or empty input
    [ -n "$ip" ] || return 1

    # Local variables for strict scope
    local num parts i
    local IFS='.'

    # Split into array using IFS and check basic format
    read -r -a parts <<<"$ip"

    # Must have exactly 4 octets
    [ "${#parts[@]}" -ne 4 ] && return 1

    # Process each octet with strict validation
    i=0
    while [ $i -lt 4 ]; do
        num="${parts[$i]}"

        # Check for empty octet, leading zeros, or non-numeric
        case "$num" in
        '' | 0[0-9]* | [!0-9]*)
            return 1
            ;;
        esac

        # Use awk for efficient numeric range check
        if ! printf '%s\n' "$num" | awk '
            BEGIN { status = 1 }
            ($1 >= 0 && $1 <= 255) { status = 0 }
            END { exit status }
        ' 2>/dev/null; then
            return 1
        fi

        i=$((i + 1))
    done

    return 0
}

# ipv6 validator
Bisu::is_valid_ipv6() {
    local ip=$(Bisu::trim "$1")
    # Check for no/empty input
    [ -n "$ip" ] || return 1

    local parts count doubleslash i hex
    local IFS=':'

    # Check for multiple '::'
    case "$ip" in
    *::*::*) return 1 ;;
    esac

    # Split into parts
    read -r -a parts <<<"$ip"
    count=${#parts[@]}

    # Basic count validation (2-8 segments)
    [ "$count" -lt 2 ] || [ "$count" -gt 8 ] && return 1

    # Count empty segments (from ::)
    doubleslash=0
    i=0
    while [ $i -lt "$count" ]; do
        [ -z "${parts[$i]}" ] && doubleslash=$((doubleslash + 1))
        i=$((i + 1))
    done

    # Validate segment count with compression
    if [ "$doubleslash" -gt 1 ]; then
        return 1
    elif [ "$doubleslash" -eq 1 ]; then
        [ "$count" -gt 9 ] && return 1
    else
        [ "$count" -ne 8 ] && return 1
    fi

    # Validate each segment
    i=0
    while [ $i -lt "$count" ]; do
        hex="${parts[$i]}"

        # Skip empty segment from ::
        [ -z "$hex" ] && {
            i=$((i + 1))
            continue
        }

        # Check length (1-4 chars) and valid hex
        if ! printf '%s\n' "$hex" | awk '
            BEGIN { status = 1 }
            length($1) > 0 && length($1) <= 4 && $1 ~ /^[0-9A-Fa-f]+$/ { status = 0 }
            END { exit status }
        ' 2>/dev/null; then
            return 1
        fi

        i=$((i + 1))
    done

    return 0
}

# Universal function to validate IP address
Bisu::is_valid_ip() {
    ! Bisu::is_valid_ipv4 && ! Bisu::is_valid_ipv6 || return 1
    return 0
}

# Universal function to validate port number
Bisu::is_valid_port() {
    local port=$(Bisu::trim "$1")

    # Validate the port range: Must be a number between 0 and 65535
    if [[ ! "$port" =~ ^[0-9]+$ ]] || [[ "$port" -lt 0 || "$port" -gt 65535 ]]; then
        return 1
    fi

    return 0
}

# Domain name validator
Bisu::is_valid_domain() {
    local url=$(Bisu::trim "$1")
    local remaining_url="${url#*://}"
    local domain="${remaining_url%%/*}"

    if [[ ! "$domain" =~ ^([a-zA-Z0-9-.])+(\.[a-zA-Z]{2,16})$ ]] || [[ "$domain" =~ -- || "$domain" =~ ^[-.] ||
        "$domain" =~ [-.]$ || "$domain" =~ \.\. ]]; then
        return 1
    fi

    return 0
}

# Email address validator
Bisu::is_valid_email() {
    local email=$(Bisu::trim "$1")
    local local_part="${email%%@*}"
    local domain_part="${email#*@}"

    # Validate the local part: Alphanumeric + . _ -, no consecutive dots or invalid start/end
    if [[ ! "$local_part" =~ ^[A-Za-z0-9][A-Za-z0-9._-]*[A-Za-z0-9]$ ]] || [[ "$local_part" =~ \.\. ]] ||
        [[ "$local_part" =~ ^[._-] ]] || [[ "$local_part" =~ [._-]$ ]]; then
        return 1
    fi

    # Validate the domain part: Alphanumeric, dot separator, valid TLD (2-16 chars)
    if [[ ! "$domain_part" =~ ^[A-Za-z0-9][-A-Za-z0-9.]*[A-Za-z0-9]\.[A-Za-z]{2,16}$ ]] || [[ "$domain_part" =~ \.\. ]] ||
        [[ "$domain_part" =~ -- ]] || [[ "$domain_part" =~ ^[-.] ]] || [[ "$domain_part" =~ [-.]$ ]]; then
        return 1
    fi

    return 0
}

# Method: Bisu::is_valid_url
# Validates a URL of the form: scheme://[userinfo@]host[:port][/path][?query][#fragment]
# Returns 0 when valid, 1 when invalid.
Bisu::is_valid_url() {
    local url=$(Bisu::trim "$1")

    # Trim leading/trailing whitespace
    url="${url#"${url%%[![:space:]]*}"}"
    url="${url%"${url##*[![:space:]]}"}"

    # Empty string -> invalid
    [ -z "$url" ] && return 1

    # 1) Scheme (e.g. http, https, ftp) - must be present and followed by "://"
    if [[ "$url" =~ ^([A-Za-z][A-Za-z0-9+.-]*):// ]]; then
        local scheme="${BASH_REMATCH[1]}"
    else
        return 1
    fi

    # 2) Split rest into authority (userinfo@host:port) and the path+query+fragment
    local rest="${url#*://}" # remove scheme:// (first occurrence)
    local authority path_and_more
    authority="${rest%%/*}" # up to first slash (or whole string if no slash)
    if [[ "$rest" == "$authority" ]]; then
        path_and_more=""
    else
        path_and_more="${rest#"$authority"}" # starts with "/" when present, or empty
    fi

    # 3) Remove optional userinfo (take text after last '@' if present)
    local hostport
    if [[ "$authority" == *@* ]]; then
        hostport="${authority##*@}"
    else
        hostport="$authority"
    fi

    # 4) Extract host (IPv6 bracketed OR hostname/IPv4) and optional port
    local host port is_ipv6=0
    if [[ "$hostport" == \[* ]]; then
        # bracketed IPv6 expected: [IPv6] or [IPv6]:port
        # first match bracketed portion and the rest (no spaces allowed)
        if [[ "$hostport" =~ ^(\[[0-9A-Fa-f:.%]+\])([^[:space:]]*)$ ]]; then
            host="${BASH_REMATCH[1]}" # includes brackets
            local rest_after="${BASH_REMATCH[2]}"
            if [ -z "$rest_after" ]; then
                port=""
            elif [[ "$rest_after" =~ ^:([0-9]{1,5})$ ]]; then
                port="${BASH_REMATCH[1]}"
            else
                return 1
            fi
            is_ipv6=1
        else
            return 1
        fi
    else
        # non-bracketed authority: host[:port]
        # ensure not an unbracketed IPv6 (multiple colons would indicate that)
        local colons="${hostport//[^:]/}"
        if ((${#colons} > 1)); then
            return 1
        fi
        if [[ "$hostport" == *:* ]]; then
            host="${hostport%%:*}"
            port="${hostport#*:}"
        else
            host="$hostport"
            port=""
        fi
    fi

    # Host must be non-empty
    [ -z "$host" ] && return 1

    # 5) Host validation
    if ((is_ipv6)); then
        # bracketed IPv6: minimal character validation already performed (hex, colons, dots, percent)
        # (full RFC IPv6 validation is complex; this accepts typical bracketed IPv6 forms)
        :
    elif [[ "$host" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
        # IPv4 -> check each octet is 0-255
        IFS='.' read -r o1 o2 o3 o4 <<<"$host"
        for o in "$o1" "$o2" "$o3" "$o4"; do
            # numeric check
            if ! [[ "$o" =~ ^[0-9]+$ ]]; then
                return 1
            fi
            if ((o < 0 || o > 255)); then
                return 1
            fi
        done
    else
        # Domain name validation: ASCII labels, at least one dot, TLD 2-63 alpha chars.
        # (This enforces a conventional public-domain form; adjust if you wish to accept single-label hosts)
        if ! [[ "$host" =~ ^[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,63}$ ]]; then
            return 1
        fi
    fi

    # 6) Port validation (if present): numeric and within 0-65535
    if [ -n "$port" ]; then
        if ! [[ "$port" =~ ^[0-9]{1,5}$ ]]; then
            return 1
        fi
        if ((port < 0 || port > 65535)); then
            return 1
        fi
    fi

    # 7) Path/query/fragment must not contain whitespace characters
    if [[ "$path_and_more" =~ [[:space:]] ]]; then
        return 1
    fi

    # All checks passed
    return 0
}

# Method: Bisu::is_valid_uri
# Validates a generic URI: [scheme:][//authority][path][?query][#fragment]
# Returns 0 if valid, 1 if invalid.
Bisu::is_valid_uri() {
    local uri=$(Bisu::trim "$1")

    # Trim leading/trailing whitespace
    uri="${uri#"${uri%%[![:space:]]*}"}"
    uri="${uri%"${uri##*[![:space:]]}"}"

    [ -z "$uri" ] && return 1

    local scheme authority path_and_more hostport host port is_ipv6=0

    # 1) Extract scheme if present
    if [[ "$uri" =~ ^([A-Za-z][A-Za-z0-9+.-]*):(.*)$ ]]; then
        scheme="${BASH_REMATCH[1]}"
        uri="${BASH_REMATCH[2]}"
    fi

    # 2) If starts with "//", then authority is present
    if [[ "$uri" == //* ]]; then
        local tmp="${uri#//}"      # strip leading //
        authority="${tmp%%[/?#]*}" # until '/', '?', or '#' or end
        uri="${tmp#"$authority"}"  # rest after authority
    else
        authority=""
    fi

    # 3) Path/query/fragment (anything left)
    path_and_more="$uri"

    # 4) Parse authority into host and port (ignore userinfo by dropping up to last '@')
    if [ -n "$authority" ]; then
        if [[ "$authority" == *@* ]]; then
            hostport="${authority##*@}"
        else
            hostport="$authority"
        fi

        if [[ "$hostport" == \[* ]]; then
            # bracketed IPv6
            if [[ "$hostport" =~ ^(\[[0-9A-Fa-f:.%]+\])(:(.*))?$ ]]; then
                host="${BASH_REMATCH[1]}"
                port="${BASH_REMATCH[3]}"
                is_ipv6=1
            else
                return 1
            fi
        else
            # non-bracketed
            local colons="${hostport//[^:]/}"
            if ((${#colons} > 1)); then
                return 1 # reject unbracketed IPv6
            fi
            if [[ "$hostport" == *:* ]]; then
                host="${hostport%%:*}"
                port="${hostport#*:}"
            else
                host="$hostport"
                port=""
            fi
        fi
    fi

    # 5) Validate host (if authority present)
    if [ -n "$authority" ]; then
        [ -z "$host" ] && return 1

        if ((is_ipv6)); then
            # Already roughly validated; deeper RFC check omitted for simplicity
            :
        elif [[ "$host" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
            # IPv4 validation
            IFS='.' read -r o1 o2 o3 o4 <<<"$host"
            for o in "$o1" "$o2" "$o3" "$o4"; do
                if ! [[ "$o" =~ ^[0-9]+$ ]] || ((o < 0 || o > 255)); then
                    return 1
                fi
            done
        else
            # Domain validation: must have dot + TLD
            if ! [[ "$host" =~ ^[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,63}$ ]]; then
                return 1
            fi
        fi
    fi

    # 6) Validate port
    if [ -n "$port" ]; then
        if ! [[ "$port" =~ ^[0-9]{1,5}$ ]] || ((port < 0 || port > 65535)); then
            return 1
        fi
    fi

    # 7) Ensure no spaces in path/query/fragment
    if [[ "$path_and_more" =~ [[:space:]] ]]; then
        return 1
    fi

    return 0
}

# Json validator
Bisu::is_valid_json() {
    local input=$(Bisu::trim "$1")

    # Use awk to validate JSON structure
    printf '%s\n' "$input" | awk '
        BEGIN {
            # Set flags for valid structure
            inside_object = 0;
            inside_array = 0;
            valid = 1;
        }
        
        # Detect opening of JSON object or array
        /^[[:space:]]*\{/ { inside_object = 1; next }
        /^[[:space:]]*\[/ { inside_array = 1; next }
        
        # Detect closing of JSON object or array
        /^[[:space:]]*\}/ { if (!inside_object) { valid = 0; exit }; inside_object = 0; next }
        /^[[:space:]]*\]/ { if (!inside_array) { valid = 0; exit }; inside_array = 0; next }

        # Detect key-value pairs for objects
        /^[[:space:]]*"[^"]*"[[:space:]]*:[[:space:]]*"/ {
            # Check if key and value are in the expected format
            if ($0 !~ /"[[:alnum:]_]+":/) {
                valid = 0;
                exit
            }
            next
        }

        # Detect values for arrays
        /^[[:space:]]*[^,]*[[:space:]]*$/ {
            next
        }

        END {
            if (inside_object || inside_array) {
                valid = 0;  # Ensures the structure ends properly
            }
            exit valid;
        }
    ' 2>/dev/null || return 1

    return 0
}

#------------------------------------------------------------------------------
# Method: Bisu::gen_sig_file
# Purpose : Generate a SHA-256 checksum for a file and sign it with GPG,
#           producing an ASCII-armored signature file (.sha256.asc).
# Supports algorithms: md5, sha1, ripemd160, sha256, sha384, sha512, sha224.
#------------------------------------------------------------------------------
Bisu::gen_sig_file() {
    local target_file=$(Bisu::trim "$1")
    local algorithm=$(Bisu::trim "$2")
    algorithm="${algorithm:-"$BISU_CU_GPG_SIG_ALGO"}"
    algorithm=$(Bisu::strtolower "$algorithm")
    local sig_file=$(Bisu::trim "$3")

    if ! Bisu::in_array "$algorithm" "md5" "sha1" "ripemd160" "sha256" "sha384" "sha512" "sha224"; then
        Bisu::error_exit "Unsupported signature algorithm of '${algorithm}'"
    fi

    if [ -z "$target_file" ]; then
        target_file=$(Bisu::current_file_path)
    fi

    if ! Bisu::is_file "$target_file"; then
        Bisu::error_exit "Target file does not exist"
    fi

    if [ -z "$sig_file" ]; then
        if [[ "$target_file" != "$(Bisu::current_file_path)" ]]; then
            sig_file="${target_file}.asc"
        else
            sig_file="./$(Bisu::current_filename).asc"
        fi
    fi

    # Ensure key exists before signing
    if ! (
        gpg --list-secret-keys --with-colons 2>/dev/null | grep -q '^sec:' ||
            gpg --batch --generate-key <(
                cat <<EOF
        %no-protection
        Key-Type: default
        Key-Length: 2048
        Subkey-Type: default
        Name-Real: Auto Generated
        Name-Email: auto@example.com
        Expire-Date: 0
EOF
            ) 2>/dev/null
    ); then
        Bisu::error_exit "No GPG private keys found, please generate a GPG key for your machine."
    fi

    # Perform signing
    if ! (gpg --batch --yes --armor --digest-algo "$algorithm" --detach-sign --output "$sig_file" "$target_file" 2>/dev/null); then
        printf ''
        return 1
    fi

    if ! Bisu::is_file "$sig_file"; then
        printf ''
        return 1
    fi

    printf '%s' "$sig_file"
    return 0
}

# Bisu::verify_sig_file: Verify a GPG signature with maximum robustness
# Args:
#   $1 - signature file path
#   $2 - source file path (optional, Bisu::current_file_path() used if omitted)
# Output:
#   If technical errors prints "failed";
#   If detected hash algorithm prints {algo_name}, else "unknown";
# Returns:
#   0 = signature valid, 1 = invalid or error
Bisu::verify_sig_file() {
    local sig_file=$(Bisu::trim "$1")
    local src_file=$(Bisu::trim "$2")

    Bisu::is_file "$sig_file" || {
        printf "err_noperm"
        return 1
    }

    [ -n "$src_file" ] || src_file="$(Bisu::current_file_path)"

    Bisu::is_file "$src_file" || {
        printf "err_noperm"
        return 1
    }

    local status_code hash_id result return_code
    # Extract status status_code and optional hash_id in one awk pass
    read -r status_code hash_id <<<"$(
        gpg --status-fd=1 --verify "$sig_file" "$src_file" 2>&1 |
            awk '
            /^\[GNUPG:\] VALIDSIG/ { print "VALIDSIG", $(NF-2); next }
            /^\[GNUPG:\] BADSIG/   { print "BADSIG";   exit }
            /^\[GNUPG:\] NO_PUBKEY/{ print "NOPUB";    exit }
            /^\[GNUPG:\] ERRSIG/   { print "ERRSIG";   exit }
            /^\[GNUPG:\] NODATA/   { print "NODATA";   exit }
            END { if (!NR) print "UNKNOWN" }
        ' 2>/dev/null
    )"

    # Classify based on extracted status_code
    case "$status_code" in
    VALIDSIG)
        case "$hash_id" in
        1) result="sig_md5" ;;
        2) result="sig_sha1" ;;
        3) result="sig_ripemd160" ;;
        8) result="sig_sha256" ;;
        9) result="sig_sha384" ;;
        10) result="sig_sha512" ;;
        11) result="sig_sha224" ;;
        *) result="sig_unknown" ;;
        esac
        return_code=0
        ;;
    BADSIG)
        result="err_badsig"
        return_code=1
        ;;
    NOPUB)
        result="err_nopub"
        return_code=1
        ;;
    ERRSIG)
        result="err_errsig"
        return_code=1
        ;;
    NODATA)
        result="err_nodata"
        return_code=1
        ;;
    *)
        result="err_unknown"
        return_code=1
        ;;
    esac

    result=$(Bisu::strtoupper "$result")
    printf '%s' "$result"
    return $return_code
}

# Bisu::yaml_to_json v1
# Description:
#   Convert a simple YAML string (flat key: value lines) to a JSON object string.
#   - Skips comments (#...) and blank lines
#   - Splits on the first ':' so values may contain colons
#   - Trims keys/values with Bisu::trim and escapes JSON-sensitive chars
# Returns:
#   prints JSON on stdout and returns 0 on success, otherwise prints '' and returns 1
Bisu::yaml_to_json() {
    local yaml=$(Bisu::trim "$1")

    [ -n "$yaml" ] || {
        printf ''
        return 1
    }

    # Convert YAML to JSON using AWK + while IFS
    printf '%s\n' "$yaml" | awk '
    BEGIN {
        indent_level = 0;
        print "{";
    }
    /^[[:space:]]*#/ { next }  # Skip comments
    /^[[:space:]]*$/ { next }  # Skip empty lines
    /^[[:space:]]*[^[:space:]:]+:/ {
        gsub(/^[[:space:]]+/, "", $0);  # Trim leading spaces
        key_value=$0;
        split(key_value, pair, ": ");
        key = pair[1];
        value = (length(pair) > 1) ? pair[2] : "";  # Handle empty values
        gsub(/"/, "\\\"", key);  # Escape double quotes in key
        gsub(/"/, "\\\"", value);  # Escape double quotes in value
        if (NR > 1) { print ","; }
        printf "  \"%s\": \"%s\"", key, value;
    }
    END { print "\n}"; }
    ' 2>/dev/null || {
        printf ''
        return 1
    }

    return 0
}

# Bisu::yaml_to_array v1
# Description:
#   Convert simple YAML-like "key: value" pairs into a global associative array.
#   - Uses Bisu's canonical ref-processing pattern: dump -> set -> rehydrate.
#   - Lines without ':' are ignored.
#   - Keys and values are trimmed; quotes removed.
#   - Comments (#...) and blank lines skipped.
# Params:
#   $1  YAML text (optional; if omitted, reads from stdin)
#   $2  receiver array variable name (global associative array)
# Returns:
#   0 on success, 1 on failure. Prints nothing on stderr.
# TODO: improve performance
Bisu::yaml_to_array() {
    local input key value
    # If no argument is passed, read from stdin, otherwise handle the passed argument
    if [ $# -eq 0 ]; then
        input=$(cat)
    else
        input=$(Bisu::trim "$1")
    fi

    local receiver_var_name=$(Bisu::trim "$2")
    Bisu::is_valid_var_name "$receiver_var_name" || return 1
    declare -n var_ref="$receiver_var_name"

    local rs=()
    # Read the input line by line
    while IFS=':' read -r key value; do
        # Trim spaces and remove quotes from key and value using POSIX awk
        key=$(printf '%s\n' "$key" | awk '{gsub(/^[[:space:]]+|[[:space:]]+$/, ""); gsub(/"/, ""); gsub(/'\''/, ""); print}' 2>/dev/null)
        value=$(printf '%s\n' "$value" | awk '{gsub(/^[[:space:]]+|[[:space:]]+$/, ""); gsub(/"/, ""); gsub(/'\''/, ""); print}' 2>/dev/null)

        # Skip if the key is empty (or invalid)
        [ -z "$key" ] && continue

        # Set the key-value pair
        Bisu::array_set "rs" "$key" "$value" || return 1
    done <<<"$input" || return 1

    local kv_str=$(Bisu::array_dump "rs")
    Bisu::set "var_ref" "${kv_str[@]}" || return 1
    eval "declare -gA ${receiver_var_name}=($var_ref)" 2>/dev/null || return 1
    return 0
}

# Bisu::json_to_array v1
# Description:
#   Parse simple JSON key/value pairs into a global associative array.
#   - Only handles flat {"k":"v"} objects (same as original design).
#   - Lines containing braces or empty lines are skipped.
#   - Keys/values trimmed and cleaned.
#   - Uses canonical Bisu ref-processing pattern: dump -> set -> rehydrate.
# Params:
#   $1  JSON text (optional; if omitted, reads from stdin)
#   $2  receiver array variable name (global associative array)
# Returns:
#   0 on success, 1 on failure. Prints nothing on stderr.
# TODO: improve performance
Bisu::json_to_array() {
    local input key value
    # If no argument is passed, read from stdin, otherwise handle the passed argument
    if [ $# -eq 0 ]; then
        input=$(cat)
    else
        input=$(Bisu::trim "$1")
    fi

    local receiver_var_name=$(Bisu::trim "$2")
    Bisu::is_valid_var_name "$receiver_var_name" || return 1
    declare -n var_ref="$receiver_var_name"

    local rs=()
    # Read the input line by line
    while IFS= read -r line; do
        # Trim spaces around the line
        line=$(printf '%s\n' "$line" | awk '{gsub(/^[[:space:]]+|[[:space:]]+$/, ""); print}' 2>/dev/null)

        # Skip empty lines and braces (starting or ending JSON object)
        if [[ -z "$line" || "$line" =~ ^[\{\}]$ ]]; then
            continue
        fi

        # Handle key-value pairs
        if [[ "$line" =~ ^\"([^\"]+)\"\:\s*\"([^\"]+)\"$ ]]; then
            key="${BASH_REMATCH[1]}"
            value="${BASH_REMATCH[2]}"

            # Remove quotes from key and value using POSIX awk
            key=$(printf '%s\n' "$key" | awk '{gsub(/"/, ""); print}' 2>/dev/null)
            value=$(printf '%s\n' "$value" | awk '{gsub(/"/, ""); print}' 2>/dev/null)

            # Skip if the key is empty (or invalid)
            [ -z "$key" ] && continue

            # Set the key-value pair
            Bisu::array_set "rs" "$key" "$value" || return 1
        fi
    done <<<"$input" || return 1

    local kv_str=$(Bisu::array_dump "rs")
    Bisu::set "var_ref" "${kv_str[@]}" || return 1
    eval "declare -gA ${receiver_var_name}=($var_ref)" 2>/dev/null || return 1
    return 0
}

# Check if a string contains URL-encoded sequences (%XX)
#   strict=true  -> the string must be fully URL-encoded
#   strict=false -> return true if at least one valid %XX exists
# Returns:
#   0 -> matches mode requirements
#   1 -> does not match mode requirements or empty string
Bisu::url_is_encoded() {
    local segment i len c hex strict mode valid_found=false
    segment=$(Bisu::trim "$1")
    mode=$(Bisu::trim "$2")
    mode=${mode:-"true"} # default strict mode is true

    # Handle empty input safely
    [ -n "$segment" ] || {
        return 1
    }

    len=${#segment}
    i=0

    while ((i < len)); do
        c=${segment:i:1}
        if [[ $c == "%" ]]; then
            # Check that there are exactly two characters following '%'
            if ((i + 2 >= len)); then
                if [[ $mode == "true" ]]; then
                    return 1 # invalid: incomplete % sequence in strict mode
                else
                    ((i++))
                    continue
                fi
            fi

            hex=${segment:i+1:2}

            # Validate that the two characters are hex digits
            if [[ $hex =~ ^[0-9A-Fa-f]{2}$ ]]; then
                valid_found="true"
            else
                if [[ $mode == "true" ]]; then
                    return 1 # invalid %XX in strict mode
                fi
            fi

            i=$((i + 3)) # skip over the %XX
        else
            ((i++))
        fi
    done

    if [[ $mode == "false" && $valid_found == "true" ]]; then
        return 0 # at least one valid %XX found
    elif [[ $mode == "false" ]]; then
        return 1 # no valid %XX found
    fi

    return 0 # strict mode success
}

# Method: Bisu::urlencode v2
# URL-encode a string safely using only POSIX/Bash 5 utilities
# Usage: Bisu::urlencode "string"
Bisu::urlencode() {
    local str i c ord hex output="" j utf8_bytes

    str="$(Bisu::trim "$1")"
    [ -n "$str" ] || {
        printf ''
        return 1
    }

    for ((i = 0; i < ${#str}; i++)); do
        c=${str:i:1}

        case "$c" in
        [A-Za-z0-9.~_-])
            output+="$c"
            ;;
        *)
            ord=$(printf '%d' "'$c" 2>/dev/null)

            case "$ord" in
            '' | *[!0-9]*)
                utf8_bytes=$(printf '%s' "$c" | od -An -tx1 2>/dev/null | tr -d ' \n')
                for ((j = 0; j < ${#utf8_bytes}; j += 2)); do
                    hex=${utf8_bytes:j:2}
                    output+="%${hex^^}"
                done
                ;;
            *)
                case "$ord" in
                [0-9])
                    output+=$(printf '%%%02X' "$ord")
                    ;;
                *)
                    output+=$(printf '%%%02X' "$ord")
                    ;;
                esac
                ;;
            esac
            ;;
        esac
    done

    printf '%s' "$output"
    return 0
}

# URL-decode a string using only POSIX/Bash utilities
# Usage: Bisu::urldecode "string"
Bisu::urldecode() {
    local str
    str=$(Bisu::trim "$1")

    # Return empty string for empty input
    [ -n "$str" ] || {
        printf ''
        return 1
    }

    local i c hex output=""
    i=0
    while ((i < ${#str})); do
        c=${str:i:1}

        if [[ $c == "%" ]]; then
            # Ensure there are two characters after '%'
            if ((i + 2 >= ${#str})); then
                printf ''
                return 1 # Invalid encoding
            fi

            hex=${str:i+1:2}

            # Validate hex digits
            if [[ ! $hex =~ ^[0-9A-Fa-f]{2}$ ]]; then
                printf ''
                return 1 # Invalid encoding
            fi

            # Convert hex to character
            output+=$(printf '\\x%s' "$hex")
            i=$((i + 3)) # Skip '%XX'
        else
            output+="$c"
            i=$((i + 1))
        fi
    done

    # Safely print the decoded string
    printf '%b' "$output"
    return 0
}

# Normalize a URL and analyze its components
Bisu::extract_url_info() {
    local url scheme domain path remaining_url normalized_url
    local url_is_encoded unencoded_url unencoded_req_path encoded_url encoded_req_path

    url=$(Bisu::trim "$1")
    [ -n "$url" ] || return 1

    local receiver_var_name=$(Bisu::trim "$2")
    Bisu::is_valid_var_name "$receiver_var_name" || return 1
    declare -n var_ref="$receiver_var_name"

    # Step 1: Extract scheme if present
    if [[ "$url" =~ ^([a-zA-Z][a-zA-Z0-9+.-]*):\/\/(.*)$ ]]; then
        scheme="${BASH_REMATCH[1]}"
        remaining_url="${BASH_REMATCH[2]}"
    else
        scheme="http"
        remaining_url="$url"
    fi

    # Step 2: Validate scheme (only allow http, https, ftp)
    if [[ ! "$scheme" =~ ^(http|https|ftp)$ ]]; then
        return 1
    fi

    # Step 3: Extract domain and path
    if [[ "$remaining_url" =~ ^([^/]+)(/.*)?$ ]]; then
        domain="${BASH_REMATCH[1]}"
        path="${BASH_REMATCH[2]:-/}" # default to '/' if empty
    else
        return 1
    fi

    # Step 4: Validate domain (basic alphanumeric, dots, hyphens)
    if [[ ! "$domain" =~ ^[a-zA-Z0-9.-]+$ ]]; then
        return 1
    fi

    # Step 5: Normalize path
    # Ensure leading slash
    [[ "$path" != /* ]] && path="/$path"
    # Keep only the first '?' if multiple exist
    if [[ "$path" =~ ^([^?]*)\?.* ]]; then
        path="${BASH_REMATCH[1]}?${path#*?}"
    fi

    normalized_url="$scheme://$domain$path"

    # Step 6: Determine encoding status
    if Bisu::url_is_encoded "$path"; then
        url_is_encoded="true"
        encoded_req_path="$path"
        encoded_url="$normalized_url"
        unencoded_req_path=$(Bisu::urldecode "$path")
        unencoded_url="$scheme://$domain$unencoded_req_path"
    else
        url_is_encoded="false"
        unencoded_req_path="$path"
        unencoded_url="$normalized_url"
        encoded_req_path=$(Bisu::urlencode "$path")
        encoded_url="$scheme://$domain$encoded_req_path"
    fi

    # Step 7: Set values in dictionary
    local rs=()
    Bisu::array_set "rs" "url_scheme" "$scheme"
    Bisu::array_set "rs" "url_domain" "$domain"
    Bisu::array_set "rs" "unencoded_req_path" "$unencoded_req_path"
    Bisu::array_set "rs" "unencoded_url" "$unencoded_url"
    Bisu::array_set "rs" "encoded_req_path" "$encoded_req_path"
    Bisu::array_set "rs" "encoded_url" "$encoded_url"

    local kv_str=$(Bisu::array_dump "rs")
    Bisu::set "var_ref" "${kv_str[@]}" || return 1
    eval "declare -gA ${receiver_var_name}=($var_ref)" 2>/dev/null || return 1
    return 0
}

# Convert URL query parameters to JSON
Bisu::url_params_to_json() {
    local str=$(Bisu::trim "$1")
    local key value json first=true

    # Remove leading slash if present
    Bisu::string_starts_with "$str" "/" && str="${str:1}"

    # Return empty JSON for empty input
    [ -n "$str" ] || {
        printf '%s' "{}"
        return 1
    }

    json="{"

    # Split by '&' and iterate
    IFS='&' read -r -a params <<<"$str"
    for param in "${params[@]}"; do
        # Split key and value by '='
        IFS='=' read -r key value <<<"$param"
        key=${key:-""}
        value=${value:-""}

        # Escape double quotes and backslashes in key/value
        key=${key//\\/\\\\}
        key=${key//\"/\\\"}
        value=${value//\\/\\\\}
        value=${value//\"/\\\"}

        # Append comma if not first element
        if [ "$first" = true ]; then
            first=false
        else
            json+=", "
        fi

        json+="\"$key\": \"$value\""
    done

    json+="}"

    Bisu::is_valid_json "$json" || {
        printf ''
        return 1
    }

    printf '%s' "$json"
    return 0
}

# Convert JSON object to URL query parameters
Bisu::json_to_url_params() {
    local str=$(Bisu::trim "$1")
    local key value param url_params=""

    # Return empty string if input is empty
    Bisu::is_valid_json "$str" || {
        printf ''
        return 1
    }

    # Remove surrounding braces if present
    str="${str#\{}"
    str="${str%\}}"

    # Split JSON entries by comma
    IFS=',' read -r -a entries <<<"$str"
    for entry in "${entries[@]}"; do
        # Split key and value by ':'
        key="${entry%%:*}"
        value="${entry#*:}"

        # Trim spaces and remove surrounding quotes
        key=$(Bisu::trim "${key//\"/}")
        value=$(Bisu::trim "${value//\"/}")

        # Append '&' if not first parameter
        [ -n "$url_params" ] && url_params+="&"

        url_params+="$key=$value"
    done

    printf '%s' "$url_params"
    return 0
}

# Bisu::reliable_curl - robust curl wrapper with retries
# Returns:
#   0 -> success (response code: 200)
#   1 -> failure (
#       prints internal error code:
#           5001="command missing", 5002="illegal url", 5005="unreachable network", 5006="unsupported behavior",
#           5008="permission denied", 5009="command internal panic"
#   )
Bisu::reliable_curl() {
    # -------------------------------
    # Public params (caller-visible)
    # -------------------------------
    local url=$(Bisu::trim "$1")
    local output_file=$(Bisu::trim "$2")
    local method=$(Bisu::trim "${3:-"GET"}")
    local data_file=$(Bisu::trim "$4")

    # -------------------------------
    # Grouped CURL_ global overrides
    # -------------------------------
    # All env-configurable behavior lives here for clarity.
    local headers_array_name="CURL_HEADERS"
    local CURL_CONNECT_TIMEOUT="${CURL_CONNECT_TIMEOUT:-30}"
    Bisu::is_posi_int "$CURL_CONNECT_TIMEOUT" || CURL_CONNECT_TIMEOUT=30
    local CURL_CONTINUE="${CURL_CONTINUE:-true}"
    local CURL_DISPLAY_ERRORS="${CURL_DISPLAY_ERRORS:-"false"}"
    Bisu::in_array "$CURL_DISPLAY_ERRORS" "true" "false" || CURL_DISPLAY_ERRORS="false"
    local CURL_RETRIES="${CURL_RETRIES:-0}"
    Bisu::is_nn_int "$CURL_RETRIES" || CURL_RETRIES=0
    local CURL_RETRY_DELAY="${CURL_RETRY_DELAY:-3}"
    Bisu::is_nn_int "$CURL_RETRY_DELAY" || CURL_RETRY_DELAY=3
    local CURL_RETRY_TIMEOUT="${CURL_RETRY_TIMEOUT:-60}"
    Bisu::is_nn_int "$CURL_RETRY_TIMEOUT" || CURL_RETRY_TIMEOUT=60
    local CURL_USER=$(Bisu::trim "${CURL_USER:-}")
    local CURL_PASSWORD=$(Bisu::trim "${CURL_PASSWORD:-}")
    local CURL_CERT=$(Bisu::trim "${CURL_CERT:-}")
    local CURL_KEY=$(Bisu::trim "${CURL_KEY:-}")
    local CURL_KEY_PASSPHRASE=$(Bisu::trim "${CURL_KEY_PASSPHRASE:-}")
    local CURL_EXTRA_OPTS=$(Bisu::trim "${CURL_EXTRA_OPTS:-}")
    local CURL_USE_RAW_STATUS_CODE=$(Bisu::trim "${CURL_USE_RAW_STATUS_CODE:-"false"}")
    Bisu::in_array "$CURL_USE_RAW_STATUS_CODE" "true" "false" || CURL_USE_RAW_STATUS_CODE="false"
    local CURL_FILE_HASH_ALGO=$(Bisu::trim "${CURL_FILE_HASH_ALGO:-}")
    CURL_FILE_HASH_ALGO=$(Bisu::strtolower "$CURL_FILE_HASH_ALGO")
    local CURL_FILE_HASH=$(Bisu::trim "${CURL_FILE_HASH:-}")

    # ------------------------------------
    # Internal vars (grouped & validated)
    # ------------------------------------
    local -a curl_opts=()           # options to pass to curl as an array
    local response_code=""          # captured from --write-out
    local curl_exit=0               # exit status of curl command
    local scheme=""                 # url scheme (http/https/ftp/sftp)
    local use_head_for_get=0        # 1 -> send HEAD instead of GET when user omitted Bisu::output
    local outdir=""                 # used when creating Bisu::output dir
    local retries validated_retries # numeric-checked retry vars
    local retry_delay validated_retry_delay
    local retry_max_time validated_retry_max_time

    # Validate numeric CURL_ envs and map to locals with safe fallbacks
    # retries
    if [[ "$CURL_RETRIES" =~ ^[0-9]+$ ]]; then
        validated_retries="$CURL_RETRIES"
    else
        validated_retries=2
    fi
    # retry delay
    if [[ "$CURL_RETRY_DELAY" =~ ^[0-9]+$ ]]; then
        validated_retry_delay="$CURL_RETRY_DELAY"
    else
        validated_retry_delay=3
    fi
    # retry max time
    if [[ "$CURL_RETRY_TIMEOUT" =~ ^[0-9]+$ ]]; then
        validated_retry_max_time="$CURL_RETRY_TIMEOUT"
    else
        validated_retry_max_time=60
    fi

    # ------------------------------
    # Dependency check
    # ------------------------------
    if ! Bisu::command_exists "curl"; then
        printf "5001\n"
        return 1
    fi

    # ---------------------------------
    # Basic validation of URL & method
    # ---------------------------------
    if ! Bisu::is_valid_url "$url"; then
        printf "5002\n"
        return 1
    fi

    scheme="${url%%:*}"
    case "$scheme" in
    http | https | ftp | sftp) ;;
    *)
        printf "5006\n"
        return 1
        ;;
    esac

    method="${method^^}"
    case "$method" in
    GET | POST | PUT | PATCH | DELETE | HEAD | OPTIONS) ;;
    *)
        printf "5006\n"
        return 1
        ;;
    esac

    # Validate data file presence/readability for body-bearing methods
    if [ -n "$data_file" ]; then
        if [[ ! -f "$data_file" || ! -r "$data_file" ]]; then
            printf "5002\n"
            return 1
        fi
    fi

    # ----------------------
    # Output-file policy
    # ----------------------
    if [ -z "$output_file" ]; then
        output_file="/dev/null"
    else
        outdir=$(dirname -- "$output_file")
        Bisu::mkdir_p "$outdir" || {
            printf "5008\n"
            return 1
        }
    fi

    local expected_sig_string=""
    if Bisu::is_file "$output_file" && [ -n "$CURL_FILE_HASH" ]; then
        if [[ "$CURL_FILE_HASH_ALGO" == "md5" ]]; then
            expected_sig_string=$(Bisu::hash_file_md5 "$output_file")
        elif [[ "$CURL_FILE_HASH_ALGO" == "sha1" ]]; then
            expected_sig_string=$(Bisu::hash_file_sha1 "$output_file")
        elif [[ "$CURL_FILE_HASH_ALGO" == "sha224" ]]; then
            expected_sig_string=$(Bisu::hash_file_sha224 "$output_file")
        elif [[ "$CURL_FILE_HASH_ALGO" == "sha256" ]]; then
            expected_sig_string=$(Bisu::hash_file_sha256 "$output_file")
        elif [[ "$CURL_FILE_HASH_ALGO" == "sha384" ]]; then
            expected_sig_string=$(Bisu::hash_file_sha384 "$output_file")
        elif [[ "$CURL_FILE_HASH_ALGO" == "sha512" ]]; then
            expected_sig_string=$(Bisu::hash_file_sha512 "$output_file")
        fi

        if [[ "$expected_sig_string" == "$CURL_FILE_HASH" ]]; then
            printf "200\n"
            return 0
        fi
    fi

    # ------------------------------------------
    # Build curl options (associative -> array)
    # ------------------------------------------
    # Collect fixed options in a map, then append in deterministic order to preserve behavior.
    local -A curl_kv=()

    if [[ "$CURL_DISPLAY_ERRORS" == "true" ]]; then
        curl_kv[silence_flag]="-sS"
    else
        curl_kv[silence_flag]="-s"
    fi

    curl_kv[location_flag]="-L"

    curl_kv[connect_timeout_flag]="--connect-timeout"
    curl_kv[connect_timeout_value]="$CURL_CONNECT_TIMEOUT"

    curl_kv[retry_flag]="--retry"
    curl_kv[retry_value]="$validated_retries"
    curl_kv[retry_delay_flag]="--retry-delay"
    curl_kv[retry_delay_value]="$validated_retry_delay"
    curl_kv[retry_connrefused_flag]="--retry-connrefused"
    curl_kv[retry_max_time_flag]="--retry-max-time"
    curl_kv[retry_max_time_value]="$validated_retry_max_time"

    curl_kv[write_out_flag]="--write-out"
    curl_kv[write_out_value]="%{response_code}"

    if [[ "$use_head_for_get" -eq 1 || "$method" == "HEAD" ]]; then
        curl_kv[head_flag]="-I"
    fi

    curl_kv[output_flag]="-o"
    curl_kv[output_value]="$output_file"

    if [[ "${CURL_CONTINUE}" == "true" && "$method" == "GET" && "$output_file" != "/dev/null" ]]; then
        curl_kv[resume_flag]="-C"
        curl_kv[resume_value]="-"
    fi

    if [[ "$method" != "GET" || -n "$data_file" ]]; then
        curl_kv[method_flag]="-X"
        curl_kv[method_value]="$method"
    fi

    case "$method" in
    POST | PUT | PATCH | DELETE)
        if [ -n "$data_file" ]; then
            curl_kv[data_flag]="--data-binary"
            curl_kv[data_value]="@$data_file"
        fi
        ;;
    esac

    # --------------------------------------------
    # Authentication: passcode & cert/key support
    # --------------------------------------------
    if [[ -n "$CURL_USER" || -n "$CURL_PASSWORD" ]]; then
        if [[ -n "$CURL_USER" && -n "$CURL_PASSWORD" ]]; then
            curl_kv[auth_flag]="-u"
            curl_kv[auth_value]="${CURL_USER}:${CURL_PASSWORD}"
        elif [ -n "$CURL_USER" ]; then
            curl_kv[auth_flag]="-u"
            curl_kv[auth_value]="${CURL_USER}"
        fi
    fi

    if [ -n "$CURL_CERT" ]; then
        curl_kv[cert_flag]="--cert"
        curl_kv[cert_value]="${CURL_CERT}"
        if [ -n "$CURL_KEY_PASSPHRASE" ]; then
            curl_kv[cert_pass_flag]="--pass"
            curl_kv[cert_pass_value]="${CURL_KEY_PASSPHRASE}"
        fi
    fi
    if [ -n "$CURL_KEY" ]; then
        curl_kv[key_flag]="--key"
        curl_kv[key_value]="${CURL_KEY}"
        if [ -n "$CURL_KEY_PASSPHRASE" ]; then
            curl_kv[key_pass_flag]="--pass"
            curl_kv[key_pass_value]="${CURL_KEY_PASSPHRASE}"
        fi
    fi

    # Extra user-provided options (split on whitespace safely)
    if [ -n "$CURL_EXTRA_OPTS" ]; then
        read -r -a _extra_opts <<<"$CURL_EXTRA_OPTS" 2>/dev/null
        curl_opts+=("${_extra_opts[@]}")
        unset "_extra_opts"
    fi

    # ------------------------------------------------------------
    # Headers conversion (indexed or associative array by name)
    # ------------------------------------------------------------
    if Bisu::array_is_available "$headers_array_name"; then
        # Associative: iterate original keys and transform to Title-Case hyphen-separated header names
        local orig_key header_name parts p first rest header_val joined
        for orig_key in "${!headers_array_name[@]}"; do
            header_name="${orig_key//_/-}"
            IFS='-' read -ra parts <<<"$header_name"
            joined=""
            for p in "${parts[@]}"; do
                if [ -n "$p" ]; then
                    first="${p:0:1}"
                    rest="${p:1}"
                    joined+="${first^^}${rest,,}-"
                fi
            done
            header_name="${joined%-}"
            header_val="${headers_array_name[$orig_key]}"
            curl_opts+=("-H" "${header_name}: ${header_val}")
        done
    fi

    # ----------------------------------------------------------------
    # Flatten curl_kv to curl_opts in original, deterministic order
    # ----------------------------------------------------------------
    [ -n "${curl_kv[silence_flag]}" ] && curl_opts+=("${curl_kv[silence_flag]}")
    [ -n "${curl_kv[location_flag]}" ] && curl_opts+=("${curl_kv[location_flag]}")
    if [ -n "${curl_kv[connect_timeout_flag]}" ]; then
        curl_opts+=("${curl_kv[connect_timeout_flag]}" "${curl_kv[connect_timeout_value]}")
    fi
    if [ -n "${curl_kv[retry_flag]}" ]; then
        curl_opts+=("${curl_kv[retry_flag]}" "${curl_kv[retry_value]}" "${curl_kv[retry_delay_flag]}" "${curl_kv[retry_delay_value]}"
            "${curl_kv[retry_connrefused_flag]}" "${curl_kv[retry_max_time_flag]}" "${curl_kv[retry_max_time_value]}")
    fi
    if [ -n "${curl_kv[write_out_flag]}" ]; then
        curl_opts+=("${curl_kv[write_out_flag]}" "${curl_kv[write_out_value]}")
    fi
    [ -n "${curl_kv[head_flag]}" ] && curl_opts+=("${curl_kv[head_flag]}")
    if [ -n "${curl_kv[output_flag]}" ]; then
        curl_opts+=("${curl_kv[output_flag]}" "${curl_kv[output_value]}")
    fi
    if [ -n "${curl_kv[resume_flag]}" ]; then
        curl_opts+=("${curl_kv[resume_flag]}" "${curl_kv[resume_value]}")
    fi
    if [ -n "${curl_kv[method_flag]}" ]; then
        curl_opts+=("${curl_kv[method_flag]}" "${curl_kv[method_value]}")
    fi
    if [ -n "${curl_kv[data_flag]}" ]; then
        curl_opts+=("${curl_kv[data_flag]}" "${curl_kv[data_value]}")
    fi
    if [ -n "${curl_kv[auth_flag]}" ]; then
        curl_opts+=("${curl_kv[auth_flag]}" "${curl_kv[auth_value]}")
    fi
    if [ -n "${curl_kv[cert_flag]}" ]; then
        curl_opts+=("${curl_kv[cert_flag]}" "${curl_kv[cert_value]}")
        [ -n "${curl_kv[cert_pass_flag]}" ] && curl_opts+=("${curl_kv[cert_pass_flag]}" "${curl_kv[cert_pass_value]}")
    fi
    if [ -n "${curl_kv[key_flag]}" ]; then
        curl_opts+=("${curl_kv[key_flag]}" "${curl_kv[key_value]}")
        [ -n "${curl_kv[key_pass_flag]}" ] && curl_opts+=("${curl_kv[key_pass_flag]}" "${curl_kv[key_pass_value]}")
    fi

    # -------------------------------------
    # Execute curl & capture response_code
    # -------------------------------------
    response_code="$(curl "${curl_opts[@]}" -- "$url" 2>/dev/null)"
    curl_exit=$?
    response_code=$(Bisu::trim "$response_code")
    local raw_status_code="$response_code"

    case "$scheme" in
    http | https)
        # HTTP/HTTPS: treat 2xx/3xx as success -> 200; 4xx/5xx or curl failure -> 0
        if [ "$curl_exit" -eq 0 ] && [ "$response_code" -ge 200 ] && [ "$response_code" -lt 400 ]; then
            response_code=200
        fi
        ;;
    ftp)
        # FTP: any successful curl call is normalized to 200
        if [ "$curl_exit" -eq 0 ]; then
            response_code=200
        fi
        ;;
    sftp)
        # SFTP: success -> 200, failure -> 0
        if [ "$curl_exit" -eq 0 ]; then
            response_code=200
        fi
        ;;
    *)
        # Other schemes: default to SFTP behavior
        if [ "$curl_exit" -eq 0 ]; then
            response_code=200
        fi
        ;;
    esac

    if [[ "$response_code" == "000" ]]; then
        response_code=5005
    fi

    if [[ "$response_code" != 200 ]]; then
        [[ "$CURL_USE_RAW_STATUS_CODE" == "true" ]] && printf '%s\n' "$raw_status_code" || printf '%s\n' "$response_code"
        return 1
    fi

    [[ "$CURL_USE_RAW_STATUS_CODE" == "true" ]] && printf '%s\n' "$raw_status_code" || printf '%s\n' "$response_code"
    return 0
}

# Method: Bisu::nanoid v2
# Generate a secure, URL-friendly nanoID-like string matching strict nanoID standards.
# Usage: Bisu::nanoid [length] [case_mode: lowercase|uppercase|mixed]
# Defaults: length=21, case_mode=mixed
Bisu::nanoid() {
    local LC_ALL=C length case_mode alphabet alpha_len result i=0
    local threshold byte byte_val idx num_attempts=0 max_attempts=100

    length=${1:-21}
    length=$(Bisu::trim "$length")
    Bisu::is_posi_int "$length" || length=21

    case_mode=${2:-mixed}
    case_mode=$(Bisu::trim "$case_mode")
    Bisu::in_array "$case_mode" "lowercase" "uppercase" "mixed" || case_mode=mixed

    case $case_mode in
    lowercase)
        alphabet='abcdefghijklmnopqrstuvwxyz'
        ;;
    uppercase)
        alphabet='ABCDEFGHIJKLMNOPQRSTUVWXYZ'
        ;;
    mixed)
        alphabet='0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_-'
        ;;
    esac

    alpha_len=${#alphabet}
    [ "$alpha_len" -gt 0 ] || return 1

    threshold=$(((256 / alpha_len) * alpha_len))

    exec 3</dev/urandom || return 1

    while [ "$i" -lt "$length" ]; do
        IFS= read -r -N 1 -u 3 byte || {
            exec 3<&-
            printf ''
            return 1
        }

        [ -n "$byte" ] || continue

        printf -v byte_val '%d' "'$byte" || {
            exec 3<&-
            printf ''
            return 1
        }

        [ "$byte_val" -lt "$threshold" ] || continue

        idx=$((byte_val % alpha_len))
        result="${result}${alphabet:idx:1}"
        i=$((i + 1))

        num_attempts=$((num_attempts + 1))
        if [ "$num_attempts" -gt $((max_attempts * length)) ]; then
            exec 3<&-
            printf ''
            return 1
        fi
    done

    exec 3<&-
    printf '%s\n' "$result"
    return 0
}

# Method: Bisu::uuidv4 v2
# Generate a secure random UUIDv4 (128 bits)
Bisu::uuidv4() {
    local i byte hex uuid
    local -a b

    uuid=${BISU_UUIDV4-}
    [ -n "$uuid" ] && {
        printf '%s' "$uuid"
        return 0
    }

    exec 3</dev/urandom || return 1

    for i in 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15; do
        IFS= read -r -n1 -u3 byte || {
            exec 3<&-
            return 1
        }
        printf -v b[i] '%d' "'$byte"
    done

    exec 3<&-

    # UUIDv4 version (byte 6 high nibble = 4)
    b[6]=$(((b[6] & 0x0f) | 0x40))

    # UUID variant (byte 8 = 10xx)
    b[8]=$(((b[8] & 0x3f) | 0x80))

    uuid=""

    for i in 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15; do
        printf -v hex '%02x' "${b[i]}"
        uuid="${uuid}${hex}"
    done

    [ -n "$uuid" ] || return 1

    BISU_UUIDV4="$uuid"
    printf '%s' "$uuid"
    return 0
}

# Method: Bisu::str2hex v2
# Function to convert string to hex
Bisu::str2hex() {
    local LC_ALL=C input_string having_space result="" i c hex space=""

    input_string="${1-}"
    having_space="$(Bisu::trim "${2-}")"
    Bisu::normalize_bool "having_space" 1

    [ "$having_space" = "true" ] && space=' '

    for ((i = 0; i < ${#input_string}; i++)); do
        c=${input_string:i:1}
        printf -v hex '%02x' "'$c" || return 1
        result+="$hex"
        [ -n "$space" ] && result+="$space"
    done

    [ -n "$space" ] && result=${result%"$space"}

    printf '%s' "$result"
    return 0
}

# Method: Bisu::hex2str v2
# Function to convert hex to string
Bisu::hex2str() {
    local hex_string len i pair
    hex_string=$(Bisu::str_replace " " "" "$1")

    [ -n "$hex_string" ] || {
        printf ''
        return 0
    }

    [[ $hex_string =~ ^([0-9a-f]{2})+$ ]] || return 1

    len=${#hex_string}
    for ((i = 0; i < len; i += 2)); do
        pair=${hex_string:i:2}
        printf '%b' "\\x$pair"
    done

    return 0
}

# Encode a string to Base10
# Concatenated 3-digit zero-padded ASCII decimals.
# Usage: Bisu::base10_encode "string" -> "DDD...DDD"
Bisu::base10_encode() {
    local input result="" char ascii
    input=$(Bisu::trim "$1")
    [ -n "$input" ] || {
        printf ''
        return 1
    }

    # Read one character at a time and emit 3-digit decimal (000-255)
    while IFS= read -r -n1 char; do
        ascii=$(LC_ALL=C printf '%03d' "'$char")
        result+="$ascii"
    done <<<"$input"

    printf '%s' "$result"
    return 0
}

# Decode from Base10 to the original string.
# Accepts concatenated 3-digit blocks or tokens separated by non-digits.
# Usage: Bisu::base10_decode "DDD...DDD"  OR  Bisu::base10_decode "DDD SEP DDD SEP ..."
Bisu::base10_decode() {
    local input result="" ascii_value ascii_dec char len i token processed=0

    input=$(Bisu::trim "$1")
    [ -n "$input" ] || {
        printf ''
        return 1
    }

    # If there is any non-digit, parse tokens (1-3 digits) using pure-bash regex (no external tools)
    if [[ "$input" =~ [^0-9] ]]; then
        while [[ $input =~ ^[^0-9]*([0-9]{1,3})(.*)$ ]]; do
            token=${BASH_REMATCH[1]}
            input=${BASH_REMATCH[2]}
            # Force decimal interpretation, reject invalid numeric forms
            ascii_dec=$((10#$token))
            ((ascii_dec >= 0 && ascii_dec <= 255)) || {
                printf ''
                return 1
            }
            # ignore NUL token '000'
            if ((ascii_dec != 0)); then
                char=$(printf '%b' "\\$(LC_ALL=C printf '%03o' "$ascii_dec")")
                result+="$char"
            fi
            processed=1
        done
        # if no numeric tokens were found, treat as invalid input
        ((processed == 1)) || {
            printf ''
            return 1
        }
    else
        # Pure digits: must be multiple of 3 (fixed-width 3-digit blocks)
        len=${#input}
        ((len % 3 == 0)) || {
            printf ''
            return 1
        }

        for ((i = 0; i < len; i += 3)); do
            ascii_value=${input:i:3}
            ascii_dec=$((10#$ascii_value))
            ((ascii_dec >= 0 && ascii_dec <= 255)) || {
                printf ''
                return 1
            }
            # ignore NUL token '000'
            if ((ascii_dec != 0)); then
                char=$(printf '%b' "\\$(LC_ALL=C printf '%03o' "$ascii_dec")")
                result+="$char"
            fi
        done
    fi

    printf '%s' "$result"
    return 0
}

# Bisu::base26_encode "string" -> base26 text (2 letters per byte)
Bisu::base26_encode() {
    local input result char ascii high low alphabet base
    input=$(Bisu::trim "$1")
    [ -n "$input" ] || {
        printf ''
        return 1
    }

    alphabet='ABCDEFGHIJKLMNOPQRSTUVWXYZ'
    base=26

    while IFS= read -r -n1 char; do
        ascii=$(LC_ALL=C printf '%d' "'$char")
        high=$((ascii / base))
        low=$((ascii % base))
        result+="${alphabet:high:1}${alphabet:low:1}"
    done <<<"$input"

    printf '%s' "$result"
    return 0
}

# Bisu::base26_decode "text" -> original bytes (ignores byte==0)
# Accepts A-Z sequences or tokenized input with separators.
Bisu::base26_decode() {
    local input result token len c0 c1 v0 v1 byte processed=0 i base ord
    input=$(Bisu::trim "$1")
    [ -n "$input" ] || {
        printf ''
        return 1
    }

    input=${input^^}
    base=26

    if [[ "$input" =~ [^A-Z] ]]; then
        while [[ $input =~ ^[^A-Z]*([A-Z]{1,2})(.*)$ ]]; do
            token=${BASH_REMATCH[1]}
            input=${BASH_REMATCH[2]}
            len=${#token}
            if ((len == 1)); then
                c0=${token:0:1}
                ord=$(LC_ALL=C printf '%d' "'$c0")
                v0=$((ord - 65))
                byte=$v0
            else
                c0=${token:0:1}
                c1=${token:1:1}
                ord=$(LC_ALL=C printf '%d' "'$c0")
                v0=$((ord - 65))
                ord=$(LC_ALL=C printf '%d' "'$c1")
                v1=$((ord - 65))
                byte=$((v0 * base + v1))
            fi
            ((v0 >= 0 && v0 < base)) || {
                printf ''
                return 1
            }
            if ((len == 2)); then ((v1 >= 0 && v1 < base)) || {
                printf ''
                return 1
            }; fi
            ((byte >= 0 && byte <= 255)) || {
                printf ''
                return 1
            }
            if ((byte != 0)); then result+=$(printf '%b' "\\$(LC_ALL=C printf '%03o' "$byte")"); fi
            processed=1
        done
        ((processed == 1)) || {
            printf ''
            return 1
        }
    else
        len=${#input}
        ((len % 2 == 0)) || {
            printf ''
            return 1
        }
        for ((i = 0; i < len; i += 2)); do
            c0=${input:i:1}
            c1=${input:i+1:1}
            ord=$(LC_ALL=C printf '%d' "'$c0")
            v0=$((ord - 65))
            ord=$(LC_ALL=C printf '%d' "'$c1")
            v1=$((ord - 65))
            ((v0 >= 0 && v0 < base && v1 >= 0 && v1 < base)) || {
                printf ''
                return 1
            }
            byte=$((v0 * base + v1))
            ((byte >= 0 && byte <= 255)) || {
                printf ''
                return 1
            }
            if ((byte != 0)); then result+=$(printf '%b' "\\$(LC_ALL=C printf '%03o' "$byte")"); fi
        done
    fi

    printf '%s' "$result"
    return 0
}

# Bisu::base36_encode "string" -> base36 text (2 chars per byte)
Bisu::base36_encode() {
    local input result char ascii high low alphabet base
    input=$(Bisu::trim "$1")
    [ -n "$input" ] || {
        printf ''
        return 1
    }

    alphabet='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ'
    base=36

    # per-byte processing (fast, pure bash)
    while IFS= read -r -n1 char; do
        ascii=$(LC_ALL=C printf '%d' "'$char")
        high=$((ascii / base))
        low=$((ascii % base))
        result+="${alphabet:high:1}${alphabet:low:1}"
    done <<<"$input"

    printf '%s' "$result"
    return 0
}

# Bisu::base36_decode "text" -> original bytes (ignores byte==0)
# Accepts either pure concatenated chars (even length) or tokenized input with separators.
Bisu::base36_decode() {
    local input result token len c0 c1 v0 v1 byte processed=0 i base
    input=$(Bisu::trim "$1")
    [ -n "$input" ] || {
        printf ''
        return 1
    }

    # normalize case so 'a'..'z' accepted as 'A'..'Z'
    input=${input^^}
    base=36

    # tokenized input (contains separators / other chars)
    if [[ "$input" =~ [^0-9A-Z] ]]; then
        while [[ $input =~ ^[^0-9A-Z]*([0-9A-Z]{1,2})(.*)$ ]]; do
            token=${BASH_REMATCH[1]}
            input=${BASH_REMATCH[2]}
            len=${#token}
            if ((len == 1)); then
                c0=${token:0:1}
                if [[ "$c0" =~ [0-9] ]]; then v0=$((c0)); else v0=$(($(LC_ALL=C printf '%d' "'$c0") - 55)); fi
                byte=$v0
            else
                c0=${token:0:1}
                c1=${token:1:1}
                if [[ "$c0" =~ [0-9] ]]; then v0=$((c0)); else v0=$(($(LC_ALL=C printf '%d' "'$c0") - 55)); fi
                if [[ "$c1" =~ [0-9] ]]; then v1=$((c1)); else v1=$(($(LC_ALL=C printf '%d' "'$c1") - 55)); fi
                byte=$((v0 * base + v1))
            fi
            ((byte >= 0 && byte <= 255)) || {
                printf ''
                return 1
            }
            # ignore NUL for portability (keeps behavior aligned with original)
            if ((byte != 0)); then
                result+=$(printf '%b' "\\$(LC_ALL=C printf '%03o' "$byte")")
            fi
            processed=1
        done
        ((processed == 1)) || {
            printf ''
            return 1
        }
    else
        # pure allowed-chars path must be even length (2 chars per byte)
        len=${#input}
        ((len % 2 == 0)) || {
            printf ''
            return 1
        }
        for ((i = 0; i < len; i += 2)); do
            c0=${input:i:1}
            c1=${input:i+1:1}
            if [[ "$c0" =~ [0-9] ]]; then v0=$((c0)); else v0=$(($(LC_ALL=C printf '%d' "'$c0") - 55)); fi
            if [[ "$c1" =~ [0-9] ]]; then v1=$((c1)); else v1=$(($(LC_ALL=C printf '%d' "'$c1") - 55)); fi
            byte=$((v0 * base + v1))
            ((byte >= 0 && byte <= 255)) || {
                printf ''
                return 1
            }
            if ((byte != 0)); then
                result+=$(printf '%b' "\\$(LC_ALL=C printf '%03o' "$byte")")
            fi
        done
    fi

    printf '%s' "$result"
    return 0
}

# Bisu::base62_encode "string" -> base62 text (2 chars per byte)
Bisu::base62_encode() {
    local input result char ascii high low alphabet base
    input=$(Bisu::trim "$1")
    [ -n "$input" ] || {
        printf ''
        return 1
    }

    alphabet='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz'
    base=62

    while IFS= read -r -n1 char; do
        ascii=$(LC_ALL=C printf '%d' "'$char")
        high=$((ascii / base))
        low=$((ascii % base))
        result+="${alphabet:high:1}${alphabet:low:1}"
    done <<<"$input"

    printf '%s' "$result"
    return 0
}

# Bisu::base62_decode "text" -> original bytes (ignores byte==0)
# Accepts 0-9A-Za-z sequences or tokenized input with separators.
Bisu::base62_decode() {
    local input result token len c0 c1 v0 v1 byte processed=0 i base ord
    input=$(Bisu::trim "$1")
    [ -n "$input" ] || {
        printf ''
        return 1
    }
    base=62

    if [[ "$input" =~ [^0-9A-Za-z] ]]; then
        while [[ $input =~ ^[^0-9A-Za-z]*([0-9A-Za-z]{1,2})(.*)$ ]]; do
            token=${BASH_REMATCH[1]}
            input=${BASH_REMATCH[2]}
            len=${#token}
            if ((len == 1)); then
                c0=${token:0:1}
                if [[ "$c0" =~ [0-9] ]]; then
                    v0=$((c0))
                else
                    ord=$(LC_ALL=C printf '%d' "'$c0")
                    if ((ord >= 65 && ord <= 90)); then
                        v0=$((ord - 55))
                    elif ((ord >= 97 && ord <= 122)); then
                        v0=$((ord - 61))
                    else
                        printf ''
                        return 1
                    fi
                fi
                byte=$v0
            else
                c0=${token:0:1}
                c1=${token:1:1}
                if [[ "$c0" =~ [0-9] ]]; then
                    v0=$((c0))
                else
                    ord=$(LC_ALL=C printf '%d' "'$c0")
                    if ((ord >= 65 && ord <= 90)); then
                        v0=$((ord - 55))
                    elif ((ord >= 97 && ord <= 122)); then
                        v0=$((ord - 61))
                    else
                        printf ''
                        return 1
                    fi
                fi
                if [[ "$c1" =~ [0-9] ]]; then
                    v1=$((c1))
                else
                    ord=$(LC_ALL=C printf '%d' "'$c1")
                    if ((ord >= 65 && ord <= 90)); then
                        v1=$((ord - 55))
                    elif ((ord >= 97 && ord <= 122)); then
                        v1=$((ord - 61))
                    else
                        printf ''
                        return 1
                    fi
                fi
                byte=$((v0 * base + v1))
            fi
            ((byte >= 0 && byte <= 255)) || {
                printf ''
                return 1
            }
            if ((byte != 0)); then
                result+=$(printf '%b' "\\$(LC_ALL=C printf '%03o' "$byte")")
            fi
            processed=1
        done
        ((processed == 1)) || {
            printf ''
            return 1
        }
    else
        len=${#input}
        ((len % 2 == 0)) || {
            printf ''
            return 1
        }
        for ((i = 0; i < len; i += 2)); do
            c0=${input:i:1}
            c1=${input:i+1:1}
            if [[ "$c0" =~ [0-9] ]]; then
                v0=$((c0))
            else
                ord=$(LC_ALL=C printf '%d' "'$c0")
                if ((ord >= 65 && ord <= 90)); then
                    v0=$((ord - 55))
                elif ((ord >= 97 && ord <= 122)); then
                    v0=$((ord - 61))
                else
                    printf ''
                    return 1
                fi
            fi
            if [[ "$c1" =~ [0-9] ]]; then
                v1=$((c1))
            else
                ord=$(LC_ALL=C printf '%d' "'$c1")
                if ((ord >= 65 && ord <= 90)); then
                    v1=$((ord - 55))
                elif ((ord >= 97 && ord <= 122)); then
                    v1=$((ord - 61))
                else
                    printf ''
                    return 1
                fi
            fi
            byte=$((v0 * base + v1))
            ((byte >= 0 && byte <= 255)) || {
                printf ''
                return 1
            }
            if ((byte != 0)); then
                result+=$(printf '%b' "\\$(LC_ALL=C printf '%03o' "$byte")")
            fi
        done
    fi

    printf '%s' "$result"
    return 0
}

# Encode a string to Base64
Bisu::base64_encode() {
    local input=$(Bisu::trim "$1")
    [ -n "$input" ] || {
        printf ''
        return 1
    }
    printf '%s' "$input" | base64 || {
        printf ''
        return 1
    }
    return 0
}

# Decode from base64 to original string
Bisu::base64_decode() {
    local input=$(Bisu::trim "$1")
    [ -n "$input" ] || {
        printf ''
        return 1
    }
    printf '%s' "$input" | base64 --decode || {
        printf ''
        return 1
    }
    return 0
}

# Truly random string with zero bias and no structural patterns
Bisu::random_string() {
    local length byte alphabet result idx max alpha_len
    length=$(Bisu::trim "${1:-21}")
    Bisu::is_posi_int "$length" || {
        printf ""
        return 1
    }
    type=$(Bisu::trim "${2:-base62}")

    # Alphabet selection
    case "$type" in
    base10) alphabet='0123456789' ;;
    base26) alphabet='ABCDEFGHIJKLMNOPQRSTUVWXYZ' ;;
    base36) alphabet='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ' ;;
    base62) alphabet='0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ' ;;
    base64) alphabet='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/' ;;
    *)
        printf ""
        return 1
        ;;
    esac

    alpha_len=${#alphabet}
    max=$((256 / alpha_len * alpha_len)) # rejection sampling

    result=""
    while ((${#result} < length)); do
        # read 1 byte from /dev/urandom
        IFS= read -r -N1 byte </dev/urandom || {
            printf ""
            return 1
        }
        # convert to numeric
        byte=$(printf '%d' "'$byte")
        ((byte < max)) || continue # rejection if out of range
        idx=$((byte % alpha_len))
        result+=${alphabet:idx:1}
    done

    printf '%s' "$result"
    return 0
}

# To generate a random number
# Usage: Bisu::random_number <length>
Bisu::random_number() {
    local length
    length=$(Bisu::trim "${1:-6}")
    Bisu::is_posi_int "$length" || {
        printf ""
        return 1
    }

    local legality_ensured
    legality_ensured=$(Bisu::trim "$2")
    Bisu::in_array "$legality_ensured" "true" "false" || legality_ensured="false"

    local number
    number=$(Bisu::random_string "$length" "base10")
    if [[ "$legality_ensured" == "true" && "$number" == 0* ]]; then
        local first_non_zero
        first_non_zero=$(((RANDOM % 9) + 1))
        number="${first_non_zero}${number:1}"
    fi

    printf '%s' "$number"
    return 0
}

# Function to check existence of external commands
Bisu::check_commands_list() {
    local invalid_commands_count=0
    local invalid_commands=""

    Bisu::is_array "BISU_REQUIRED_EXTERNAL_COMMANDS" || Bisu::error_exit "Invalid array of BISU_REQUIRED_EXTERNAL_COMMANDS."

    invalid_commands=($(Bisu::command_exists_async "${BISU_REQUIRED_EXTERNAL_COMMANDS[@]}"))
    invalid_commands_count=$(Bisu::array_count "invalid_commands")
    invalid_commands=$(printf '%s, ' "${invalid_commands[@]}")
    # Report the invalid commandString if any
    if [ $invalid_commands_count -gt 0 ]; then
        Bisu::error_exit "Missing $invalid_commands_count command(s): $invalid_commands"
    fi
}

# Method: Bisu::hanging_process
# Return: process status value
Bisu::hanging_process() {
    local pid=$(Bisu::trim "$1")
    Bisu::is_posi_int "$pid" || {
        return 1
    }

    wait "$pid" >/dev/null 2>&1
    local status=$?
    Bisu::is_nn_int "$status" || {
        return 1
    }

    [[ "$status" == 0 ]] || return 1
    Bisu::quit 0 "$pid" || return 1
    return 0
}

# Function to clean files when exit
Bisu::exit_with_commands() {
    if ! Bisu::is_array "BISU_EXIT_WITH_COMMANDS"; then
        Bisu::error_exit "Invalid array name 'BISU_EXIT_WITH_COMMANDS' provided."
    fi

    local util_name=$(Bisu::current_util_name)
    Bisu::log_msg "🕒 ${util_name}: Cleaning up..." "true"
    for val in "${BISU_EXIT_WITH_COMMANDS[@]}"; do
        val=$(Bisu::trim "$val")
        if [ -z "$val" ]; then
            continue
        fi
        {
            eval "$val" | tee -a -- "$(Bisu::current_log_file)" &
            disown %+ >/dev/null 2>&1
        } &
        >/dev/null 2>&1
        disown %+ >/dev/null 2>&1
    done

    Bisu::log_msg "⌛️ ${util_name}: Quitting..." "true"
    Bisu::quit
}

# Function for atomic mutex lock fast check
Bisu::atomic_mutex_lock() {
    local atomic_mutex_lock=$(Bisu::trim "$BISU_USE_AML_LOCK")
    if Bisu::in_array "$BISU_CU_ACTION" $(printf '%s ' "${BISU_ACTIONS_RO[@]}"); then
        atomic_mutex_lock="false"
    fi
    Bisu::in_array "$atomic_mutex_lock" "true" "false" || atomic_mutex_lock="false"
    [[ "$atomic_mutex_lock" == "true" ]] || return 1
    return 0
}

# set lock flag
Bisu::set_lock_flag() {
    [ "$BISU_LOCK_HELD" -eq 1 ] || BISU_LOCK_HELD=1
    return 0
}

# unset lock flag
Bisu::unset_lock_flag() {
    [ "$BISU_LOCK_HELD" -eq 0 ] || BISU_LOCK_HELD=0
    return 0
}

# check lock flag
Bisu::lock_flag_is_set() {
    [ "$BISU_LOCK_HELD" -eq 1 ] && return 0
    Bisu::test_path_attrs "$(Bisu::current_lock_file)" "fr" && return 0
    return 1
}

# set BISU start flag
Bisu::set_start_flag() {
    [ "$BISU_START_FLAG" -eq 1 ] || BISU_START_FLAG=1
    return 0
}

# check BISU start flag
Bisu::start_flag_is_set() {
    [ "$BISU_START_FLAG" -eq 1 ] || return 1
    return 0
}

# keep referencing lock file
Bisu::referencing_lock() {
    (coproc BISU_LOCK_FILE {
        tail -f /dev/null 1>&2
    }) &
}

# ──────────────────────────────────────────────────────────────
# Robust singleton flock set – works everywhere
# ──────────────────────────────────────────────────────────────
Bisu::acquire_lock() {
    local lock_file=$(Bisu::current_lock_file)
    [ -n "$lock_file" ] || Bisu::error_exit "Failed to acquire 🔒 lock(1)"
    Bisu::lock_flag_is_set && Bisu::error_exit "An instance is locking at: $lock_file" 1 "🔒"

    exec 200>"$lock_file" 2>/dev/null && Bisu::set_lock_flag
    if Bisu::lock_flag_is_set; then
        Bisu::referencing_lock
    else
        Bisu::saferm "$lock_file"
        Bisu::error_exit "Failed to acquire 🔒 lock(2)"
    fi

    echo "$BISU_CU_PID" >&200
    return 0
}

# ──────────────────────────────────────────────────────────────
# Robust singleton flock clean – works everywhere
# ──────────────────────────────────────────────────────────────
Bisu::release_lock() {
    Bisu::lock_flag_is_set || return 0
    local lock_file=$(Bisu::current_lock_file)
    # Unlock + close fd 200, this automatically removes the kernel lock
    flock -u 200 2>/dev/null && {
        exec 200>&- && Bisu::saferm "$lock_file" || {
            Bisu::error_log "Failed to remove lock file: ${lock_file}"
            return 1
        }
    }

    Bisu::log_msg "✅ Released 🔒 lock_file: ${lock_file}" "true"
    return 0
}

# Method: Bisu::set_title
# Purpose: Sets the terminal title safely and robustly
# Arguments: $1 - Title string
# Returns: 0 on success, 1 on invalid input, 2 on unsupported terminal
Bisu::set_title() {
    local title=$(Bisu::trim "$1")

    [ -n "$title" ] || return 1
    # Replace any non-alphanumeric character check and clean

    title=$(printf '%s\n' "$title" | awk '!/[^a-zA-Z0-9\-\(\)\#\@ ]/ { print $0 }' 2>/dev/null) || return 1
    # Set terminal title (in a POSIX-compliant way)
    exec 3>/dev/tty || return 1
    printf '\033]2;%s\007' "$title" >&3 2>/dev/null

    return 0
}

# Function to revert the terminal title
Bisu::revert_title() {
    Bisu::set_title "$BISU_DEFAULT_TITLE"
    return 0
}

# Add new element to pending to load script list, param 1 as the to load script file
Bisu::import_script() {
    local script=$(Bisu::trim "$1")
    Bisu::is_file "$script" || {
        Bisu::error_log "Failed to import script: $script"
        return 1
    }
    source "$script" 2>/dev/null || {
        Bisu::error_log "Failed to import script: $script"
        return 1
    }
    return 0
}

# Automatically import required scripts
Bisu::load_required_scripts() {
    Bisu::is_array "BISU_REQUIRED_SCRIPTS" || {
        Bisu::error_log "Invalid BISU_REQUIRED_SCRIPTS array." "⚠️"
        return 1
    }

    for script in "${BISU_REQUIRED_SCRIPTS[@]}"; do
        Bisu::import_script "$script"
    done

    return 0
}

# Execute a command when Bisu::quit
Bisu::exec_when_quit() {
    local command=$(Bisu::trim "$1")
    Bisu::array_unique_push "BISU_EXIT_WITH_COMMANDS" "$command" || {
        return 1
    }
    return 0
}

# verify bisu's sig
Bisu::verify_sig() {
    Bisu::normalize_bool "BISU_VERIFY_SIG" 0
    [[ "$BISU_VERIFY_SIG" == "true" ]] && {
        local sig_status=$(Bisu::verify_sig_file "$(Bisu::bisu_file_path).asc" "$(Bisu::bisu_file_path)")
        sig_status=$(Bisu::strtoupper "$sig_status")
        Bisu::string_starts_with "$sig_status" "ERR_" && {
            Bisu::error_exit "Invalid bisu signature, signature specific error: ${sig_status}"
        }
    }
}

# verify utility's sig
Bisu::cu_verify_sig() {
    Bisu::normalize_bool "BISU_CU_VERIFY_SIG" 0
    [[ "$BISU_CU_VERIFY_SIG" == "true" ]] && {
        local sig_status=$(Bisu::verify_sig_file "$(Bisu::current_file_path).asc" "$(Bisu::current_file_path)")
        sig_status=$(Bisu::strtoupper "$sig_status")
        Bisu::string_starts_with "$sig_status" "ERR_" && {
            Bisu::error_exit "Invalid utility signature, signature specific error: ${sig_status}"
        }
    }
}

# Register the current command
Bisu::register_current_command() {
    local current_args=$(Bisu::current_args)
    BISU_UNIX_USERNAME=$(id -un 2>/dev/null || echo "unknown")
    BISU_UNIX_HOSTNAME=$(hostname 2>/dev/null || echo "unknown")
    BISU_CU_COMMAND="$BISU_CU_FILE_PATH $current_args"
    [ -n "$BISU_CU_FILE_NAME" ] && {
        BISU_USER_CONF_DIR="${HOME}/.local/config/${BISU_CU_FILE_NAME}"
    }
    [ -n "$BISU_CU_TARGET_DIR" ] && Bisu::is_dir "$BISU_CU_TARGET_DIR" || {
        BISU_CU_TARGET_DIR=$(Bisu::target_dir)
    }

    # normalization of arrays allowed to manually modify them
    Bisu::array_is_available "BISU_CU_REQUIRED_COMMANDS" &&
        Bisu::indexed_array_merge "BISU_REQUIRED_EXTERNAL_COMMANDS" "BISU_CU_REQUIRED_COMMANDS" "BISU_REQUIRED_EXTERNAL_COMMANDS" &&
        Bisu::array_unique "BISU_REQUIRED_EXTERNAL_COMMANDS"
    Bisu::array_is_available "BISU_CU_REQUIRED_SCRIPTS" &&
        Bisu::indexed_array_merge "BISU_REQUIRED_SCRIPTS" "BISU_CU_REQUIRED_SCRIPTS" "BISU_REQUIRED_SCRIPTS" &&
        Bisu::array_unique "BISU_REQUIRED_SCRIPTS"
    Bisu::array_is_available "BISU_CU_ACTIONS_RO" &&
        Bisu::indexed_array_merge "BISU_ACTIONS_RO" "BISU_CU_ACTIONS_RO" "BISU_ACTIONS_RO" &&
        Bisu::array_unique "BISU_ACTIONS_RO"
    Bisu::array_is_available "BISU_CU_AUTORUN_COMMANDS" &&
        Bisu::indexed_array_merge "BISU_AUTORUN" "BISU_CU_AUTORUN_COMMANDS" "BISU_AUTORUN" &&
        Bisu::array_unique "BISU_AUTORUN"
    Bisu::array_is_available "BISU_CU_EXIT_WITH_COMMANDS" &&
        Bisu::indexed_array_merge "BISU_EXIT_WITH_COMMANDS" "BISU_CU_EXIT_WITH_COMMANDS" "BISU_EXIT_WITH_COMMANDS" &&
        Bisu::array_unique "BISU_EXIT_WITH_COMMANDS"
}

# Parse command-line arguments into an associative storage backend.
# - Uses only `Bisu::array_set "$array" "$key" "$value"` to write values.
# - Uses `Bisu::array_get "$array" "$key"` to read existing values (to enforce repetition rules).
# - Writes into "$args_array_name" or "result" by default.
# - Emits values only (in insertion order) on stdout (one per line), then returns 0.
Bisu::extract_args() {
    local array_name=$(Bisu::trim "$1")
    Bisu::is_valid_var_name "$array_name" || return 1
    # Load args safely (no splitting on spaces)
    local -a args
    mapfile -t args < <(Bisu::current_args)

    local argc=${#args[@]}
    local i=0
    declare -A target=()

    # order_list records keys in the order they were first set (insertion order)
    local -a order_list=()
    local positional_index=1
    local GETARGS_OVERRIDE_FLAG="${GETARGS_OVERRIDE:-0}"
    local EMPTY_EXPR_literal="$BISU_EMPTY_EXPR" # the literal to use for booleans
    local stop_parsing=0

    # Internal function-like inline logic (kept inline as required):
    # - set_key_if_allowed KEY VALUE
    #     respects repetition rules and records insertion order.
    # Implementation uses only Bisu::array_get/Bisu::array_set for storage checks/sets.
    #
    # Because subfunctions are disallowed by the spec, implement logic inline via labels
    # (comments) where used.

    while [ $i -lt $argc ]; do
        local token="${args[$i]}"

        if [ "$stop_parsing" -eq 1 ]; then
            # All subsequent args are positional
            local key="$positional_index"
            Bisu::array_set "target" "$key" "$token"
            order_list+=("$key")
            positional_index=$((positional_index + 1))
            i=$((i + 1))
            continue
        fi

        # End-of-options marker (unless consumed as a KV value later)
        if [ "$token" = "--" ]; then
            # '--' alone stops option parsing
            stop_parsing=1
            i=$((i + 1))
            continue
        fi

        # Long options: start with '--' (including 3+ dashes which will be normalized)
        if [[ "$token" == --* ]]; then
            # Handle forms:
            #  --opt=value        -> opt="value"
            #  --opt value        -> opt="value" (if next doesn't start with '-')
            #  --opt key=value    -> opt="key=value"
            #  --opt              -> opt="$BISU_EMPTY_EXPR"
            local long_raw="$token"
            local val=""
            local keyraw=""
            if [[ "$long_raw" == *=* ]]; then
                # --opt=value  (split at first '=')
                keyraw="${long_raw%%=*}"
                val="${long_raw#*=}"
                # strip leading dashes from keyraw
                # remove ALL leading '-' (3+ dashes allowed)
                while [[ "$keyraw" == -* ]]; do keyraw="${keyraw#-}"; done
                # normalize internal '-' to '_'
                local key="${keyraw//-/_}"
                # explicit empty after '=' means user supplied empty -> store single space " "
                [ -z "$val" ] && val=" "

                # repetition check
                local existing
                existing="$(Bisu::array_get "target" "$key")"
                if [ -z "$existing" ] || [ "$GETARGS_OVERRIDE_FLAG" -eq 1 ]; then
                    Bisu::array_set "target" "$key" "$val"
                    # record order if first set
                    [ -z "$existing" ] && order_list+=("$key")
                fi
                i=$((i + 1))
                continue
            else
                # --opt (without '=')
                # keyraw is token without leading dashes
                keyraw="$long_raw"
                while [[ "$keyraw" == -* ]]; do keyraw="${keyraw#-}"; done
                local key="${keyraw//-/_}"

                # Lookahead to decide if it's a KV (next not starting with '-')
                local nextidx=$((i + 1))
                if [ $nextidx -lt $argc ]; then
                    local next="${args[$nextidx]}"
                    # If next is exactly '--' then spec says: if it's being used as the KV value,
                    # store it literally as the value. Otherwise, '--' alone stops option parsing.
                    if [[ "$next" = "--" ]]; then
                        # Treat it as a *value* for this option (per spec).
                        val="--"
                        # consume next arg as the value
                        i=$((i + 2))
                        local existing
                        existing="$(Bisu::array_get "target" "$key")"
                        if [ -z "$existing" ] || [ "$GETARGS_OVERRIDE_FLAG" -eq 1 ]; then
                            Bisu::array_set "target" "$key" "$val"
                            [ -z "$existing" ] && order_list+=("$key")
                        fi
                        continue
                    fi

                    # if next does not start with '-', bind it as the value (covers key=value literal too)
                    if [[ ! "$next" == -* ]]; then
                        val="$next"
                        i=$((i + 2))
                        local existing
                        existing="$(Bisu::array_get "target" "$key")"
                        if [ -z "$existing" ] || [ "$GETARGS_OVERRIDE_FLAG" -eq 1 ]; then
                            # explicit empty string binding (user wrote --opt "" ) would be an empty arg,
                            # but if val is empty we treat it as explicit empty: store single space " ".
                            [ -z "$val" ] && val=" "
                            Bisu::array_set "target" "$key" "$val"
                            [ -z "$existing" ] && order_list+=("$key")
                        fi
                        continue
                    fi
                fi

                # Otherwise, boolean flag
                val="$EMPTY_EXPR_literal"
                i=$((i + 1))
                local existing
                existing="$(Bisu::array_get "target" "$key")"
                if [ -z "$existing" ] || [ "$GETARGS_OVERRIDE_FLAG" -eq 1 ]; then
                    Bisu::array_set "target" "$key" "$val"
                    [ -z "$existing" ] && order_list+=("$key")
                fi
                continue
            fi
        fi

        # Short options: start with single '-' and not '--'
        if [[ "$token" == -* && "$token" != "-" ]]; then
            # Distinguish single-letter '-k' vs bundled '-abc' vs '-ovalue' (which is treated as bundling)
            # If token length == 2 (e.g., -k) then it may bind the next arg as a value (if next exists and does not start with '-')
            local token_len=${#token}
            if [ "$token_len" -eq 2 ]; then
                local ch="${token:1:1}"
                local key="$ch"
                # check lookahead for KV binding: -k value -> KV; only when -k is alone, not bundled
                local nextidx=$((i + 1))
                if [ $nextidx -lt $argc ]; then
                    local next="${args[$nextidx]}"
                    # if next is exactly '--', spec: '--' after KV option stored as literal value "--"
                    if [ "$next" = "--" ]; then
                        # treat as value "--"
                        local val="--"
                        i=$((i + 2))
                        local existing
                        existing="$(Bisu::array_get "target" "$key")"
                        if [ -z "$existing" ] || [ "$GETARGS_OVERRIDE_FLAG" -eq 1 ]; then
                            Bisu::array_set "target" "$key" "$val"
                            [ -z "$existing" ] && order_list+=("$key")
                        fi
                        continue
                    fi
                    # Bind next as value only if it does NOT start with '-'
                    if [[ ! "$next" == -* ]]; then
                        local val="$next"
                        i=$((i + 2))
                        local existing
                        existing="$(Bisu::array_get "target" "$key")"
                        if [ -z "$existing" ] || [ "$GETARGS_OVERRIDE_FLAG" -eq 1 ]; then
                            [ -z "$val" ] && val=" "
                            Bisu::array_set "target" "$key" "$val"
                            [ -z "$existing" ] && order_list+=("$key")
                        fi
                        continue
                    fi
                fi

                # Otherwise boolean
                local val="$EMPTY_EXPR_literal"
                i=$((i + 1))
                local existing
                existing="$(Bisu::array_get "target" "$key")"
                if [ -z "$existing" ] || [ "$GETARGS_OVERRIDE_FLAG" -eq 1 ]; then
                    Bisu::array_set "target" "$key" "$val"
                    [ -z "$existing" ] && order_list+=("$key")
                fi
                continue
            else
                # Bundled short options or -ovalue: treat every character after '-' as its own boolean.
                # Example: -abc -> a="$BISU_EMPTY_EXPR" b="$BISU_EMPTY_EXPR" c="$BISU_EMPTY_EXPR"
                # Example: -ovalue -> o="$BISU_EMPTY_EXPR" v="$BISU_EMPTY_EXPR" a="$BISU_EMPTY_EXPR"
                #                     l="$BISU_EMPTY_EXPR" u="$BISU_EMPTY_EXPR" e="$BISU_EMPTY_EXPR"
                local j=1
                while [ $j -lt $token_len ]; do
                    local ch="${token:$j:1}"
                    local key="$ch"
                    local val="$EMPTY_EXPR_literal"
                    local existing
                    existing="$(Bisu::array_get "target" "$key")"
                    if [ -z "$existing" ] || [ "$GETARGS_OVERRIDE_FLAG" -eq 1 ]; then
                        Bisu::array_set "target" "$key" "$val"
                        [ -z "$existing" ] && order_list+=("$key")
                    fi
                    j=$((j + 1))
                done
                i=$((i + 1))
                continue
            fi
        fi

        # Anything else is a positional argument
        {
            local key="$positional_index"
            Bisu::array_set "target" "$key" "$token"
            order_list+=("$key")
            positional_index=$((positional_index + 1))
            i=$((i + 1))
        }
    done

    local kv_str=$(Bisu::array_dump "target")
    Bisu::set "arr_ref" "${kv_str[@]}" || return 1
    # IMPORTANT: use -g so the declared associative array is global (visible outside function)
    eval "declare -gA ${array_name}=($arr_ref)" 2>/dev/null || return 1
    return 0
}

# define current action
Bisu::set_action() {
    local action=$(Bisu::trim "$1")
    BISU_CU_ACTION="$action"
    return 0
}

# Strict-safe adaptive function executor
Bisu::safe_callfunc() {
    (
        local fn_name=$(Bisu::trim "$1")
        Bisu::is_valid_func_name "$fn_name" || {
            printf '1'
            return 1
        }
        shift || {
            printf ''
            return 1
        }

        # Check function existence
        if Bisu::is_func "$fn_name"; then
            # Call function and capture exit
            eval "${fn_name} $(printf '%s ' "$@")" 2>/dev/null || {
                printf ''
                return 1
            }
        else
            printf ''
            return 1
        fi

        return 0
    )
}

# safe fork method
# return $pid
Bisu::safe_fork() {
    local phrase=$(Bisu::trim "$1")
    Bisu::string_to_array "$phrase" "phrase"
    Bisu::array_shift "phrase" "cmd"
    local args=$(Bisu::trim "$(printf '%s ' "${phrase[@]}")")
    phrase="$(printf '%s\n' "${cmd} ${args}")"

    Bisu::command_executable "$cmd" || return 1

    local async=$(Bisu::trim "$2")
    Bisu::in_array "$async" "true" "false" || async="true"

    local logging=$(Bisu::trim "$3")
    Bisu::in_array "$logging" "true" "false" || logging="true"

    local max_forks="$BISU_SAFE_FORK_LIMIT"
    Bisu::is_posi_int "$max_forks" || max_forks=16

    local processes_count=$(Bisu::processes_count "$phrase")
    if [ "$processes_count" -ge "$max_forks" ]; then
        printf ''
        exit
    fi

    if Bisu::is_func "$cmd"; then
        {
            if Bisu::debug_mode_on; then
                exec 0</dev/tty 1>/dev/tty 2>/dev/tty
            else
                exec 0</dev/tty 1>/dev/tty 2>/dev/null
            fi

            if [[ "$logging" == "true" ]]; then
                eval "$(printf '%s\n' "$phrase")" | tee -a -- "$(Bisu::current_log_file)" || {
                    printf ''
                    return 1
                }
            else
                eval "$(printf '%s\n' "$phrase")" || {
                    printf ''
                    return 1
                }
            fi
        } &
    elif Bisu::command_exists "$cmd"; then
        {
            if Bisu::debug_mode_on; then
                exec 0</dev/tty 1>/dev/tty 2>/dev/tty
            else
                exec 0</dev/tty 1>/dev/tty 2>/dev/null
            fi

            if [[ "$logging" == "true" ]]; then
                bash -c "$(printf '%s\n' "$phrase")" | tee -a -- "$(Bisu::current_log_file)" || {
                    printf ''
                    return 1
                }
            else
                bash -c "$(printf '%s\n' "$phrase")" || {
                    printf ''
                    return 1
                }
            fi
        } &
    fi
    local pid=$!
    Bisu::is_posi_int "$pid" || {
        printf ''
        return 1
    }
    disown "$pid"

    if [[ "$async" == "false" ]]; then
        wait "$pid"
        local status=$?
        [ "$status" -eq 0 ] || {
            printf ''
            return 1
        }
    fi

    printf '%s' "$pid"
    return 0
}

# Method: Bisu::continuous_exec
Bisu::continuous_exec() {
    local phrase=$(Bisu::trim "$1")
    local sleep_time=$(Bisu::trim "$2")
    local timeout=$(Bisu::trim "$3")
    local max_retries=$(Bisu::trim "$4")
    local op_name=$(Bisu::trim "$5")

    # while preparation
    Bisu::is_posi_numeric "$sleep_time" || sleep_time=3
    if [[ "$timeout" != "-1" ]] && ! Bisu::is_posi_int "$timeout"; then
        timeout=15
    fi
    if [[ "$max_retries" != "-1" ]] && ! Bisu::is_posi_int "$max_retries"; then
        max_retries=2
    fi

    local count=0
    local pid
    local status
    local now
    local elapsed
    local check_over_retry_needed="true"
    local over_retry="false"
    local result
    if [ "$timeout" -eq -1 ] && [ "$max_retries" -eq -1 ]; then
        check_over_retry_needed="false"
    fi
    # while start
    while [ 0 ]; do
        local start_time=$(date +%s)

        if [ "$count" -gt "$max_retries" ]; then
            over_retry="true"
            break
        fi

        if [ "$timeout" -gt -1 ]; then
            if [ "$timeout" -eq 0 ]; then
                over_retry="true"
                break
            fi

            now=$(date +%s)
            elapsed=$((now - start_time))
            elapsed=$(Bisu::normalize_number "$elapsed")
            Bisu::is_posi_int "$elapsed" || elapsed=0

            if [ "$elapsed" -ge "$timeout" ]; then
                over_retry="true"
                break
            fi
        fi

        [ -n "$op_name" ] && [ "$count" -gt 0 ] && {
            Bisu::error_log "The operation [${op_name}] has been failed. Attempting retry ${count}..." "⚠️"
        }

        pid=$(Bisu::safe_fork "$phrase") || return 1
        count=$((count + 1))

        while Bisu::process_is_running "$pid"; do
            if [[ "$check_over_retry_needed" == "false" ]]; then
                break
            fi

            if [[ "$over_retry" == "true" ]]; then
                break
            fi

            sleep $sleep_time
        done

        if Bisu::hanging_process "$pid"; then
            return 0
        fi

        if [[ "$over_retry" == "true" ]]; then
            Bisu::quit 1 "$pid" "true" "true"
            break
        fi
    done
    # while end

    return 1
}

# set guard for importing act
Bisu::set_source_guard() {
    # Only install once
    if declare -F __source_guard >/dev/null 2>&1; then
        return 0
    fi

    # Global registry for loaded scripts
    declare -gA __loaded_scripts

    # Core guard implementation
    __source_guard() {
        local target="$1"
        local abs_target

        # Resolve absolute path (fallback to raw path if readlink fails)
        abs_target=$(readlink -f "$target" 2>/dev/null) || abs_target="$target"

        # Skip if already loaded
        if [ -n "${__loaded_scripts[$abs_target]}" ]; then
            return 0
        fi

        # Mark as loaded and perform actual source
        __loaded_scripts[$abs_target]=1
        builtin source "$target" 2>/dev/null

        return 0
    }

    # Override source and dot transparently
    source() { __source_guard "$@"; }
    .() { __source_guard "$@"; }

    return 0
}

# exit signal event
Bisu::on_signal_exit() {
    local exit_code=$?
    Bisu::is_nn_int "$exit_code" || exit_code=1
    Bisu::revert_title &
    disown %+ >/dev/null 2>&1

    if Bisu::lock_flag_is_set; then
        Bisu::exit_with_commands &
        disown %+ >/dev/null 2>&1
    fi

    exit $exit_code
}

# The End Point sign of the utility
Bisu::end() {
    local action_method
    if [ -n "$BISU_CU_ACTION" ]; then
        action_method="action_${BISU_CU_ACTION}"
        action_method=$(Bisu::str_replace "$action_method" "-" "_")
    else
        action_method="action_default"
    fi

    Bisu::is_func "__initialize" && {
        __initialize $(printf '%s ' "$(Bisu::current_args)") 2>/dev/null
    }

    Bisu::is_func "$action_method" || {
        Bisu::error_exit "Unintelligible action '$BISU_CU_ACTION'; Please type 'help' for more info."
    }

    $action_method $(printf '%s ' "$(Bisu::current_args)")
    Bisu::quit
}

# check dependencies
Bisu::check_dependencies() {
    Bisu::check_bash_version
    Bisu::check_bisu_version
    Bisu::check_commands_list
}

# Set bash signals
Bisu::set_signals() {
    local util_name=$(Bisu::current_util_name)
    Bisu::log_msg "🕒 ${util_name}: Initializing..." "true"
    trap 'wait' SIGCHLD 2>/dev/null
    trap 'Bisu::on_signal_exit' EXIT SIGINT SIGTERM SIGHUP SIGQUIT 2>/dev/null
}

# Start autorun list
Bisu::autorun_start() {
    if ! Bisu::is_array "BISU_AUTORUN"; then
        Bisu::error_exit "Invalid BISU_AUTORUN array."
    fi

    Bisu::set_signals

    if Bisu::atomic_mutex_lock; then
        Bisu::acquire_lock
        Bisu::array_unique_push "BISU_EXIT_WITH_COMMANDS" "Bisu::release_lock"
        Bisu::log_msg "🔒 Lock set." "true"
    fi

    if Bisu::array_is_available "BISU_AUTORUN"; then
        for command in "${BISU_AUTORUN[@]}"; do
            Bisu::log_msg "🕒 Autorun command executing: $command" "true"
            {
                Bisu::safe_fork "$(printf '%s ' "$command")" || {
                    Bisu::error_log "Last execution failure was from: $command (Initialization Task)"
                    continue
                }
            } &
            disown %+ >/dev/null 2>&1

            Bisu::log_msg "✅ Autorun command done: $command" "true"
        done
    fi

    return 0
}

# Utility elapsed time
Bisu::execution_time() {
    Bisu::is_posi_numeric "$BISU_START_TIME" || BISU_START_TIME=$(Bisu::timestamp 'ms')
    if Bisu::debug_mode_on; then
        local execution_time=$(echo "($(Bisu::timestamp 'ms') - $BISU_START_TIME)" | bc)
        local fg_color="\033[32m"
        [ $execution_time -lt 600 ] 2>/dev/null || fg_color="\033[93m"
        echo -e "${fg_color}Elapsed: ${execution_time} ms\033[0m"
    fi
}

# Function to Bisu::initialize BISU
Bisu::initialize() {
    # prepare for the start and set the prevention for reinitialization
    BISU_START_TIME=$(Bisu::timestamp 'ms')
    Bisu::start_flag_is_set && return 0
    Bisu::set_start_flag
    # order#1 set source guard
    Bisu::set_source_guard
    # order#2 check dependencies
    Bisu::check_dependencies
    # order#3 register current command
    Bisu::register_current_command
    # order#4 load required scripts
    Bisu::load_required_scripts
    # order#5 integrate operations
    Bisu::integrate_ops
    return 0
}

# Execute a command when Bisu::quit
Bisu::callfunc() {
    local current_args
    Bisu::string_to_array "$(Bisu::current_args)" "current_args"
    local argc=$(Bisu::array_count "current_args")
    Bisu::is_posi_int "$argc" || {
        Bisu::error_exit "Failed to pharse args."
    }

    Bisu::array_shift "current_args" "action"
    [[ "$action" == "callfunc" ]] || Bisu::quit

    Bisu::array_shift "current_args" "func"
    [ -n "$func" ] || Bisu::error_exit "Function '' does not exist."

    Bisu::is_func "$func" || {
        func="Bisu::${func}"
        Bisu::is_func "$func" || Bisu::error_exit "Function '$func' does not exist."
    }

    local params="\"$(Bisu::string_join "current_args" '" "')\""
    local output=""
    Bisu::safe_callfunc "$func" $(printf '%s ' "$params") | {
        output=$(Bisu::trim "$(cat)")
        [ -n "$output" ] || output="(empty result)"
        printf '%b\n' "$output"
    }
}

# get the current utility's name.
Bisu::current_util_name() {
    local util_name=$(Bisu::trim "$BISU_CU_NAME")
    [ -n "$util_name" ] || util_name=$(Bisu::current_filename)
    printf '%s' "$util_name"
}

# Get the current utility's version.
Bisu::current_util_version() {
    local version
    if Bisu::is_bisu_file; then
        version="$BISU_VERSION"
    else
        version="$BISU_CU_VERSION"
    fi
    version=$(Bisu::trim "$version")

    Bisu::is_valid_version "$version" || Bisu::error_exit "Invalid version number definition for \$BISU_CU_VERSION: '$version'"
    printf '%s' "$version"
}

# Get extra info URI of the current utility.
Bisu::current_util_info_uri() {
    local doc_uri
    if Bisu::is_bisu_file; then
        doc_uri="$BISU_INFO_URI"
    else
        doc_uri="$BISU_CU_INFO_URI"
    fi
    doc_uri=$(Bisu::trim "$doc_uri")

    Bisu::is_valid_uri "$doc_uri" || printf ''
    printf '%s' "$doc_uri"
}

# Get the current utility's last release date
Bisu::last_release_date() {
    local last_release_date
    if Bisu::is_bisu_file; then
        last_release_date=$(Bisu::trim "$BISU_LAST_RELEASE_DATE")
    else
        last_release_date=$(Bisu::trim "$BISU_CU_LAST_RELEASE_DATE")
    fi
    last_release_date=$(Bisu::normalize_iso_datetime "$last_release_date")
    printf '%s' "$last_release_date"
}

# Function to check if BISU is installed
Bisu::is_installed() {
    local target_path=$(Bisu::target_path)
    Bisu::is_file "$target_path" || return 1
    return 0
}

# Check if it's currently in the target dir
Bisu::in_target_dir() {
    local current_file_path="$(Bisu::current_file_path)"
    local target_path="$(Bisu::target_path)"
    [[ "$current_file_path" == "$target_path" ]] || return 1
    return 0
}

# Integrate operations
Bisu::integrate_ops() {
    Bisu::string_to_array "$(Bisu::current_args)" "current_args"
    Bisu::extract_args "args"
    local parg1=$(Bisu::array_get "args" 1)
    local action="$parg1"
    if [ -z "$action" ]; then
        local parg1=$(Bisu::array_get "current_args" 0)
        if Bisu::string_starts_with "$parg1" "--"; then
            parg1=$(Bisu::substr "$parg1" 2)
        elif Bisu::string_starts_with "$parg1" "-"; then
            parg1=$(Bisu::substr "$parg1" 1 1)
        fi
        # recheck to ensure the param
        if [ -n "$parg1" ] && [ -n parg1=$(Bisu::array_get "args" "$parg1") ]; then
            action="$parg1"
        fi
    fi

    Bisu::in_array "$action" "install" || {
        if Bisu::is_bisu_file; then
            Bisu::verify_sig
        else
            Bisu::verify_sig
            Bisu::cu_verify_sig
        fi
    }

    Bisu::set_action "$action"
    Bisu::autorun_start

    local option_force=$(Bisu::array_get "args" "f" "force")
    local option_yes=$(Bisu::array_get "args" "y" "yes")
    local option_version=$(Bisu::array_get "args" "v" "version")
    local current_file_path=$(Bisu::current_file_path)
    local current_filename=$(Bisu::current_filename)
    local target_path=$(Bisu::target_path)
    local is_matched_action="true"

    case "$BISU_CU_ACTION" in
    "v" | "version")
        local version current_util_name last_release_date
        current_util_name="$(Bisu::current_util_name)"
        version="; $current_util_name v$(Bisu::current_util_version)"
        last_release_date="$(Bisu::last_release_date)"
        [ -n "$last_release_date" ] && {
            last_release_date="$(Bisu::gdate "$last_release_date")"
            [ -n "$last_release_date" ] && version+=" released on ${last_release_date}"
        }

        Bisu::is_bisu_file || {
            version+="; using bisu framework v${BISU_VERSION}"
        }

        [ -n "$(Bisu::current_util_info_uri)" ] && {
            version+="; for more info please visit $(Bisu::current_util_info_uri)"
        }
        version=$(Bisu::substr "$version" 2)
        Bisu::output "${version}"
        ;;
    "info")
        Bisu::log_msg "For more info please visit $(Bisu::current_util_info_uri)"
        ;;
    "alive")
        printf '%s\n' "true"
        ;;
    "installed")
        if Bisu::is_installed; then
            printf '%s\n' "true"
        else
            printf '%s\n' "false"
        fi
        ;;
    "install")
        Bisu::in_target_dir && {
            Bisu::error_exit "Duplicated paths. Aborted."
        }

        local confirm_msg="Are you sure to install $current_filename?"
        local choice="y"
        local force="false"
        local confirmed="false"

        Bisu::in_array "$option_force" "install" "$BISU_EMPTY_EXPR" && force="true"
        Bisu::in_array "$option_yes" "install" "$BISU_EMPTY_EXPR" && confirmed="true"

        if Bisu::is_installed; then
            choice="n"
            confirm_msg="$current_filename has already been installed at: $target_path. Do you want to reinstall it?"

            if [[ "$force" == "false" ]]; then
                Bisu::error_exit "$current_filename has already been installed at: $target_path, please use -f if you want to forcefully override it."
            fi
        fi

        if [[ "$confirmed" == "false" ]] && ! Bisu::confirm "$confirm_msg" "$choice"; then
            Bisu::error_exit "Aborted."
        fi

        Bisu::install_script
        ;;
    "view-log")
        Bisu::command_exists "vi" || Bisu::error_exit "Please install vi first."
        vi "$(Bisu::current_log_file)" 2>/dev/null
        ;;
    "callfunc")
        Bisu::callfunc $(printf '%s ' "$(Bisu::current_args)")
        ;;
    *)
        is_matched_action="false"
        ;;
    esac

    if [[ "$is_matched_action" == "true" ]]; then
        Bisu::quit
    fi
}

# Method: Bisu::install_script
Bisu::install_script() {
    if Bisu::is_installed; then
        Bisu::log_msg "Detected existing installation, backup will be created."
        local date_str=$(date +'%Y%m')
        local uuid=$(Bisu::uuidv4)
        local target_path=$(Bisu::target_path)
        local current_file_path=$(Bisu::current_file_path)
        local bisu_filename=$(Bisu::bisu_filename)
        local current_filename=$(Bisu::current_filename)
        local backup_dir="$(Bisu::user_backup_dir)/$date_str"
        local current_util_version="$(Bisu::exec_command "${target_path} callfunc current_util_version")"
        current_util_version=$(Bisu::strtolower "$current_util_version")
        Bisu::string_starts_with "$current_util_version" "v" || current_util_version="v$current_util_version"
        local script_backup_path="${backup_dir}/${current_filename}.${current_util_version}_${uuid}"
        local asc_backup_path="${backup_dir}/${current_filename}.asc.${current_util_version}_${uuid}"
        Bisu::log_msg "Moving $target_path to path: $script_backup_path"
        Bisu::mkdir_p "$backup_dir" "777"
        Bisu::move_file "$target_path" "$script_backup_path"
        Bisu::move_file "${target_path}.asc" "$asc_backup_path"
        Bisu::log_msg "Your previous installation is being backed up to: $script_backup_path"
    fi

    local sig_file sig_file_target_path sig_filename
    sig_file="${current_file_path}.asc"
    sig_filename=$(basename "$sig_file")
    sig_file_target_path="${target_path}.asc"
    if ! Bisu::is_file "$sig_file"; then
        local sig_file_url
        if Bisu::is_bisu_file; then
            sig_file_url=$(Bisu::trim "$BISU_ASC_FILE_URL")
        else
            sig_file_url=$(Bisu::trim "$BISU_CU_ASC_FILE_URL")
        fi

        if Bisu::is_valid_url "$sig_file_url"; then
            CURL_RETRIES=5
            CURL_RETRY_DELAY=3
            local status_code=$(Bisu::reliable_curl "$sig_file_url" "./${sig_file}")
            [[ "$status_code" == "200" ]] || Bisu::error_exit "Failed to install $current_filename"
        fi
    fi

    Bisu::is_file "$sig_file" && {
        Bisu::log_msg "Moving $sig_filename to path: $sig_file_target_path"
        Bisu::move_file "$sig_file" "$sig_file_target_path" || Bisu::error_exit "Failed to install ${current_filename}[2], please check for permissions."
    }
    Bisu::log_msg "Moving $current_filename to path: $target_path"
    Bisu::move_file "$current_file_path" "$target_path" || Bisu::error_exit "Failed to install ${current_filename}[1], please check for permissions."
    Bisu::log_msg "Done."
}

# Initialization
Bisu::initialize
########################################################################### BISU_END ###########################################################################
