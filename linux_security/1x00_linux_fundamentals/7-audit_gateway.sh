#!/bin/bash
A="${1:-auditor}"
W=/usr/local/bin/audit-read-secret

printf '#!/bin/sh\ncat /var/www/html/secret_config.php\n' > "$W"
chown root:root "$W"
chmod 750 "$W"

printf '%s ALL=(root) NOPASSWD: /usr/local/bin/audit-read-secret\n' "$A" > /etc/sudoers.d/audit-read-secret
chmod 440 /etc/sudoers.d/audit-read-secret
