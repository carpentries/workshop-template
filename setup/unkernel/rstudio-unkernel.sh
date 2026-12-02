sudo apt-get install -y \
r-base \
libatk-bridge2.0-0t64 \
libatk1.0-0t64 \
libssl-dev \
libacl1 \
libclang-dev \
libsqlite3-0 \
libxkbcommon-x11-0 \
libc6 \
libnss3 \
libnspr4 \
libxcb-xkb1 \
libcups2t64 \
libgtk-3-0t64 \
libgbm1 \
libasound2t64

curl -S https://dl.dailies.rstudio.com/electron/jammy/arm64/rstudio-2026.12.0-daily-254-arm64.deb
sudo dpkg -i rstudio-2026.12.0-daily-254-arm64.deb
