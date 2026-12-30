#!/bin/zsh
# sorteia um desenho (todos 36x16) e roda o fastfetch
D=~/.config/fastfetch/ascii
files=($D/*.txt(N.))   # só arquivos normais: ignora o link current.txt
(( $#files )) || { echo "sem .txt em $D"; exit 1; }
ln -sf ${files[RANDOM % $#files + 1]} $D/current.txt
fastfetch
