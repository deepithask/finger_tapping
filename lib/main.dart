import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(
    home:MainPage() 
  ));
}
 class MainPage extends StatelessWidget{
  
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body:  Column(
        children: [

          Container(
            color : Colors.blueAccent,
            height: MediaQuery.of(context).size.height/2,
            width: double.infinity,
            child: Center(
              child: MaterialButton(
                onPressed: (){
                  Navigator.push(context,MaterialPageRoute(builder:(context)=> GamePage()));
                },
                color: Colors.white,
                height: 150,
                minWidth :150,
                shape: CircleBorder(),
                child: Text("START"),
                ),
            ),
          ),

          Container(
            color: Colors.redAccent,
            height: MediaQuery.of(context).size.height/2,
            width: double.infinity,
            child: Center(
              child: MaterialButton(
                onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder:(context)=> GamePage()));

                },
                color: Colors.white,
                height: 150,
                minWidth :150,
                shape: CircleBorder(),
                child: Text("START"),
                ),
            ),
          )

        ],
      ),
    );
  }
 }

class GamePage extends StatefulWidget{
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  double blueCardHeight=0;
  double redCardHeight=0;

  int playerAScore = 0;
  int playerBScore = 0;

  bool initialized = false;

  
  @override
  Widget build(BuildContext context) {

    if(initialized == false){
    blueCardHeight=MediaQuery.of(context).size.height/2;
    redCardHeight=MediaQuery.of(context).size.height/2;
     initialized = true;
    }

    return Scaffold(
    body:Column(
      children: [

         MaterialButton(
          onPressed: () {
            
            setState(() {
              blueCardHeight = blueCardHeight+30;
              redCardHeight = redCardHeight - 30;

              playerBScore = playerBScore +5;
            });
           
            double winningHeight = MediaQuery.of(context).size.height - 90;
            if(blueCardHeight > winningHeight){
                Navigator.push(context, MaterialPageRoute(builder: (context) => ResultPage(playerBScore,"b")));
              }

          },
          padding: EdgeInsets.zero,
          child: Container(
            
            height: blueCardHeight,
            width: double.infinity,
            color: Colors.blueAccent,
            alignment:Alignment.topLeft ,
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: Text("PLAYER B",
                  style: TextStyle(fontSize:25,fontWeight: FontWeight.bold ),
                  )),
                 Text(
                   playerBScore.toString(),
                 style: TextStyle(fontSize:25,fontWeight: FontWeight.bold ),),
              ],
            ),
          ),
        ),
           MaterialButton(
            onPressed: () {
             setState(() {
               redCardHeight = redCardHeight +30;
               blueCardHeight = blueCardHeight -30;

               playerAScore = playerAScore +5;
             });
             
              double winningHeight = MediaQuery.of(context).size.height - 90;

              if(redCardHeight > winningHeight){

               Navigator.push(context, MaterialPageRoute(builder: (context) => ResultPage(playerAScore,"a")));
              }
            },
            padding: EdgeInsets.zero,
            child: Container(
            height: redCardHeight,
            width: double.infinity,
            color: Colors.redAccent,
            alignment: Alignment.bottomLeft,
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
               Expanded(
                  child: Text("PLAYER A",
                  style: TextStyle(fontSize:25,fontWeight: FontWeight.bold ),
                  )),
                Text(
                  playerAScore.toString(),
                  style: TextStyle(fontSize:25,fontWeight: FontWeight.bold ),),
              ],
            ),
                   ),
         )
      ],
    ) ,
    );
  }
}

class ResultPage extends StatelessWidget{
 int score =0;
 String player = "";

 ResultPage(this.score,this.player);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor:player == "a" ? Colors.redAccent : Colors.blueAccent,

     body: Center(
       child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
           score.toString(),
          style:TextStyle(fontSize: 60,
          fontWeight: FontWeight.bold) ,
          ),
          Text(

            player == "a" ? "PLAER A WON" : "PLAYER B WON",
          style: TextStyle(
             fontSize: 35,
          ),
          ),
          MaterialButton(onPressed: () {
            Navigator.pop(context);
            Navigator.pop(context);
          },

          color : Colors.white,
          child: Text("restart game"),
          )
        ],
       ),
     )
    
    );
  }
}

