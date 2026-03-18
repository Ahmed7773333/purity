// ignore_for_file: empty_catches

import 'package:http/http.dart' as http;

setVisitor() async {
  try {
    var client = http.Client();

    await client.post(
      Uri.parse(
          "https://purity-market.shop/purity/api/v1/visitor/set_mob_visitor.php"),
    );
  } catch (e) {}
}
