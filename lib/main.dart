import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(StudentProfileApp());
}

class StudentProfileApp extends StatelessWidget {
  const StudentProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Profile',
      theme: ThemeData(
        primarySwatch: Colors.indigo
      ),
      home: StudentProfileScreen(),
    );

  }
}

class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
      final double screenWidth = MediaQuery.of(context).size.width;
      final double avatarRadius = screenWidth > 400 ? 60 : 48;

      return Scaffold(
        appBar: AppBar(
          title: Text('Student Profile'),
          centerTitle: true,
          elevation: 2,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: avatarRadius,
                    backgroundImage: const NetworkImage('https://tse1.mm.bing.net/th/id/OIP.UYagQDMo7CCbBLXOPB5etAHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3'),
                  ),
                  const SizedBox(width: 16,),
                   Expanded(
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Rohail Ahmad',
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                            SizedBox(height: 6,),
                            Text('Cecos University',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black54
                              ),
                            ),
                            SizedBox(height: 6,),
                            Text('Department of Software Engineering',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black54
                              ),
                            ),
                            SizedBox(height: 6,),
                            Text('Semseter 7',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                              ),
                            )
                          ],
                        ),
                   )
                ],
              ),

              const SizedBox(height: 20,),

              Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(8)

                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.email, color: Colors.indigo,),
                        SizedBox(width: 12,),
                        Expanded(child: Text('Abc124@gmail.com',
                        style: TextStyle(fontSize: 15)
                          ,)
                        )
                      ],
                    ),
                    SizedBox(height: 12,),
                    Row(
                      children: [
                        Icon(Icons.phone, color: Colors.indigo,),
                        Expanded(
                          child: Text('0322 1234567',
                          style: TextStyle(
                            fontSize: 15
                          ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),

              SizedBox(height: 20,),

              const Text('About Me', style:
                TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500
                ),
              ),
              SizedBox(height: 8,),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Text('I am a Computer Science student passionate about mobile development and UI design. '
                    'I enjoy building clean, responsive Flutter apps and learning new technologies.',
                  style: TextStyle(
                    fontSize: 14, height: 1.4
                  ),
                ),
              ),

              SizedBox(height: 24,),
              //Edit Profile button centered
              Center(
                child: SizedBox(
                  width: screenWidth * 0.6,
                  child: ElevatedButton.icon(onPressed: (){
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Edit Profile Tapped'))
                    );
                  },
                      icon: const Icon(Icons.edit),
                      label: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text('Edit Profile',style: TextStyle(fontSize: 16)),
                      ),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)
                      )
                    ),
                  )
                )
              ),
              SizedBox(height: 24,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.school, size: 16, color: Colors.black54,),
                  SizedBox(width: 6,),
                  Text('ID : 43800_2026',
                  style: TextStyle(
                    color: Colors.black, fontSize: 13
                  ),)
                ],
              )
            ],
          ),
        ),
      );
  }
}


