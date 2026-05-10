import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sorting & Searching',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Controller input angka
  final List<TextEditingController> controllers =
      List.generate(10, (_) => TextEditingController());

  // Controller pencarian
  final TextEditingController searchController = TextEditingController();

  List<int> numbers = [];

  String sortResult = "";
  String searchResult = "";

  // Mengambil input angka
  void getNumbers() {
    numbers = controllers
        .map((e) => int.tryParse(e.text) ?? 0)
        .toList();
  }

  // Bubble Sort
  void bubbleSort() {
    getNumbers();

    for (int i = 0; i < numbers.length - 1; i++) {
      for (int j = 0; j < numbers.length - i - 1; j++) {
        if (numbers[j] > numbers[j + 1]) {
          int temp = numbers[j];
          numbers[j] = numbers[j + 1];
          numbers[j + 1] = temp;
        }
      }
    }

    setState(() {
      sortResult = "Hasil Bubble Sort:\n${numbers.join(', ')}";
    });
  }

  // Binary Search
  void binarySearch() {
    getNumbers();
    numbers.sort();

    int target = int.tryParse(searchController.text) ?? 0;

    int left = 0;
    int right = numbers.length - 1;
    int foundIndex = -1;

    while (left <= right) {
      int mid = (left + right) ~/ 2;

      if (numbers[mid] == target) {
        foundIndex = mid;
        break;
      } else if (numbers[mid] < target) {
        left = mid + 1;
      } else {
        right = mid - 1;
      }
    }

    setState(() {
      if (foundIndex != -1) {
        searchResult =
            "Hasil Binary Search:\n"
            "Data ditemukan!\n"
            "Angka $target berada pada index ke-$foundIndex";
      } else {
        searchResult =
            "Hasil Binary Search:\n"
            "Data tidak ditemukan!";
      }
    });
  }

  // Reset semua data
  void resetData() {
    for (var controller in controllers) {
      controller.clear();
    }

    searchController.clear();

    setState(() {
      numbers.clear();
      sortResult = "";
      searchResult = "";
    });
  }

  // Widget input angka
  Widget buildInput(int index) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: TextField(
        controller: controllers[index],
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: 'Angka ${index + 1}',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.blue.shade50,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,

      appBar: AppBar(
        title: const Text('Sorting & Searching'),
        centerTitle: true,
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),

          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),

            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                      ),
                    ],
                  ),

                  child: Column(
                    children: [
                      const Text(
                        'Input 10 Angka',
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.blue,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Input angka
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 10,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 3,
                        ),
                        itemBuilder: (context, index) {
                          return buildInput(index);
                        },
                      ),

                      const SizedBox(height: 20),

                      // Input pencarian
                      TextField(
                        controller: searchController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Cari Angka',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.blue.shade50,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Tombol
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: bubbleSort,
                              icon: const Icon(Icons.sort),
                              label: const Text('Bubble Sort'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: binarySearch,
                              icon: const Icon(Icons.search),
                              label: const Text('Binary Search'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.indigo,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Reset
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: resetData,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Reset'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            foregroundColor: Colors.white,
                            padding:
                                const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Hasil
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              sortResult,
                              style: const TextStyle(fontSize: 18),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              searchResult,
                              style: const TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}