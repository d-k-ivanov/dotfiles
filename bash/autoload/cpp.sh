#!/usr/bin/env bash

export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# TODO: Refactor my CPP tempates before usage
# export CMAKE_GENERATOR="Ninja Multi-Config"
# export CMAKE_DEFAULT_BUILD_TYPE=Release

function setup-update-alternatives()
{
    # Clear existing GCC alternatives
    sudo update-alternatives --remove-all gcc 2>/dev/null || true
    sudo update-alternatives --remove-all g++ 2>/dev/null || true

    # add GCC 10
    if [[ -x "$(command -v gcc-10)" ]]; then
        sudo update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-10 110 --slave /usr/bin/g++ g++ /usr/bin/g++-10
    fi
    # add GCC 11
    if [[ -x "$(command -v gcc-11)" ]]; then
        sudo update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-11 110 --slave /usr/bin/g++ g++ /usr/bin/g++-11
    fi
    # add GCC 12
    if [[ -x "$(command -v gcc-12)" ]]; then
        sudo update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-12 120 --slave /usr/bin/g++ g++ /usr/bin/g++-12
    fi
    # add GCC 13
    if [[ -x "$(command -v gcc-13)" ]]; then
        sudo update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-13 130 --slave /usr/bin/g++ g++ /usr/bin/g++-13
    fi
    # add GCC 14
    if [[ -x "$(command -v gcc-14)" ]]; then
        sudo update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-14 140 --slave /usr/bin/g++ g++ /usr/bin/g++-14
    fi
    # add GCC 15
    if [[ -x "$(command -v gcc-15)" ]]; then
        sudo update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-15 150 --slave /usr/bin/g++ g++ /usr/bin/g++-15
    fi
    # add GCC 16
    if [[ -x "$(command -v gcc-16)" ]]; then
        sudo update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-16 160 --slave /usr/bin/g++ g++ /usr/bin/g++-16
    fi
    # add GCC 17
    if [[ -x "$(command -v gcc-17)" ]]; then
        sudo update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-17 170 --slave /usr/bin/g++ g++ /usr/bin/g++-17
    fi
}

function select-gcc()
{
    sudo update-alternatives --config gcc
}

function use-gcc()
{
    export CC=gcc
    export CXX=g++
}

function use-gcc-13()
{
    export CC=gcc-13
    export CXX=g++-13
}

function use-gcc-14()
{
    export CC=gcc-14
    export CXX=g++-14
}

function use-gcc-15()
{
    export CC=gcc-15
    export CXX=g++-15
}

function use-clang()
{
    export CC=clang
    export CXX=clang++
}

function use-clang-10()
{
    export CC=clang-10
    export CXX=clang++-10
}

function use-clang-11()
{
    export CC=clang-11
    export CXX=clang++-11
}

function use-clang-12()
{
    export CC=clang-12
    export CXX=clang++-12
}

function use-clang-13()
{
    export CC=clang-13
    export CXX=clang++-13
}

function use-clang-14()
{
    export CC=clang-14
    export CXX=clang++-14
}

function use-clang-15()
{
    export CC=clang-15
    export CXX=clang++-15
}

function use-clang-16()
{
    export CC=clang-16
    export CXX=clang++-16
}

function use-clang-17()
{
    export CC=clang-17
    export CXX=clang++-17
}

function use-clang-18()
{
    export CC=clang-18
    export CXX=clang++-18
}

function clang_format()
{
    local path="${1:-.}"
    local regex='.*\.\(c\|cc\|cpp\|cxx\|c\+\+\|cp\|h\|hh\|hpp\|hxx\|h\+\+\|hp\|inl\|inc\|ipp\|tpp\|tcc\|txx\|cu\|cuh\)'
    find "$path" -regex "$regex" -exec clang-format -style=file -i {} \;
}

alias cppck="cppcheck -j8 --enable=all --force "
alias cppcki="cppck --inline-suppr "
alias cppckif="cppcki --suppressions-list=cppcheck-suppressions.txt "

function cppckxml()
{
    cppck --xml --xml-version=2 $@ 2>cppcheck.xml
}

function cppckixml()
{
    cppcki --xml --xml-version=2 $@ 2>cppcheck.xml
}

function cppckifxml()
{
    cppckif --xml --xml-version=2 $@ 2>cppcheck.xml
}
