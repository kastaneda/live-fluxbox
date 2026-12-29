#!/bin/sh

if [ -r ~/.profile ]
then
  . ~/.profile
fi

xrdb -load ~/.config/Xdefaults
xset r rate 195 55
xset s off -dpms
xset b off

if [ ! -z "$(grep hidpi /proc/cmdline)" ]
then
  xrdb -merge ~/.config/Xdefaults_hidpi
  if [ ! -f ~/.config/hidpi_set ]
  then
    touch ~/.config/hidpi_set
    cp .fluxbox/init_hidpi .fluxbox/init
    cp .dillo/dillorc_hidpi .dillo/dillorc
  fi
fi

fbsetbg -t /usr/share/images/fluxbox/dk487.png

exec fluxbox
