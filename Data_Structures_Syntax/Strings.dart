void main(){
    String s = "Hello, World!";
    print(s);
    print(s.length);

    print(s[0]);
    //traversal
    for(int i = 0; i < s.length; i++){
        print(s[i]);
    }

    //reverse string
    String reversed = s.split('').reversed.join('');
    print(reversed);

    if(s.contains("World")) {
        print("The string contains 'World'");
    } else {
        print("The string does not contain 'World'");
    }

//Equality check
    if(s == reversed) {
        print("The string is a palindrome");
    } else {
        print("The string is not a palindrome");
    }

    // == operator checks for value equality
   
    //Check palindrome using boolean function
    bool isPalindrome(String str) {
        int left = 0, right = str.length - 1;
        while(left < right) {
            if(str[left] != str[right]) {
                return false;
            }
            left++; 
            right--;
        }
        return true;//if the loop completes without returning false, the string is a palindrome

        String testString = "racecar";
        String? optionalString = null;//nullable string
        //? operator checks for null before accessing the property
        //means it can be null and if it is null, it will not throw an error
    }



}