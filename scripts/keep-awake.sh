#!/usr/bin/env sh
# Keep the machine awake during AFK work (the display may still turn off).
# Only ever stops what it started itself.
#   scripts/keep-awake.sh start | stop | status | display-off   (display-off: macOS only, Mac stays awake)
set -e
pidfile="$(git rev-parse --git-path ai-keep-awake.pid)"

running() { [ -f "$pidfile" ] && kill -0 "$(cat "$pidfile")" 2>/dev/null; }

case "$1" in
  start)
    running && { echo "already on"; exit 0; }
    case "$(uname -s)" in
      Darwin) nohup caffeinate -i >/dev/null 2>&1 & ;;
      Linux)
        command -v systemd-inhibit >/dev/null 2>&1 || { echo "systemd-inhibit not found; set it manually" >&2; exit 1; }
        nohup systemd-inhibit --what=idle:sleep --who=ai-agent --why="AFK work" sleep infinity >/dev/null 2>&1 & ;;
      *) echo "unsupported OS; set power options manually" >&2; exit 1 ;;
    esac
    echo $! > "$pidfile"
    sleep 1
    running || { rm -f "$pidfile"; echo "keep-awake failed to start; set power options manually" >&2; exit 1; }
    echo "keep-awake on" ;;
  stop)
    if running; then
      pid=$(cat "$pidfile")
      pkill -P "$pid" 2>/dev/null || true
      kill "$pid" 2>/dev/null || true
      echo "keep-awake off"
    else
      echo "not running (nothing to stop)"
    fi
    rm -f "$pidfile" ;;
  display-off)
    [ "$(uname -s)" = Darwin ] && pmset displaysleepnow || echo "display-off is macOS only" >&2 ;;
  status) running && echo on || echo off ;;
  *) echo "usage: keep-awake.sh start|stop|status|display-off" >&2; exit 1 ;;
esac
