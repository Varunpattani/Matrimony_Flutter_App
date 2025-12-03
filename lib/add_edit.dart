import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:matrimony/apiDemo.dart';

class AddEdit extends StatefulWidget {
  final Map<String, dynamic>? userData;
  const AddEdit({super.key, this.userData});

  @override
  State<AddEdit> createState() => _AddEditState();
}

class _AddEditState extends State<AddEdit> {
  TextEditingController fullName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController mo = TextEditingController();
  TextEditingController dob = TextEditingController();
  TextEditingController otherHobbyController = TextEditingController(); // Controller for "Other" hobby text field
  bool isFav = false;
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  DateTime? selectedDate;
  String? gender;
  String? dobError;
  String? selectedCity;
  List<String> cities = ['Jamnagar', 'Rajkot', 'Vapi', 'Surat', 'Ahmedabad'];
  List<String> hobbyOptions = ['Reading', 'Sports', 'Music', 'Travel', 'Cooking', 'Other']; // Added 'Other'
  Map<String, bool> selectedHobbies = {};
  bool showOtherHobbyField = false; // Flag to show/hide "Other" hobby text field
  ApiDemo apiDemo = ApiDemo();

  static const Color primaryColor = Color(0xFFe9311e);
  static const Color secondaryColor = Color(0xFF32231c);
  static const Color accentColor = Color(0xFFea154f);
  static const Color darkTextColor = Color(0xFF32231c);
  static const Color textColor = Colors.white;
  static const Color fadedTextColor = Colors.white70;
  static const Color goldenColor = Color(0xFFFFD700);
  static const TextStyle genderTextStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: textColor);


  @override
  void initState() {
    super.initState();
    for (var hobby in hobbyOptions) {
      selectedHobbies[hobby] = false;
    }

    if (widget.userData != null) {
      fullName.text = widget.userData!['fullName'];
      email.text = widget.userData!['email'];
      selectedCity = widget.userData!['city'];
      gender = widget.userData!['gender'];
      isFav = widget.userData!['isFav'] == true;
      mo.text = widget.userData!['mo'].toString();
      dob.text = widget.userData!['dob'].toString();

      if (widget.userData!.containsKey('hobb') && widget.userData!['hobb'] != null) {
        List<String> storedHobbies = (widget.userData!['hobb'] as String).split(',').map((h) => h.trim()).toList();
        for (var hobby in storedHobbies) {
          if (hobbyOptions.contains(hobby)) {
            selectedHobbies[hobby] = true;
            if (hobby == 'Other' && storedHobbies.length > hobbyOptions.length) { // Basic check for custom hobby
              otherHobbyController.text = storedHobbies.last; // Assuming custom hobby is last in the list
              showOtherHobbyField = true;
            }
          }
        }
      }
    } else {
      gender = 'Male';
      selectedCity = cities[0];
    }
  }
  int calculateAge(DateTime birthDate) {
    DateTime today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month || (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        backgroundColor: goldenColor,
        iconTheme: IconThemeData(color: darkTextColor),
        titleTextStyle: TextStyle(fontSize: 24, color: darkTextColor, fontWeight: FontWeight.bold),
        title: Text(
          widget.userData != null ? "Edit Details" : "Enter Details",
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: fullName,
              style: TextStyle(color: textColor),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
              ],
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person_outline, color: accentColor),
                labelText: "Full Name",
                labelStyle: TextStyle(color: fadedTextColor, fontWeight: FontWeight.bold),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: accentColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: accentColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor, width: 2.0),
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              textCapitalization: TextCapitalization.words,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter valid username";
                }
                RegExp regExp = RegExp(r"^[a-zA-Z\s'-]{3,50}$");
                if (!regExp.hasMatch(value)) {
                  return "Invalid name (3-50 chars, letters only)";
                }
                return null;
              },
            ),
            SizedBox(height: 18),
            TextFormField(
              keyboardType: TextInputType.emailAddress,
              controller: email,
              style: TextStyle(color: textColor),
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email_outlined, color: accentColor),
                labelText: "Email Address",
                labelStyle: TextStyle(color: fadedTextColor, fontWeight: FontWeight.bold),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: accentColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: accentColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor, width: 2.0),
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Email is required";
                }
                RegExp regExp = RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");
                if (!regExp.hasMatch(value)) {
                  return "Invalid email format.";
                }
                return null;
              },
            ),
            SizedBox(height: 18),
            TextFormField(
              controller: mo,
              style: TextStyle(color: textColor),
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.phone_android_outlined, color: accentColor),
                labelText: "Mobile Number",
                labelStyle: TextStyle(color: fadedTextColor, fontWeight: FontWeight.bold),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: accentColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: accentColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor, width: 2.0),
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Mobile number required";
                }
                RegExp regExp = RegExp(r"^[0-9]{10}$");
                if (!regExp.hasMatch(value)) {
                  return "Invalid 10-digit number.";
                }
                return null;
              },
            ),
            SizedBox(height: 18),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: dob,
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.calendar_today_outlined, color: accentColor),
                    labelText: "Date of Birth",
                    labelStyle: TextStyle(color: fadedTextColor, fontWeight: FontWeight.bold),
                    errorText: dobError,
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: accentColor),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: accentColor),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: primaryColor),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: primaryColor, width: 2.0),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  readOnly: true,
                ),
                SizedBox(height: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                  onPressed: () async {
                    DateTime currentDate = DateTime.now();
                    DateTime minDate = DateTime(currentDate.year - 80);
                    DateTime maxDate = DateTime(currentDate.year - 18);

                    DateTime? date = await showDatePicker(
                      context: context,
                      initialDate: selectedDate ?? maxDate,
                      firstDate: minDate,
                      lastDate: maxDate,
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: ColorScheme.dark(
                              primary: accentColor,
                              onPrimary: darkTextColor,
                              surface: secondaryColor,
                              onSurface: textColor,
                            ),
                            textButtonTheme: TextButtonThemeData(
                              style: TextButton.styleFrom(
                                foregroundColor: accentColor,
                              ),
                            ),
                          ),
                          child: child!,
                        );
                      },
                    );

                    if (date != null) {
                      int age = calculateAge(date);
                      if (age < 18 || age > 80) {
                        setState(() {
                          dobError = "Age must be 18-80 years";
                          dob.text = "";
                        });
                      } else {
                        setState(() {
                          selectedDate = date;
                          dob.text = DateFormat("dd-MM-yyyy").format(date);
                          dobError = null;
                        });
                      }
                    }
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.date_range, color: darkTextColor),
                      SizedBox(width: 8),
                      Text("Pick Date", style: TextStyle(color: darkTextColor, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 18),
            Text(
              'Select Gender:',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: fadedTextColor),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Radio<String>(
                        value: 'Male',
                        groupValue: gender,
                        activeColor: accentColor,
                        onChanged: (String? value) {
                          setState(() {
                            gender = value;
                          });
                        },
                      ),
                      Text('Male', style: genderTextStyle),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Radio<String>(
                        value: 'Female',
                        groupValue: gender,
                        activeColor: accentColor,
                        onChanged: (String? value) {
                          setState(() {
                            gender = value;
                          });
                        },
                      ),
                      Text('Female', style: genderTextStyle),
                    ],
                  ),
                ],
              ),
            ),


            SizedBox(height: 18),
            DropdownButtonFormField<String>(
              value: selectedCity,
              dropdownColor: Color(0xFFF2685A),
              style: TextStyle(color: textColor),
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.location_city_outlined, color: accentColor),
                labelText: "Select City",
                labelStyle: TextStyle(color: fadedTextColor, fontWeight: FontWeight.bold),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: accentColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: accentColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor, width: 2.0),
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              items: cities.map((String city) {
                return DropdownMenuItem<String>(
                  value: city,
                  child: Text(city, style: TextStyle(color: textColor)),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedCity = newValue;
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Select a city";
                }
                return null;
              },
            ),
            SizedBox(height: 18),

            Text(
              'Select Hobbies:',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: fadedTextColor),
            ),
            ...hobbyOptions.map((hobby) {
              if (hobby == 'Other') {
                return CheckboxListTile(
                  title: Text(hobby, style: TextStyle(color: textColor)),
                  value: selectedHobbies[hobby],
                  activeColor: accentColor,
                  checkColor: darkTextColor,
                  onChanged: (bool? newValue) {
                    setState(() {
                      selectedHobbies[hobby] = newValue!;
                      showOtherHobbyField = newValue!; // Show/hide text field based on "Other" checkbox
                    });
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                );
              } else {
                return CheckboxListTile(
                  title: Text(hobby, style: TextStyle(color: textColor)),
                  value: selectedHobbies[hobby],
                  activeColor: accentColor,
                  checkColor: darkTextColor,
                  onChanged: (bool? newValue) {
                    setState(() {
                      selectedHobbies[hobby] = newValue!;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                );
              }
            }).toList(),

            if (showOtherHobbyField) // Conditionally render "Other" hobby text field
              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0, bottom: 18.0),
                child: TextFormField(
                  controller: otherHobbyController,
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    labelText: "Enter Other Hobby",
                    labelStyle: TextStyle(color: fadedTextColor, fontWeight: FontWeight.bold),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: accentColor),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: accentColor),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: primaryColor),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: primaryColor, width: 2.0),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                ),
              ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(vertical: 18),
              ),
              onPressed: () async {
                print("AddEdit ElevatedButton onPressed triggered");
                if (_formKey.currentState!.validate()) {
                  List<String> selectedHobbyList = selectedHobbies.entries
                      .where((entry) => entry.value && entry.key != 'Other') // Exclude "Other" checkbox itself
                      .map((entry) => entry.key)
                      .toList();

                  if (selectedHobbies['Other'] == true && otherHobbyController.text.isNotEmpty) { // Add custom hobby if "Other" is checked and field is not empty
                    selectedHobbyList.add(otherHobbyController.text.trim());
                  }

                  String hobbiesString = selectedHobbyList.join(', ');


                  Map<String, dynamic> userDataMap = {
                    'fullName': fullName.text,
                    'email': email.text,
                    'city': selectedCity,
                    'mo': mo.text,
                    'gender': gender,
                    'dob': dob.text,
                    'isFav': widget.userData?['isFav'] ?? false,
                    'hobb': hobbiesString,
                  };

                  dynamic apiResponse;
                  if (widget.userData != null && widget.userData!.containsKey('user_id')) {
                    String userId = widget.userData!['user_id'].toString();
                    apiResponse = await apiDemo.updateUser(id: userId, map: userDataMap, context: context);
                    print("Update API Response: $apiResponse");
                  } else {
                    apiResponse = await apiDemo.addUser(context: context, map: userDataMap);
                    print("Add API Response: $apiResponse");
                  }

                  if (apiResponse is Map || apiResponse is List) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(widget.userData != null ? 'Details Updated!' : 'User Added!')),
                    );
                    Navigator.of(context).pop(apiResponse);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to ${widget.userData != null ? 'Update' : 'Add'} User. Please try again.')),
                    );
                    print('API Error: $apiResponse');
                  }
                }
              },
              child: Text(widget.userData != null ? "Update Details" : "Add Details", style: TextStyle(color: darkTextColor, fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}