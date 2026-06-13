import 'package:flutter/cupertino.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header con foto de perfil
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1A237E), Color(0xFF4A90D9)],
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Column(
                    children: [
                      // Avatar
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFF2F2F7),
                          border: Border.all(
                              color: const Color(0xFFF2F2F7), width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: CupertinoColors.black.withOpacity(0.2),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: const Icon(
                          CupertinoIcons.person_circle_fill,
                          size: 90,
                          color: Color(0xFF1A237E),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Juan Pérez García',
                        style: TextStyle(
                          color: Color(0xFFF2F2F7),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Usuario registrado',
                        style: TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Contenido del perfil
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  // Card de información personal
                  _buildInfoCard(
                    title: 'Información Personal',
                    icon: CupertinoIcons.person,
                    color: const Color(0xFF4A90D9),
                    children: [
                      _buildInfoRow(
                        icon: CupertinoIcons.person_crop_rectangle,
                        label: 'Nombre',
                        value: 'Juan',
                        color: const Color(0xFF4A90D9),
                      ),
                      _buildDivider(),
                      _buildInfoRow(
                        icon: CupertinoIcons.person_crop_rectangle,
                        label: 'Apellido',
                        value: 'Pérez García',
                        color: const Color(0xFF4A90D9),
                      ),
                      _buildDivider(),
                      _buildInfoRow(
                        icon: CupertinoIcons.calendar,
                        label: 'Fecha de Nacimiento',
                        value: '15 de marzo de 1990',
                        color: const Color(0xFF4A90D9),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Card de contacto
                  _buildInfoCard(
                    title: 'Contacto',
                    icon: CupertinoIcons.mail,
                    color: const Color(0xFF00BCD4),
                    children: [
                      _buildInfoRow(
                        icon: CupertinoIcons.mail,
                        label: 'Email',
                        value: 'juan.perez@email.com',
                        color: const Color(0xFF00BCD4),
                      ),
                      _buildDivider(),
                      _buildInfoRow(
                        icon: CupertinoIcons.phone,
                        label: 'Teléfono',
                        value: '+51 987 654 321',
                        color: const Color(0xFF00BCD4),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Badge / Stats
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7C4DFF), Color(0xFF4A90D9)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF7C4DFF).withOpacity(0.3),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStat('34', 'años'),
                        _buildStatDivider(),
                        _buildStat('Lima', 'ciudad'),
                        _buildStatDivider(),
                        _buildStat('2024', 'miembro desde'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  // Botón editar (decorativo)
                  CupertinoButton(
                    onPressed: () {},
                    color: const Color(0xFF4A90D9),
                    borderRadius: BorderRadius.circular(12),
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 32),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CupertinoIcons.pencil, size: 18, color: Color(0xFFF2F2F7)),
                        SizedBox(width: 8),
                        Text(
                          'Editar Perfil',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFF2F2F7),
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Botón volver
                  CupertinoButton(
                    onPressed: () => Navigator.of(context).pop(),
                    color: CupertinoColors.systemGrey6,
                    borderRadius: BorderRadius.circular(12),
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 32),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CupertinoIcons.chevron_left, size: 18, color: CupertinoColors.systemGrey),
                        SizedBox(width: 8),
                        Text(
                          'Volver',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: CupertinoColors.systemGrey,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required Color color,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.black.withOpacity(0.07),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: color,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          _buildDivider(),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: color.withOpacity(0.7), size: 20),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: CupertinoColors.systemGrey,
                  fontSize: 11,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: Color(0xFF1A237E),
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 1,
        color: const Color(0xFFE5E5EA),
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFFF2F2F7),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFFFFFFF),
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      height: 36,
      color: CupertinoColors.white.withOpacity(0.3),
    );
  }
}