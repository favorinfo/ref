.PHONY: pub
init:
	@python3 parse.py

new:
	@vi data
n: new

pub:
	@mkdir -p pub && cd pub && (git remote add origin git@github.com:favorinfo/ref.git || echo); git checkout master
push:
	@make
	@cd pub && git add . && git commit -m "auto +$$(date +%Y%m%d%H)" && git push origin master
p: push