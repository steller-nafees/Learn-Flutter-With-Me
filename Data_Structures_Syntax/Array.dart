void main() {
    List<int> arr = [1,2,3,4,5];

    print(arr);

    arr[0] = 30; // Update first element

    arr.add(20); // Add new element at the end

    print('New Array: $arr');
    arr.removeAt(2); // Remove element at index 2

    List<int> newArr = List.filled(10,2);
    print('New Filled Array: $newArr');

    for(int i=0; i<arr.length; i++) {
        print('Element at index $i: ${arr[i]}');
    }
    for(int val in newArr){
        print('Value: $val');
    }

    arr.insert(2,50); // Insert 50 at index 2
    print('Array after insertion: $arr');

    //Finding max
    int max=arr[0]; 
    for(int i=0; i<arr.length; i++){
        if(arr[i] > max){
            max = arr[i];
        }
    }
    print('Max = $max');

    //reversing array
    int left = 0;
    int right = arr.length - 1;

    while(left < right){
        int temp = arr[left];
        arr[left] = arr[right];
        arr[right] = temp;

        left++;
        right--;
    }
    print('Reversed Array: $arr');
    
    //Summing all elements of array
    int sum = 0; 
    for(int val in arr) {
        sum += val;
    }
}

//Array Declaration
