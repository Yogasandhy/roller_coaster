void main() {
  // sample case
  // final input = [2, 1, 5, 3, 4]; // output: 3
  // final input = [2, 5, 1, 3, 4]; // output: tidak bisa
  final input = [2, 1, 5, 3, 4];
  print('output: ${calculate(input)}');
}

String calculate(List<int> input) {
  List<int> current = [1, 2, 3, 4, 5];
  Map<int, int> swapCount = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
  int totalSwaps = 0;
  
  // proses dari belakang
  for (int targetPos = 4; targetPos >= 0; targetPos--) {
    int targetValue = input[targetPos];
    int currentPos = current.indexOf(targetValue);
    
    if (currentPos == targetPos) {
      continue;
    }
    
    int swapsNeeded = currentPos - targetPos;
    
    // cek batas maksimal 2 kali
    if (swapCount[targetValue]! + swapsNeeded > 2) {
      return 'Tidak bisa';
    }
    
    // tukar ke depan
    while (currentPos > targetPos) {
      int temp = current[currentPos];
      current[currentPos] = current[currentPos - 1];
      current[currentPos - 1] = temp;
      
      currentPos--;
      swapCount[targetValue] = swapCount[targetValue]! + 1;
      totalSwaps++;
    }
  }
  
  return totalSwaps.toString();
}