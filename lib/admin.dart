import 'package:anonymousapp/main.dart';
import 'package:flutter/material.dart';

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});

  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel> {

  final TextEditingController passswordcontroller =TextEditingController();
  final TextEditingController idcontroller =TextEditingController();
  bool isWrong=false;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 188, 159, 231), // top
            Color.fromARGB(255, 193, 193, 193), // bottom
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            'Admin Panel',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 24),
          ),
        
        ),
        body:Column(
          children: [
             Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                  controller: idcontroller,
                  scrollPadding: EdgeInsets.all(10),
                  style: TextStyle(fontSize: 22),
                  decoration:InputDecoration(
                  hintText: "Enter ID",
                  labelText: "ID",
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30))),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30))),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30))),
                  
                  )
              
              ),
            ),
             Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                  controller: passswordcontroller,
                  scrollPadding: EdgeInsets.all(10),
                  style: TextStyle(fontSize: 22),
                  decoration:InputDecoration(
                  hintText: "Enter the Password",
                  labelText: "Password",
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30))),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30))),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30))),
                  
                  )
              
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(isWrong?'Wrong ID or pass':'',style: TextStyle(fontWeight: FontWeight.w500,color:Colors.black),),
                  SizedBox(width:12),
                  ElevatedButton(onPressed: (){
                    if(idcontroller.text=='Sujal01go' && passswordcontroller.text=='Sujal@1234'){
                      setState(() {
                        Navigator.push(context, MaterialPageRoute(builder:(context) => ServerData()));
                      });
                    }
                    else{
                       setState(() {
                         isWrong=!isWrong;
                       });
                    }
                    
                  }, 
                  child:Text('Login') ),
                  
                ],
              ),
            )
          ],
        )
      ),
    );
  }
}
