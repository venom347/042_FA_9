// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: HomePage(),
//     );
//   }
// }
// class HomePage extends StatefulWidget{
//   @override
//   State<HomePage> createState() => _HomePage();
// }
// class _HomePage extends State<HomePage>{
//   final TextEditingController _noteController = TextEditingController();
//   String _savedNote = '';
//   void _saveNote() {
//     setState(() {
//       _savedNote = _noteController.text;
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Note Easy'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(18),
//         child: Column(
//           children: [
//             TextField(
//               controller: _noteController,
//               maxLines: 4,
//               decoration: InputDecoration(
//                 labelText: 'Enter Your Note',
//                 hintText: 'Write something...',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 )
//               )
//             ),
//             const SizedBox(height: 10),
//             ElevatedButton.icon(
//               onPressed: _saveNote,
//               icon: const Icon(Icons.save),
//               label: const Text('save note'),
//               style: ElevatedButton.styleFrom(
//                 minimumSize: const Size(double.infinity, 50),
//               ),
//             )
//           ]
//         )
//       )
//     );
//   } 
// }


// // --------------------------------------------------------------------
// import 'package:flutter/material.dart';
// void main() {
//   runApp(NoteApp());
// }
// class NoteApp extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: HomePage(),
//     );
//   }
// }
// class HomePage extends StatefulWidget{
//   @override
//   State<HomePage> createState() => _HomePage();
// }
// class _HomePage extends State<HomePage>{
//   final TextEditingController _textController = TextEditingController();
//   String _savedNote = '';
//   void _saveNote() {
//     setState(() {
//       _savedNote = _textController.text;
//       _textController.clear();
//     });
//   }
//   void _deleteNote() {
//     setState((){
//       _savedNote = '';
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Note Easy'),
//         backgroundColor: Colors.deepPurple,
//         foregroundColor: Colors.white,
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             TextField(
//               controller: _textController,
//               maxLines: 4,
//               decoration: InputDecoration(
//                 labelText: 'Enter your note!',
//                 hintText: 'write something...',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 prefixIcon: Icon(Icons.edit_note),
//               ),
//             ),
//             const SizedBox(height: 10),
//             ElevatedButton.icon(
//               onPressed: _saveNote,
//               icon: Icon(Icons.save),
//               label: Text('save note'),

//             ),
//             const SizedBox(height: 24),
//             Container(
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: Colors.deepPurple.shade100),
//               ),
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Icon(Icons.note_alt, color: Colors.deepPurple),
//                       const SizedBox(width: 8),
//                       Text(
//                         'Saved Note',
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.deepPurple.shade600,
//                         ),
//                       ),
//                       const Spacer(),
//                       if(_savedNote.isNotEmpty) 
//                         IconButton(
//                           icon: const Icon(Icons.delete, color:Colors.red),
//                           onPressed: _deleteNote,
//                           tooltip: 'delete saved note',
//                         )
//                     ]
//                   ),
//                   const Divider(),
//                   const SizedBox(height: 8),
//                   if(_savedNote.isEmpty)
//                     Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(32),
//                         child: Text(
//                           'No note save yet',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(color: Colors.grey.shade600),
//                         ),
//                       ),
//                     )
//                   else 
//                     Container(
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Text(
//                         _savedNote,
//                         style: const TextStyle(fontSize: 16, height: 1.5),
//                       ),
//                     ),
//                 ],
//               ),
//             ),            
//           ],
//         ),
//       ),
//     );
//   }
//   @override
//   void dispose() {
//     _textController.dispose();
//     super.dispose();
//   }
// }


//------------------------------------------------------
// import 'package:flutter/material.dart';
// void main() {
//   runApp(MultipleNotesApp());
// }
// class MultipleNotesApp extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: HomePage(),
//     );
//   }
// }
// class HomePage extends StatefulWidget{
//   @override
//   State<HomePage> createState() => _HomePage();
// }
// class _HomePage extends State<HomePage> {
//   final TextEditingController _textController = TextEditingController();
//   List<String> _notes = [];
//   void _addNote() {
//     if(_textController.text.isNotEmpty) {
//       setState((){
//         _notes.add(_textController.text);
//         _textController.clear();
//       });
//     }
//   }
//   void _deleteNote(int index) {
//     setState((){
//     _notes.removeAt(index);
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Note Lists'),
//         backgroundColor: Colors.orange,
//         foregroundColor: Colors.white,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _textController,
//                     decoration: InputDecoration(
//                       hintText: 'Write note',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                   ),
//                 ) ,
//                 const SizedBox(width: 8),
//                 FloatingActionButton(
//                   onPressed: _addNote,
//                   child: const Icon(Icons.add),
//                 ),
//               ]
//             ),
//             const SizedBox(height: 16),
//             Expanded(
//               child: _notes.isEmpty
//                 ? Center(
//                   child: Text(
//                     'No note saved yet',
//                     style: TextStyle(color: Colors.grey.shade600),
//                   ),
//                 )
//                 : ListView.builder(
//                     itemCount: _notes.length,
//                     itemBuilder: (context, index) {
//                       return Card(
//                         margin: const EdgeInsets.symmetric(vertical: 8),
//                         child: ListTile(
//                           leading: CircleAvatar(
//                             child: Text('${index + 1}'),
//                           ),
//                           title: Text(_notes[index]),
//                           trailing: IconButton(
//                             icon: const Icon(Icons.delete, color: Colors.red),
//                             onPressed: () => _deleteNote(index),
//                           ),
//                         ),
//                       );
//                     }

//                 )
//             ),

//           ]
//         )
//       )
//     );
//   }
//   @override
//   void dispose() {
//     _textController.dispose();
//     super.dispose();
//   }
// }

// import 'package:flutter/material.dart';
// void main() {
//   runApp(demoApp());
// }
// class demoApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: HomePage(),
//     );
//   }
// }
// class HomePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.all(16),
        // child: Row(
        //   // children: [
        //   //   // Text('Hello world'),
        //   //   Container(color: Colors.red, height: 50),
        //   //   Container(color: Colors.blue, height: 50),
        //   //   Container(color: Colors.green, height: 50),
        //   // ],
        //   // children: [
        //   //   Expanded(
        //   //     child: Container(color: Colors.red, height: 50),
        //   //   ),
        //   //   Expanded(
        //   //     child: Container(color: Colors.blue, height: 50),
        //   //   ),
        //   //   Expanded(
        //   //     child: Container(color: Colors.green, height: 50),
        //   //   ),
        //   // ],
        //   children: [
        //     Expanded(
        //       child: ElevatedButton(
        //         onPressed: (){},
        //         child: Text('Button-1'),
        //       ),
        //     ),
        //     const SizedBox(width: 8),
        //     Expanded(
        //       child: ElevatedButton(
        //         onPressed: () {},
        //         child: Text('Button-2'),
        //       ),
        //     ),
        //     const SizedBox(width: 8),
        //     Expanded(
        //       child: ElevatedButton(
        //         onPressed: (){},
        //         child: Text('Button-3'),
        //       ),
        //     ),
        //   ],
        // ),
//         child: Container(
//           height: 600,
//           width: 200,
//           color: Colors.greenAccent,
//           child: Column(
//             children: [
//               Expanded(
//                 flex: 1,
//                 child:ElevatedButton(
//                   onPressed: (){},
//                   child: Text('Button-1'),
//                 ),
//               ),
//               // const SizedBox(height: 10),
//               Expanded(
//                 flex: 1,
//                 child: ElevatedButton(
//                   onPressed: (){},
//                   child: Text('Button-2'),
//                 ),
//               ),
//               Expanded(
//                 flex: 1,
//                 child: ElevatedButton(
//                   onPressed: (){},
//                   child: Text('Button-3'),
//                 ),
//               ),
//             ]
//           )
//         ),
//       ),
//     );
    
//   }
// }


// ----------------------------------------------------
// import 'package:flutter/material.dart';
// void main() {
//   runApp(PostCard());
// }
// class PostCard extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: HomePage(),
//     );
//   }
// }
// class HomePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Card(
//         margin: const EdgeInsets.all(8),
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             // mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               CircleAvatar(
//                 radius: 25,
//                 backgroundColor: Colors.blue,
//                 child: const Icon(Icons.person, color: Colors.white),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'john doe',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 4),
//                     Text('It is a content on post'),
//                     const SizedBox(height: 8),
//                     Row(
//                       children: [
//                         Icon(Icons.thumb_up, size: 16, color: Colors.grey),
//                         const SizedBox(width: 4),
//                         Text('Like', style: TextStyle(color:Colors.grey)),
//                         const SizedBox(width: 4),
//                         Icon(Icons.comment, size: 16, color: Colors.grey),
//                         Text('Comment', style: TextStyle(color: Colors.grey),),
//                         const SizedBox(width: 4),
//                       ]
//                     )
//                   ]
//                 )
//               )
//             ]
//           )
//         )
//       )
//     );
//   }
// }


// import 'package:flutter/material.dart';
// void main() {
//   runApp(AlignmentDemo());
// }
// class AlignmentDemo extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: HomePage(),
//     );
//   }
// }
// class HomePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         // crossAxisAlignment: CrossAxisAlignment.center,

//         children: [
//           Container(
//             height: 100,
//             width: 100,
//             color: Colors.greenAccent,  
//           ),
//           const SizedBox(height: 20),
//           Container(
//             height: 100,
//             width: 100,
//             color: Colors.red,
//           ),
//           const SizedBox(height: 20),
//           Container(
//             height: 100,
//             width: 100,
//             color: Colors.orange,
//           ),
//           const SizedBox(height: 20),
//         //   Row(
//         // mainAxisAlignment: MainAxisAlignment.center,
//         // // crossAxisAlignment: CrossAxisAlignment.end,
//         //     children: [
//         //       Container(
//         //         height: 100,
//         //         width: 100,
//         //         color: Colors.greenAccent,  
//         //       ),
//         //       const SizedBox(width: 5),
//         //       Container(
//         //         height: 100,
//         //         width: 100,
//         //         color: Colors.red,
//         //       ),
//         //       const SizedBox(width: 5),
//         //       Container(
//         //         height: 100,
//         //         width: 100,
//         //         color: Colors.orange,
//         //       )
            
//         //     ]
//         //   )
//         ]
//       )
//     );
//   }
// }



import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  @override 
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage()
    );
  }
}
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Digital ID card',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Container(
          // margin: EdgeInsets.all(5),
          width: double.infinity,
          height: 400,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               CircleAvatar(
                radius: 25,
                backgroundColor: Colors.blue,
                child: const Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text(
                'Shahnawaj Shirazy Shahria',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text('Batch-63A, Dept. of CSE'),
              const SizedBox(height: 10),
              const Divider(),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.person),
                  const SizedBox(width: 8),
                  Text('ID: 0182410012101042'),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.email),
                  const SizedBox(width: 8),
                  Text('Email: shahnawajshirazy@gmail.com')
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.call),
                  const SizedBox(width: 8),
                  Text('Phone: 01234567891')
                ]
              )
            ]
          )
        )
      ),
    );
  }
}

//--------------------------------------------------------------
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Digital ID Card',
//       // theme: ThemeData(
//       //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
//       //   useMaterial3: true,
//       // ),
//       home: const DigitalIDCard(),
//       // debugShowCheckedModeBanner: false,
//     );
//   }
// }

// class DigitalIDCard extends StatelessWidget {
//   const DigitalIDCard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         title: const Text(
//           'Digital ID Card',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         elevation: 0,
//         backgroundColor: Colors.blueGrey,
//         foregroundColor: Colors.white,
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Container(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(24),
//               // boxShadow: [
//               //   BoxShadow(
//               //     color: Colors.blue.withOpacity(0.3),
//               //     blurRadius: 20,
//               //     offset: const Offset(0, 10),
//               //   ),
//               // ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // হেডার অংশ
//                 Container(
//                   padding: const EdgeInsets.all(25),
//                   decoration: const BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(24),
//                       topRight: Radius.circular(24),
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//                       // প্রোফাইল আইকন
//                       Container(
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(color: Colors.grey.shade100, width: 7),
//                         ),
//                         child: CircleAvatar(
//                           radius: 40,
//                           backgroundColor: Colors.blue.shade100,
//                           child: Icon(
//                             Icons.person,
//                             size: 60,
//                             color: Colors.blue[700],
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       Text(
//                         'Shahnawah Shirazy',
//                         style: TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'Batch: 53rd, Department of CSE',
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.black,
//                           // fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const Divider(
//                   indent: 23,           
//                   endIndent: 23,
//                   height: 2,
//                 ),
//                 // Container(
//                 //   padding: const EdgeInsets.symmetric(horizontal: 1),
//                 //   // margin: const EdgeInsets.symmetric(horizontal: 23),
//                 //   decoration: BoxDecoration(
//                 //     color: Colors.white,
//                 //     borderRadius: BorderRadius.only(
//                 //       bottomLeft: Radius.circular(24),
//                 //       bottomRight: Radius.circular(24),

//                 //     ),
//                 //   ),
//                 //   child: Column(
//                 //     children: [
//                 //       _buildInfoRow(Icons.person, 'ID', '2012020106'),
//                 //       const SizedBox(height: 10),
//                 //       _buildInfoRow(Icons.email, 'Email', 'mhh@gmail.com'),
//                 //       const SizedBox(height: 10),
//                 //       _buildInfoRow(Icons.phone, 'Phone', '+8801700000000'),
//                 //     ],
//                 //   ),
//                 // ),
//                 Container(
//                   padding: const EdgeInsets.all(25),
//                   decoration: const BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.only(
//                       bottomLeft: Radius.circular(24),
//                       bottomRight: Radius.circular(24),
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//                       _buildInfoRow(Icons.person, 'ID', '2012020106'),
//                       const SizedBox(height: 10),
//                       _buildInfoRow(Icons.email, 'Email', 'mhh@gmail.com'),
//                       const SizedBox(height: 10),
//                       _buildInfoRow(Icons.phone, 'Phone', '+8801700000000'),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildInfoRow(IconData icon, String label, String value) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(icon, color: Colors.black, size: 20),
//         ),
//         const SizedBox(width: 8),
        
          
//             Text(
//               label,
//               style: TextStyle(
//                 color: Colors.black,
                
//               ),
//             ),
//             const SizedBox(width: 5),
//             Text(
//               value,
//               style: const TextStyle(
//                 color: Colors.black,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
          
        
//       ],
//     );
//   }
// }