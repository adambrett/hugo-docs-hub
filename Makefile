export

SHELL := /bin/bash -o errexit -o nounset -o pipefail

MAKEFLAGS += --warn-undefined-variables
MAKEFLAGS += --no-builtin-rules

VERBOSE ?= false
ifeq (${VERBOSE}, false)
	MAKEFLAGS += --silent
endif

# Variables
HUGO_PORT     ?= 1313
HUGO_BASEURL  ?= https://adambrett.github.io/hugo-docs-hub/
HUGO_CACHEDIR ?= ${CURDIR}/.hugo_cache

# Applications
HUGO ?= hugo
GREP ?= grep
SORT ?= sort
AWK  ?= awk

# Helpers
.PHONY: all
all: depend test

.PHONY: depend
depend: ## Check the example's module graph
	cd example && $(HUGO) mod graph

.PHONY: run
run: ## Serve the example with live reload
	cd example && $(HUGO) server --disableFastRender --baseURL "http://localhost:${HUGO_PORT}/" --port "${HUGO_PORT}"

# Testing
.PHONY: test
test: build ## Check navigation, links and search in the rendered example
	$(GREP) -Fq 'Getting started' example/public/index.html
	$(GREP) -Fq 'settings/#navigation' example/public/writing/index.html
	$(GREP) -Fq 'data-index=' example/public/settings/index.html
	$(GREP) -Fq 'Adding a guide' example/public/search.*.json

# Building
.PHONY: build
build: ## Build the example in example/public
	cd example && $(HUGO) --gc --minify --cleanDestinationDir --baseURL "${HUGO_BASEURL}" \
		--printPathWarnings --printUnusedTemplates --panicOnWarning

# Cleaning
.PHONY: clean
clean: ## Clear generated files and caches
	rm -rf example/public example/resources/_gen .hugo_cache
	rm -f example/.hugo_build.lock

# Make Helpers
.PHONY: help
help: ## List targets
	$(GREP) -E '^[/a-zA-Z_-]+:.*?## .*$$' ${MAKEFILE_LIST} | $(SORT) | $(AWK) 'BEGIN {FS = ":|##"}; {printf "%-20s %s\n", $$1, $$3}'

print-%:
	echo $* = $($*)
