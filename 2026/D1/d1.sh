# Load all the data.
PATH_TO_TEST_DATA="data.dat"
# Read the data into an array
DATA=($(cat "$PATH_TO_TEST_DATA"))

# print the data
echo "Data read from file:"
for i in "${DATA[@]}"; do
    echo "$i"
done


# sorting the data in decending order 
sorted_data=($(for i in "${DATA[@]}"; do echo "$i"; done | sort -nr | head -n 10))

# sort by frequency of occurrence
sorted_by_frequency=($(for i in "${DATA[@]}"; do echo "$i"; done | sort | uniq -c | sort -nr | awk '{print $2}'))  


# print the sorted data
echo "Top 10 by frequency:"
for i in "${sorted_by_frequency[@]}"; do
    echo "$i"
done

# print the least 10 by frequency
echo "Least 10 by frequency:"
for i in "${sorted_by_frequency[@]: -10}"; do
    echo "$i"
done

# take the first 3 and multiply them together
echo ""
echo "Part 1: Multiplying the top 3 numbers:"
top_3=("${sorted_by_frequency[@]:0:3}")
result=1
for i in "${top_3[@]}"; do
    result=$((result * i))
done
echo "Result of Top multiplication: $result"
echo ""
echo "Part 2: Multiplying the last 3 numbers:"
last_3=("${sorted_by_frequency[@]: -3}")
result=1
for i in "${last_3[@]}"; do
    result=$((result * i))
done

echo "Result of Last multiplication: $result"