#!/bin/sh
set -eu
grep -q '^ARCHS = arm64$' Makefile
grep -q 'iphone:clang:latest:12.0' Makefile
grep -q 'firmware (>= 12.0)' control
grep -q 'firmware (<< 13.0)' control
grep -q 'mobilesubstrate' control
grep -q 'iphoneos-arm64' control
echo "Basic iOS 12 package configuration checks passed."
