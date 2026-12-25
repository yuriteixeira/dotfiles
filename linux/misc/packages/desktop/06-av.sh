# Raw photo editor (AppImage from GitHub releases; the AUR package lags behind)
GREYCARD_TAG=$(curl -fsSL https://api.github.com/repos/jessolmstead/greycard/releases/latest | grep -oP '"tag_name": *"\K[^"]+')
GREYCARD_VER=${GREYCARD_TAG#v}
GREYCARD_FILE="greycard-$GREYCARD_VER-linux-x86_64.AppImage"
curl -fsSL -o "/tmp/$GREYCARD_FILE" "https://github.com/jessolmstead/greycard/releases/download/$GREYCARD_TAG/$GREYCARD_FILE"
curl -fsSL -o /tmp/SHA256SUMS "https://github.com/jessolmstead/greycard/releases/download/$GREYCARD_TAG/SHA256SUMS"
(cd /tmp && sha256sum -c --ignore-missing SHA256SUMS)
install -Dm755 "/tmp/$GREYCARD_FILE" "$HOME/.local/bin/greycard.AppImage"
rm "/tmp/$GREYCARD_FILE" /tmp/SHA256SUMS

# Audio production
yay -S --noconfirm --needed \
  audacity4-alpha \
  xairedit-bin
