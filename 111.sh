sed -i "s/#\?PasswordAuthentication.*/PasswordAuthentication yes/" /etc/ssh/sshd_config
sed -i "s/#\?PermitRootLogin.*/PermitRootLogin yes/" /etc/ssh/sshd_config

# اگر sshd_config.d وجود دارد، آن‌ها را هم اصلاح کن
if [ -d /etc/ssh/sshd_config.d ]; then
    for f in /etc/ssh/sshd_config.d/*.conf; do
        sed -i "s/#\?PasswordAuthentication.*/PasswordAuthentication yes/" "$f"
        sed -i "s/#\?PermitRootLogin.*/PermitRootLogin yes/" "$f"
    done
fi

# ری‌استارت SSH
systemctl enable ssh || systemctl enable sshd
systemctl restart ssh || systemctl restart sshd
