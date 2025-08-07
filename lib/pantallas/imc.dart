import 'package:flutter/material.dart';

class CalculadoraIMC extends StatefulWidget {
  const CalculadoraIMC({super.key});

  @override
  _CalculadoraIMCState createState() => _CalculadoraIMCState();
}

class _CalculadoraIMCState extends State<CalculadoraIMC> {
  final TextEditingController controladorPeso = TextEditingController();
  final TextEditingController controladorAltura = TextEditingController();
  double resultadoIMC = 0;
  String categoriaIMC = "";
  String mensaje = "Ingrese su peso y altura para calcular su IMC";

  void calcularIMC() {
    if (controladorPeso.text.isEmpty || controladorAltura.text.isEmpty) {
      setState(() {
        mensaje = "Por favor, complete todos los campos";
        resultadoIMC = 0;
        categoriaIMC = "";
      });
      return;
    }

    try {
      double peso = double.parse(controladorPeso.text);
      double altura = double.parse(controladorAltura.text);

      if (peso <= 0 || altura <= 0) {
        setState(() {
          mensaje = "Los valores deben ser mayores a cero";
          resultadoIMC = 0;
          categoriaIMC = "";
        });
        return;
      }

      // Calcular IMC
      double imc = peso / (altura * altura);

      // Determinar categoría
      String categoria;
      if (imc < 18.5) {
        categoria = "Bajo peso";
      } else if (imc < 25) {
        categoria = "Peso normal";
      } else if (imc < 30) {
        categoria = "Sobrepeso";
      } else {
        categoria = "Obesidad";
      }

      setState(() {
        resultadoIMC = imc;
        categoriaIMC = categoria;
        mensaje = "Resultado calculado";
      });
    } catch (e) {
      setState(() {
        mensaje = "Error: Ingrese valores numéricos válidos";
        resultadoIMC = 0;
        categoriaIMC = "";
      });
    }
  }

  void limpiarCampos() {
    setState(() {
      controladorPeso.clear();
      controladorAltura.clear();
      resultadoIMC = 0;
      categoriaIMC = "";
      mensaje = "Ingrese su peso y altura para calcular su IMC";
    });
  }

  Color obtenerColorCategoria() {
    if (resultadoIMC == 0) return const Color(0xFFE1BEE7);
    if (resultadoIMC < 18.5) return const Color(0xFF7986CB);
    if (resultadoIMC < 25) return const Color(0xFF81C784);
    if (resultadoIMC < 30) return const Color(0xFFFFB74D);
    return const Color(0xFFE57373);
  }

  Widget construirRangoIMC(String categoria, String rango, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              "$categoria: $rango",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0B2E),
      appBar: AppBar(
        title: const Text(
          "Calculadora IMC",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF16213E),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF16213E), Color(0xFF1A0B2E)],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              
              // Campo de peso
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Peso (kg)",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFE1BEE7),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: controladorPeso,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                      decoration: InputDecoration(
                        hintText: "Ejemplo: 70.5",
                        hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Campo de altura
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Altura (m)",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFE1BEE7),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: controladorAltura,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                      decoration: InputDecoration(
                        hintText: "Ejemplo: 1.75",
                        hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Botones
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      margin: const EdgeInsets.only(right: 10),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9C27B0),
                          foregroundColor: Colors.white,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.0),
                          ),
                        ),
                        onPressed: calcularIMC,
                        child: const Text(
                          "Calcular",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 50,
                      margin: const EdgeInsets.only(left: 10),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE57373),
                          foregroundColor: Colors.white,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.0),
                          ),
                        ),
                        onPressed: limpiarCampos,
                        child: const Text(
                          "Limpiar",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 30),
              
              // Resultado
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: obtenerColorCategoria().withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: obtenerColorCategoria(),
                    width: 2,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      mensaje,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    if (resultadoIMC > 0) ...[
                      const SizedBox(height: 20),
                      Text(
                        "Tu IMC es:",
                        style: TextStyle(
                          fontSize: 18,
                          color: obtenerColorCategoria(),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        resultadoIMC.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: obtenerColorCategoria(),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          categoriaIMC,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Información adicional
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Rangos de IMC:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFE1BEE7),
                      ),
                    ),
                    const SizedBox(height: 15),
                    construirRangoIMC("Bajo peso", "< 18.5", const Color(0xFF7986CB)),
                    construirRangoIMC("Normal", "18.5 - 24.9", const Color(0xFF81C784)),
                    construirRangoIMC("Sobrepeso", "25 - 29.9", const Color(0xFFFFB74D)),
                    construirRangoIMC("Obesidad", "≥ 30", const Color(0xFFE57373)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    controladorPeso.dispose();
    controladorAltura.dispose();
    super.dispose();
  }
}