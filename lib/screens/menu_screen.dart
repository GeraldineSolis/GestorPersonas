import 'package:flutter/cupertino.dart';
import 'login_screen.dart';
import 'registrar_persona_screen.dart';
import 'listar_personas_screen.dart';
import 'profile_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  void _logout() {
    Navigator.of(context).pushReplacement(
      CupertinoPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void _navigateTo(Widget screen) {
    Navigator.of(context).push(
      CupertinoPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        backgroundColor: const Color(0xFF1A237E).withOpacity(0.95),
        middle: const Text(
          'MENÚ PRINCIPAL',
          style: TextStyle(
            color: Color(0xFFF2F2F7),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _logout,
          child: const Icon(
            CupertinoIcons.square_arrow_right,
            color: CupertinoColors.systemRed,
          ),
        ),
      ),
      child: SafeArea(
        child: Container(
          color: const Color(0xFFF2F2F7),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header con logo
                Container(
                  margin: const EdgeInsets.only(bottom: 40),
                  child: Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF4A90D9),
                              Color(0xFF00BCD4),
                            ],
                          ),
                        ),
                        child: const Icon(
                          CupertinoIcons.person_2,
                          size: 50,
                          color: Color(0xFFF2F2F7),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Gestor de Personas',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A237E),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Gestiona tu información',
                        style: TextStyle(
                          fontSize: 14,
                          color: CupertinoColors.systemGrey,
                        ),
                      ),
                    ],
                  ),
                ),

                // Botón Registrar Persona
                _buildMenuButton(
                  icon: CupertinoIcons.person_add,
                  title: 'Registrar Persona',
                  subtitle: 'Agregar una nueva persona',
                  color: const Color(0xFF4A90D9),
                  onTap: () => _navigateTo(const RegistrarPersonaScreen()),
                ),
                const SizedBox(height: 16),

                // Botón Listar Personas
                _buildMenuButton(
                  icon: CupertinoIcons.person_2,
                  title: 'Listar Personas',
                  subtitle: 'Ver todas las personas',
                  color: const Color(0xFF00BCD4),
                  onTap: () => _navigateTo(const ListarPersonasScreen()),
                ),
                const SizedBox(height: 16),

                // Botón Mi Perfil
                _buildMenuButton(
                  icon: CupertinoIcons.person_circle,
                  title: 'Mi Perfil',
                  subtitle: 'Ver tu información',
                  color: const Color(0xFF7C4DFF),
                  onTap: () => _navigateTo(const ProfileScreen()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: CupertinoColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: CupertinoColors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icono
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 28,
                color: color,
              ),
            ),
            const SizedBox(width: 16),
            // Título y subtítulo
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A237E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: CupertinoColors.systemGrey,
                    ),
                  ),
                ],
              ),
            ),
            // Flecha
            const Icon(
              CupertinoIcons.chevron_right,
              color: CupertinoColors.systemGrey3,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}