import 'package:flutter/material.dart';

// 1. Definição do Enum
enum StatusPedido { processando, enviado, entregue }

// 2. Definição da Classe Produto
class Produto {
  final int id;
  final String nome;
  final double preco;
  final bool disponivel;

  Produto({
    required this.id,
    required this.nome,
    required this.preco,
    this.disponivel = true,
  });
}

void main() => runApp(MaterialApp(home: CarrinhoPage()));

class CarrinhoPage extends StatelessWidget {
  // 3. Estrutura do Carrinho (Lista)
  final List<Produto> carrinho = [
    Produto(id: 1, nome: 'Camiseta', preco: 59.90),
    Produto(id: 2, nome: 'Caneca', preco: 24.50),
    Produto(id: 3, nome: 'Boné', preco: 35.00, disponivel: false),
  ];

  // 4. Status do pedido (exemplo de uso do Enum)
  final StatusPedido status = StatusPedido.processando;

  // 5. Lógica de Cálculo
  double calcularTotal() {
    return carrinho.fold(0.0, (double total, item) => total + item.preco);
  }

  double calcularDesconto(double total) => total * 0.10; // 10%

  double totalComDesconto() {
    final total = calcularTotal();
    return total - calcularDesconto(total);
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = calcularTotal();
    final desconto = calcularDesconto(subtotal);
    final totalFinal = totalComDesconto();

    return Scaffold(
      appBar: AppBar(title: Text("Meu Carrinho")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: carrinho.length,
              itemBuilder: (context, index) {
                final p = carrinho[index];
                return ListTile(
                  title: Text(p.nome),
                  subtitle: Text("R\$ ${p.preco.toStringAsFixed(2)}"),
                  trailing: Icon(
                    p.disponivel ? Icons.check_circle : Icons.remove_circle,
                    color: p.disponivel ? Colors.green : Colors.red,
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text("Subtotal: R\$ ${subtotal.toStringAsFixed(2)}", style: TextStyle(fontSize: 16)),
                Text("Desconto (10%): R\$ ${desconto.toStringAsFixed(2)}", style: TextStyle(fontSize: 16)),
                SizedBox(height: 8),
                Text("Total: R\$ ${totalFinal.toStringAsFixed(2)}", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text("Status do pedido: ${status.name}", style: TextStyle(fontSize: 14)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
