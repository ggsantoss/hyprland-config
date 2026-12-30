#!/bin/zsh
# texto = data/hora; tooltip = calendário do mês (hoje destacado)
txt=$(date +"%a %d/%m %H:%M")
cal=$(LC_ALL=pt_BR.UTF-8 cal -m 2>/dev/null | sed -E "s/(^| )($(date +%-d))( |$)/\1<b><u>\2<\/u><\/b>\3/" | sed -z 's/\n/\\n/g; s/\\n$//')
printf '{"text":"%s","tooltip":"<tt>%s</tt>"}\n' "$txt" "$cal"
