#!/bin/sh
cd `dirname $0`

# 5 minute delay with messages every minute
# echo "Starting 5 minute delay..."
# i=1
# while [ $i -le 5 ]; do
#     echo "Minute $i of 5 elapsed..."
#     sleep 60
#     i=$((i + 1))
# done
# echo "5 minute delay complete!"

# Create a virtual environment to run our code
VENV_NAME="venv"
PYTHON="$VENV_NAME/bin/python"

if ! $PYTHON -m pip install pyinstaller -Uqq; then
    exit 1
fi

$PYTHON -m PyInstaller --onefile --hidden-import="googleapiclient" src/main.py
tar -czvf dist/archive.tar.gz meta.json ./dist/main
