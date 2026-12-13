import 'package:http/http.dart' as http;
import 'dart:convert';

class LoremService {
//create the url
Future<String> fetchLorem() async {

  //http.get() sending request and waiting for response
  //hipsum returns a JSON list of sentences, and allows browser requests (CORS)
  final url = Uri.parse('https://hipsum.co/api/?type=hipster-centric&sentences=2');
  final response = await http.get(url);

//checking if the request succeeded and returning the lorem text
  if(response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    return data.join(' ');
  } else {
    throw Exception("Failed to load Lorem Ipsum");
  }
}

Future<String> fetchBacon() async {
  //create the url
  final url = Uri.parse('https://baconipsum.com/api/?type=meat-and-filler&paras=1');
    //http.get() sending request and waiting for response
  final response = await http.get(url);

  //first decoding the json text into plain text using jsonDecode()
 

  //checking if the request succeeded and returning the bacon text
  if(response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    return data[0];
  } else {
    throw Exception('Failed to load Bacon Ipsum');
  }

}

}