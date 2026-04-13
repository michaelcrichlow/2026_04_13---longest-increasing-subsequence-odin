longest_increasing_subsequence :: proc(l: []int) -> int {
    if len(l) == 0 do return 0

    // (1.) Create an array the length of the input array (`l`) to store 
    //      the longest increasing subsequence length at each index
    local_array := make([dynamic]int, len(l))
    defer delete(local_array)
    // local_array: [0, 0, 0, 0, 0, 0, 0, 0]
    
    // (1a.) Set each value to 1
    for &val in local_array {
        val = 1
    }
    // local_array: [1, 1, 1, 1, 1, 1, 1, 1]

    // (2.) Iterate through the array and calculate the LIS length at each index
    for i in 1 ..< len(l) {
        for j in 0 ..< i {
            if l[i] > l[j] {
                local_array[i] = max(local_array[i], local_array[j] + 1)
            }
        }
    }
    // local_array: [1, 1, 1, 2, 2, 3, 4, 4]
    
    // (3.) Return the maximum value in the LIS array, which 
    //      represents the length of the longest increasing subsequence
    return max_iterable(local_array[:])
}

print(longest_increasing_subsequence({10,9,2,5,3,7,101,18}))    // 4
print(longest_increasing_subsequence({10, 5, 100, 11 ,12, 13})) // 4
