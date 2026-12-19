#!/usr/bin/env bash
# Probes what a job can do with systemd, service and related tools.
# Every check prints PASS or FAIL; the script always exits 0 so one failure
# does not hide the rest. Output is also written as Markdown to $SUMMARY.
set -u
SUMMARY="${SUMMARY:-/dev/stdout}"
pass=0; fail=0
rows=""

check() {
  local name="$1"; shift
  local out rc
  out="$(timeout 60 bash -o pipefail -c "$*" 2>&1)"; rc=$?
  out="$(printf '%s' "$out" | tail -n 3 | tr '\n' ' ' | cut -c1-160)"
  if [ "$rc" -eq 0 ]; then pass=$((pass+1)); status=PASS; else fail=$((fail+1)); status="FAIL($rc)"; fi
  printf '%-38s %-9s %s\n' "$name" "$status" "$out"
  rows="${rows}| ${name} | ${status} | $(printf '%s' "$out" | tr '|' '/') |\n"
}

echo "== environment"
echo "PID 1: $(cat /proc/1/comm) ($(readlink /proc/1/exe 2>/dev/null))"
echo "kernel: $(uname -r)  os: $(. /etc/os-release; echo "$PRETTY_NAME")"
echo "uptime at probe start: $(cut -d' ' -f1 /proc/uptime)s"
echo "memory (MiB):"; free -m | sed -n 1,2p
if [ "$(cat /proc/1/comm)" = systemd ]; then
  systemd-analyze 2>/dev/null | head -1 || true
  echo "systemd units running: $(systemctl list-units --type=service --state=running --no-legend 2>/dev/null | wc -l)"
  ps -eo rss=,comm= | awk '$2 ~ /^(systemd|systemd-journal|systemd-logind|systemd-udevd|dbus-daemon|polkitd|cron)/ {s+=$1; printf "  %s %d KiB\n", $2, $1} END {printf "systemd-family RSS: %.1f MiB\n", s/1024}'
fi
echo "== checks"

check "systemctl binary present"        'command -v systemctl && systemctl --version | head -1'
check "PID 1 is systemd"                '[ "$(cat /proc/1/comm)" = systemd ]'
check "/run/systemd/system exists"      'test -d /run/systemd/system'
check "systemctl is-system-running"     'systemctl is-system-running'
check "systemctl list-units"            'systemctl list-units --no-pager | head -3'
check "systemd-detect-virt"             'systemd-detect-virt'
check "sudo systemctl daemon-reload"    'sudo systemctl daemon-reload'
check "sudo systemctl status docker"    'sudo systemctl status docker --no-pager'
check "sudo systemctl restart docker"   'sudo systemctl restart docker && docker info >/dev/null'
check "sudo service docker restart"     'sudo service docker restart && docker info >/dev/null'
check "docker works after restarts"     'docker run --rm hello-world | head -2'
check "sudo systemd-run --wait true"    'sudo systemd-run --wait --collect true'
check "custom unit start and stop"      'printf "[Service]\nExecStart=/bin/sleep 30\n" | sudo tee /etc/systemd/system/probe.service >/dev/null && sudo systemctl daemon-reload && sudo systemctl start probe && systemctl is-active probe && sudo systemctl stop probe'
check "systemctl --user"                'systemctl --user is-system-running'
check "loginctl list-sessions"          'loginctl list-sessions --no-pager'
check "timedatectl"                     'timedatectl'
check "hostnamectl"                     'hostnamectl'
check "journalctl"                      'journalctl -n 3 --no-pager'
check "sudo service postgresql start"   'sudo service postgresql start && sudo service postgresql stop'
check "sudo service cron start"         'sudo service cron start'
check "sudo systemctl start cron"       'sudo systemctl start cron'
check "/etc/resolv.conf is a file"      'test ! -L /etc/resolv.conf && getent hosts github.com'
check "resolvectl status"               'resolvectl status | head -3'

echo
echo "passed: $pass  failed: $fail"
{
  echo "### systemd probe on $(cat /proc/1/comm) host ($(uname -r))"
  echo
  echo "| check | result | output |"
  echo "| --- | --- | --- |"
  printf '%b' "$rows"
  echo
  echo "passed: $pass, failed: $fail"
} >> "$SUMMARY"
exit 0
