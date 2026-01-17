#!/bin/bash

#inits
#Specifies SUBNET for command line, uses 192.168.1 if blank"
SUBNET=${1:-"192.168.1"}
#Batch Size, 20 if left blank"
BATCH_SIZE=${2:-20}

echo "Scanning subnet: $SUBNET.0/24"
echo "Batch size: $BATCH_SIZE"
echo "-----------------------------"

counter=0

for i in {1..255}; do
    #pings the subnet 1 time with a wait of 1 second.
    #Down hosts passed to /dev/null
    #Done in batches to avoid flooding the network
    (
        if ping -c 1 -W 1 $SUBNET.$i > /dev/null 2>&1; then
            echo "$SUBNET.$i is up."
        fi
    ) &

    # Increment batch counter
    ((counter++))

    # If we reached the batch size, wait for this batch to finish
    if (( counter % BATCH_SIZE == 0 )); then
        wait
    fi
done

# Wait for any stragglers in the final batch
wait

echo "Scan complete."
