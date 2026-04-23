# Justfile for test-it-locally monorepo
#
# Helper recipes for common project tasks

# Update the runner-images subtree from upstream
update-runner-images:
    git subtree pull --prefix=runner-images https://github.com/actions/runner-images.git main --squash

# Add the runner-images subtree for the first time (run only once)
add-runner-images-subtree:
    git subtree add --prefix=runner-images https://github.com/actions/runner-images.git main --squash

# Show project structure
structure:
    tree -L 2

# Show this help
help:
    just --list
