import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class RentProductPage extends StatefulWidget {
  const RentProductPage({key}) : super(key: key);

  @override
  _RentProductPageState createState() => _RentProductPageState();
}

class _RentProductPageState extends State<RentProductPage> {
  final _productNameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _contactController = TextEditingController();
  String _selectedCategory = 'Casual';
  String _selectedCondition = 'New';
  String _selectedDuration = 'Day';
  String _rentalStartDate = DateFormat.yMd().format(DateTime.now());
  XFile? _frontImage;
  XFile? _backImage;
  final List<String> _sizes = ['S', 'M', 'L', 'XL', 'XXL'];
  final List<String> _selectedSizes = [];
  int _currentStep = 0;

  void _pickImage(bool isFront) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        if (isFront) {
          _frontImage = image;
        } else {
          _backImage = image;
        }
      });
    }
  }

  void _resetForm() {
    setState(() {
      _productNameController.clear();
      _priceController.clear();
      _descriptionController.clear();
      _contactController.clear();
      _selectedCategory = 'Casual';
      _selectedCondition = 'New';
      _selectedDuration = 'Day';
      _rentalStartDate = DateFormat.yMd().format(DateTime.now());
      _frontImage = null;
      _backImage = null;
      _selectedSizes.clear();
      _currentStep = 0;
    });
  }

  Future<void> _selectStartDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      setState(() {
        _rentalStartDate = DateFormat.yMd().format(pickedDate);
      });
    }
  }

  bool _isFormValid() {
    return _productNameController.text.isNotEmpty &&
        _priceController.text.isNotEmpty &&
        _descriptionController.text.isNotEmpty &&
        _contactController.text.isNotEmpty &&
        _frontImage != null &&
        _backImage != null &&
        _selectedSizes.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Your Item for Rent'),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [const Color.fromARGB(255, 228, 83, 35), Colors.purpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.purple.shade50,
              Colors.white,
            ],
          ),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: const Color.fromARGB(255, 216, 102, 53),
            ),
          ),
          child: Stepper(
            currentStep: _currentStep,
            onStepContinue: () {
              if (_currentStep < 2) {
                setState(() {
                  _currentStep += 1;
                });
              } else if (_isFormValid()) {
                print('Form Submitted');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Product submitted successfully!'),
                    backgroundColor: Colors.green,
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please fill all fields and upload both images.'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            onStepCancel: () {
              if (_currentStep > 0) {
                setState(() {
                  _currentStep -= 1;
                });
              }
            },
            steps: [
              Step(
                title: Text('Product Details', style: TextStyle(color: Colors.deepPurple)),
                content: Column(
                  children: [
                    _buildTextFieldWithIcon(
                      controller: _productNameController,
                      label: 'Product Name',
                      icon: Icons.style,
                    ),
                    SizedBox(height: 16),
                    _buildTextFieldWithIcon(
                      controller: _descriptionController,
                      label: 'Description',
                      icon: Icons.description,
                      maxLines: 3,
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildDropdownWithIcon(
                            value: _selectedCategory,
                            items: ['Casual', 'Traditional', 'Formal', 'Sportswear', 'Party', 'Ethnic'],
                            label: 'Category',
                            icon: Icons.category,
                            onChanged: (value) {
                              setState(() {
                                _selectedCategory = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: _buildDropdownWithIcon(
                            value: _selectedCondition,
                            items: ['New', 'Like New', 'Used'],
                            label: 'Condition',
                            icon: Icons.star,
                            onChanged: (value) {
                              setState(() {
                                _selectedCondition = value!;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                isActive: _currentStep >= 0,
                state: _currentStep >= 0 ? StepState.complete : StepState.indexed,
              ),
              Step(
                title: Text('Rental Info', style: TextStyle(color: Colors.deepPurple)),
                content: Column(
                  children: [
                    _buildTextFieldWithIcon(
                      controller: _priceController,
                      label: 'Price per Day/Week',
                       icon: Icons.currency_rupee,
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildDropdownWithIcon(
                            value: _selectedDuration,
                            items: ['Day', 'Week', 'Month'],
                            label: 'Rental Duration',
                            icon: Icons.calendar_today,
                            onChanged: (value) {
                              setState(() {
                                _selectedDuration = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 8.0, bottom: 4),
                                child: Text(
                                  'Start Date',
                                  style: TextStyle(
                                    color: const Color.fromARGB(255, 58, 183, 162),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: _selectStartDate,
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(4),
                                    color: Colors.white,
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(Icons.date_range, color: Colors.deepPurple, size: 20),
                                      SizedBox(width: 8),
                                      Text(
                                        _rentalStartDate,
                                        style: TextStyle(color: Colors.black87),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    _buildTextFieldWithIcon(
                      controller: _contactController,
                      label: 'Contact Number',
                      icon: Icons.phone,
                      keyboardType: TextInputType.phone,
                    ),
                  ],
                ),
                isActive: _currentStep >= 1,
                state: _currentStep >= 1 ? StepState.complete : StepState.indexed,
              ),
              Step(
                title: Text('Images & Sizes', style: TextStyle(color: Colors.deepPurple)),
                content: Column(
                  children: [
                    Text(
                      'Select Available Sizes:',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _sizes.map((size) {
                        return FilterChip(
                          label: Text(size),
                          selected: _selectedSizes.contains(size),
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                _selectedSizes.add(size);
                              } else {
                                _selectedSizes.remove(size);
                              }
                            });
                          },
                          selectedColor: Colors.deepPurple.withOpacity(0.2),
                          checkmarkColor: Colors.deepPurple,
                          labelStyle: TextStyle(
                            color: _selectedSizes.contains(size) 
                                ? Colors.deepPurple 
                                : Colors.black87,
                            fontWeight: _selectedSizes.contains(size)
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                          backgroundColor: Colors.white,
                          shape: StadiumBorder(
                            side: BorderSide(
                              color: _selectedSizes.contains(size)
                                  ? Colors.deepPurple
                                  : Colors.grey.shade300,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _buildImageUploadCard(
                            isFront: true,
                            image: _frontImage,
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: _buildImageUploadCard(
                            isFront: false,
                            image: _backImage,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                isActive: _currentStep >= 2,
                state: _currentStep >= 2 ? StepState.complete : StepState.indexed,
              ),
            ],
            controlsBuilder: (BuildContext context, ControlsDetails details) {
              return Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (_currentStep != 0)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: details.onStepCancel,
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            side: BorderSide(color: Colors.deepPurple),
                          ),
                          child: Text(
                            'BACK',
                            style: TextStyle(color: Colors.deepPurple),
                          ),
                        ),
                      ),
                    if (_currentStep != 0) SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: details.onStepContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 207, 38, 38),
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        child: Text(
                          _currentStep == 2 ? 'SUBMIT' : 'NEXT',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _resetForm,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        tooltip: 'Reset Form',
        child: Icon(Icons.refresh, color: Colors.white),
      ),
    );
  }

  Widget _buildTextFieldWithIcon({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int? maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: const Color.fromARGB(255, 45, 51, 217)),
        prefixIcon: Icon(icon, color: const Color.fromARGB(255, 243, 25, 25)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: const Color.fromARGB(255, 216, 49, 49), width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  Widget _buildDropdownWithIcon({
    required String value,
    required List<String> items,
    required String label,
    required IconData icon,
    required void Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0, bottom: 4),
          child: Text(
            label,
            style: TextStyle(
              color: Colors.deepPurple,
              fontSize: 12,
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.deepPurple, size: 20),
              SizedBox(width: 8),
              Expanded(
                child: DropdownButton<String>(
                  value: value,
                  onChanged: onChanged,
                  items: items.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  underline: SizedBox(),
                  isExpanded: true,
                  style: TextStyle(color: Colors.black87),
                  icon: Icon(Icons.arrow_drop_down, color: Colors.deepPurple),
                  dropdownColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImageUploadCard({required bool isFront, required XFile? image}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: image != null ? Colors.green : Colors.grey.shade300,
          width: 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _pickImage(isFront),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(
                isFront ? Icons.photo_camera_front : Icons.photo_camera_back,
                size: 40,
                color: image != null ? Colors.deepPurple : Colors.grey,
              ),
              SizedBox(height: 8),
              Text(
                isFront ? 'Front View' : 'Back View',
                style: TextStyle(
                  color: image != null ? Colors.deepPurple : Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              if (image != null)
                Text(
                  'Selected',
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 12,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}