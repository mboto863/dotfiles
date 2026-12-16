# ~/.config./zsh/.zshenv

# ------------- XDG base directories ----------------------
# Centralizes config/cache/data locations
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

# ---------------- PATH -----------------------------------
# Personal binaries/scripts
export PATH="$HOME/.local/bin:$PATH"

# -----------------Editor and notes directory --------------
export EDITOR="hx"
export NOTES_DIR="$HOME/notes"

# ----------------- asdf (version 0.15 and older) ----------
export ASDF_DEFAULT_TOOL_VERSIONS_FILENAME=".config/asdf/tool-versions"
# =========================================================
# Agent
# =========================================================
export OLLAMA_KEEP_ALIVE=2m        # unload models when idle.
export OLLAMA_MAX_LOADED_MODELS=1
export OLLAMA_CONTEXT_LENGTH=4096  # small context saves RAM

# =========================================================
# PySpark
# =========================================================

# Tell PySpark to use IPython as its driver.
export PYSPARK_DRIVER_PYTHON="ipython"

# Clean IPython.
export PYSPARK_DRIVER_PYTHON_OPTS="--no-banner"

# Add Java runtime path to the environment.
# Dynamically find the system Java path.
export JAVA_HOME=$(readlink -f /usr/bin/java | sed "s:/bin/java::")

# Added by rustup (Rust development environment)
. "$HOME/.cargo/env"
