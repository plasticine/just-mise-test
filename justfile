set shell := ["mise", "exec", "--", "bash", "-uc"]

expected_node := `grep 'node' .mise.toml | sed -E 's/.*"([0-9.]+)".*/\1/'`

version:
    @echo "expected version: {{ expected_node }}"
    node -v
