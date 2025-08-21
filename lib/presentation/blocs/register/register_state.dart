// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'register_cubit.dart';

enum FormStatus { invalid, valid, validating, posting }

class RegisterState extends Equatable {
  final FormStatus formStatus;
  final bool isValid;
  final UserName username;
  final Email email;
  final Password password;

  const RegisterState({
    this.formStatus = FormStatus.invalid,
    this.isValid = false,
    this.username = const UserName.pure(),
    this.email = const Email.pure(),
    this.password = const Password.pure(),
  });

  @override
  List<Object> get props => [formStatus, isValid, username, email, password];

  RegisterState copyWith({
    FormStatus? formStatus,
    bool? isValid,
    UserName? username,
    Email? email,
    Password? password,
  }) {
    return RegisterState(
      formStatus: formStatus ?? this.formStatus,
      isValid: isValid ?? this.isValid,
      username: username ?? this.username,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}
