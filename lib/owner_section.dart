import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';




class OwnerSection extends StatefulWidget {
  @override
  _OwnerSectionState createState() => _OwnerSectionState();
}

class _OwnerSectionState extends State<OwnerSection> {
  final _formKey = GlobalKey<FormState>();
  final _distanceController = TextEditingController();
  final _internetController = TextEditingController();
  final _waterController = TextEditingController();
  final _windowsController = TextEditingController();
  final _sunlightController = TextEditingController();
  final _sizeController = TextEditingController();
  final _bathroomController = TextEditingController();
  final _priceController = TextEditingController();

  String? _selectedWater = "Available";
  String? _selectedSunlight = "Good";
  String? _selectedBathroom = "Yes";

  List<File> _selectedImages = [];
  bool _isUploading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 100,
            floating: false,
            pinned: true,
            snap: false,
            elevation: 4,
            shadowColor: Colors.blue.shade100,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(25),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: EdgeInsets.only(left: 20, bottom: 16),
              centerTitle: false,
              expandedTitleScale: 1.3,
              title: Text(
                "Post Your Room",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.blue[900],
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.blue.shade50,
                      Colors.indigo.shade50,
                    ],
                  ),
                ),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: EdgeInsets.only(right: 20, bottom: 15),
                    child: Icon(
                      Icons.add_home_work,
                      size: 60,
                      color: Colors.blue.shade100,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        _buildImageUploadSection(),
                        SizedBox(height: 25),
                        _buildFormSection(),
                        SizedBox(height: 25),
                        _buildSubmitButton(),
                        SizedBox(height: 40),
                      ],
                    ),
                  ),
                );
              },
              childCount: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageUploadSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 15,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.photo_library, color: Colors.blue, size: 24),
                SizedBox(width: 10),
                Text(
                  "Room Images",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue[900],
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            if (_selectedImages.isNotEmpty) ...[
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: _selectedImages.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _buildImageUploadButton();
                  }
                  return _buildImagePreview(index - 1);
                },
              ),
            ] else
              ...[
                GestureDetector(
                  onTap: _uploadImages,
                  child: Container(
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Colors.blue.shade200,
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                      gradient: LinearGradient(
                        colors: [
                          Colors.blue.shade50,
                          Colors.indigo.shade50,
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.shade100,
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.cloud_upload,
                            size: 30,
                            color: Colors.blue,
                          ),
                        ),
                        SizedBox(height: 15),
                        Text(
                          "Tap to upload images",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.blue[800],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Max 6 images • PNG, JPG",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
          ],
        ),
      ),
    );
  }

  Widget _buildImageUploadButton() {
    return GestureDetector(
      onTap: _uploadImages,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.blue.shade200,
            width: 1.5,
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, color: Colors.blue, size: 28),
            SizedBox(height: 5),
            Text(
              "Add",
              style: TextStyle(
                color: Colors.blue,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePreview(int index) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(
              image: FileImage(_selectedImages[index]),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 5,
          right: 5,
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedImages.removeAt(index);
              });
            },
            child: Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 3,
                  ),
                ],
              ),
              child: Icon(
                Icons.close,
                size: 16,
                color: Colors.red,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFormSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 15,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.edit_note, color: Colors.blue, size: 24),
                SizedBox(width: 10),
                Text(
                  "Room Details",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue[900],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildInputField(
                    controller: _distanceController,
                    label: "Distance from KU Gate (m)",
                    icon: Icons.location_on,
                    isRequired: true,
                    suffixText: "m",
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: _buildInputField(
                    controller: _internetController,
                    label: "Internet Speed",
                    icon: Icons.wifi,
                    suffixText: "Mbps",
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildInputField(
                    controller: _windowsController,
                    label: "Windows",
                    icon: Icons.view_day_outlined,
                    suffixText: "nos",
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: _buildInputField(
                    controller: _sizeController,
                    label: "Room Size",
                    icon: Icons.square_foot,
                    suffixText: "sq ft",
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            _buildDropdownField(
              value: _selectedWater,
              label: "Water Availability",
              icon: Icons.water_drop,
              items: ["Available", "Limited", "24/7 Available"],
              onChanged: (value) {
                setState(() {
                  _selectedWater = value;
                });
              },
            ),
            SizedBox(height: 20),
            _buildDropdownField(
              value: _selectedSunlight,
              label: "Sunlight",
              icon: Icons.wb_sunny,
              items: ["Good", "Moderate", "Poor"],
              onChanged: (value) {
                setState(() {
                  _selectedSunlight = value;
                });
              },
            ),
            SizedBox(height: 20),
            _buildDropdownField(
              value: _selectedBathroom,
              label: "Attached Bathroom",
              icon: Icons.bathtub,
              items: ["Yes", "No", "Shared"],
              onChanged: (value) {
                setState(() {
                  _selectedBathroom = value;
                });
              },
            ),
            SizedBox(height: 20),
            _buildPriceField(),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? suffixText,
    bool isRequired = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blue.shade600),
          suffixText: suffixText,
          suffixStyle: TextStyle(color: Colors.blue.shade700),
          border: InputBorder.none,
          floatingLabelStyle: TextStyle(
            color: Colors.blue.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
        validator: isRequired
            ? (value) {
          if (value == null || value.isEmpty) {
            return 'This field is required';
          }
          return null;
        }
            : null,
      ),
    );
  }

  Widget _buildDropdownField({
    required String? value,
    required String label,
    required IconData icon,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: DropdownButtonFormField<String>(
          value: value,
          decoration: InputDecoration(
            border: InputBorder.none,
            labelText: label,
            prefixIcon: Icon(icon, color: Colors.blue.shade600),
            floatingLabelStyle: TextStyle(
              color: Colors.blue.shade700,
              fontWeight: FontWeight.w600,
            ),
          ),
          items: items.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: onChanged,
          borderRadius: BorderRadius.circular(12),
          dropdownColor: Colors.white,
          icon: Icon(Icons.arrow_drop_down, color: Colors.blue.shade600),
        ),
      ),
    );
  }

  Widget _buildPriceField() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            Colors.blue.shade50,
            Colors.indigo.shade50,
          ],
        ),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: TextFormField(
        controller: _priceController,
        keyboardType: TextInputType.number,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.blue.shade900,
        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          labelText: "Monthly Rent",
          prefixIcon: Icon(
            Icons.currency_rupee,
            color: Colors.blue.shade700,
            size: 24,
          ),
          suffixText: "/month",
          suffixStyle: TextStyle(
            color: Colors.blue.shade700,
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
          floatingLabelStyle: TextStyle(
            color: Colors.blue.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter room price';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildSubmitButton() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: [
            Colors.blue.shade600,
            Colors.indigo.shade600,
          ],
          transform: GradientRotation(0.8),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade200,
            blurRadius: 15,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          onTap: () {
            if (_formKey.currentState!.validate()) {
              _submitForm();
            }
          },
          borderRadius: BorderRadius.circular(15),
          child: Center(
            child: _isUploading
                ? SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation(Colors.white),
              ),
            )
                : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 22),
                SizedBox(width: 10),
                Text(
                  "Publish Room Listing",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _uploadImages() async {
    final ImagePicker picker = ImagePicker();

    final List<XFile>? images = await picker.pickMultiImage(
      imageQuality: 75,
    );

    if (images == null) return;

    if (_selectedImages.length + images.length > 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Maximum 6 images allowed")),
      );
      return;
    }

    setState(() {
      _selectedImages.addAll(images.map((img) => File(img.path)));
    });
  }

  void _submitForm() async {
    if (_selectedImages.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please upload at least one image")),
      );
      return;
    }

    setState(() {
      _isUploading = true;
    });

    try {
      List<String> imageUrls = [];

      for (var img in _selectedImages) {
        final fileName = 'room_images/${DateTime.now().millisecondsSinceEpoch}.jpg';

        // Upload file to Supabase Storage
        await Supabase.instance.client
            .storage
            .from('room_images')
            .upload(fileName, img);

        // Get public URL (returns String directly)
        final publicUrl = Supabase.instance.client
            .storage
            .from('room_images')
            .getPublicUrl(fileName);

        imageUrls.add(publicUrl);
      }

      // Insert room data into Supabase database
      await Supabase.instance.client
          .from('rooms123')
          .insert({
        'distance': int.parse(_distanceController.text),
        'internet': int.parse(_internetController.text),
        'windows': int.parse(_windowsController.text),
        'size': int.parse(_sizeController.text),
        'water': _selectedWater,
        'sunlight': _selectedSunlight,
        'bathroom': _selectedBathroom,
        'price': int.parse(_priceController.text),
        'images': imageUrls, // text[] column in Supabase
        'created_at': DateTime.now().toIso8601String(),
      });

      setState(() {
        _isUploading = false;
      });

      _showSuccessDialog();
    } catch (e) {
      setState(() {
        _isUploading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error uploading data: $e")),
      );
    }
  }
  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) =>
          Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              padding: EdgeInsets.all(30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check_circle,
                      size: 50,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Success!",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.blue.shade900,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Your room has been listed successfully.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        // Clear form
                        _formKey.currentState?.reset();
                        _selectedImages.clear();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade600,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "Done",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }
}
