import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeSreen extends StatelessWidget {
  const HomeSreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          ListTile(
            title: const Text('Cubits'),
            subtitle: const Text('Gestor de estado simple'),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
            onTap: (){
              context.push('/cubits');
            },
          ),
          ListTile(
            title: const Text('Bloc'),
            subtitle: const Text('Gestor de estado bloc'),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
            onTap: (){
              context.push('/bloc');
            },
          ),
          ListTile(
            title: const Text('Register'),
            subtitle: const Text('formulario'),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
            onTap: (){
              context.push('/register');
            },
          ),
        ],
      ),
    );
  }
}