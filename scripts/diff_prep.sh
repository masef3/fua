#!/usr/bin/bash

prep_diff() {
    diff -u \
        <(xmlstarlet sel -t -m "//*[local-name()='rule-result']" -v "@idref" -o " -> " -v "./*[local-name()='result']" -n "$1") \
        <(xmlstarlet sel -t -m "//*[local-name()='rule-result']" -v "@idref" -o " -> " -v "./*[local-name()='result']" -n "$2")
}

