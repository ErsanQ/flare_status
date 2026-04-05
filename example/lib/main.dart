import 'package:flutter/material.dart';
import 'package:flare_status/flare_status.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const UserListScreen(),
    );
  }
}

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  FlareState _state = FlareState.idle;
  List<String> _users = [];
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchUsers();
  }

  Future<void> _fetchUsers() async {
    setState(() {
      _state = FlareState.loading;
      _errorMessage = null;
    });

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Simulate different outcomes for demo purposes
    final randomValue = DateTime.now().second % 3;
    
    setState(() {
      if (randomValue == 0) {
        _state = FlareState.error;
        _errorMessage = "Network is unstable. Please try again.";
      } else if (randomValue == 1) {
        _state = FlareState.empty;
        _users = [];
      } else {
        _state = FlareState.success;
        _users = ['Alice', 'Bob', 'Charlie', 'Delta', 'Echo'];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _fetchUsers,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FlareStatusWrapper(
        state: _state,
        errorMessage: _errorMessage,
        onRetry: _fetchUsers,
        child: ListView.builder(
          itemCount: _users.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(child: Text(_users[index][0])),
              title: Text(_users[index]),
              subtitle: Text('Developer #${index + 1}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () {},
            );
          },
        ),
      ),
    );
  }
}
