check_status() {
    if [[ -f app.py ]]; then
        return 0
    else
        return 1
    fi
}

if check_status; then
    echo "Application file exists"
else
    echo "Application file missing"
fi
