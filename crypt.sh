# crypt.sh -e | -d: encrypt or decrypt stdin to stdout with the key in LOOM_KEY
export LOOM_KEY=$(printf %s "$LOOM_KEY" | tr -d '[:space:]')
[ ${#LOOM_KEY} -ge 40 ] || { echo "The LOOM_KEY secret is missing or cut short." >&2; exit 1; }
exec openssl enc $1 -aes-256-cbc -pbkdf2 -salt -pass env:LOOM_KEY
