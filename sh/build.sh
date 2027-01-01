#!/bin/bash

cd ~/competitive/
# ソースファイルの決定
SOURCE_FILE="${1:-main.cpp}"

# atcoder/allのインクルードをチェック
ATCODER_ALL_USED=$(grep -c "#include <atcoder/" "$SOURCE_FILE")

# ACライブラリのパスチェック
AC_LIB_PATH="$HOME/competitive/ac-library"
if [ "$ATCODER_ALL_USED" -ge 1 ] && [ ! -d "$AC_LIB_PATH" ]; then
    echo "エラー: AC Libraryが見つかりません ($AC_LIB_PATH)"
    echo "以下のコマンドでインストールしてください:"
    echo "git clone https://github.com/atcoder/ac-library.git $AC_LIB_PATH"
    exit 1
fi

# コンパイルオプションの決定
CXX_FLAGS="-std=gnu++20 -O2 -Wall -Wextra "
if [ "$ATCODER_ALL_USED" -ge 1 ]; then
    CXX_FLAGS+=" -I $AC_LIB_PATH"
fi

# コンパイル実行
g++ $CXX_FLAGS "$SOURCE_FILE"
if [ $? -ne 0 ]; then
    exit 1
fi
exit 0