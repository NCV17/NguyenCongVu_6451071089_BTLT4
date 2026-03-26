import 'package:flutter/material.dart';
import '../models/service_model.dart';
import '../utils/validator.dart';
import '../widget/custom_button.dart';

class BookingFormView extends StatefulWidget {
  const BookingFormView({super.key});

  @override
  State<BookingFormView> createState() => _BookingFormViewState();
}

class _BookingFormViewState extends State<BookingFormView> {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  ServiceModel? _selectedService;
  
  final _formKey = GlobalKey<FormState>();
  
  final List<ServiceModel> _services = [
    ServiceModel(id: '1', name: 'Kiểm tra tổng quát'),
    ServiceModel(id: '2', name: 'Dịch vụ 2'),
    ServiceModel(id: '3', name: 'Dịch vụ 3'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('ĐẶT LỊCH HẸN', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1B4B43), // Dark teal color for app bar
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'MSSV: 6451071089',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // Date picker field
              const Text('Chọn ngày', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              FormField<DateTime>(
                validator: (val) {
                  return Validator.validateDate(_selectedDate);
                },
                builder: (FormFieldState<DateTime> state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () async {
                          final DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000), // To allow selecting past dates to see validation
                            lastDate: DateTime(2101),
                          );
                          if (picked != null) {
                            setState(() {
                              _selectedDate = picked;
                            });
                            state.didChange(picked);
                            _formKey.currentState?.validate();
                          }
                        },
                        child: InputDecorator(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: state.hasError ? Colors.red : Colors.grey),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: state.hasError ? Colors.red : Colors.grey),
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            suffixIcon: const Icon(Icons.calendar_today, color: Colors.brown),
                            fillColor: Colors.white,
                            filled: true,
                          ),
                          child: Text(
                            _selectedDate != null
                                ? '${_selectedDate!.day.toString().padLeft(2, '0')}/${_selectedDate!.month.toString().padLeft(2, '0')}/${_selectedDate!.year}'
                                : 'Select Date',
                            style: TextStyle(
                              color: _selectedDate != null ? Colors.black : Colors.grey[600],
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      if (state.hasError)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, left: 4.0),
                          child: Row(
                            children: [
                              const Icon(Icons.error, color: Colors.red, size: 20),
                              const SizedBox(width: 4),
                              Text(
                                state.errorText ?? '',
                                style: const TextStyle(color: Colors.red, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),

              // Time picker field
              const Text('Chọn giờ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              InkWell(
                onTap: () async {
                  final TimeOfDay? picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (picked != null) {
                    setState(() {
                      _selectedTime = picked;
                    });
                  }
                },
                child: InputDecorator(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    suffixIcon: const Icon(Icons.access_time, color: Colors.grey),
                    fillColor: Colors.white,
                    filled: true,
                  ),
                  child: Text(
                    _selectedTime != null
                        ? _selectedTime!.format(context)
                        : 'Chọn giờ',
                    style: TextStyle(
                      color: _selectedTime != null ? Colors.black : Colors.grey[600],
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Dropdown field
              const Text('Chọn dịch vụ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              DropdownButtonFormField<ServiceModel>(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none, // To match the gray background style easily
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  fillColor: Colors.grey[200],
                  filled: true,
                ),
                hint: const Text('Kiểm tra tổng quát', style: TextStyle(color: Colors.black87, fontSize: 16)),
                icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
                value: _selectedService,
                items: _services.map((service) {
                  return DropdownMenuItem<ServiceModel>(
                    value: service,
                    child: Text(service.name),
                  );
                }).toList(),
                onChanged: (ServiceModel? newValue) {
                  setState(() {
                    _selectedService = newValue;
                  });
                },
              ),
              
              const SizedBox(height: 40),

              // Submit Button
              CustomButton(
                text: 'Xác nhận Đặt lịch',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (_selectedTime == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Vui lòng chọn giờ')),
                      );
                      return;
                    }
                    if (_selectedService == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Vui lòng chọn dịch vụ')),
                      );
                      // Alternatively we can use the first item as default, but forcing selection is better
                      // Wait, if it has 'Kiểm tra tổng quát' as a hint but not selected, it's null.
                      // Let's just set the first item as default for better UX, or just show snackbar.
                      return;
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Đặt lịch thành công!')),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
