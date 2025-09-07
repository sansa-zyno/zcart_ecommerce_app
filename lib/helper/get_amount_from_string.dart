int getAmountFromString(String amount) {
  if (amount.isEmpty) {
    return 0;
  } else {
    var l = amount.split("");

    if (l.contains(".")) {
      int index = l.indexOf(".");

      l = l.sublist(0, index + 3);
    }

    String value = "";
    List newL = [];

    for (var i = 0; i < l.length; i++) {
      int? value = int.tryParse(l[i]);

      if (value.runtimeType == int) {
        newL.add(l[i]);
      }
    }

    for (var item in newL) {
      value = value + item.toString();
    }

    return int.parse(value);
  }
}

double getDoubleAmountFromString(String amount) {
  return getAmountFromString(amount).toDouble();
}
