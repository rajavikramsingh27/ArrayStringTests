
// find smallest

let array = [5, 15, 22, 1, -15, -24]

/*
 
 Find the largest element in an array
 Find the smallest element in an array

 Find second largest element
 Find second smallest element

 Find Kth largest element
 Find Kth smallest element
 
 */

func smallest(from array: [Int]) {
    var smallest = array[0]
    
    for i in 0..<array.count {
        if array[i] < smallest {
            smallest = array[i]
        }
    }
    
    print(smallest)
}

//smallest(from: array)

// find smallest and largest value
func largeest(from array: [Int]) {
    var largeest = array[0]
    
    for i in 0..<array.count {
        if array[i] > largeest {
            largeest = array[i]
        }
    }
    
    print(largeest)
}

//largeest(from: array)

// Reverse an array
func reverseArray(from array: [Int]) {
    var reversedArray = array
    
    for i in 0..<reversedArray.count where i < reversedArray.count-1-i {
        let temp = reversedArray[i]
        reversedArray[i] = reversedArray[reversedArray.count-1-i]
        reversedArray[reversedArray.count-1-i] = temp
        
        print("\(i) and \(reversedArray.count-1-i) ---- \(reversedArray)")
    }
    
    /*
    var startIndex = 0
    var endIndex = array.count-1
    
    while startIndex < endIndex {
        let temp = reversedArray[startIndex]
        reversedArray[startIndex] = reversedArray[endIndex]
        reversedArray[endIndex] = temp
        
        startIndex+=1
        endIndex-=1
    }
    */
    
    print(array)
    print(reversedArray)
}

//reverseArray(from: array)

/*
 Insert an element at:

 Beginning

 End

 Given index

 Delete an element from:

 Beginning

 End

 Given index
 
 Rotate an array left

 Rotate an array right


 */


//Insert element at last
func insertElementAtLast(for array: [Int]) {
    var arrayUpdated = array
    
    let newValue = 6
    
    arrayUpdated.append(6)
}

//Insert element at last
func insertElementAtPosition(for array: [Int], at position: Int, newValue: Int ) {
    var arrayUpdated = array
    
    if position <= arrayUpdated.count-1 && position >= 0 {
        arrayUpdated.append(0)
        
        var indexMax = arrayUpdated.count-1
        
        while indexMax > 0 {
            arrayUpdated[indexMax] = arrayUpdated[indexMax-1]
            indexMax-=1
        }
        
        arrayUpdated[position] = newValue
    }
    
    print(arrayUpdated)
}

//insertElementAtPosition(for: array, at: 0, newValue: 2)

func insertElementAtPositionOption2(for array: [Int], at position: Int, newValue: Int) {
    var arrayUpdated = [Int](repeating: -1, count: 10)
    
    arrayUpdated[0] = 11
    arrayUpdated[1] = 12
    arrayUpdated[2] = 13
    arrayUpdated[3] = 14
    arrayUpdated[4] = 15
    arrayUpdated[5] = 16
    
    print(arrayUpdated)
}

//insertElementAtPositionOption2(for: array, at: 2, newValue: 2)

/*
 
🔹 4. Frequency & Duplicate Problems

 1. Count frequency of each element

 2. Find duplicate elements

 3. Find first repeating element

 4. Find non-repeating elements

 5. Remove duplicates from sorted array

 6. Remove duplicates from unsorted array

 7. Find element with maximum frequency

 8. Find element with minimum frequency
 
 */

func frequencyCheck<T: Hashable>(array: [T]) {
    // 1. Create an empty dictionary to store counts
    var counts: [T: Int] = [:]
    
    // 2. Loop through the array
    for item in array {
        if let currentCount = counts[item] {
            counts[item] = currentCount + 1
        } else {
            counts[item] = 1
        }
    }
    
    // 3. Find and print duplicates
    print("--- All Counts ---")
    for (key, value) in counts {
        if value > 1 {
            print("\(key) is a duplicate: appears \(value) times")
        } else {
            print("\(key) appears \(value) time")
        }
    }
}

// Find Kth largest element

func findKthLargest(array: [Int], k: Int) {
    guard k > 0 && k < array.count else {
        print("Index Invalid ...")
        return
    }
    
    var arrayNew = array
    
    print(arrayNew)
    
    for i in 0..<k {
        var maxValuesIndex = i
        
        for j in i+1..<arrayNew.count {
            if arrayNew[j] > arrayNew[i] {
                maxValuesIndex = j
            }
        }
        
        let temp = arrayNew[i]
        arrayNew[i] = arrayNew[maxValuesIndex]
        arrayNew[maxValuesIndex] = temp
        
        print(arrayNew)
    }
}

//findKthLargest(array: array, k: 3)

/*
 
 Find sum of all subarrays

 Find maximum subarray sum (Kadane’s Algorithm)

 Find minimum subarray sum

 Find subarray with given sum

 Count subarrays with sum = K

 Longest subarray with given sum

 Smallest subarray with sum ≥ K

 Print all subarrays
 
 */

func displayPossibleAllSubArrays() {
    let arr = [1, 2, 3, 4, 1, 2, 3]
    
    var arrays = [[Int]]()
    var sum = 0
    
    for i in 0..<arr.count {
        var subarray: [Int] = []
        var currentSubarraySum = 0
        
        for j in i..<arr.count {
            subarray.append(arr[j])
            arrays.append(subarray)
            
            currentSubarraySum = currentSubarraySum+arr[j]
            sum = sum+currentSubarraySum
        }
    }
    print(sum)
    print(arrays)
}

//displayPossibleAllSubArrays()

//Maximum and minimum Subarray Sum
func displayMaxMinSumSubArrays() {
    let arr = [4, 11, 2, 3]
    
    var maxSum = arr[0]
    var minSum = arr[0]
    
    for i in 0..<arr.count {
        var currentSubarraySum = 0
        
        for j in i..<arr.count {
            currentSubarraySum = currentSubarraySum+arr[j]
            
            if currentSubarraySum > maxSum {
                maxSum = currentSubarraySum
            }
            
            if currentSubarraySum < minSum {
                minSum = currentSubarraySum
            }
        }
    }
    print(maxSum)
    print(minSum)
}

//print(displayMaxMinSumSubArrays())

/*
 🔹 6. Two-Pointer & Sliding Window
 */

func twoSum(array: [Int], target: Int) {
    for i in 0..<array.count {
        for j in i+1..<array.count {
            if array[i]+array[j] == target {
                print("\(array[i])+\(array[j]) = \(target)")
            }
        }
    }
}

//twoSum(array: array, target: 6)

/*
 
 🔹 8. Mathematical & Logical Problems
 
 Find missing number in array
 
 Find multiple missing numbers
 
 Find repeating and missing number
 
 */

func findMissing(_ arr: [Int?]) -> Int {
    let n = arr.count

    for i in 0..<n {
        if arr[i] == nil {

            // Case 1: Missing in middle
            if i > 0 && i < n - 1,
               let prev = arr[i - 1],
               let next = arr[i + 1] {

                return (prev + next) / 2
            }

            // Case 2: Missing at start
            if i == 0,
               let next = arr[1],
               let next2 = arr[2] {

                return next - (next2 - next)
            }

            // Case 3: Missing at end
            if i == n - 1,
               let prev = arr[n - 2],
               let prev2 = arr[n - 3] {

                return prev + (prev - prev2)
            }
        }
    }
    return -1
}

//print(findMissing([1, 2, nil, 4, 5, 6]))          // 3
//print(findMissing([0, 1, 1, 2, 3, 5, nil, 13]))   // 9
//print(findMissing([1, 4, 7, nil, 13, 16]))       // 10
//print(findMissing([2, 4, 6, 10, nil, 14]))       // 12
//print(findMissing([0, 1, 3, 6, nil, 15, 19, 26])) // 10

//let array_1 = [nil, 2, 3, 4, 5, 6] // --> +1
//let array_2 = [nil, 1, 1, 2, 3, 5, 8, 13] // --> let _ = [0, 1, 1, 2, 3, 5, 8, 13]
//let array_3 = [nil, 4, 7, 10, 13, 16] // --> let _ = [1, 4, 7, 10, 13, 16] --> +3
//let array_4 = [nil, 4, 6, 10, 12, 14] // --> let _ = [2, 4, 6, 8, 10, 12, 14] --> *2
//let array_5 = [nil, 3, 6, 10, 15, 21, 28] // --> let _ = [nil, 3, 6, 10, 15, 21, 28] --> +2, +3, +4, +...

//let array_1 = [1, 2, 3, 4, 5, nil] // [1, 2, 3, 4, 5, 6] --> +1
//let array_2 = [0, 1, 1, 2, 3, 5, 8, nil] // --> let _ = [0, 1, 1, 2, 3, 5, 8, 13]
//let array_3 = [1, 4, 7, 10, 13, nil] // --> let _ = [1, 4, 7, 10, 13, 16] --> +3
//let array_4 = [2, 4, 6, 10, 12, nil] // --> let _ = [2, 4, 6, 8, 10, 12, 14] --> *2
//let array_5 = [1, 3, 6, 10, 15, 21, nil] // --> let _ = [nil, 3, 6, 10, 15, 21, 28] --> +2, +3, +4, +...
//
//print(findMissing(array_1))
//print(findMissing(array_2))
//print(findMissing(array_3))
//print(findMissing(array_4))
//print(findMissing(array_5))

func longestConsecutive(_ array: [Int]) -> [Int] {
    var longest: [Int] = []
    
    for var current in array {
        // Start only if this is the beginning
        if !array.contains(current - 1) {
            print(current)
            var temp: [Int] = [current]
            
            while array.contains(current + 1) {
                current += 1
                temp.append(current)
            }
            
            if temp.count > longest.count {
                longest = temp
            }
        }
    }
    
    print(longest)
    
    return longest
}

let arr = [100, 4, 200, 11, 3, 2, 6, 9, 8, 7]
let arr_1 = [1, 2, 3, 4, 5, 6, 8, 9, 10, 13, 0]

//longestConsecutive(arr_1)

func patternMatchingNaive(text: String, pattern: String) {
    let arrText = Array(text)
    let arrPattern = Array(pattern)
    
    let n = arrText.count
    let m = arrPattern.count
    
    // Safety check: if pattern is longer than text, it can't match
    if m > n { return }
    
    for i in 0...(n - m) {
        var isMatch = true
        
        for j in 0..<m {
            if arrText[i + j] != arrPattern[j] {
                isMatch = false
                break // Stop checking this position as soon as one char fails
            } else {
                print(arrText[i + j])
            }
        }
        
        if isMatch {
            print("Pattern found at index: \(i)")
        }
    }
}

//patternMatchingNaive(text: "abcdabc", pattern: "abc")

func computePi(pattern: [Character]) -> [Int] {
    let m = pattern.count
    var pi = Array(repeating: 0, count: m)
    
    var len = 0   // length of previous longest prefix
    var i = 1
    
    while i < m {
        if pattern[i] == pattern[len] {
            len += 1
            pi[i] = len
            i += 1
        } else {
            if len != 0 {
                len = pi[len - 1]
            } else {
                pi[i] = 0
                i += 1
            }
        }
    }
    return pi
}

//computePi(pattern: Array("abcdabc"))

func prefixesOnly<T>(array: [T]) -> [[T]] {
    var prefixArrays = [[T]]()
    var currentSubarray: [T] = []
    
    for i in 0..<array.count-1 {
        currentSubarray.append(array[i])
        prefixArrays.append(currentSubarray)
    }
        
    return prefixArrays
}

//print(prefixesOnly(array: Array("abcaby")))

func suffixOnly<T>(array: [T]) -> [[T]] {
    var prefixArrays = [[T]]()
    var currentSubarray: [T] = []
    
    for i in stride(from: array.count-1, through: 1, by: -1) {
        currentSubarray.insert(array[i], at: 0)
        prefixArrays.append(currentSubarray)
    }
    
    return prefixArrays
}

//print(suffixOnly(array: Array("abcaby")))

// String pattern matching using KMP algorithm

func computePITable(for pattern: [Character]) -> [Int] {
    let m = pattern.count
    var pi = Array(repeating: 0, count: m)
    
    var length = 0
    var i = 1
    
    while i < m {
        if pattern[i] == pattern[length] {
            length = length+1
            pi[i] = length
            i+=1
        } else {
            if length != 0 {
                length = pi[length-1]
            } else {
                pi[i] = 0
                i+=1
            }
        }
    }
    
    return pi
}

//print(computePi(pattern: Array("abcdabc")))

func searchString(for pattern: [Character], in text: [Character]) {
    let piTable = computePi(pattern: pattern)
    print(piTable)
    
    let n = text.count
    let m = pattern.count
    
    var i = 0
    var j = 0
    
    while i < n {
        if text[i] == pattern[j] {
            i+=1
            j+=1
        } else {
            if j != 0 {
                j = piTable[j-1]
            } else {
                i+=1
            }
        }
        
        if j == m {
            print("matched")
            print("index \(i-j)")
            print("no of shift \(i-m)")
            j = piTable[j-1]
        }
    }
}

searchString(for: Array("abc"), in: Array("xyzabcdabce"))
