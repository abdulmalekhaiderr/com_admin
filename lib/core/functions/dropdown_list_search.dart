import 'package:com_admin/core/functions/uploadfile.dart';
import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DropDownListSearch extends StatefulWidget {
  final String title;
  final List<SelectedListItem<CategoriesmodelList>>  datalist;
  final TextEditingController dropdownName;
  final TextEditingController dropdownID;
   DropDownListSearch({super.key, required this.title, required this.datalist, required this.dropdownName, required this.dropdownID, });

  @override
  State<DropDownListSearch> createState() => _DropDownListSearchState();
}

class _DropDownListSearchState extends State<DropDownListSearch> {

   dropdownListf(){
    DropDownState<CategoriesmodelList>(
      dropDown: DropDown<CategoriesmodelList>(
        listItemBuilder: (index, dataItem) {
      return Text(
        '${dataItem.data.name} : ${dataItem.data.code}',
      );},
        bottomSheetTitle:widget.dropdownName.text =="" ?
        Text("chooes categories"):Text(widget.dropdownName.text),
        data:widget.datalist ,
        onSelected: (selectedItems) {
          List<String> list = [];
          for (var itemsd in selectedItems) {
            list.add(itemsd.data.name);
            widget.dropdownName.text=itemsd.data.name;
            widget.dropdownID.text=itemsd.data.code.toString();
            print("=========== drop down Name =====");
            print(widget.dropdownName.text);
            print(widget.dropdownID.text);
            print("================");
          }
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                list.toString(),
              ),
            ),
          );
        },
      ),
    ).showModal(context);
  }
  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      controller: widget.dropdownName,
      cursorColor: Colors.black,
      onTap: () {
        FocusScope.of(context).unfocus();
        dropdownListf();
      },
      decoration: InputDecoration(
        suffixIcon: InkWell(
          onTap:(){} ,
          child: Icon(Icons.arrow_drop_down),
        ),

        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
        hintText: widget.dropdownName.text =="" ? "chooes categories":
        widget.dropdownName.text,
        label: Container(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(widget.title),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),


      // decoration: InputDecoration(
      //   filled: true,
      //   fillColor: Colors.black12,
      //   contentPadding: const EdgeInsets.only(
      //     left: 8,
      //     bottom: 0,
      //     top: 0,
      //     right: 15,
      //   ),
      //   hintText: widget.title,
      //   border: const OutlineInputBorder(
      //     borderSide: BorderSide(
      //       width: 0,
      //       style: BorderStyle.none,
      //     ),
      //     borderRadius: BorderRadius.all(
      //       Radius.circular(8.0),
      //     ),
      //   ),
      // ),
    );
  }
}
