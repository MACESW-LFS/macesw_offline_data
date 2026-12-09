#!/bin/bash

# 获取当前脚本所在的路径
SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# 设置MACESW_DATA_DIR环境变量为当前脚本所在的路径
export MACESW_DATA_DIR=$SCRIPT_DIR
