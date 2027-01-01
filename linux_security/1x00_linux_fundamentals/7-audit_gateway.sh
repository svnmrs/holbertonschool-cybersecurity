#!/bin/bash
A="${1:-auditor}"
W=/usr/local/bin/audit-read-secret

printf '#!/bin/sh\ncat /var/www/html/secret_config.php\n' > "$W"
chmod 750 "$W"

printf '%s ALL=(root) NOPASSWD: %s ""\n' "$A" "$W" > /etc/sudoers.d/audit-read-secret
chmod 440 /etc/sudoers.d/audit-read-secret
