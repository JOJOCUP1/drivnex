import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/driver_repository.dart';
import '../../../data/models/driver.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageCtrl = PageController();
  int _page = 0;

  // Step 1 fields
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  // Step 2 fields
  VehicleType _vehicleType = VehicleType.scooter;
  final _plateCtrl = TextEditingController();

  bool _loading = false;

  void _nextPage() {
    _pageCtrl.nextPage(
        duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    setState(() => _page++);
  }

  Future<void> _submit() async {
    setState(() => _loading = true);
    try {
      final authRepo = AuthRepository();
      final driverRepo = DriverRepository();

      final response = await authRepo.signUpWithEmail(
          _emailCtrl.text.trim(), _passCtrl.text.trim());

      if (response.user != null) {
        await driverRepo.createDriver(
          userId: response.user!.id,
          fullName: _nameCtrl.text.trim(),
          phone: _phoneCtrl.text.trim(),
          email: _emailCtrl.text.trim(),
          vehicleType: _vehicleType,
        );
        if (mounted) context.go('/');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(e.toString()),
              backgroundColor: AppColors.cancelled),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () {
          if (_page > 0) {
            _pageCtrl.previousPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut);
            setState(() => _page--);
          } else {
            context.go('/login');
          }
        }),
        title: Text('Step ${_page + 1} of 2'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: _StepIndicator(current: _page, total: 2),
          )
        ],
      ),
      body: PageView(
        controller: _pageCtrl,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _Step1(
            nameCtrl: _nameCtrl,
            phoneCtrl: _phoneCtrl,
            emailCtrl: _emailCtrl,
            passCtrl: _passCtrl,
            onNext: _nextPage,
          ),
          _Step2(
            vehicleType: _vehicleType,
            plateCtrl: _plateCtrl,
            onVehicleChanged: (v) => setState(() => _vehicleType = v),
            onSubmit: _submit,
            loading: _loading,
          ),
        ],
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  final int current;
  final int total;
  const _StepIndicator({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(total, (i) => Container(
        width: 8,
        height: 8,
        margin: const EdgeInsets.only(left: 4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: i == current ? AppColors.accent : AppColors.divider,
        ),
      )),
    );
  }
}

class _Step1 extends StatefulWidget {
  final TextEditingController nameCtrl, phoneCtrl, emailCtrl, passCtrl;
  final VoidCallback onNext;
  const _Step1({
    required this.nameCtrl,
    required this.phoneCtrl,
    required this.emailCtrl,
    required this.passCtrl,
    required this.onNext,
  });

  @override
  State<_Step1> createState() => _Step1State();
}

class _Step1State extends State<_Step1> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Personal Info',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text('Tell us about yourself',
                style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 32),
            TextFormField(
              controller: widget.nameCtrl,
              decoration: const InputDecoration(hintText: 'Full name'),
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: widget.phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(hintText: 'Phone number'),
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: widget.emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(hintText: 'Email address'),
              validator: (v) =>
                  v == null || !v.contains('@') ? 'Valid email required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: widget.passCtrl,
              obscureText: true,
              decoration: const InputDecoration(hintText: 'Password'),
              validator: (v) =>
                  v == null || v.length < 6 ? 'Min 6 characters' : null,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) widget.onNext();
              },
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Step2 extends StatelessWidget {
  final VehicleType vehicleType;
  final TextEditingController plateCtrl;
  final ValueChanged<VehicleType> onVehicleChanged;
  final VoidCallback onSubmit;
  final bool loading;

  const _Step2({
    required this.vehicleType,
    required this.plateCtrl,
    required this.onVehicleChanged,
    required this.onSubmit,
    required this.loading,
  });

  @override
  Widget build(BuildContext context) {
    final vehicles = [
      (VehicleType.bicycle, Icons.directions_bike_rounded, 'Bicycle'),
      (VehicleType.scooter, Icons.electric_scooter_rounded, 'Scooter'),
      (VehicleType.car, Icons.directions_car_rounded, 'Car'),
      (VehicleType.van, Icons.airport_shuttle_rounded, 'Van'),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Your Vehicle', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text('Select your primary vehicle type',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 32),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: vehicles.map((v) {
              final selected = vehicleType == v.$1;
              return GestureDetector(
                onTap: () => onVehicleChanged(v.$1),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.accent.withValues(alpha: 0.15) : AppColors.surface,
                    border: Border.all(
                      color: selected ? AppColors.accent : AppColors.divider,
                      width: selected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(v.$2,
                          color: selected ? AppColors.accent : AppColors.textSecondary,
                          size: 32),
                      const SizedBox(height: 8),
                      Text(v.$3,
                          style: TextStyle(
                            color: selected ? AppColors.accent : AppColors.textPrimary,
                            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                          )),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: plateCtrl,
            decoration: const InputDecoration(hintText: 'Vehicle plate (optional)'),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: loading ? null : onSubmit,
            child: loading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: AppColors.background),
                  )
                : const Text("Create Account"),
          ),
        ],
      ),
    );
  }
}
