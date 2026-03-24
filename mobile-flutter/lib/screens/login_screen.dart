import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/api_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _loading = false;
  String? _error;
  String? _success;

  // Login
  final _loginUsernameCtrl = TextEditingController();
  final _loginPasswordCtrl = TextEditingController();

  // Register
  final _regUsernameCtrl = TextEditingController();
  final _regEmailCtrl    = TextEditingController();
  final _regPasswordCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() => setState(() { _error = null; _success = null; }));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() { _loading = true; _error = null; });
    final result = await ApiService.login(_loginUsernameCtrl.text.trim(), _loginPasswordCtrl.text);
    if (!mounted) return;
    if (result != null) {
      context.go('/identify');
    } else {
      setState(() { _error = 'Usuário ou senha inválidos.'; _loading = false; });
    }
  }

  Future<void> _register() async {
    if (_regPasswordCtrl.text.length < 6) {
      setState(() => _error = 'A senha deve ter no mínimo 6 caracteres.');
      return;
    }
    setState(() { _loading = true; _error = null; });
    final ok = await ApiService.register(
      _regUsernameCtrl.text.trim(),
      _regEmailCtrl.text.trim(),
      _regPasswordCtrl.text,
    );
    if (!mounted) return;
    setState(() { _loading = false; });
    if (ok) {
      setState(() { _success = 'Conta criada! Faça login agora.'; });
      await Future.delayed(const Duration(milliseconds: 1200));
      _tabController.animateTo(0);
    } else {
      setState(() { _error = 'Erro ao cadastrar. Tente outro usuário ou e-mail.'; });
    }
  }

  Widget _field(String label, TextEditingController ctrl, {bool obscure = false, TextInputType? type}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: ctrl,
        obscureText: obscure,
        keyboardType: type,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF388E3C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                elevation: 8,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('♻️', style: TextStyle(fontSize: 48)),
                      const SizedBox(height: 4),
                      Text('EducaRecicla',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1B5E20),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TabBar(
                        controller: _tabController,
                        labelColor: const Color(0xFF2E7D32),
                        unselectedLabelColor: Colors.grey,
                        indicatorColor: const Color(0xFF2E7D32),
                        tabs: const [Tab(text: 'Entrar'), Tab(text: 'Cadastrar')],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 320,
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            // LOGIN
                            Column(
                              children: [
                                _field('Usuário', _loginUsernameCtrl),
                                _field('Senha', _loginPasswordCtrl, obscure: true),
                                if (_error != null) _errorBox(_error!),
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: _loading ? null : _login,
                                    child: _loading
                                        ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                        : const Text('→ Entrar'),
                                  ),
                                ),
                              ],
                            ),
                            // REGISTER
                            Column(
                              children: [
                                _field('Usuário', _regUsernameCtrl),
                                _field('E-mail', _regEmailCtrl, type: TextInputType.emailAddress),
                                _field('Senha', _regPasswordCtrl, obscure: true),
                                if (_error   != null) _errorBox(_error!),
                                if (_success != null) _successBox(_success!),
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: _loading ? null : _register,
                                    child: _loading
                                        ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                        : const Text('✓ Criar Conta'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _errorBox(String msg) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.red.shade200)),
    child: Text('⚠️ $msg', style: const TextStyle(color: Color(0xFFC62828), fontSize: 13)),
  );

  Widget _successBox(String msg) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.green.shade200)),
    child: Text('✅ $msg', style: const TextStyle(color: Color(0xFF2E7D32), fontSize: 13)),
  );
}
