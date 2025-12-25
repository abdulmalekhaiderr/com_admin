import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  final String titleappbar;
  final void Function()? onPressedIconFavorite;
  final void Function()? onPressedSearch;
  final void Function(String)? onChanged;
  final TextEditingController mycontroller;
  const CustomAppBar(
      {Key? key,
        required this.titleappbar,
        this.onPressedSearch,
        required this.onPressedIconFavorite,
        this.onChanged,
        required this.mycontroller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: Row(children: [
        Expanded(
            child: TextFormField(
              controller: mycontroller,
              onChanged: onChanged,
              decoration: InputDecoration(
                  prefixIcon: IconButton(
                      icon: Icon(Icons.search), onPressed: onPressedSearch),
                  hintText: titleappbar,
                  hintStyle: TextStyle(fontSize: 18),
                  border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10)),
                  filled: true,
                  fillColor: Colors.grey[200]),
            )),
        SizedBox(width: 10),
        Container(
          decoration: BoxDecoration(
              color: Colors.grey[200], borderRadius: BorderRadius.circular(10)),
          width: 60,
          padding: EdgeInsets.symmetric(vertical: 8),
          child: IconButton(
              onPressed: onPressedIconFavorite,
              icon: Icon(
                Icons.favorite_border_outlined,
                size: 30,
                color: Colors.grey[600],
              )),
        )
      ]),
    );
  }
}


// import 'package:flutter/material.dart';
//
// class CustomApp extends StatelessWidget {
//   final String titleApp;
//   final void Function()? onPressedIcon;
//   final void Function()? onPressedIconSeach;
//   final void Function()? onPressedIconfavorite;
//   final void Function(String?) onChangeitems;
//   final TextEditingController controllertexe;
//
//
//   const CustomApp({
//     super.key,
//     required this.titleApp,
//     required this.onPressedIcon,
//    required this.onPressedIconSeach,
//    required this.onPressedIconfavorite,
//     required this.onChangeitems,
//     required this.controllertexe,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(top: 10, bottom: 6),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextFormField(
//               controller: controllertexe,
//               onChanged: onChangeitems,
//               onTap: onPressedIconSeach,
//               decoration: InputDecoration(
//                 hintStyle: TextStyle(fontSize: 18),
//                 hintText: titleApp,
//                 prefixIcon: Icon(Icons.search),
//
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide.none,
//                 ),
//                 filled: true,
//                 fillColor: Colors.grey[200],
//               ),
//             ),
//           ),
//           SizedBox(width: 10),
//           Container(
//             width: 60,
//             decoration: BoxDecoration(
//               color: Colors.grey[200],
//               borderRadius: BorderRadius.circular(10),
//             ),
//             padding: EdgeInsets.symmetric(vertical: 5),
//             child: IconButton(
//               onPressed: onPressedIcon,
//               icon: Icon(
//                 Icons.notifications_active_outlined,
//                 size: 30,
//                 color: Colors.grey[600],
//               ),
//             ),
//           ),
//           SizedBox(width: 10),
//           Container(
//             width: 60,
//             decoration: BoxDecoration(
//               color: Colors.grey[200],
//               borderRadius: BorderRadius.circular(10),
//             ),
//             padding: EdgeInsets.symmetric(vertical: 5),
//             child: IconButton(
//               onPressed: onPressedIconfavorite,
//               icon: Icon(
//                 Icons.favorite_border,
//                 size: 30,
//                 color: Colors.grey[600],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
