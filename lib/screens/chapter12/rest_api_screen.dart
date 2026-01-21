import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'models.dart';

class RestApiScreen extends StatefulWidget {
  const RestApiScreen({super.key});

  @override
  State<RestApiScreen> createState() => _RestApiScreenState();
}

class _RestApiScreenState extends State<RestApiScreen> {
  bool _isLoading = false;
  String _apiResponse = '';
  List<Post> _posts = [];
  List<User> _users = [];
  int _selectedApi = 0;
  List<Volume> _books = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadMockData();
  }

  Future<void> _loadMockData() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _posts = _generateMockPosts();
      _users = _generateMockUsers();
      _isLoading = false;
    });
  }

  List<Post> _generateMockPosts() {
    return [
      Post(
        id: 1,
        title: 'Introduction to REST APIs',
        body: 'REST APIs are a way to access and manipulate data using HTTP requests. They follow stateless client-server architecture.',
        userId: 1,
      ),
      Post(
        id: 2,
        title: 'HTTP Methods Explained',
        body: 'GET retrieves data, POST creates data, PUT updates data, and DELETE removes data. Each method has specific use cases.',
        userId: 2,
      ),
      Post(
        id: 3,
        title: 'JSON Data Format',
        body: 'JavaScript Object Notation is a lightweight data interchange format that is easy for humans to read and write.',
        userId: 1,
      ),
      Post(
        id: 4,
        title: 'API Authentication',
        body: 'API keys, OAuth tokens, and JWT are common methods for securing API endpoints and controlling access.',
        userId: 3,
      ),
      Post(
        id: 5,
        title: 'Error Handling in APIs',
        body: 'Proper error handling involves returning appropriate HTTP status codes and descriptive error messages.',
        userId: 2,
      ),
    ];
  }

  List<User> _generateMockUsers() {
    return [
      User(
        id: 1,
        name: 'Alice Johnson',
        email: 'alice@example.com',
        username: 'alicej',
        website: 'alice.dev',
      ),
      User(
        id: 2,
        name: 'Bob Smith',
        email: 'bob@example.com',
        username: 'bobsmith',
        website: 'bob.codes',
      ),
      User(
        id: 3,
        name: 'Charlie Brown',
        email: 'charlie@example.com',
        username: 'charlieb',
        website: 'charlie.tech',
      ),
      User(
        id: 4,
        name: 'Diana Prince',
        email: 'diana@example.com',
        username: 'dianap',
        website: 'diana.io',
      ),
      User(
        id: 5,
        name: 'Edward Norton',
        email: 'edward@example.com',
        username: 'edwardn',
        website: 'edward.dev',
      ),
    ];
  }

  Future<void> _makeGetRequest() async {
    setState(() {
      _isLoading = true;
      _apiResponse = '';
    });

    try {
      await Future.delayed(const Duration(seconds: 2));

      final mockResponse = {
        'success': true,
        'message': 'GET request successful',
        'data': {
          'endpoint': '/api/posts',
          'method': 'GET',
          'timestamp': DateTime.now().toIso8601String(),
          'results': _posts.map((p) => p.toJson()).toList()
        }
      };

      final data = mockResponse['data'] as Map<String, dynamic>;
      setState(() {
        _apiResponse = 'GET Request Response:\n\n'
            'Endpoint: ${data['endpoint']}\n'
            'Method: ${data['method']}\n'
            'Timestamp: ${data['timestamp']}\n'
            'Results Count: ${(data['results'] as List).length}\n\n'
            'Data:\n${const JsonEncoder.withIndent('  ').convert(mockResponse)}';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _apiResponse = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _makePostRequest() async {
    setState(() {
      _isLoading = true;
      _apiResponse = '';
    });

    try {
      await Future.delayed(const Duration(seconds: 2));

      final newPost = {
        'id': _posts.length + 1,
        'title': 'New Post Created',
        'body': 'This is a new post created via POST request',
        'userId': 1,
      };

      final mockResponse = {
        'success': true,
        'message': 'POST request successful',
        'data': {
          'endpoint': '/api/posts',
          'method': 'POST',
          'timestamp': DateTime.now().toIso8601String(),
          'created': newPost
        }
      };

      final data = mockResponse['data'] as Map<String, dynamic>;
      setState(() {
        _apiResponse = 'POST Request Response:\n\n'
            'Endpoint: ${data['endpoint']}\n'
            'Method: ${data['method']}\n'
            'Timestamp: ${data['timestamp']}\n'
            'Created Data:\n${const JsonEncoder.withIndent('  ').convert(data['created'])}';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _apiResponse = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _makePutRequest() async {
    setState(() {
      _isLoading = true;
      _apiResponse = '';
    });

    try {
      await Future.delayed(const Duration(seconds: 2));

      final updatedPost = {
        'id': 1,
        'title': 'Updated Post Title',
        'body': 'This post has been updated via PUT request',
        'userId': 1,
      };

      final mockResponse = {
        'success': true,
        'message': 'PUT request successful',
        'data': {
          'endpoint': '/api/posts/1',
          'method': 'PUT',
          'timestamp': DateTime.now().toIso8601String(),
          'updated': updatedPost
        }
      };

      final data = mockResponse['data'] as Map<String, dynamic>;
      setState(() {
        _apiResponse = 'PUT Request Response:\n\n'
            'Endpoint: ${data['endpoint']}\n'
            'Method: ${data['method']}\n'
            'Timestamp: ${data['timestamp']}\n'
            'Updated Data:\n${const JsonEncoder.withIndent('  ').convert(data['updated'])}';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _apiResponse = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _makeDeleteRequest() async {
    setState(() {
      _isLoading = true;
      _apiResponse = '';
    });

    try {
      await Future.delayed(const Duration(seconds: 2));

      final mockResponse = {
        'success': true,
        'message': 'DELETE request successful',
        'data': {
          'endpoint': '/api/posts/1',
          'method': 'DELETE',
          'timestamp': DateTime.now().toIso8601String(),
          'deletedId': 1
        }
      };

      final data = mockResponse['data'] as Map<String, dynamic>;
      setState(() {
        _apiResponse = 'DELETE Request Response:\n\n'
            'Endpoint: ${data['endpoint']}\n'
            'Method: ${data['method']}\n'
            'Timestamp: ${data['timestamp']}\n'
            'Deleted Post ID: ${data['deletedId']}\n\n'
            'Response:\n${const JsonEncoder.withIndent('  ').convert(mockResponse)}';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _apiResponse = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _simulateError() async {
    setState(() {
      _isLoading = true;
      _apiResponse = '';
    });

    try {
      await Future.delayed(const Duration(seconds: 1));
      throw Exception('Failed to connect to server: Connection timeout');
    } catch (e) {
      setState(() {
        _apiResponse = 'Error Response:\n\n'
            'Status Code: 500\n'
            'Error Type: ConnectionError\n'
            'Message: Failed to connect to server: Connection timeout\n'
            'Timestamp: ${DateTime.now().toIso8601String()}\n\n'
            'Troubleshooting:\n'
            '• Check your internet connection\n'
            '• Verify the API endpoint URL\n'
            '• Check if the server is running\n'
            '• Review API key authentication';
        _isLoading = false;
      });
    }
  }

  Future<void> _searchGoogleBooks() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a search query')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _apiResponse = '';
    });

    try {
      final response = await http.get(
        Uri.parse('https://www.googleapis.com/books/v1/volumes?q=$query&maxResults=20'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final items = data['items'] as List<dynamic>?;

        if (items != null) {
          setState(() {
            _books = items.map((item) => Volume.fromJson(item)).toList();
            _apiResponse = 'Google Books API Response:\n\n'
                'Query: $query\n'
                'Total Items: ${data['totalItems'] ?? 0}\n'
                'Results Found: ${_books.length}\n\n'
                'Response Summary:\n'
                'Status Code: ${response.statusCode}\n'
                'API Endpoint: https://www.googleapis.com/books/v1/volumes\n'
                'Timestamp: ${DateTime.now().toIso8601String()}\n\n'
                'Sample Data:\n${const JsonEncoder.withIndent('  ').convert(data).substring(0, 500)}...';
            _isLoading = false;
          });
        } else {
          setState(() {
            _books = [];
            _apiResponse = 'No books found for query: $query\n\n'
                'Try searching with different keywords.';
            _isLoading = false;
          });
        }
      } else {
        throw Exception('Failed to load books: ${response.statusCode}');
      }
    } catch (e) {
      setState(() {
        _apiResponse = 'Google Books API Error:\n\n'
            'Error: $e\n'
            'Status: Failed\n'
            'Timestamp: ${DateTime.now().toIso8601String()}\n\n'
            'Troubleshooting:\n'
            '• Check your internet connection\n'
            '• Verify the search query\n'
            '• Check API rate limits\n'
            '• Try again later';
        _books = [];
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapter 12: REST API & Google Books API'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(context),
            const SizedBox(height: 16),
            _buildGoogleBooksSearchCard(context),
            const SizedBox(height: 16),
            _buildApiButtonsCard(context),
            const SizedBox(height: 16),
            _buildResponseCard(context),
            const SizedBox(height: 16),
            _buildDataCards(context),
            const SizedBox(height: 16),
            _buildBooksCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.api, size: 28, color: Colors.blue),
                const SizedBox(width: 12),
                Text(
                  'REST API Demo',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'This demo showcases various HTTP methods (GET, POST, PUT, DELETE) used in REST API communication. '
              'Since this is a demonstration, all API calls are simulated with mock data and realistic response times.',
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'In a real app, these would make actual HTTP requests to REST API endpoints.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoogleBooksSearchCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.menu_book, size: 28, color: Colors.green),
                SizedBox(width: 12),
                Text(
                  'Google Books API Search',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      labelText: 'Search Books',
                      hintText: 'Enter book title, author, or keyword',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    onSubmitted: (value) => _searchGoogleBooks(),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: _isLoading ? null : _searchGoogleBooks,
                  icon: const Icon(Icons.search),
                  label: const Text('Search'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.green),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Search the Google Books database for real book information using the official Google Books API.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBooksCard(BuildContext context) {
    if (_books.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.auto_stories, size: 28, color: Colors.green),
                SizedBox(width: 12),
                Text(
                  'Search Results',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 300,
              child: ListView.builder(
                itemCount: _books.length,
                itemBuilder: (context, index) {
                  final book = _books[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: book.volumeInfo.imageLinks?.thumbnail != null
                          ? Image.network(
                              book.volumeInfo.imageLinks!.thumbnail!,
                              width: 50,
                              height: 70,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              width: 50,
                              height: 70,
                              color: Colors.grey[300],
                              child: const Icon(Icons.book, color: Colors.grey),
                            ),
                      title: Text(
                        book.volumeInfo.title ?? 'Unknown Title',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (book.volumeInfo.authors?.isNotEmpty == true)
                            Text(
                              'By: ${book.volumeInfo.authors!.join(', ')}',
                              style: const TextStyle(fontSize: 12),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          if (book.volumeInfo.publisher != null)
                            Text(
                              'Publisher: ${book.volumeInfo.publisher}',
                              style: const TextStyle(fontSize: 11),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          if (book.volumeInfo.publishedDate != null)
                            Text(
                              'Published: ${book.volumeInfo.publishedDate}',
                              style: const TextStyle(fontSize: 11),
                            ),
                        ],
                      ),
                      trailing: book.volumeInfo.averageRating != null
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 16),
                                Text(
                                  '${book.volumeInfo.averageRating}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            )
                          : null,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApiButtonsCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.http, size: 28, color: Colors.blue),
                SizedBox(width: 12),
                Text(
                  'HTTP Methods',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Column(
              children: [
                _buildApiButton(
                  context: context,
                  icon: Icons.download,
                  label: 'GET Request',
                  description: 'Fetch data from server',
                  color: Colors.green,
                  onPressed: _makeGetRequest,
                ),
                const SizedBox(height: 8),
                _buildApiButton(
                  context: context,
                  icon: Icons.add_circle,
                  label: 'POST Request',
                  description: 'Create new data',
                  color: Colors.blue,
                  onPressed: _makePostRequest,
                ),
                const SizedBox(height: 8),
                _buildApiButton(
                  context: context,
                  icon: Icons.edit,
                  label: 'PUT Request',
                  description: 'Update existing data',
                  color: Colors.orange,
                  onPressed: _makePutRequest,
                ),
                const SizedBox(height: 8),
                _buildApiButton(
                  context: context,
                  icon: Icons.delete,
                  label: 'DELETE Request',
                  description: 'Remove data',
                  color: Colors.red,
                  onPressed: _makeDeleteRequest,
                ),
                const SizedBox(height: 8),
                _buildApiButton(
                  context: context,
                  icon: Icons.error,
                  label: 'Simulate Error',
                  description: 'Test error handling',
                  color: Colors.grey,
                  onPressed: _simulateError,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApiButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String description,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _isLoading ? null : onPressed,
        icon: Icon(icon),
        label: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label),
            Text(
              description,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.all(16),
          alignment: Alignment.centerLeft,
        ),
      ),
    );
  }

  Widget _buildResponseCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.http, size: 28, color: Colors.blue),
                SizedBox(width: 12),
                Text(
                  'API Response',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_isLoading)
              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 8),
                    Text('Making API call...'),
                  ],
                ),
              )
            else
              Container(
                width: double.infinity,
                height: 200,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: SingleChildScrollView(
                  child: Text(
                    _apiResponse.isEmpty
                        ? 'Click one of the HTTP method buttons above to see API responses.'
                        : _apiResponse,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataCards(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.data_array, size: 28, color: Colors.blue),
            SizedBox(width: 12),
            Text(
              'Mock Data',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildPostsCard(context)),
            const SizedBox(width: 16),
            Expanded(child: _buildUsersCard(context)),
          ],
        ),
      ],
    );
  }

  Widget _buildPostsCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.article, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  'Posts (${_posts.length})',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 150,
              child: ListView.builder(
                itemCount: _posts.length,
                itemBuilder: (context, index) {
                  final post = _posts[index];
                  return ListTile(
                    dense: true,
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text(
                        '${post.id}',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                    title: Text(
                      post.title,
                      style: const TextStyle(fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      'User ${post.userId}',
                      style: const TextStyle(fontSize: 10),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUsersCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.people, color: Colors.orange),
                const SizedBox(width: 8),
                Text(
                  'Users (${_users.length})',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 150,
              child: ListView.builder(
                itemCount: _users.length,
                itemBuilder: (context, index) {
                  final user = _users[index];
                  return ListTile(
                    dense: true,
                    leading: CircleAvatar(
                      backgroundColor: Colors.orange,
                      child: Text(
                        user.name.substring(0, 1).toUpperCase(),
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                    title: Text(
                      user.name,
                      style: const TextStyle(fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      user.email,
                      style: const TextStyle(fontSize: 10),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
