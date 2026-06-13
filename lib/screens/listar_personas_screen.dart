import 'package:flutter/cupertino.dart';

class ListarPersonasScreen extends StatelessWidget {
  const ListarPersonasScreen({super.key});

  static final List<Map<String, String>> _personas = [
    {
      'nombre': 'Ana',
      'apellido': 'García López',
      'email': 'ana.garcia@email.com',
      'telefono': '+51 987 654 321',
      'fechaNac': '15/03/1990',
    },
    {
      'nombre': 'Carlos',
      'apellido': 'Martínez Ruiz',
      'email': 'carlos.m@email.com',
      'telefono': '+51 912 345 678',
      'fechaNac': '22/07/1985',
    },
    {
      'nombre': 'Lucía',
      'apellido': 'Torres Vargas',
      'email': 'lucia.torres@email.com',
      'telefono': '+51 956 789 012',
      'fechaNac': '08/11/1995',
    },
    {
      'nombre': 'Diego',
      'apellido': 'Ramírez Castro',
      'email': 'diego.r@email.com',
      'telefono': '+51 934 567 890',
      'fechaNac': '30/01/1988',
    },
    {
      'nombre': 'Sofía',
      'apellido': 'Herrera Mendoza',
      'email': 'sofia.h@email.com',
      'telefono': '+51 978 901 234',
      'fechaNac': '14/06/1992',
    },
    {
      'nombre': 'Miguel',
      'apellido': 'Chávez Quispe',
      'email': 'miguel.c@email.com',
      'telefono': '+51 945 678 901',
      'fechaNac': '02/09/1998',
    },
    {
      'nombre': 'Valeria',
      'apellido': 'Flores Sánchez',
      'email': 'valeria.f@email.com',
      'telefono': '+51 923 456 789',
      'fechaNac': '19/12/1993',
    },
  ];

  Color _getAvatarColor(int index) {
    final colors = [
      const Color(0xFF4A90D9),
      const Color(0xFF00BCD4),
      const Color(0xFF7C4DFF),
      const Color(0xFFFF6B6B),
      const Color(0xFF4CAF50),
      const Color(0xFFFF9800),
      const Color(0xFFE91E8C),
    ];
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      child: Column(
        children: [
          // Cabecera con conteo y botón volver
          Container(
            color: const Color(0xFF1A237E),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              children: [
                Row(
                  children: [
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            CupertinoIcons.chevron_left,
                            color: Color(0xFFF2F2F7),
                            size: 20,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Volver',
                            style: TextStyle(
                              color: Color(0xFFF2F2F7),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(CupertinoIcons.person_2,
                          color: Color(0xFFFFFFFF), size: 20),
                      const SizedBox(width: 10),
                      Text(
                        '${_personas.length} personas registradas',
                        style: const TextStyle(
                          color: Color(0xFFF2F2F7),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Lista
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              itemCount: _personas.length,
              itemBuilder: (context, index) {
                final persona = _personas[index];
                final initiales =
                    '${persona['nombre']![0]}${persona['apellido']![0]}';
                final color = _getAvatarColor(index);

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: CupertinoColors.black.withOpacity(0.06),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        // Avatar
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              initiales,
                              style: TextStyle(
                                color: color,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${persona['nombre']} ${persona['apellido']}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A237E),
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(CupertinoIcons.mail,
                                      size: 12,
                                      color: CupertinoColors.systemGrey),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      persona['email']!,
                                      style: const TextStyle(
                                        color: CupertinoColors.systemGrey,
                                        fontSize: 12,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(CupertinoIcons.phone,
                                      size: 12,
                                      color: CupertinoColors.systemGrey),
                                  const SizedBox(width: 4),
                                  Text(
                                    persona['telefono']!,
                                    style: const TextStyle(
                                      color: CupertinoColors.systemGrey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Icon(
                              CupertinoIcons.forward,
                              size: 14,
                              color: color,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}