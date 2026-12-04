#!/usr/bin/env bash
#
# server_health_check.sh
#
# A DevOps capstone project script to check the health
# of multiple remote servers via SSH.
#
# Usage: ./server_health_check.sh -f <server_list_file> -u <remote-username> 

# --- Part 1: "Strict Mode" (from section 9) ---
# set -e: exit immediately if any command fails
# set -u: exit if an undefined variable is used
# set -o pipefail: if any command in a pipeline fails, treat the whole pipeline as failed
set -euo pipefail
# --- Global Constants ---
# We use uppercase names by convention for constants
LOG_FILE=$(mktemp /tmp/server_health.XXXXXX)
readonly LOG_FILE
# 'readonly' means this value cannot be changed
# this function will clean up after the script

cleanup() {
    rm -f "$LOG_FILE"
}
trap cleanup EXIT

# Log an informational message to both screen and log file
log_info() {
    printf '[INFO] %s\n' "$1" | tee -a "$LOG_FILE"
}
# Log an error message to stderr and to the log file
log_error() {
    printf '[ERROR] %s\n' "$1" | tee -a "$LOG_FILE" >&2
}
# Print script usage
print_usage() {
    cat <<EOF
Usage: $0 -f <server_list_file> -u <remote_user>
  -f  Path to a server list file (one server per line).
  -u  Remote SSH username.
  -h  Display this help message.
EOF
}
# This function performs the actual health check on a remote server
check_server() {
    local server="$1"
    local user="$2"

    log_info "--- Checking Server: $server ---"

    if ssh -n -o ConnectTimeout=5 -o BatchMode=yes "${user}@${server}" <<'EOF'
set -e

echo "--- System Uptime ---"
uptime

echo "--- Disk Usage (Root /) ---"
df -h / | awk 'NR==2 {print "Used: " $5 " (" $3 "/" $2 ")"}'

echo "--- Memory Usage ---"
free -m | awk 'NR==2 {printf "Used: %sMB / Total: %sMB (%.2f%%)\n", $3, $2, ($3/$2)*100}'

echo "--- Security (SSH) ---"
for auth_log in /var/log/auth.log /var/log/secure; do
    if [[ -f "$auth_log" ]]; then
        count=$(grep -c "Failed password" "$auth_log" 2>/dev/null || true)
        echo "Failed SSH Attempts: $count"
        exit 0
    fi
done
echo "Failed SSH Attempts: authentication log not found."
EOF
    then
        log_info "--- Finished Check: $server ---"
        return 0
    else
        log_error "Could not connect to $server or remote health check failed."
        return 1
    fi
}

# Main function: core logic of the script
main() {
    local server_file=""
    local remote_user=""
    local opt=""

    # --- Argument Parsing (using getopts) ---
    while getopts ':f:u:h' opt; do
        case "$opt" in
            f)
                server_file="$OPTARG"
                ;;
            u)
                remote_user="$OPTARG"
                ;;
            h)
                print_usage
                exit 0
                ;;
            \?)
                log_error "Invalid option: -$OPTARG"
                print_usage
                exit 1
                ;;
            :)
                log_error "Option -$OPTARG requires an argument."
                print_usage
                exit 1
                ;;
        esac
    done
    
    
    # --- Input Validation ---
    if [[ -z "$server_file" || -z "$remote_user" ]]; then
        log_error "Missing required arguments."
        print_usage
        exit 1
    fi

    if [[ ! -f "$server_file" ]]; then
        log_error "Server file not found: $server_file"
        exit 1
    fi

    # Define an empty array to hold the servers
    declare -a servers=()
    # Read the server file line by line (safe method)
    while IFS= read -r line || [[ -n "$line" ]]; do
        line="${line//[[:space:]]/}"
        # Skip empty lines and comment lines
        if [[ -z "$line" || "$line" == \#* ]]; then
            continue
        fi
        # Add the server to the array
        servers+=("$line")
    done < "$server_file"

    if [[ ${#servers[@]} -eq 0 ]]; then
        log_error "No servers found in $server_file."
        exit 1
    fi

    log_info "Configuration valid. Starting health checks..."
    log_info "Found ${#servers[@]} servers to check."

    local failed=0
    local server_host=""
    # Loop through the array properly
    for server_host in "${servers[@]}"; do
        if ! check_server "$server_host" "$remote_user"; then
            ((failed += 1))
        fi
    done

    log_info "All checks completed. $failed server(s) failed."
    log_info "Log file: $LOG_FILE"

    if (( failed > 0)); then
        return 1
    fi
}

# --- Execution ---
main "$@"