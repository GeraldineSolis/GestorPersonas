import 'package:flutter/cupertino.dart';
import 'menu_screen.dart';

class RegistrarPersonaScreen extends StatefulWidget {
  const RegistrarPersonaScreen({super.key});

  @override
  State<RegistrarPersonaScreen> createState() => _RegistrarPersonaScreenState();
}

class _RegistrarPersonaScreenState extends State<RegistrarPersonaScreen> {
  final _nombreController = TextEditingController();
  final _apellidoController = TextEditingController();
  final _emailController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _fechaNacController = TextEditingController();

  @override
  void dispose() {
    _nombreController.dispose();
    _apellidoController.dispose();
    _emailController.dispose();
    _telefonoController.dispose();
    _fechaNacController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showCupertinoModalPopup<DateTime>(
      context: context,
      builder: (BuildContext context) {
        DateTime tempDate = DateTime(1990);
        return Container(
          height: 300,
          color: CupertinoColors.systemBackground,
          child: Column(
            children: [
              Container(
                color: CupertinoColors.systemGrey6,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancelar'),
                    ),
                    CupertinoButton(
                      onPressed: () => Navigator.pop(context, tempDate),
                      child: const Text('Aceptar'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: CupertinoDatePicker(
                  initialDateTime: DateTime(1990),
                  minimumDate: DateTime(1900),
                  maximumDate: DateTime.now(),
                  mode: CupertinoDatePickerMode.date,
                  onDateTimeChanged: (DateTime newDate) {
                    tempDate = newDate;
                  },
                ),
              ),
            ],
          ),
        );
      },
    );

    if (picked != null) {
      setState(() {
        _fechaNacController.text =
            '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }

  void _guardar() {
    Navigator.of(context).pushAndRemoveUntil(
      CupertinoPageRoute(builder: (_) => const MenuScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 8),
              // Ícono decorativo
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4A90D9), Color(0xFF1A237E)],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF4A90D9).withOpacity(0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(CupertinoIcons.person_add,
                    color: Color(0xFFF2F2F7), size: 36),
              ),
              const SizedBox(height: 16),
              const Text(
                'Nueva Persona',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A237E),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Complete todos los campos',
                style: TextStyle(
                  color: CupertinoColors.systemGrey,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 28),
              // Card del formulario
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: CupertinoColors.black.withOpacity(0.07),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSectionLabel('Información Personal'),
                    const SizedBox(height: 14),
                    // Campo 1: Nombre
                    _buildTextField(
                      controller: _nombreController,
                      placeholder: 'Ej. Juan',
                      icon: CupertinoIcons.person,
                    ),
                    const SizedBox(height: 16),
                    // Campo 2: Apellido
                    _buildTextField(
                      controller: _apellidoController,
                      placeholder: 'Ej. Pérez García',
                      icon: CupertinoIcons.person,
                    ),
                    const SizedBox(height: 16),
                    // Campo 3: Fecha de Nacimiento (DatePicker)
                    GestureDetector(
                      onTap: _selectDate,
                      child: AbsorbPointer(
                        child: CupertinoTextField(
                          controller: _fechaNacController,
                          placeholder: 'DD/MM/AAAA',
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 14),
                          decoration: BoxDecoration(
                            color: CupertinoColors.systemGrey6,
                            border: Border.all(
                              color:
                                  CupertinoColors.systemGrey4.withOpacity(0.5),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefix: Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: Icon(
                              CupertinoIcons.calendar,
                              color: const Color(0xFF4A90D9),
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildSectionLabel('Contacto'),
                    const SizedBox(height: 14),
                    // Campo 4: Email
                    _buildTextField(
                      controller: _emailController,
                      placeholder: 'ejemplo@correo.com',
                      icon: CupertinoIcons.mail,
                    ),
                    const SizedBox(height: 16),
                    // Campo 5: Teléfono
                    _buildTextField(
                      controller: _telefonoController,
                      placeholder: '+51 999 999 999',
                      icon: CupertinoIcons.phone,
                    ),
                    const SizedBox(height: 32),
                    // Botón Guardar
                    CupertinoButton(
                      onPressed: _guardar,
                      color: const Color(0xFF4A90D9),
                      borderRadius: BorderRadius.circular(12),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(CupertinoIcons.checkmark_alt,
                              size: 18, color: Color(0xFFF2F2F7)),
                          SizedBox(width: 8),
                          Text(
                            'GUARDAR',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFF2F2F7),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Botón Cancelar
                    CupertinoButton(
                      onPressed: () => Navigator.of(context).pop(),
                      color: CupertinoColors.systemGrey6,
                      borderRadius: BorderRadius.circular(12),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: const Text(
                        'Cancelar',
                        style: TextStyle(
                          color: CupertinoColors.systemGrey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: const Color(0xFF4A90D9),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0xFF4A90D9),
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String placeholder,
    required IconData icon,
  }) {
    return CupertinoTextField(
      controller: controller,
      placeholder: placeholder,
      placeholderStyle: const TextStyle(
        color: CupertinoColors.systemGrey,
        fontSize: 14,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: CupertinoColors.systemGrey6,
        border: Border.all(
          color: CupertinoColors.systemGrey4.withOpacity(0.5),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      prefix: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Icon(
          icon,
          color: const Color(0xFF4A90D9),
          size: 18,
        ),
      ),
    );
  }
}