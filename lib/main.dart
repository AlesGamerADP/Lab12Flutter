import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class ProductosManager {
  static final ProductosManager _instance = ProductosManager._internal();
  factory ProductosManager() => _instance;
  ProductosManager._internal();

  final List<Map<String, dynamic>> productos = [];
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab 13',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 2,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/menu': (context) => const MenuScreen(),
        '/listview': (context) => const ListViewScreen(),
        '/productos': (context) => const ProductRegistrationScreen(),
      },
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacementNamed(context, '/menu');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LOGIN'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CupertinoTextField(
                  controller: _emailController,
                  placeholder: 'Email',
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                CupertinoTextField(
                  controller: _passwordController,
                  placeholder: 'Password',
                  padding: const EdgeInsets.all(16),
                  obscureText: true,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(height: 32),
                CupertinoButton.filled(
                  onPressed: _handleLogin,
                  child: const Text('LOGIN'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  final List<Map<String, dynamic>> menuItems = const [
    {
      'title': 'Home',
      'route': '/menu',
      'icon': Icons.home,
    },
    {
      'title': 'Productos',
      'route': '/listview',
      'icon': Icons.shopping_bag,
    },
    {
      'title': 'Settings',
      'route': '/menu',
      'icon': Icons.settings,
    },
    {
      'title': 'Logout',
      'route': '/',
      'icon': Icons.logout,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MENU'),
      ),
      body: ListView.builder(
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return ListTile(
            leading: Icon(item['icon']),
            title: Text(item['title']),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              if (item['route'] == '/') {
                Navigator.pushReplacementNamed(context, item['route']);
              } else {
                Navigator.pushNamed(context, item['route']);
              }
            },
          );
        },
      ),
    );
  }
}

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({super.key});

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen> {
  final List<String> items = ['Laptop', 'Smartphone', 'Tablet', 'Monitor'];

  final Map<String, Map<String, dynamic>> itemDetails = {
    'Laptop': {
      'description': 'Computadora portátil de alto rendimiento',
      'color': Colors.blue,
    },
    'Smartphone': {
      'description': 'Teléfono inteligente con última tecnología',
      'color': Colors.green,
    },
    'Tablet': {
      'description': 'Tablet ideal para trabajo y entretenimiento',
      'color': Colors.orange,
    },
    'Monitor': {
      'description': 'Monitor de alta resolución para gaming',
      'color': Colors.purple,
    },
  };

  final ProductosManager productosManager = ProductosManager();

  void _eliminarProducto(int index) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Eliminar Producto'),
        content: const Text('¿Está seguro de que desea eliminar este producto?'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: const Text('Eliminar'),
            onPressed: () {
              setState(() {
                productosManager.productos.removeAt(index);
              });
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Items'),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.only(bottom: 100),
            children: [
              if (productosManager.productos.isNotEmpty) ...[
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    'Productos Registrados:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.yellow,
                    ),
                  ),
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: productosManager.productos.length,
                  itemBuilder: (context, index) {
                    final producto = productosManager.productos[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        leading: const Icon(
                          Icons.shopping_cart,
                          color: Colors.blue,
                        ),
                        title: Text(
                          producto['nombre'],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('Precio: \$${producto['precio'].toStringAsFixed(2)}'),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () => _eliminarProducto(index),
                        ),
                        onTap: () {
                          final fecha = producto['fecha'] as DateTime;
                          showCupertinoDialog(
                            context: context,
                            builder: (context) => CupertinoAlertDialog(
                              title: Text(producto['nombre']),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Precio: \$${producto['precio'].toStringAsFixed(2)}'),
                                  const SizedBox(height: 8),
                                  Text('Fecha: ${fecha.day}/${fecha.month}/${fecha.year}'),
                                  Text('Hora: ${fecha.hour}:${fecha.minute.toString().padLeft(2, '0')}'),
                                ],
                              ),
                              actions: [
                                CupertinoDialogAction(
                                  child: const Text('Cerrar'),
                                  onPressed: () => Navigator.pop(context),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
                const Divider(height: 32),
              ],
              ...items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final details = itemDetails[item]!;
                
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: details['color'],
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(item),
                    subtitle: Text(details['description']),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      showCupertinoDialog(
                        context: context,
                        builder: (context) => CupertinoAlertDialog(
                          title: Text(item),
                          content: Text(details['description']),
                          actions: [
                            CupertinoDialogAction(
                              child: const Text('Cerrar'),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              }).toList(),
            ],
          ),
          Positioned(
            bottom: 20,
            right: 20,
            child: CupertinoButton.filled(
              onPressed: () async {
                await Navigator.pushNamed(context, '/productos');
                setState(() {});
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(CupertinoIcons.add_circled, color: CupertinoColors.white),
                  SizedBox(width: 8),
                  Text('Registrar Producto'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductRegistrationScreen extends StatefulWidget {
  const ProductRegistrationScreen({super.key});

  @override
  State<ProductRegistrationScreen> createState() => _ProductRegistrationScreenState();
}

class _ProductRegistrationScreenState extends State<ProductRegistrationScreen> {
  final _nombreController = TextEditingController();
  final _precioController = TextEditingController();
  
  final ProductosManager productosManager = ProductosManager();

  @override
  void dispose() {
    _nombreController.dispose();
    _precioController.dispose();
    super.dispose();
  }

  void _guardarProducto() {
    if (_nombreController.text.trim().isEmpty) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text('Error'),
          content: const Text('Por favor ingrese el nombre del producto'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
      return;
    }

    if (_precioController.text.trim().isEmpty) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text('Error'),
          content: const Text('Por favor ingrese el precio del producto'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
      return;
    }

    final precio = double.tryParse(_precioController.text);
    if (precio == null || precio <= 0) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text('Error'),
          content: const Text('Por favor ingrese un precio válido'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
      return;
    }

    final producto = {
      'nombre': _nombreController.text.trim(),
      'precio': precio,
      'fecha': DateTime.now(),
    };
    
    productosManager.productos.add(producto);
    _nombreController.clear();
    _precioController.clear();

    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Éxito'),
        content: const Text('Producto guardado correctamente'),
        actions: [
          CupertinoDialogAction(
            child: const Text('OK'),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('REGISTRO DE PRODUCTOS'),
      ),
      child: SafeArea(
        child: CupertinoScrollbar(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  children: [
                    CupertinoTextField(
                      controller: _nombreController,
                      placeholder: 'Nombre del producto',
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: CupertinoColors.separator),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 16),
                    CupertinoTextField(
                      controller: _precioController,
                      placeholder: 'Precio',
                      padding: const EdgeInsets.all(16),
                      keyboardType: TextInputType.number,
                      decoration: BoxDecoration(
                        border: Border.all(color: CupertinoColors.separator),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 24),
                    CupertinoButton.filled(
                      onPressed: _guardarProducto,
                      child: const Text('GUARDAR'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
