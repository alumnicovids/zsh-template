# ===============================
# NAVIGATION
# ===============================

mkcd() {
  if [ -z "$1" ]; then
    echo "Penggunaan: mkcd <nama_direktori>"
    return 1
  fi

  if [ -d "$1" ]; then
    echo "Error: Direktori '$1' sudah ada."
    return 1
  fi

  mkdir -p "$@" && cd "$_"
}

