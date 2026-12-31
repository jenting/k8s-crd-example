#!/usr/bin/make -f

all:
	go build

clean:
	go clean

codegen:
	./hack/update-codegen.sh

.PHONY: all clean codegen
