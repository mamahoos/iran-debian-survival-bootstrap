.PHONY: syntax lint collections converge-local verify version release-tarball

version:
	@tr -d '[:space:]' < VERSION

release-tarball:
	./scripts/build-release-tarball.sh

collections:
	ansible-galaxy collection install -r requirements.yml -p ./collections

syntax:
	ANSIBLE_COLLECTIONS_PATHS=./collections ansible-playbook playbooks/site.yml --syntax-check

lint:
	ansible-lint

converge-local:
	ANSIBLE_COLLECTIONS_PATHS=./collections ansible-playbook playbooks/site.yml --limit local

verify:
	ANSIBLE_COLLECTIONS_PATHS=./collections ansible-playbook playbooks/verify.yml --limit local