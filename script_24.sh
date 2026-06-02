if [[ "$#" -lt 2 || "$#" -gt 3 ]]; then
    echo "usage: $0 <suffix> <output_file> [search_dir]" >&2
    exit 1
fi

SUFFIX=$1
OUTPUT_FILE=$2
SEARCH_DIR=${3:-.}

if [ ! -d "$SEARCH_DIR" ]; then
    echo "error: '$SEARCH_DIR' doesnt exist" >&2
    exit 1
fi

if [ -e "$OUTPUT_FILE" ]; then
    if [ ! -f "$OUTPUT_FILE" ]; then
        echo "error: '$OUTPUT_FILE' is not a file that can be used" >&2
        exit 1
    fi
fi

> "$OUTPUT_FILE"

echo "searching non-executable files with suffix '$SUFFIX' in '$SEARCH_DIR' ..."

count=0
while read -r size block filename; do
    if (( size % block == 0 )); then
	    echo "$filename (Size: $size byte(s), block_size: $block)" >> "$OUTPUT_FILE"
        ((count++))
    fi	
done < <(find "$SEARCH_DIR" -type f -name "*$SUFFIX" ! -executable -exec stat --format="%s %B %n" {} +)

echo "found $count applicable files"
echo "results are saved into '$OUTPUT_FILE'"
