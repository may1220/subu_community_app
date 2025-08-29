import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/widget/widget.dart';

Future<String?> showPayBackDateDialog(BuildContext context) async {
  String? currentDate;

  var controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  await showDialog<String>(
      context: context,
      builder: ((context) {
        return Form(
          key: _formKey,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0)),
            title: const Center(child: Text('Select Payback Date')),
            content: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      var date = await showDatePicker(
                          locale: context.locale,
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(DateTime.now().year + 2, 3, 5));

                      if (date != null) {
                        currentDate = date.toIso8601String();
                        controller.text = DateFormat(
                          'd/M/yy',
                        ).format(
                          DateTime.parse(date.toIso8601String()),
                        );
                      }
                    },
                    child: AbsorbPointer(
                      child: TextFormField(
                        controller: controller,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Choose Pay Back Date';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          suffixIcon: const Icon(
                            Icons.calendar_month,
                          ),
                          fillColor:
                              Theme.of(context).colorScheme.tertiaryContainer,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .tertiaryContainer),
                              borderRadius: const BorderRadius.all(
                                  Radius.circular(12.0))),
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .tertiaryContainer),
                              borderRadius: const BorderRadius.all(
                                  Radius.circular(12.0))),
                          border: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .tertiaryContainer),
                              borderRadius: const BorderRadius.all(
                                  Radius.circular(12.0))),
                        ),
                        cursorColor: Colors.grey.shade600,
                      ),
                    ),
                  ),
                )
              ],
            ),
            actions: [
              SizedBox(
                height: 40,
                child: VShopThemeButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        if (currentDate != null) {
                          Navigator.pop(context, currentDate);
                        }
                      }
                    },
                    name: 'Confirm'),
              )
            ],
          ),
        );
      }));
  if (currentDate != null) {
    return currentDate;
  } else {
    return null;
  }
}
