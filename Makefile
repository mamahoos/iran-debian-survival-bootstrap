.PHONY: syntax lint collections converge-local verify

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