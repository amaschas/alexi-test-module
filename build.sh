#!/bin/sh
cd `dirname $0`

# 1 minute delay with messages every 3 seconds
# echo "Starting 1 minute delay..."
# i=1
# while [ $i -le 20 ]; do
#     echo "$(($i * 3)) seconds elapsed..."
#     sleep 3
#     i=$((i + 1))
# done
# echo "1 minute delay complete!"

# Create a virtual environment to run our code
VENV_NAME="venv"
PYTHON="$VENV_NAME/bin/python"

if ! $PYTHON -m pip install pyinstaller -Uqq; then
    exit 1
fi

$PYTHON -m PyInstaller --onefile --hidden-import="googleapiclient" src/main.py
tar -czvf dist/archive.tar.gz meta.json ./dist/main
