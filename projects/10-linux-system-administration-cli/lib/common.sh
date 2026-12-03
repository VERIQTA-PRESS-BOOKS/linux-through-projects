#!/usr/bin/env bash

SYSADMINCTL_VERSION="1.0.0"

print_line() {
    printf '%*s\n' 60 '' | tr ' ' '='
}

print_subline() {
    printf '%*s\n' 60 '' | tr ' ' '-'
}

section() {
    echo
    print_line
    printf ' %s\n' "$1"
    print_line
    echo
}

subsection() {
    echo
    print_subline
    printf ' %s\n' "$1"
    print_subline
}

info() {
    printf '[INFO] %s\n' "$1"
}

ok() {
    printf '[OK]   %s\n' "$1"
}

warn() {
    printf '[WARN] %s\n' "$1"
}

critical() {
    printf '[CRIT] %s\n' "$1"
}

error() {
    printf '[ERROR] %s\n' "$1" >&2
}

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

require_command() {

    local command_name="$1"

    if ! command_exists "$command_name"; then
        error "Required command not found: $command_name"
        return 1
    fi

    return 0
}

is_integer() {
    [[ "$1" =~ ^(0|[1-9][0-9]{0,8})$ ]]
}

load_config() {

    local config_file="${SYSADMINCTL_CONFIG:-$HOME/.config/sysadminctl/sysadminctl.conf}"

    CPU_LOAD_WARN_PERCENT=80
    CPU_LOAD_CRIT_PERCENT=120

    MEMORY_WARN_PERCENT=80
    MEMORY_CRIT_PERCENT=90

    DISK_WARN_PERCENT=80
    DISK_CRIT_PERCENT=90

    INODE_WARN_PERCENT=80
    INODE_CRIT_PERCENT=90

    CHECK_DNS=true
    DNS_TEST_NAME="example.com"

    CHECK_GATEWAY=true

    if [[ -r "$config_file" ]]; then

        # This training project uses a trusted, user-owned shell-style
        # configuration file.
        #
        # Do not source untrusted configuration files.
        # shellcheck disable=SC1090
        source "$config_file"

    fi
}

validate_percentage() {

    local name="$1"
    local value="$2"

    if ! is_integer "$value"; then
        error "$name must be an integer: $value"
        return 1
    fi

    if (( value < 0 || value > 100 )); then
        error "$name must be between 0 and 100: $value"
        return 1
    fi

    return 0
}

validate_nonnegative_integer() {

    local name="$1"
    local value="$2"

    if ! is_integer "$value"; then
        error "$name must be a non-negative integer: $value"
        return 1
    fi

    return 0
}

validate_config() {

    local failed=0

    validate_nonnegative_integer \
        "CPU_LOAD_WARN_PERCENT" \
        "$CPU_LOAD_WARN_PERCENT" ||
        failed=1

    validate_nonnegative_integer \
        "CPU_LOAD_CRIT_PERCENT" \
        "$CPU_LOAD_CRIT_PERCENT" ||
        failed=1

    validate_percentage \
        "MEMORY_WARN_PERCENT" \
        "$MEMORY_WARN_PERCENT" ||
        failed=1

    validate_percentage \
        "MEMORY_CRIT_PERCENT" \
        "$MEMORY_CRIT_PERCENT" ||
        failed=1

    validate_percentage \
        "DISK_WARN_PERCENT" \
        "$DISK_WARN_PERCENT" ||
        failed=1

    validate_percentage \
        "DISK_CRIT_PERCENT" \
        "$DISK_CRIT_PERCENT" ||
        failed=1

    validate_percentage \
        "INODE_WARN_PERCENT" \
        "$INODE_WARN_PERCENT" ||
        failed=1

    validate_percentage \
        "INODE_CRIT_PERCENT" \
        "$INODE_CRIT_PERCENT" ||
        failed=1

    if (( failed > 0 )); then
        return 1
    fi

    if (( MEMORY_WARN_PERCENT >= MEMORY_CRIT_PERCENT )); then
        error "Memory warning threshold must be lower than critical threshold."
        failed=1
    fi

    if (( DISK_WARN_PERCENT >= DISK_CRIT_PERCENT )); then
        error "Disk warning threshold must be lower than critical threshold."
        failed=1
    fi

    if (( INODE_WARN_PERCENT >= INODE_CRIT_PERCENT )); then
        error "Inode warning threshold must be lower than critical threshold."
        failed=1
    fi

    if (( CPU_LOAD_WARN_PERCENT >= CPU_LOAD_CRIT_PERCENT )); then
        error "CPU load warning threshold must be lower than critical threshold."
        failed=1
    fi
    if (( failed > 0 )); then
        return 1
    fi

    return 0
}
