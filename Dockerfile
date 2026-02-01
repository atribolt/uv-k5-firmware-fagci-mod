# hadolint ignore=DL3007


FROM archlinux:latest
ARG UID=1000

RUN set -eux; \
  pacman -Syy --noconfirm \
  arm-none-eabi-gcc \
  arm-none-eabi-newlib \
  base-devel \
  git \
  python-crcmod

RUN useradd -u $UID  -U user
USER user
