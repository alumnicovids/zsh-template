# zsh config

Konfigurasi zsh modular dengan prompt Powerlevel10k. Diuji di Ubuntu 24.04 (WSL2).

Basis config dari [radleylewis/zsh](https://github.com/radleylewis/zsh).

## Instalasi (Ubuntu/Debian)

### 1. Pasang dependensi

```sh
sudo apt update
sudo apt install zsh git curl fzf fd-find bat eza zoxide ripgrep neovim
```

### 2. Clone

Jika `~/.config/zsh` sudah ada, pindahkan dulu:

```sh
mv ~/.config/zsh ~/.config/zsh.bak
```

Lalu clone (ganti `<username>/<repo>`):

```sh
git clone https://github.com/<username>/<repo>.git ~/.config/zsh
```

### 3. Arahkan zsh ke folder config

Tambahkan ke `/etc/zsh/zshenv` (butuh sudo, berlaku untuk semua user):

```sh
sudo tee -a /etc/zsh/zshenv >/dev/null <<'END'
if [[ -z "$XDG_CONFIG_HOME" ]]; then
  export XDG_CONFIG_HOME="$HOME/.config"
fi
if [[ -d "$XDG_CONFIG_HOME/zsh" ]]; then
  export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
fi
END
```

### 4. Jadikan zsh shell default

```sh
chsh -s "$(command -v zsh)"
```

Logout lalu login lagi. Saat pertama dibuka, plugin di-clone otomatis ke `plugins/` (butuh internet).

### 5. Font

Pasang [MesloLGS NF](https://github.com/romkatv/powerlevel10k#fonts) lalu pilih di terminal. Di WSL, pasang font di Windows. Untuk mengubah tampilan prompt: `p10k configure`.

## Struktur

| File | Isi |
|------|-----|
| `.zshenv` | XDG, editor, pager, PATH |
| `.zshrc` | history, completion, memuat modul |
| `aliases.zsh` | alias |
| `bindings.zsh` | keybinding dan mode vi |
| `function.zsh` | `mkcd` |
| `fzf.zsh` | opsi fzf |
| `plugins.zsh` | loader plugin |
| `.p10k.zsh` | tema prompt |
| `local.zsh` | config pribadi: PATH, nvm, dll. (buat sendiri, tidak masuk git) |

## Catatan

- `cat` = `batcat`, `grep` = `rg`, `cd` = `z` (zoxide). Ubah di `aliases.zsh` jika tidak mau.

## Update plugin

```sh
zplugin-update
```
