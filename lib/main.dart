import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';

void main(){
  runApp(const Dashboard());
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home:votingscreen() ,
      debugShowCheckedModeBanner: false,
    );
  }
}


class votingscreen extends StatefulWidget {
  const votingscreen({super.key});

  @override
  State<votingscreen> createState() => _votingscreenState();
}

class _votingscreenState extends State<votingscreen> {

  int option1count = 0;
  int option2count=0;

  void voteforoption1(){
    setState(() {
      option1count++;
    });
  }
  void voteforoption2(){
    setState(() {
      option2count++;
    });
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(centerTitle: true,
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text("Voting App",
        style:GoogleFonts.poppins(
            color: Colors.white,fontWeight: FontWeight.w500),
      ),
      ),
      body:Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(
            height: 5,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Container(
              width: 400,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                color: Colors.white30,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width-50,
                      height: 145,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.white30,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: Image.network("https://img.freepik.com/free-vector/flat-design-international-day-democracy-background-with-voting_23-2148607147.jpg?t=st=1753176328~exp=1753179928~hmac=dae2df0280ef45d53f310dec1f8ea9ec1c96becdf491b4fab80e68487955d8ac&w=1380",
                        fit: BoxFit.cover,),
                      ),
                    ),
                  const  SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const  SizedBox(width: 18,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Hi Guys!",
                              style:GoogleFonts.poppins(
                                  color: Colors.white,fontWeight: FontWeight.w500, fontSize: 24),
                            ),
                            Text("Welcome to poll",
                              style:GoogleFonts.poppins(
                                  color: Colors.white,fontWeight: FontWeight.w500, fontSize: 24),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                   LinearPercentIndicator(
                     width: MediaQuery.of(context).size.width-50,
                     animation: true,
                     lineHeight: 60,
                     animationDuration: 1000,
                     percent: option1count/10,
                     barRadius: Radius.circular(20),
                     progressColor: Colors.greenAccent ,
                     backgroundColor: Colors.white30,
                     center:  Text("Narendra Modi",
                       style:GoogleFonts.poppins(
                           color: Colors.black,
                           fontWeight: FontWeight.w500,
                           fontSize: 16),
                     ),
                   ),
                    const SizedBox(
                      height: 10,
                    ),
                    LinearPercentIndicator(
                      width: MediaQuery.of(context).size.width-50,
                      animation: true,
                      lineHeight: 60,
                      animationDuration: 1000,
                      percent: option2count/10,
                      barRadius: Radius.circular(20),
                      progressColor: Colors.indigo ,
                      backgroundColor: Colors.white30,
                      center:  Text("Rahul Gandhi",
                        style:GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 16),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(
            height: 200,
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: (){
                    voteforoption1();
                  },
                  child: Container(
                    width: 190,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.indigo,
                      borderRadius: BorderRadius.circular(30)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Narendra Modi",
                          style:GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 16),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Text("$option1count",
                          style:GoogleFonts.poppins(
                              color: Colors.greenAccent,
                              fontWeight: FontWeight.w500,
                              fontSize: 24),
                        ),
                      ],
                    ) ,
                  ),
                ),
                InkWell(
                  onTap: (){
                    voteforoption2();
                  },
                  child: Container(
                    width: 190,
                    height: 80,
                    decoration: BoxDecoration(
                        color: Colors.indigo,
                        borderRadius: BorderRadius.circular(30)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Rahul Gandhi",
                          style:GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 16),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Text("$option2count",
                          style:GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 24),
                        ),
                      ],
                    ) ,
                  ),
                ),
              ],
            ),
          )

        ],

      ) ,
    );
  }
}


