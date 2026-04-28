import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CreditCardProvider extends ChangeNotifier {
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiryDateController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();
  final TextEditingController cardHolderNameController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();
  GlobalKey<FormState> get formKey => _formKey;
  bool _saveCard = false;
  String _cardNumber = "";
  String _expiryDate = "";
  String _cvv = "";
  String _cardHolderName = "";
  bool _isCardAdded = false;
  bool get saveCard => _saveCard;
  String get cardNumber => _cardNumber;
  String get expiryDate => _expiryDate;
  String get cvv => _cvv;
  String get cardHolderName => _cardHolderName;
  bool get isCardAdded => _isCardAdded;

  void setCardNumber(String value) {
    _cardNumber = value;
    notifyListeners();
  }

  void setExpiryDate(String value) {
    _expiryDate = value;
    notifyListeners();
  }

  void setCvv(String value) {
    _cvv = value;
    notifyListeners();
  }

  void setCardHolderName(String value) {
    _cardHolderName = value;
    notifyListeners();
  }

  void setSaveCard(bool value) {
    _saveCard = value;
    notifyListeners();

    if (value) {
      saveCardToStorage();
    }
  }

  Future<void> saveCardToStorage() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("cardNumber", _cardNumber);
    await prefs.setString("expiryDate", _expiryDate);
    await prefs.setString("cvv", _cvv);
    await prefs.setString("cardHolderName", _cardHolderName);
    await prefs.setBool("saveCard", _saveCard);
    _isCardAdded = true;
    notifyListeners();
  }

  Future<void> getCardFromStorage() async {
    final prefs = await SharedPreferences.getInstance();

    _cardNumber = prefs.getString("cardNumber") ?? "";
    _expiryDate = prefs.getString("expiryDate") ?? "";
    _cvv = prefs.getString("cvv") ?? "";
    _cardHolderName = prefs.getString("cardHolderName") ?? "";
    _saveCard = prefs.getBool("saveCard") ?? false;

    notifyListeners();
  }

  void fillControllersFromState() {
    cardNumberController.text = _cardNumber;
    expiryDateController.text = _expiryDate;
    cvvController.text = _cvv;
    cardHolderNameController.text = _cardHolderName;
    notifyListeners();
  }

  //delete card
  Future<void> deleteCard() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("cardNumber");
    await prefs.remove("expiryDate");
    await prefs.remove("cvv");
    await prefs.remove("cardHolderName");
    await prefs.remove("saveCard");
    _isCardAdded = false;
    notifyListeners();
  }
}
