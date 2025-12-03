import 'package:flutter/material.dart';

class ViewMore extends StatelessWidget {
  final Map<String, dynamic> userData;
  ViewMore({super.key, required this.userData});

  // Theme Colors - Consistent with UserList and AddEdit
  static const Color primaryColor = Color(0xFFe9311e);
  static const Color secondaryColor = Color(0xFF32231c);
  static const Color accentColor = Color(0xFFea154f);
  static const Color darkAccentColor = Color(0xFF8c1f36);
  static const Color textColor = Colors.white;
  static const Color fadedTextColor = Colors.white70;
  static const Color goldenColor = Color(0xFFFFD700); // Using specified golden color
  static const Color darkTextColor = Color(0xFF32231c);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor, // Use secondary color for background
      appBar: AppBar(
        backgroundColor: goldenColor, // Golden AppBar
        iconTheme: IconThemeData(color: darkTextColor), // Dark back arrow
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: darkTextColor, // Dark title text
        ),
        title: Text(
          "Profile Details",
        ),
        centerTitle: true,
        elevation: 2, // Reduced elevation for a flatter look
        // Removed flexibleSpace and shape for simplicity and theme consistency
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15), // Slightly less rounded cards
                  color: secondaryColor, // Card background same as scaffold
                  boxShadow: [ // Subtle shadow, consider removing for a flatter design
                    BoxShadow(
                      color: darkAccentColor.withOpacity(0.2), // Darker, theme-consistent shadow
                      spreadRadius: 1,
                      blurRadius: 7,
                      offset: Offset(0, 3),
                    )
                  ],
                  border: Border.all(color: accentColor.withOpacity(0.1), width: 1), // Optional border, adjust opacity as needed
                ),
                child: Card(
                  color: secondaryColor, // Ensure Card also has secondaryColor background
                  elevation: 0, // Remove default card elevation since we have Container's shadow
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15), // Match Container's borderRadius
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        // Profile Header
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12), // Adjusted padding
                          decoration: BoxDecoration(
                            color: darkAccentColor.withOpacity(0.1), // Darker, theme-consistent background
                            borderRadius: BorderRadius.circular(12), // Slightly less rounded header
                          ),
                          child: ListTile(
                            leading: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: accentColor, // Accent color for icon background
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.person, color: darkTextColor, size: 30), // Dark icon color
                            ),
                            title: Text(
                              (userData['fullName'] ?? 'N/A').toString(), // Convert to String to prevent TypeError
                              style: TextStyle(
                                  fontSize: 22, // Slightly smaller font for title
                                  fontWeight: FontWeight.bold,
                                  color: textColor), // White title text
                            ),
                            subtitle: Text(
                              (userData['city'] ?? 'N/A').toString(), // Convert to String to prevent TypeError
                              style: TextStyle(
                                  fontSize: 15, color: fadedTextColor), // Faded subtitle text
                            ),
                          ),
                        ),
                        SizedBox(height: 18),
                        _buildDetailRow(Icons.email_outlined, "Email", (userData['email'] ?? 'N/A').toString()), // Convert to String to prevent TypeError
                        _buildDivider(),
                        _buildDetailRow(Icons.phone_android_outlined, "Mobile", (userData['mo'] ?? 'N/A').toString()), // Convert to String to prevent TypeError
                        _buildDivider(),
                        _buildDetailRow(Icons.cake_outlined, "Birth Date", (userData['dob'] ?? 'N/A').toString()), // Convert to String to prevent TypeError
                        _buildDivider(),
                        _buildDetailRow(
                            userData['gender'] == 'Male' ? Icons.male : Icons.female,
                            "Gender",
                            (userData['gender'] ?? 'N/A').toString() // Convert to String to prevent TypeError
                        ),
                        _buildDivider(),
                        // Enhanced Hobbies Section
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0), // Adjusted padding
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.star_border_outlined, color: accentColor, size: 30), // Using outlined star icon
                              SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Hobbies:",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 17, // Slightly smaller hobby label
                                            color: textColor)), // White hobby label text
                                    SizedBox(height: 8),
                                    _buildHobbiesChips(userData['hobb']),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back, color: darkTextColor), // Dark back icon
                label: Text("Back to List",
                    style: TextStyle(color: darkTextColor, fontSize: 18, fontWeight: FontWeight.bold)), // Dark, bold button text
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor, // Accent button color
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  elevation: 3, // Subtle button elevation
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHobbiesChips(dynamic hobbies) {
    List<String> hobbiesList = [];
    if (hobbies is String) {
      hobbiesList = hobbies.split(',');
    } else if (hobbies is List) {
      hobbiesList = List<String>.from(hobbies); // Safe cast from dynamic list
    } else {
      return Text('N/A', style: TextStyle(fontSize: 17, color: fadedTextColor)); // Faded N/A text for hobbies
    }

    return hobbiesList.isEmpty || (hobbiesList.length == 1 && hobbiesList[0].isEmpty)
        ? Text('N/A', style: TextStyle(fontSize: 17, color: fadedTextColor)) // Faded N/A text for hobbies
        : Wrap(
      spacing: 8,
      runSpacing: 8,
      children: hobbiesList
          .map((hobby) => Chip(
        label: Text(hobby.trim(), style: TextStyle(color: darkTextColor, fontWeight: FontWeight.bold)), // Dark, bold chip text
        backgroundColor: accentColor.withOpacity(0.8), // Accent color chips
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), // Slightly less rounded chips
      ))
          .toList(),
    );
  }


  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0), // Adjusted padding
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accentColor, size: 30), // Accent color icons
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("$label:",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17, // Slightly smaller label font
                        color: textColor)), // White detail label text
                SizedBox(height: 6),
                Text(value.toString(), // Ensure value is String here as well - Convert to String to prevent potential TypeError
                    style: TextStyle(fontSize: 17, color: fadedTextColor)), // Faded detail value text
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 25, // Adjusted divider height
      color: accentColor.withOpacity(0.2), // Accent color, less opaque
      thickness: 1,
    );
  }
}