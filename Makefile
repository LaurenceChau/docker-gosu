deploy:
	rsync -Pazvr ./ ubuntu@3.0.104.196:~/docker-gosu

build:
	docker build . -t gosu-test