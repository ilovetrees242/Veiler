ROOT=/

if [ $(id -u) -ne 0 ]; then
    echo "Please run as root."
else
    set -e
    userdel veiler-build-user
    rm -vf $ROOT/usr/bin/Veiler
    rm -rvf $ROOT/var/lib/Veiler
    rm -rfv $ROOT/var/cache/Veiler $ROOT/var/db/Veiler
    rm -fr $ROOT/etc/Veiler
    echo "Uninstallation successful."
    set +e
fi

