import 'package:flutter/material.dart';
import '../../data/services/lorem_service.dart';

class LoremProvider extends ChangeNotifier {
  //declaring private states/fields
  String _loremText = '';
  String _baconText = '';
  bool _isLoremLoading = false;
  bool _isBaconLoading = false;
  bool _isLoremError = false;
  bool _isBaconError = false;

//writing getters for private fields so widgets can read them
String get loremText => _loremText;
String get baconText => _baconText;

bool get isLoremLoading => _isLoremLoading;
bool get isBaconLoading => _isBaconLoading;
bool get isLoremError => _isLoremError;
bool get isBaconError => _isBaconError;

//methods to call both APIs
Future<void> fetchLorem() async {
  _isLoremLoading = true;
  _isLoremError = false;
  notifyListeners();

//calling the fetchLorem() services from LoremService
  try {
  //trying to fetch lorem text from API
    _loremText = await LoremService().fetchLorem();
    _isLoremLoading = false;
  } catch (e) {
    //incase something went wrong
    _isLoremError = true;
    _isLoremLoading = false;
  }
  notifyListeners();
}

Future<void> fetchBacon() async {
// fetch bacon text from API
_isBaconLoading = true;
_isBaconError = false;
notifyListeners();

//calling the fetchBacon() services from LoremService
try{
  //trying to fetch bacon text from API
  _baconText = await LoremService().fetchBacon();
  _isBaconLoading = false;
} catch(e) {
  //incase of any error, catch the exemption defined in lorem_service.dart
  _isBaconError = true;
  _isBaconLoading = false;
}
notifyListeners();


}

}

