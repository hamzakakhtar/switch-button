// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
//
// class SwitchBbuttonWidget extends StatelessWidget {
//   Color color;
//   String OnOffText;
//   bool value;
//   On onchanged;
//    SwitchBbuttonWidget({super.key,this.color=Colors.blue,this.OnOffText='ok',required this.value,
//    required this.onchanged});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 150,
//       width: 120,
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Column(
//         children: [
//           SizedBox(height: 10,),
//           Text('Lamp',style: TextStyle(fontWeight: FontWeight.bold),),
//           SizedBox(height: 40,),
//           Text(OnOffText),
//
//
//
//           Switch(
//
//               activeColor: Colors.white,
//               activeTrackColor: Colors.green,
//               value: value,
//             onChanged: onchanged,
//           )
//      ] ),
//     );
//   }
// }
