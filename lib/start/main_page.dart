import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:marquee/marquee.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late TextEditingController textController;
  Color bgColor = Colors.black;
  Color textColor = Colors.white;
  Color lsBackgroundColor = Colors.black;
  Color lsTextColor = Colors.white;
  int textSize = 150;

  @override
  void initState() {
    super.initState();
    textController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: OrientationBuilder(
        builder: (BuildContext context, Orientation orientation) {
          if (orientation == Orientation.portrait) {
            bgColor = Colors.black;
            textColor = Colors.white;
          } else if (orientation == Orientation.landscape) {
            bgColor = lsBackgroundColor;
            textColor = lsTextColor;
          }
          return Center(
              child: orientation == Orientation.portrait
                  ? _portraitView(context)
                  : _landScapeView(textController.text, lsTextColor));
        },
      ),
    );
  }

  Widget _portraitView(BuildContext context) {
    return GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Transform.scale(
                  scale: 0.8,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                    width: 350,
                    height: 315,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage("assets/images/smile.png"),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 50, 20, 0),
                  child: const Text("Write your message below",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                      )),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 40, 20, 0),
                  child: TextField(
                    controller: textController,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 20),
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(
                            color: Colors.white70,
                          )),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: Colors.white)),
                      hintText: ".....",
                      hintStyle: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 30.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.grey,
                        child: IconButton(
                          icon: const Icon(Icons.color_lens_rounded),
                          iconSize: 35.0,
                          color: lsBackgroundColor,
                          tooltip: 'Change Background Color',
                          onPressed: () => _changeColorDialog(
                              'Background Color', lsBackgroundColor, false),
                        ),
                      ),
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.grey,
                        child: IconButton(
                          icon: const Icon(Icons.format_color_text_rounded),
                          iconSize: 35.0,
                          color: lsTextColor,
                          tooltip: "Change Text Color",
                          onPressed: () => _changeColorDialog(
                              'Text Color', lsTextColor, true),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                    padding: const EdgeInsets.only(top: 30.0),
                    child: _changeTextSize(
                        'Change Text Size', textSize.toDouble())),
                const Padding(
                  padding: EdgeInsets.only(top: 100.0),
                  child: Text(
                    'Rotate Your Phone For Results :)',
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ),
              ]),
        ));
  }

  Widget _landScapeView(String text, Color textColor) {
    return Container(
        color: lsBackgroundColor,
        alignment: Alignment.center,
        child: Marquee(
          text: text.isEmpty ? "write something" : text,
          style: TextStyle(
            fontSize: textSize.toDouble(),
            color: textColor,
          ),
          blankSpace: 200,
          velocity: 250,
        ));
  }

  Future<void> _changeColorDialog(
      String title, Color currentColor, bool isTextColor) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: currentColor,
              onColorChanged: (Color value) {
                setState(() {
                  isTextColor ? lsTextColor = value : lsBackgroundColor = value;
                });
              },
            ),
          ),
        );
      },
    );
  }

  Widget _changeTextSize(String title, double size) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: Colors.grey,
          child: RawMaterialButton(
            shape: const CircleBorder(),
            child: const Icon(Icons.remove, size: 30, color: Colors.black),
            onPressed: () => setState(() {
              final newValue = textSize - 10;
              textSize = newValue.clamp(100, 300);
            }),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Text(
            'Text Size: $textSize',
            style: const TextStyle(color: Colors.white, fontSize: 17),
          ),
        ),
        CircleAvatar(
          radius: 18,
          backgroundColor: Colors.grey,
          child: RawMaterialButton(
            shape: const CircleBorder(),
            child: const Icon(Icons.add, size: 30, color: Colors.black),
            onPressed: () => setState(() {
              final newValue = textSize + 10;
              textSize = newValue.clamp(100, 300);
            }),
          ),
        ),
      ],
    );
  }
}
