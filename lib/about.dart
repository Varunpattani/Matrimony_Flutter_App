import 'package:flutter/material.dart';

class About extends StatelessWidget {
  // Theme Colors - Consistent with other pages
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
      backgroundColor: secondaryColor, // Dark background
      appBar: AppBar(
        title: Text('About Us', style: TextStyle(fontWeight: FontWeight.bold, color: darkTextColor)), // Dark title text
        centerTitle: true,
        backgroundColor: goldenColor, // Golden AppBar
        elevation: 2, // Reduced elevation
        iconTheme: IconThemeData(color: darkTextColor), // Optional: If you want back icon to be dark too
      ),
      body: Container(
        color: secondaryColor, // Dark container background
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Title and Logo - Removed logo for now, can add back later themed
                SizedBox(height: 24),

                // Meet Our Team Section
                buildCard(
                  title: 'Meet Our Team',
                  cardColor: darkAccentColor.withOpacity(0.2), // Darker card color
                  textColor: textColor, // White text in cards
                  accentColor: accentColor, // Accent color for dividers and icons in cards
                  children: [
                    buildKeyValueRow('Developed by', 'Varun Pattani (23010101425)', textColor: textColor, valueColor: fadedTextColor), // Themed text colors
                    buildKeyValueRow('Mentored by', 'Prof. Mehul Bhundiya, School of Computer Science', textColor: textColor, valueColor: fadedTextColor),
                    buildKeyValueRow('Explored by', 'ASWDC, School Of Computer Science', textColor: textColor, valueColor: fadedTextColor),
                    buildKeyValueRow('Eulogized by', 'Darshan University, Rajkot, Gujarat - INDIA', textColor: textColor, valueColor: fadedTextColor),
                  ],
                ),
                SizedBox(height: 24),

                // About ASWDC Section
                buildCard(
                  title: 'About ASWDC',
                  cardColor: darkAccentColor.withOpacity(0.2), // Darker card color
                  textColor: textColor, // White text in cards
                  accentColor: accentColor, // Accent color for dividers and icons in cards
                  children: [
                    SizedBox(height: 8),
                    Text(
                      'ASWDC is an Application, Software, and Website Development Center @ Darshan University run by Students and Staff.',
                      style: TextStyle(fontSize: 14, color: textColor), // White text
                    ),
                    SizedBox(height: 8),
                    Text(
                      'The sole purpose of ASWDC is to bridge the gap between university curriculum & industry demands.',
                      style: TextStyle(fontSize: 14, color: textColor), // White text
                    ),
                  ],
                ),
                SizedBox(height: 24),

                // Contact Us Section
                buildCard(
                  title: 'Contact Us',
                  cardColor: darkAccentColor.withOpacity(0.2), // Darker card color
                  textColor: textColor, // White text in cards
                  accentColor: accentColor, // Accent color for dividers and icons in cards
                  children: [
                    buildContactRow(Icons.email, 'aswdc@darshan.ac.in', accentColor: accentColor, textColor: fadedTextColor), // Themed contact rows
                    buildContactRow(Icons.phone, '+91-9727747317', accentColor: accentColor, textColor: fadedTextColor),
                    buildContactRow(Icons.language, 'www.darshan.ac.in', accentColor: accentColor, textColor: fadedTextColor),
                  ],
                ),
                SizedBox(height: 24),

                // Other Links Section
                buildCard(
                  title: 'Misc.',
                  cardColor: darkAccentColor.withOpacity(0.2), // Darker card color
                  textColor: textColor, // White text in cards
                  accentColor: accentColor, // Accent color for dividers and icons in cards
                  children: [
                    buildLinkRow(Icons.share, 'Share App', accentColor: accentColor, textColor: fadedTextColor), // Themed link rows
                    buildLinkRow(Icons.apps, 'More Apps', accentColor: accentColor, textColor: fadedTextColor),
                    buildLinkRow(Icons.star, 'Rate Us', accentColor: accentColor, textColor: fadedTextColor),
                    buildLinkRow(Icons.thumb_up, 'Like us on Facebook', accentColor: accentColor, textColor: fadedTextColor),
                    buildLinkRow(Icons.update, 'Check For Update', accentColor: accentColor, textColor: fadedTextColor),
                  ],
                ),
                SizedBox(height: 24),

                // Footer Section
                Center(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: '© 2025 Darshan University\nAll Rights Reserved - Privacy Policy\nMade with ',
                      style: TextStyle(fontSize: 12, color: fadedTextColor), // Faded text color for footer
                      children: [
                        WidgetSpan(
                          child: Icon(Icons.favorite, color: accentColor, size: 14), // Accent color heart icon
                        ),
                        TextSpan(
                          text: ' in India',
                          style: TextStyle(color: fadedTextColor), // Faded text color
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildCard({required String title, required List<Widget> children, required Color cardColor, required Color textColor, required Color accentColor}) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4, // Reduced elevation
      shadowColor: darkAccentColor.withOpacity(0.2), // Darker shadow
      color: cardColor, // Card background color passed as argument
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: textColor, // Text color passed as argument
              ),
            ),
            Divider(color: accentColor), // Divider color passed as argument
            ...children,
          ],
        ),
      ),
    );
  }

  Widget buildKeyValueRow(String key, String value, {required Color textColor, required Color valueColor}) { // Added text color arguments
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 2, child: Text('$key: ', style: TextStyle(fontWeight: FontWeight.bold, color: textColor))), // Text color argument
          Expanded(flex: 3, child: Text(value, style: TextStyle(color: valueColor))), // Value color argument
        ],
      ),
    );
  }

  Widget buildContactRow(IconData icon, String info, {required Color accentColor, required Color textColor}) { // Added accent and text color arguments
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, color: accentColor), // Icon accent color argument
          SizedBox(width: 8),
          Text(info, style: TextStyle(color: textColor)), // Text color argument
        ],
      ),
    );
  }

  Widget buildLinkRow(IconData icon, String title, {required Color accentColor, required Color textColor}) { // Added accent and text color arguments
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, color: accentColor), // Icon accent color argument
          SizedBox(width: 8),
          Text(title, style: TextStyle(color: textColor)), // Text color argument
        ],
      ),
    );
  }
}