help:  ## Display this help
	@awk 'BEGIN {FS = ":.*##"; printf "\nUsage:\n  make \033[36m<target>\033[0m\n"} /^[a-zA-Z0-9_.%-]+:.*?##/ { printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2 } /^##@/ { printf "\n\033[1m%s\033[0m\n", substr($$0, 5) } ' $(MAKEFILE_LIST)


.PHONY: install typecheck
# What is .PHONY ? => https://stackoverflow.com/questions/2145590/what-is-the-purpose-of-phony-in-a-makefile



##@ Blog
blog-serve: ## Serve blog
	mdbook serve -o -n $$(ipconfig getifaddr en0) -p 8080 blog

blog-build: ## Build blog 
	mdbook build blog

MDBOOK_VERSION ?= 0.5.2
MDBOOK_URL := https://github.com/rust-lang/mdBook/releases/download/v$(MDBOOK_VERSION)/mdbook-v$(MDBOOK_VERSION)-x86_64-unknown-linux-gnu.tar.gz
blog-build-cf: ## Build blog for cloudflare
	curl -sSL $(MDBOOK_URL) | tar -xz
	chmod +x ./mdbook
	./mdbook build blog
