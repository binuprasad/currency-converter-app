import 'package:currency_rate_calculator/core/router.dart';
import 'package:currency_rate_calculator/features/auth/presentation/widgets/auth_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/custom_elevated_button.dart';
import '../widgets/custom_textformfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }else if(state is Authenticated){
               ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Logged in successfully..')),
            );
           Navigator.pushNamedAndRemoveUntil(
          context,
          AppRouter.home,
          (route) => false,
        );
          }
        },
        builder: (context, state) {
          if (state is AuthLoading) {
            return const AuthShimmer();
          }
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Login',style: Theme.of(context).textTheme.headlineLarge,),
                  SizedBox(height: 30,),
                 CustomTextFormField(
                    controller: _emailCtrl,
                    hintText: 'Email',
                    validator: (val) =>
                        val!.isEmpty ? 'Enter email' : null,
                  ),
                   const SizedBox(height: 10),
                  CustomTextFormField(
                    controller: _passCtrl,
                    obscureText: true,
                    hintText: 'Password',
                    validator: (val) =>
                        val!.length < 6 ? 'Min 6 chars' : null,
                  ),
                  const SizedBox(height: 20),
                  CustomElevatedButton(
                    onPress: () {
                      if (_formKey.currentState!.validate()) {
                        context.read<AuthBloc>().add(
                              LoginRequested(
                                _emailCtrl.text,
                                _passCtrl.text,
                              ),
                            );
                      }
                    },
                    buttonName: 'Login',
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/register');
                  
                    },
                    child:  Text("Don’t have an account? Register",style: Theme.of(context).textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
