#!/usr/bin/env sh
# Keep the machine awake during AFK work (the display may still turn off).
# Only ever stops or restores what it changed itself.
#   scripts/keep-awake.sh start [--amphetamine]
#   scripts/keep-awake.sh stop | status | display-off
#
# macOS + Amphetamine: if Amphetamine is running, `start` without --amphetamine exits with code 3 so the
# agent asks the owner first. With --amphetamine the running session is replaced by an indefinite one that
# ALLOWS display sleep, and `stop` ends it and restores the owner's usual session (indefinite, display kept on).
# UNTESTED on a Mac: verify the AppleScript once (see BOARD T-006), Amphetamine's dictionary is the reference.
set -e
pidfile="$(git rev-parse --git-path ai-keep-awake.pid)"
ampfile="$(git rev-parse --git-path ai-amphetamine.state)"

# Owner's usual Amphetamine session, restored after AFK. Override via env if it differs.
AMP_USUAL_OPTS="${AMP_USUAL_OPTS:-{duration:0, interval:minutes, displaySleepAllowed:false}}"
AMP_AFK_OPTS="${AMP_AFK_OPTS:-{duration:0, interval:minutes, displaySleepAllowed:true}}"

running() { [ -f "$pidfile" ] && kill -0 "$(cat "$pidfile")" 2>/dev/null; }
amp_running() { [ "$(uname -s)" = Darwin ] && pgrep -xq Amphetamine; }
amp() { osascript -e "tell application \"Amphetamine\" to $1"; }

case "$1" in
  start)
    if amp_running && [ "$2" != "--amphetamine" ]; then
      echo "Amphetamine is running: ask the owner (reconfigure it, leave it, or touch nothing)" >&2; exit 3
    fi
    if amp_running; then
      amp "end session" 2>/dev/null || true
      amp "start new session with options $AMP_AFK_OPTS" || { echo "Amphetamine AppleScript failed; set it manually" >&2; exit 1; }
      echo restore > "$ampfile"
      echo "Amphetamine: indefinite session, display sleep allowed"; exit 0
    fi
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
    if [ -f "$ampfile" ]; then
      amp "end session" 2>/dev/null || true
      amp "start new session with options $AMP_USUAL_OPTS" && echo "Amphetamine: usual session restored (display kept on)" \
        || echo "could not restore the Amphetamine session; start it manually" >&2
      rm -f "$ampfile"
    fi
    if running; then
      pid=$(cat "$pidfile")
      pkill -P "$pid" 2>/dev/null || true
      kill "$pid" 2>/dev/null || true
      echo "keep-awake off"
    elif [ ! -f "$ampfile" ]; then
      echo "not running (nothing to stop)"
    fi
    rm -f "$pidfile" ;;
  display-off)
    [ "$(uname -s)" = Darwin ] && pmset displaysleepnow || echo "display-off is macOS only" >&2 ;;
  status) if [ -f "$ampfile" ]; then echo "on (amphetamine)"; elif running; then echo on; else echo off; fi ;;
  *) echo "usage: keep-awake.sh start [--amphetamine]|stop|status|display-off" >&2; exit 1 ;;
esac
