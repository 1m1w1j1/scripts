#!/bin/bash

#inits
SUBNET="192.168.1"
BATCH_SIZE=20

echo "Scanning $SUBNET.0/24 in batches of $BATCH_SIZE..."

counter=0

for i in {1..255}; do
    # Run ping in the background
    (
        if ping -c 1 -W 1 $SUBNET.$i > /dev/null 2>&1; then
            echo "$SUBNET.$i is up."
        fi
    ) &

    # Increment counter
    ((counter++))

    # If we reached the batch size, wait for this batch to finish
    if (( counter % BATCH_SIZE == 0 )); then
        wait
    fi
done

# Wait for any stragglers in the final batch
wait

echo "Scan complete."
