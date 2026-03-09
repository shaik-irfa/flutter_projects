import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FirebaseDbScreen extends StatefulWidget {
  const FirebaseDbScreen({super.key});

  @override
  State<FirebaseDbScreen> createState() => _FirebaseDbScreenState();
}
class _FirebaseDbScreenState extends State<FirebaseDbScreen> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController agecontroller = TextEditingController();

  final CollectionReference studentCollection =
      FirebaseFirestore.instance.collection("students");

  Future<void> addData() async {
    if (namecontroller.text.isEmpty || agecontroller.text.isEmpty) return;

    final snapShort = await studentCollection.get();
    int nxtId = snapShort.size + 1;

    await studentCollection.add({
      "studentId": nxtId,
      "studentName": namecontroller.text,
      "studentAge": int.tryParse(agecontroller.text),
    });
    namecontroller.clear();
    agecontroller.clear();
  }

  // --------------------- UPDATE DATA ---------------------
  void updateDialog(String docId, String prevName, int prevAge) {
    namecontroller.text = prevName;
    agecontroller.text = prevAge.toString();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Update Student"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: namecontroller,
                decoration: const InputDecoration(
                    labelText: "Name", border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: agecontroller,
                decoration: const InputDecoration(
                    labelText: "Age", border: OutlineInputBorder()),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                namecontroller.clear();
                agecontroller.clear();
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                await studentCollection.doc(docId).update({
                  "studentName": namecontroller.text,
                  "studentAge": int.tryParse(agecontroller.text),
                });

                namecontroller.clear();
                agecontroller.clear();

                Navigator.pop(context);
              },
              child: const Text("Update"),
            ),
          ],
        );
      },
    );
  }

  
  Future<void> deleteStudent(String docId) async {
    await studentCollection.doc(docId).delete();
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Firebase DB Screen"),
      ),
      body: Column(
        children: [
          
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                TextFormField(
                  controller: namecontroller,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Name",
                    hintText: "Enter student name",
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: agecontroller,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Age",
                    hintText: "Enter student age",
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                    onPressed: () {
                      addData();
                    },
                    child: const Text("Submit")),
              ],
            ),
          ),

          const Divider(),

          
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
                stream:
                    studentCollection.orderBy("studentId").snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("No students found"));
                  }

                  final data = snapshot.data!.docs;

                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final doc = data[index];
                      final student = {
                        "id": doc.id,
                        "studentName": doc["studentName"],
                        "studentAge": doc["studentAge"],
                        "studentId": doc["studentId"],
                      };

                      return ListTile(
                        leading: Text("${student["studentId"]}"),
                        title: Text(
                            "${student["studentName"]}   Age: ${student["studentAge"]}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            
                            IconButton(
                              onPressed: () {
                                updateDialog(
                                  student["id"],
                                  student["studentName"],
                                  student["studentAge"],
                                );
                              },
                              icon: const Icon(Icons.edit),
                            ),

                           
                            IconButton(
                              onPressed: () {
                                deleteStudent(student["id"]);
                              },
                              icon: const Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }),
          ),
        ],
      ),
    );
  }
}
