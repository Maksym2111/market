import 'package:flutter/material.dart';

class CustomSwitch extends StatefulWidget {
  final double? width;
  final double? height;
  final List<String> titles;
  final List<dynamic> values;
  final dynamic initialValue;
  final ValueChanged<dynamic>? onChanged;

  const CustomSwitch({
    super.key,
    this.width,
    this.height,
    required this.titles,
    required this.values,
    this.onChanged,
    this.initialValue,
  })  : assert(titles.length == 3, 'Titles list must contain exactly 3 elements'),
        assert(values.length == 3, 'Values list must contain exactly 3 elements');

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  late List<bool> selectionList;

  @override
  void initState() {
    super.initState();
    selectionList = List.generate(
      widget.values.length,
      (i) => widget.values[i] == widget.initialValue,
    );
  }

  void _selectOnly(int index) {
    for (int i = 0; i < selectionList.length; i++) {
      selectionList[i] = i == index;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(100),
      ),
      width: widget.width ?? 200,
      height: widget.height ?? 50,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Row(
          children: List.generate(
            widget.titles.length,
            (index) {
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectOnly(index);
                    });

                    if (widget.onChanged != null) {
                      widget.onChanged!(widget.values[index]);
                    }
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selectionList[index]
                          ? Theme.of(context).primaryColor
                          : Theme.of(context).focusColor,
                      border: index < widget.titles.length - 1
                          ? const Border(
                              right: BorderSide(color: Colors.black, width: 2),
                            )
                          : null,
                    ),
                    child: Text(
                      widget.titles[index],
                      style: TextStyle(
                        color: selectionList[index] ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
