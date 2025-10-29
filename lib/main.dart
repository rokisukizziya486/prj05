import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar : AppBar(
          title: Text('이메일 입력 Text'),
        ),
        body   : TestScreen(),
      )
    );
  }
}   // MyApp End

class TestScreen extends StatefulWidget {

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  final controller = TextEditingController();
  int   textCounter = 0;

  //  private 함수 : setState() 함수를 실행
  _printValue() {
    print('_printValue():${controller.text}');
    setState(() {          //  익명 함수
       textCounter  = controller.text.length;
    });   // 끝나면 해당 BUILD() 메소드가 다시 실행된다
    // build()는 화면을 새로 그린다
    // 상태(state) 가 변하면 화면이 바뀐다
  }

  @override
  void initState() {
    super.initState();  // 기존 기능을 유지하고
    controller.addListener(_printValue);      
         // TextEditorController 에 이벤트 연결
         // 텍스트의 값이 입력되거나 값이 변경되면 _printValue() 함수를 호출
  }
   //  initState() :: 객체생성이후 초기작업 : 이벤트 연결 코딩

  //  dispose()   : 종료시 객체가 소멸될때
@override
  void dispose() {
    super.dispose();
    controller.dispose();
  }
  
  // setState()  함수를 실행하면 build() 가 다시 호출된다
  // build()   : 디자인화면 : 화면을 새로 그린다
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("TextField Test"),

        TextField(
          style : TextStyle(fontSize : 15.0),
          controller   : controller,
          decoration   : InputDecoration(
            labelText  : "이메일",
            prefixIcon : Icon(Icons.input),
            border     : OutlineInputBorder(),
            hintText   : "aaa@naver.com",
            helperText  : '이메일을 입력하세요',
            counterText : '$textCounter characters',
          ),
          textInputAction: TextInputAction.search,
          keyboardType : TextInputType.emailAddress,
          minLines : 5,
          maxLines : 5,
        ),
      ],
    );
  }
}

