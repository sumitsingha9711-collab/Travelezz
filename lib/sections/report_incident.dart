import 'package:flutter/material.dart';

class ReportIncidentForm extends StatefulWidget {
  const ReportIncidentForm({super.key});

  @override
  State<ReportIncidentForm> createState() => _ReportIncidentFormState();
}

class _ReportIncidentFormState extends State<ReportIncidentForm> {
  // State variables to hold form data
  String? _selectedIncidentType;
  final List<bool> _severitySelection = [true, false, false]; // Default to "Low"

  // Helper method to create section titles
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12)
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Report Incident",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold
                    )
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  // Incident Type Dropdown
                  _buildSectionTitle('Incident Type'),
                  DropdownButtonFormField<String>(
                    value: _selectedIncidentType,
                    hint: const Text('Select incident type...'),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    items: ['Medical', 'Security', 'Lost Item', 'Other']
                        .map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        _selectedIncidentType = newValue;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                      
                  // Severity Level Toggle Buttons
                  _buildSectionTitle('Severity Level'),
                  ToggleButtons(
                    isSelected: _severitySelection,
                    onPressed: (int index) {
                      setState(() {
                        // Make sure only one button is selected at a time
                        for (int i = 0; i < _severitySelection.length; i++) {
                          _severitySelection[i] = i == index;
                        }
                      });
                    },
                    borderRadius: BorderRadius.circular(8.0),
                    selectedBorderColor: Colors.green,
                    selectedColor: Colors.green,
                    fillColor: Colors.green.shade50,
                    color: Colors.grey[900],
                    children: const [
                      Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: Text('Low')),
                      Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: Text('Medium')),
                      Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: Text('High')),
                    ],
                  ),
                  const SizedBox(height: 20),
                      
                  // Description Text Field
                  _buildSectionTitle('Description'),
                  TextFormField(
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'Describe the incident...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                      
                  // Location Text Field with Icon Button
                  _buildSectionTitle('Location'),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: 'Detected: Central Park',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        iconSize: 40,
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                        icon: const Icon(Icons.my_location_outlined, color: Colors.white),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                      
                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      child: const Text(
                        'Submit Incident Report',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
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
}