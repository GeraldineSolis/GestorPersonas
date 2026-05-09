import 'package:flutter/material.dart';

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
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        title: const Text(
          'LISTAR PERSONAS',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            fontSize: 15,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Cabecera con conteo
          Container(
            color: const Color(0xFF1A237E),
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.people_alt_rounded,
                      color: Colors.white70, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    '${_personas.length} personas registradas',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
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
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    leading: CircleAvatar(
                      radius: 26,
                      backgroundColor: color.withOpacity(0.15),
                      child: Text(
                        initiales,
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    title: Text(
                      '${persona['nombre']} ${persona['apellido']}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A237E),
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.email_outlined,
                                size: 13, color: Colors.grey[500]),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                persona['email']!,
                                style: TextStyle(
                                    color: Colors.grey[600], fontSize: 12),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Icon(Icons.phone_outlined,
                                size: 13, color: Colors.grey[500]),
                            const SizedBox(width: 4),
                            Text(
                              persona['telefono']!,
                              style: TextStyle(
                                  color: Colors.grey[600], fontSize: 12),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Icon(Icons.cake_outlined,
                                size: 13, color: Colors.grey[500]),
                            const SizedBox(width: 4),
                            Text(
                              persona['fechaNac']!,
                              style: TextStyle(
                                  color: Colors.grey[600], fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.arrow_forward_ios_rounded,
                          size: 14, color: color),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pop(),
        backgroundColor: const Color(0xFF4A90D9),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.arrow_back_rounded),
        label: const Text('Volver'),
      ),
    );
  }
}