import 'package:flutter/material.dart';

enum Operation {
  add('Қосу', Icon(Icons.add)),
  substract('Азайту', Icon(Icons.minimize)),
  multiply('Көбейту', Icon(Icons.cancel_outlined)),
  divide('Бөлу', Icon(Icons.architecture));

  final String descriptionOperation;
  final Icon iconOperation;

  const Operation(this.descriptionOperation, this.iconOperation);
}
