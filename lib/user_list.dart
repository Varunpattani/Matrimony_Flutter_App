import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:matrimony/splash_screen.dart';
import 'package:matrimony/view_more.dart';
import 'about.dart';
import 'add_edit.dart';
import 'apiDemo.dart';
import 'package:flutter/services.dart'; // Import for TextInputFormatter

class UserList extends StatefulWidget {
  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  int isFavourite = 0;
  TextEditingController searchController = TextEditingController();
  TextEditingController minAgeController = TextEditingController(); // Controller for min age
  TextEditingController maxAgeController = TextEditingController(); // Controller for max age
  String searchQuery = "";
  String _sortOption = 'age_asc';
  String _minAgeFilter = ""; // Store min age filter as String
  String _maxAgeFilter = ""; // Store max age filter as String

  List<Map<String, dynamic>> userList = [];

  static const Color primaryColor = Color(0xFFe9311e);
  static const Color secondaryColor = Color(0xFF32231c);
  static const Color accentColor = Color(0xFFea154f);
  static const Color textColor = Colors.white;

  static const Color goldenColor = Color(0xFFFFD700);
  static const Color darkTextColor = Color(0xFF32231c);
  static const Color lightPrimaryColor = Color(0xFFF2685A);

  ApiDemo apiDemo = ApiDemo();

  int calculateAge(String dob) {
    DateFormat dateFormat = DateFormat('dd-MM-yyyy');
    try {
      DateTime birthDate = dateFormat.parse(dob);
      DateTime currentDate = DateTime.now();
      return currentDate.year - birthDate.year;
    } catch (e) {
      print("Error parsing date: $dob - $e");
      return 0;
    }
  }

  List<Map<String, dynamic>> getFilteredList() {
    return userList.where((user) {
      int age = calculateAge(user['dob'] ?? '01-01-1900');

      bool favCheck = (isFavourite == 0) || (user['isFav'] == true);
      bool ageCheck = true; // Default to true if no age filter

      int? minAge = int.tryParse(_minAgeFilter);
      int? maxAge = int.tryParse(_maxAgeFilter);

      if (minAge != null && maxAge != null) {
        ageCheck = age >= minAge && age <= maxAge;
      } else if (minAge != null) {
        ageCheck = age >= minAge;
      } else if (maxAge != null) {
        ageCheck = age <= maxAge;
      }

      return favCheck && ageCheck && ( // Combine all filters
          (user['fullName']?.toLowerCase()?.contains(searchQuery.toLowerCase()) ?? false) ||
              (user['city']?.toLowerCase()?.contains(searchQuery.toLowerCase()) ?? false) ||
              age.toString().contains(searchQuery) ||
              (user['email']?.toLowerCase()?.contains(searchQuery.toLowerCase()) ?? false) ||
              (user['mo']?.toString()?.contains(searchQuery) ?? false)
      );
    }).toList();
  }

  void _sortUserList(String option) {
    setState(() {
      _sortOption = option;
      userList.sort((a, b) {
        String nameA = a['fullName'] ?? '';
        String nameB = b['fullName'] ?? '';
        String cityA = a['city'] ?? '';
        String cityB = b['city'] ?? '';
        String dobA = a['dob'] ?? '01-01-1900';
        String dobB = b['dob'] ?? '01-01-1900';


        switch (option) {
          case 'age_asc':
            return calculateAge(dobA).compareTo(calculateAge(dobB));
          case 'age_desc':
            return calculateAge(dobB).compareTo(calculateAge(dobA));
          case 'name_asc':
            return nameA.compareTo(nameB);
          case 'name_desc':
            return nameB.compareTo(nameA);
          case 'city_asc':
            return cityA.compareTo(cityB);
          case 'city_desc':
            return cityB.compareTo(cityA);
          default:
            return 0;
        }
      });
    });
  }


  @override
  void initState() {
    super.initState();
    fetchUserData();
  }
  void fetchUserData() async {
    print("fetchUserData() called...");
    dynamic response = await apiDemo.getUsers(context);
    print("API getUsers() response: $response");
    if (response is List) {
      print("Before setState - userList length: ${userList.length}");
      setState(() {
        userList = List<Map<String, dynamic>>.from(response.map((item) {
          if (item is Map) {
            Map<String, dynamic> typedItem = item.cast<String, dynamic>();
            return {
              ...typedItem,
              "isFav": typedItem["isFav"] ?? false,
              "fullName": typedItem["fullName"] ?? typedItem["name"] ?? '',
              "dob": typedItem["dob"] ?? '01-01-1900',
              "city": typedItem["city"] ?? '',
              "gender": typedItem["gender"] ?? '',
              "email": typedItem["email"] ?? '',
              "mo": typedItem["mo"] ?? '',
              "user_id": typedItem["id"] ?? item["user_id"]
            };
          } else {
            print("Unexpected item type in API response: ${item.runtimeType}");
            return <String, dynamic>{};
          }
        }).toList());
        searchQuery = "";
        _sortUserList(_sortOption);
      });
      print("After setState - userList length: ${userList.length}");
      print("userList updated in setState: $userList");
    } else {
      print("Failed to fetch users: $response");
      setState(() {
        userList = [];
      });
    }
  }


  @override
  void dispose() {
    searchController.dispose();
    minAgeController.dispose();
    maxAgeController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    print("UserList Widget Rebuilt - userList.length: ${userList.length}");
    List<Map<String, dynamic>> filteredList = getFilteredList();
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: secondaryColor,
        body: SafeArea(
          child: Row(
            children: [
              Container(
                color: goldenColor,
                width: 70,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: SingleChildScrollView(
                    primary: false,
                    physics: NeverScrollableScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(height: 100),
                          RotatedBox(
                            quarterTurns: -1,
                            child: TextButton(
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  return About();
                                })).then((value) {
                                  fetchUserData();
                                },);
                              },
                              child: Text(
                                'About',
                                style: TextStyle(
                                  color: darkTextColor,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          RotatedBox(
                            quarterTurns: -1,
                            child: TextButton(
                              onPressed: () {
                                print("Navigating to AddEdit screen...");
                                Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  return AddEdit();
                                })).then((value) async {
                                  print("Back from AddEdit screen. Value received: $value");
                                  fetchUserData();
                                  if (value != null) {
                                    // dynamic apiResponse = await apiDemo.addUser(context: context, map: value);
                                  } else {
                                    print("AddEdit screen returned null value (Cancelled or Back pressed).");
                                  }
                                  print("After Navigator.pop() in AddEdit, value: $value");
                                });
                              },
                              child: Text(
                                'Add',
                                style: TextStyle(
                                  color: darkTextColor,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          RotatedBox(
                            quarterTurns: -1,
                            child: TextButton(
                              onPressed: () {
                                setState(() {
                                  isFavourite = 1;
                                });
                              },
                              child: Text(
                                'Favourite',
                                style: TextStyle(
                                  color: darkTextColor,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          RotatedBox(
                            quarterTurns: -1,
                            child: TextButton(
                              onPressed: () {
                                setState(() {
                                  isFavourite = 0;
                                });
                              },
                              child: Text(
                                'All',
                                style: TextStyle(
                                  color: darkTextColor,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 170),
                          IconButton(
                            icon: Icon(Icons.home, color: darkTextColor, size: 30),
                            onPressed: () {
                              Navigator.of(context).push(MaterialPageRoute(builder: (context) => MySplashScreen(),));
                            },
                          ),
                          SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: searchController,
                              style: TextStyle(color: textColor),
                              decoration: InputDecoration(
                                labelText: "Search User",
                                labelStyle: TextStyle(color: accentColor),
                                hintText: "Search",
                                hintStyle: TextStyle(color: Colors.grey[600]),
                                prefixIcon: Icon(Icons.search, color: accentColor),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide(color: accentColor),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide(color: accentColor, width: 2),
                                ),
                              ),
                              cursorColor: accentColor,
                              onChanged: (value) {
                                setState(() {
                                  searchQuery = value.trim();
                                  _minAgeFilter = ""; // Clear age filters when search query changes
                                  _maxAgeFilter = "";
                                  minAgeController.clear(); // Clear age text fields
                                  maxAgeController.clear();
                                });
                              },
                            ),
                          ),
                          SizedBox(width: 10),
                          Container(
                            decoration: BoxDecoration(
                              color: accentColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: PopupMenuButton<String>(
                              icon: Icon(Icons.sort, color: textColor),
                              color: lightPrimaryColor,
                              onSelected: (String value) {
                                _sortUserList(value);
                              },
                              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                                PopupMenuItem<String>(
                                  value: 'age_asc',
                                  child: Text('Age - Ascending', style: TextStyle(color: darkTextColor)),
                                ),
                                PopupMenuItem<String>(
                                  value: 'age_desc',
                                  child: Text('Age - Descending', style: TextStyle(color: darkTextColor)),
                                ),
                                PopupMenuItem<String>(
                                  value: 'name_asc',
                                  child: Text('Name - A to Z', style: TextStyle(color: darkTextColor)),
                                ),
                                PopupMenuItem<String>(
                                  value: 'name_desc',
                                  child: Text('Name - Z to A', style: TextStyle(color: darkTextColor)),
                                ),
                                PopupMenuItem<String>(
                                  value: 'city_asc',
                                  child: Text('City - A to Z', style: TextStyle(color: darkTextColor)),
                                ),
                                PopupMenuItem<String>(
                                  value: 'city_desc',
                                  child: Text('City - Z to A', style: TextStyle(color: darkTextColor)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding( // Age Range Input Row
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: minAgeController,
                              keyboardType: TextInputType.number,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(2) // Limit to 2 digits for age
                              ],
                              style: TextStyle(color: textColor),
                              decoration: InputDecoration(
                                labelText: "Min Age",
                                labelStyle: TextStyle(color: accentColor),
                                hintText: "Min",
                                hintStyle: TextStyle(color: Colors.grey[600]),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide(color: accentColor),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide(color: accentColor, width: 2),
                                ),
                              ),
                              cursorColor: accentColor,
                              onChanged: (value) {
                                setState(() {
                                  _minAgeFilter = value;
                                });
                              },
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: maxAgeController,
                              keyboardType: TextInputType.number,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(2) // Limit to 2 digits for age
                              ],
                              style: TextStyle(color: textColor),
                              decoration: InputDecoration(
                                labelText: "Max Age",
                                labelStyle: TextStyle(color: accentColor),
                                hintText: "Max",
                                hintStyle: TextStyle(color: Colors.grey[600]),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide(color: accentColor),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: BorderSide(color: accentColor, width: 2),
                                ),
                              ),
                              cursorColor: accentColor,
                              onChanged: (value) {
                                setState(() {
                                  _maxAgeFilter = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20), // Added SizedBox for vertical spacing
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0), // Adjust horizontal padding here
                      child: Divider(color: accentColor, thickness: 1),
                    ), // Added Divider for horizontal line
                    Expanded(
                        child: filteredList.isEmpty
                            ? Center(
                          child: Text(
                            "No User Found",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
                          ),
                        )
                            : ListView.builder(
                          itemCount: filteredList.length,
                          itemBuilder: (context, index) {
                            final user = filteredList[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ViewMore(userData: user),
                                  ),
                                );
                              },
                              child: Card(
                                margin: EdgeInsets.all(12),
                                elevation: 12,
                                shadowColor: accentColor.withOpacity(0.4),
                                color: secondaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  side: BorderSide(color: accentColor, width: 2),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  user['fullName'],
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18,
                                                    color: textColor,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  '${calculateAge(user['dob'])} years',
                                                  style: TextStyle(fontSize: 14, color: Colors.grey[400]),
                                                ),
                                              ],
                                            ),
                                          ),
                                          IconButton(
                                            icon: Icon(
                                              user['isFav'] == true ? Icons.favorite : Icons.favorite_border,
                                              color: user['isFav'] == true ? accentColor : Colors.grey,
                                            ),
                                            onPressed: () async {
                                              Map<String, dynamic> u = user;
                                              bool updatedIsFav = !(u["isFav"] == true);

                                              Map<String, dynamic> updateMap = {
                                                "isFav": updatedIsFav,
                                              };

                                              dynamic apiResponse = await apiDemo.updateUser(id: u["user_id"].toString(), map: updateMap, context: context);
                                              if (apiResponse is Map || apiResponse is List) {
                                                fetchUserData();
                                              } else {
                                                print("Error updating favorite: $apiResponse");
                                              }
                                            },
                                          ),
                                          PopupMenuButton<String>(
                                            color: secondaryColor,
                                            icon: Icon(Icons.more_vert, color: accentColor),
                                            onSelected: (value) async {
                                              if (value == 'edit') {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => AddEdit(userData: user),
                                                  ),
                                                ).then((updatedValue) async {
                                                  if (updatedValue != null) {
                                                    dynamic apiResponse = await apiDemo.updateUser(id: user["user_id"].toString(), map: updatedValue, context: context);
                                                    if (apiResponse is Map || apiResponse is List) {
                                                      fetchUserData();
                                                    } else {
                                                      print("Error updating user: $apiResponse");
                                                    }
                                                  }
                                                });
                                              } else if (value == 'delete') {
                                                showDialog(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return AlertDialog(
                                                      backgroundColor: secondaryColor,
                                                      title: Text("Confirm Delete", style: TextStyle(color: textColor)),
                                                      content: Text("Are you sure you want to delete this user?", style: TextStyle(color: textColor)),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () => Navigator.of(context).pop(),
                                                          child: Text("Cancel", style: TextStyle(color: accentColor)),
                                                        ),
                                                        TextButton(
                                                          onPressed: () async {
                                                            dynamic apiResponse = await apiDemo.deleteUser(id: user["user_id"].toString(), context: context);
                                                            if (apiResponse is Map || apiResponse is List) {
                                                              fetchUserData();
                                                              Navigator.of(context).pop();
                                                            } else {
                                                              print("Error deleting user: $apiResponse");
                                                              Navigator.of(context).pop();
                                                            }
                                                          },
                                                          child: Text("Delete", style: TextStyle(color: primaryColor)),
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                );
                                              }
                                            },
                                            itemBuilder: (BuildContext context) => [
                                              PopupMenuItem(
                                                value: 'edit',
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.edit, color: accentColor),
                                                    SizedBox(width: 10),
                                                    Text("Edit", style: TextStyle(color: textColor)),
                                                  ],
                                                ),
                                              ),
                                              PopupMenuItem(
                                                value: 'delete',
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.delete, color: primaryColor),
                                                    SizedBox(width: 10),
                                                    Text("Delete", style: TextStyle(color: textColor)),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Divider(color: accentColor, thickness: 1),
                                      SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Icon(Icons.cake, color: accentColor),
                                          SizedBox(width: 8),
                                          Text('${user['dob']}', style: TextStyle(fontSize: 15, color: textColor)),
                                        ],
                                      ),
                                      SizedBox(height: 6),
                                      Row(
                                        children: [
                                          Icon(Icons.location_city, color: accentColor),
                                          SizedBox(width: 8),
                                          Text('${user['city']}', style: TextStyle(fontSize: 15, color: textColor)),
                                        ],
                                      ),
                                      SizedBox(height: 6),
                                      Row(
                                        children: [
                                          Icon(user['gender'] == 'Male' ? Icons.male : Icons.female, color: accentColor),
                                          SizedBox(width: 8),
                                          Text('${user['gender']}', style: TextStyle(fontSize: 15, color: textColor)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}