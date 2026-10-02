#!/usr/bin/bash

check_deps() {
    if ! type -p oscap >/dev/null 2>&1; then
        echo "oscap is not installed." >&2
        exit 1
    fi

    if ! oscap info /usr/share/xml/scap/ssg/content/ssg-fedora-ds.xml | grep "xccdf_org.ssgproject.content_profile_cis_server_l1" >/dev/null 2>&1; then
        echo "scap-security-guide is not probably installed (can't find profile)" >&2
        exit 1
    fi
}

run_test_before() {
    rm -f /reports/before_install.xml
    oscap xccdf eval \
        --profile xccdf_org.ssgproject.content_profile_cis_server_l1 \
        --results /reports/before_install.xml \
        /usr/share/xml/scap/ssg/content/ssg-fedora-ds.xml
    [[ -s /reports/before_install.xml ]]
}

run_test_after() {
    rm -f /reports/after_install.xml
    oscap xccdf eval \
        --profile xccdf_org.ssgproject.content_profile_cis_server_l1 \
        --results /reports/after_install.xml \
        /usr/share/xml/scap/ssg/content/ssg-fedora-ds.xml
    [[ -s /reports/after_install.xml ]]
}

run_test() {
    local arg
    arg="$1"
    if [[ "$arg" == "before" ]]; then
        run_test_before
    elif [[ "$arg" == "after" ]]; then
        run_test_after
    fi
}
