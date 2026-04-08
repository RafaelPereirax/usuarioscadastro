import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    const Color azulMuitoEscuro = Color(0xFF011C40);

    return MaterialApp(
      title: 'App de Cadastro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(
          seedColor: azulMuitoEscuro,
          primary: azulMuitoEscuro,
        ),
        scaffoldBackgroundColor: const Color(0xFFEDEFF3),
        useMaterial3: true,
      ),
      home: const CadastroScreen(),
    );
  }
}


class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {

  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _idadeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String? _sexoSelecionado;
  bool _termosAceitos = false;


  void _validarECadastrar() {
    String nome = _nomeController.text.trim();
    String idadeStr = _idadeController.text.trim();
    String email = _emailController.text.trim();
    String mensagemErro = "";

    if (nome.isEmpty) {
      mensagemErro = "Nome não pode ser vazio.";
    } else if (idadeStr.isEmpty) {
      mensagemErro = "Idade não pode ser vazia.";
    } else {
      try {
        int idade = int.parse(idadeStr);
        if (idade < 18) mensagemErro = "Mínimo de 18 anos exigido.";
      } catch (e) {
        mensagemErro = "Idade inválida (apenas números).";
      }
    }

    if (mensagemErro.isEmpty && (email.isEmpty || !email.contains("@") || !email.contains("."))) {
      mensagemErro = "E-mail inválido (formato nome@dominio.com).";
    } else if (mensagemErro.isEmpty && _sexoSelecionado == null) {
      mensagemErro = "Selecione o sexo.";
    } else if (mensagemErro.isEmpty && !_termosAceitos) {
      mensagemErro = "Aceite os termos de uso para continuar.";
    }

    if (mensagemErro.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensagemErro), backgroundColor: Colors.redAccent),
      );
      return;
    }


    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConfirmacaoScreen(
          nome: nome,
          idade: idadeStr,
          email: email,
          sexo: _sexoSelecionado!,
          termos: _termosAceitos,
        ),
      ),
    );
  }


  InputDecoration _inputStyle(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    );
  }

  @override
  Widget build(BuildContext context) {

    const Color azulMuitoEscuro = Color(0xFF011C40);

    return Scaffold(
      appBar: AppBar(

        title: const Text(
          "Cadastro de Usuários",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: azulMuitoEscuro,
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            children: [

              const Text(
                "Preencha os campos abaixo:",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: azulMuitoEscuro),
              ),
              const SizedBox(height: 35),
              TextField(
                controller: _nomeController,
                decoration: _inputStyle("Nome", "Nome Completo"),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _idadeController,
                decoration: _inputStyle("Idade", "Ex: 21"),
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _emailController,
                decoration: _inputStyle("Email", "seu.nome@exemplo.com"),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: _sexoSelecionado,
                decoration: _inputStyle("Sexo", ""),
                items: ["Masculino", "Feminino", "Outro"].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (val) => setState(() => _sexoSelecionado = val),
              ),
              const SizedBox(height: 12),

              CheckboxListTile(
                title: const Text("Eu li e declaro que aceito os termos de uso"),
                value: _termosAceitos,
                activeColor: azulMuitoEscuro,
                onChanged: (val) => setState(() => _termosAceitos = val!),
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: azulMuitoEscuro,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 3,
                  ),
                  onPressed: _validarECadastrar,
                  child: const Text("Cadastre-se", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class ConfirmacaoScreen extends StatelessWidget {
  final String nome, idade, email, sexo;
  final bool termos;

  const ConfirmacaoScreen({
    super.key,
    required this.nome, required this.idade, required this.email, required this.sexo, required this.termos,
  });

  @override
  Widget build(BuildContext context) {
    const Color azulMuitoEscuro = Color(0xFF011C40);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirmação", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: azulMuitoEscuro,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Dados Informados:", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: azulMuitoEscuro)),
            const Divider(height: 40),
            _infoRow("Nome", nome),
            _infoRow("Idade", "$idade anos"),
            _infoRow("Email", email),
            _infoRow("Sexo", sexo),
            _infoRow("Termos", termos ? "Aceitos" : "Não Aceitos"),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: azulMuitoEscuro),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text("Voltar", style: TextStyle(color: azulMuitoEscuro)),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: azulMuitoEscuro,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Editar"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 19, color: Colors.black87),
          children: [
            TextSpan(text: "$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}