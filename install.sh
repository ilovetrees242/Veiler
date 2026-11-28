ROOT=/

if [ $(id -u) -ne 0 ]; then
    echo "Run as root."
    exit 1
fi
useradd -M veiler-build-user
set -e
trap 'echo "Error while installing"' INT ERR TERM
install -v -m 775 ./Veiler $ROOT/usr/bin/
install -v -m 775 -d $ROOT/var/db/Veiler/
install -v -m 775 -d $ROOT/var/lib/Veiler
install -v -m 775 -d $ROOT/var/db/Veiler/local
if [ ! -f db.tar.xz ]; then
    wget https://github.com/ilovetrees242/veiler-pkgs/raw/refs/heads/main/db.tar.xz
fi
tar --no-same-owner -C $ROOT/var/db/Veiler/ -xf db.tar.xz
install -v -m 774 -d $ROOT/var/cache/Veiler
install -v -m 755 -d $ROOT/etc/Veiler
install -v -m 775 veiler.conf $ROOT/etc/Veiler/
install -v -m 775 package.use $ROOT/etc/Veiler/
chown -R veiler-build-user $ROOT/var/cache/Veiler
chmod -R 775 $ROOT/var/cache/Veiler
set +e
