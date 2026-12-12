# Quarto site: thadryanjs.github.io

# Live-reload dev server (renders + watches, serves at localhost)
preview:
    quarto preview

# Wipe build artifacts and ignored files (never touches tracked source)
clean-repo:
    rm -rf _site .quarto
    git clean -Xfd
    @echo "cleaned: _site, .quarto, ignored files removed"

# Push source, then rebuild + deploy gh-pages branch
publish:
    git push origin master
    quarto publish gh-pages --no-prompt
