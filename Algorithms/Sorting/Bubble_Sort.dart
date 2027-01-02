void bubbleSort(List<int> arr) {
    int n = arr.length;
    bool swapped;

    for(int i=0; i < n-1 ; i++){
        swapped = false;
        for(int j = 0; j < n - i- 1; j++){
            if(arr[j] > arr[j+1]){
                int temp = arr[j];
                arr[j] = arr[j+1];
                arr[j+1] = temp;
                swapped = true;
            }
            print('i = $i');
            if(!swapped) break;
        }
    }
}
void main(){
    List<int> arr = [5, 1, 4, 2, 8];
    print('Before sort : $arr');

    bubbleSort(arr);
    print('After sort : $arr');
}