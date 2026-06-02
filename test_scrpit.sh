TARGET_DIR=${1:-test_env}

if [[ ! -d "$TARGET_DIR" ]]; then
    mkdir "$TARGET_DIR" && cd "$TARGET_DIR"
else
    echo "'$TARGET_DIR' already exists"
    exit 0
fi

truncate -s 4096 match1.zip

truncate -s 8192 match2.zip

touch match3.zip

echo "nalsjjljjf blablabla meow" > ignore1.zip

truncate -s 4096 ignore2.zip
chmod +x ignore2.zip

echo "successfully creaeted directory with test files: '$TARGET_DIR'"
