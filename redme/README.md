# RedME OS (Debian 13 + свой рабочий стол)

## Сборка ISO
Нужен Debian 13 (можно в виртуалке), интернет и около 15 ГБ места.

    sudo ./build.sh

Готовый файл: `live-image-amd64.hybrid.iso`. Проверьте его в VirtualBox или QEMU.

Вход в live-системе: пользователь `user`, пароль `live`.

## Что менять
- Панель и меню: `config/includes.chroot/usr/local/bin/redme-panel`
- Автозапуск и цвет фона: `.../usr/local/bin/redme-session`
- Программы: `config/package-lists/redme.list.chroot`

Установка на диск: меню «✦ RedME» → установщик Debian (Calamares).
Сначала проверьте в виртуалке.
