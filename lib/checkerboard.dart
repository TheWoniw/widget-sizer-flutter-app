import 'package:flutter/material.dart';
import 'package:practice_app/variables.dart';

class Checkerboard extends StatefulWidget {
  const Checkerboard({super.key});

  @override
  State<Checkerboard> createState() => _Checkerboard();
}

class _Checkerboard extends State<Checkerboard> {
  void increase_height() {
    setState(() {
      white_checkerboard_height += 10;
      print("HEIGHT: ${white_checkerboard_height}");

      if (white_checkerboard_height >= 300) {
        print("CAP HEIGHT HAS BEEN REACHED");
        white_checkerboard_height = 300;
      }
    });
  }

  void decrease_height() {
    setState(() {
      white_checkerboard_height -= 10;

      if (white_checkerboard_height < 0) {
        white_checkerboard_height = 0;
      }
    });
  }

  void increase_width() {
    setState(() {
      white_checkerboard_width += 10;
    });
  }

  void decrease_width() {
    setState(() {
      white_checkerboard_width -= 10;
      if (white_checkerboard_width < 0) {
        white_checkerboard_width = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Container(
            height: 300,
            width: 500,
            color: const Color.fromARGB(255, 48, 187, 99),
            child: Center(
              child: Container(
                height: white_checkerboard_height,
                width: white_checkerboard_width,

                color: const Color.fromARGB(255, 48, 127, 99),
              ),
            ),
          ),
        ),

        Container(
          height: 150,
          width: 300,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
            color: const Color.fromARGB(255, 43, 170, 90),
          ),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //! button 1
              GestureDetector(
                onTap: increase_height,
                child: Container(
                  height: 100,
                  width: 100,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color.fromARGB(255, 48, 127, 99),
                  ),

                  child: Icon(
                    Icons.arrow_drop_up_outlined,
                    size: 100,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 10),
              GestureDetector(
                onTap: decrease_height,
                child: Container(
                  height: 100,
                  width: 100,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color.fromARGB(255, 48, 127, 99),
                  ),
                  child: Icon(
                    Icons.arrow_drop_down_circle,
                    size: 100,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),

        Container(
          height: 150,
          width: 300,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
            color: const Color.fromARGB(255, 43, 170, 90),
          ),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //! button 1 Left
              GestureDetector(
                onTap: increase_width,
                child: Container(
                  height: 100,
                  width: 100,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color.fromARGB(255, 48, 127, 99),
                  ),

                  child: Icon(
                    Icons.arrow_drop_up_outlined,
                    size: 100,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 10),
              GestureDetector(
                onTap: decrease_width,
                child: Container(
                  height: 100,
                  width: 100,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color.fromARGB(255, 48, 127, 99),
                  ),

                  child: Icon(
                    Icons.arrow_drop_down_circle,
                    size: 100,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
