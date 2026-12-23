#!/bin/sh
# tmux の全ペインを fzf で絞り込んで切り替える (prefix + P のポップアップから呼ばれる)
# 先頭に Claude の状態を色付きの丸で表示 (ステータスバーと同じ色): 黄 実行中 / 紫 入力待ち / 赤 完了・未確認
sel=$(tmux list-panes -a -F '#{pane_id}	#{session_name}:#{window_index}.#{pane_index}	#{pane_current_command}	#{pane_title}	#{s|^'"$HOME"'|~|:pane_current_path}	#{@claude_pane}' |
  awk -F'\t' '{
    if ($3 ~ /^[0-9.]+$/) $3 = "claude"
    st = " "
    if ($6 == "running") st = "\033[38;5;220m●\033[0m"; else if ($6 == "waiting") st = "\033[38;5;177m●\033[0m"; else if ($6 == "done") st = "\033[38;5;203m●\033[0m"
    printf "%s\t%s \033[36m%-12s\033[0m \033[33m%-10s\033[0m %s \033[90m%s\033[0m\n", $1, st, $2, $3, $4, $5 }' |
  fzf --ansi --delimiter='\t' --with-nth=2 \
      --border-label="$(printf "\033[38;5;220m●\033[0m 実行中  \033[38;5;177m●\033[0m 入力待ち  \033[38;5;203m●\033[0m 完了・未確認 ")" \
      --prompt='pane> ' --layout=reverse --border=bottom --border-label-pos=-1:bottom \
      --preview='tmux capture-pane -ep -t {1} | tail -n "$FZF_PREVIEW_LINES"' \
      --preview-window='down,60%,border-top')
[ -z "$sel" ] && exit 0
id=$(printf '%s' "$sel" | cut -f1)
tmux switch-client -t "$id" \; select-window -t "$id" \; select-pane -t "$id"
# 開いたペインの「未確認」を消す
[ "$(tmux show -pv -t "$id" @claude_pane)" = done ] && tmux set -p -t "$id" @claude_pane ""
# ウィンドウ側は自身も done のときだけ消す (同じウィンドウの別ペインが実行中・入力待ちなら残す)
[ "$(tmux show -wv -t "$id" @claude)" = done ] && tmux set -w -t "$id" @claude ""
exit 0
