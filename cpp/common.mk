# Shared build rules for LeetCode C++ solutions. A problem's Makefile sets NAME
# then includes this file:
#
#   NAME := 14-longest-common-prefix
#   include ../common.mk
#
# The test binary links googletest; gtest_main supplies main() so test_main.cpp
# only needs TEST() cases.

NAME ?= $(notdir $(CURDIR))

CXX ?= c++
CXXFLAGS ?= -std=c++20 -Wall -Wextra -Werror -O0 -g -pthread
LDFLAGS ?=

GOOGLETEST_VERSION ?= 1.15.2
GOOGLETEST_SHA256 := 7b42b4d6ed48810c5362c265a17faebe90dc2373c885e5216439d37927f02926
GOOGLETEST_URL := https://github.com/google/googletest/archive/refs/tags/v$(GOOGLETEST_VERSION).tar.gz
GOOGLETEST_DIR := $(abspath $(CURDIR)/../third_party/googletest-$(GOOGLETEST_VERSION))
GOOGLETEST_INCLUDE := $(GOOGLETEST_DIR)/googletest/include
GOOGLETEST_LIBS := $(GOOGLETEST_DIR)/libgtest.a $(GOOGLETEST_DIR)/libgtest_main.a

BUILD := build
TEST := $(BUILD)/$(NAME)_test

.PHONY: test deps clean
.DEFAULT_GOAL := test

test: $(TEST)
	./$(TEST)

deps: $(GOOGLETEST_LIBS)

$(TEST): main.cpp test_main.cpp $(GOOGLETEST_LIBS)
	@mkdir -p $(BUILD)
	$(CXX) $(CXXFLAGS) -isystem $(GOOGLETEST_INCLUDE) -o $@ test_main.cpp \
		$(GOOGLETEST_DIR)/libgtest_main.a $(GOOGLETEST_DIR)/libgtest.a $(LDFLAGS)

$(GOOGLETEST_DIR)/.fetched:
	@mkdir -p $(dir $(GOOGLETEST_DIR))
	@tmp=$$(mktemp -d); \
	trap 'rm -rf "$$tmp"' EXIT; \
	curl -fsSL "$(GOOGLETEST_URL)" -o "$$tmp/gtest.tar.gz"; \
	if command -v shasum >/dev/null 2>&1; then \
		got=$$(shasum -a 256 "$$tmp/gtest.tar.gz" | cut -d' ' -f1); \
	else \
		got=$$(sha256sum "$$tmp/gtest.tar.gz" | cut -d' ' -f1); \
	fi; \
	if [ "$$got" != "$(GOOGLETEST_SHA256)" ]; then \
		echo "googletest checksum mismatch" >&2; \
		echo "  expected $(GOOGLETEST_SHA256)" >&2; \
		echo "  got      $$got" >&2; \
		exit 1; \
	fi; \
	tar -xzf "$$tmp/gtest.tar.gz" -C "$(dir $(GOOGLETEST_DIR))"; \
	touch $@

$(GOOGLETEST_DIR)/libgtest.a: $(GOOGLETEST_DIR)/.fetched
	cd $(GOOGLETEST_DIR) && \
	$(CXX) -std=c++20 -O2 -pthread -Igoogletest/include -Igoogletest -c googletest/src/gtest-all.cc -o gtest-all.o && \
	ar rcs libgtest.a gtest-all.o

$(GOOGLETEST_DIR)/libgtest_main.a: $(GOOGLETEST_DIR)/libgtest.a
	cd $(GOOGLETEST_DIR) && \
	$(CXX) -std=c++20 -O2 -pthread -Igoogletest/include -Igoogletest -c googletest/src/gtest_main.cc -o gtest_main.o && \
	ar rcs libgtest_main.a gtest_main.o

clean:
	rm -rf $(BUILD)
