.PHONY: syntax lint collections converge-local verify version release-tarball

ANSIBLE_COLLECTIONS_PATH ?= $(CURDIR)/collections
export ANSIBLE_COLLECTIONS_PATH

version:
	@tr -d '[:space:]' < VERSION

release-tarball:
	./scripts/build-release-tarball.sh

collections:
	./scripts/ensure-ansible-collections.sh

syntax:
	ansible-playbook playbooks/site.yml --syntax-check

lint:
	ansible-lint

converge-local:
	ansible-playbook playbooks/site.yml --limit local

verify:
	ansible-playbook playbooks/verify.yml --limit local