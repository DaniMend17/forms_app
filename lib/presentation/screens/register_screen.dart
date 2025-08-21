import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/presentation/blocs/register/register_cubit.dart';
import 'package:forms_app/presentation/widgets/widget.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo Usuario')),
      body: BlocProvider(
        create: (_) => RegisterCubit(),
        child: _RegisterView(),
      ),
    );
  }
}

class _RegisterView extends StatelessWidget {
  const _RegisterView();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(children: [SizedBox(height: 20), _RegisterForm()]),
        ),
      ),
    );
  }
}

class _RegisterForm extends StatelessWidget {
  const _RegisterForm();

  @override
  Widget build(BuildContext context) {
    final registerCubit = context.watch<RegisterCubit>();
    final usernameState = context.watch<RegisterCubit>().state.username;
    final emailState = context.watch<RegisterCubit>().state.email;
    final passwordState = context.watch<RegisterCubit>().state.password;
     

    return Form(
      child: Column(
        children: [
          CustomTextFormField(
            label: 'Nombre de usuario ',
            onChanged: (value) {
              context.read<RegisterCubit>().usernameChanged(value);
            },
            errorText: usernameState.errorMessage,
          ),
          const SizedBox(height: 15),

          CustomTextFormField(
            label: 'Correo electronico',
            onChanged: (value) {
              context.read<RegisterCubit>().emailChanged(value);
            },
            errorText: emailState.errorMessage,
          ),
          const SizedBox(height: 15),

          CustomTextFormField(
            label: 'Contraseña',
            obscureText: true,
            onChanged: (value) {
              context.read<RegisterCubit>().passwordChanged(value);
            },
            errorText: passwordState.errorMessage,

          ),

          const SizedBox(height: 20),
          FilledButton.tonalIcon(
            onPressed: () {
              registerCubit.onSubmit();
            },
            label: const Text('Guardar'),
            icon: const Icon(Icons.save),
          ),
        ],
      ),
    );
  }
}
