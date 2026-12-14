import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:whatsapp/model/massage.dart';
import 'package:whatsapp/widgets/massage_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage('assets/images/background_pattern.png'),fit: BoxFit.cover),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Color(0xff168C4B),
          foregroundColor: Colors.white,
          title: Row(
            children: [
              Image.asset('assets/images/Rectangle 2.png'),
              SizedBox(width: 7,),
              Flexible(child: Text('John Safwat',style: GoogleFonts.inter(
                fontWeight: FontWeight.w700,
                fontSize: 16,

              )),
              ),
            ],
          ),
          leading: Padding(
            padding: const EdgeInsets.only(left:12.0),
            child: Icon(Icons.arrow_back_ios),
          ),
        leadingWidth: 25,
        actions: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset('assets/icons/Phone.svg', width: 25),
          ),
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset('assets/icons/video.svg', width: 25),
          ),
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset('assets/icons/More-vertical.svg', width: 25),
          ),
        ],
          centerTitle: true,

        ),
        body: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  MassageWidget(massage: MassageModel(massage: 'Hello !'),),
                  MassageWidget(massage: MassageModel(massage: 'Hello !', isMe: true),),
                  MassageWidget(massage: MassageModel(massage: 'Hello !', imageUrl: 'assets/images/route_img.png'),),
                  MassageWidget(massage: MassageModel(massage: 'Hello !', isMe: true),),
                ],
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8),
                    child: TextField(
                      cursorColor: Colors.grey,
                      decoration: InputDecoration(
                        prefixIcon:  IconButton(onPressed: (){}
                            , icon: SvgPicture.asset('assets/icons/Camera.svg', width: 25)),
                        suffixIcon: IconButton(onPressed: (){}
                            , icon: SvgPicture.asset('assets/icons/Send.svg', width: 25)),
                        hintText: 'Type a message',
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(39),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(39),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xff168C4B),
                    borderRadius: BorderRadius.circular(39),
                  ),
                  child: IconButton(onPressed: (){},
                      icon: SvgPicture.asset('assets/icons/Mic.svg', width: 25)),
                )
              ],
            )
          ],
        ),

      ),
    );
  }
}
