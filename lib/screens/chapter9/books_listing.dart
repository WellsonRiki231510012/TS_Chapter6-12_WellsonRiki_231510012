import 'package:flutter/material.dart';
import 'book_card.dart';

class BooksListing extends StatelessWidget {
  final String searchQuery;
  final String selectedCategory;

  const BooksListing({
    super.key,
    required this.searchQuery,
    required this.selectedCategory,
  });

  List<Map<String, dynamic>> getFilteredBooks() {
    List<Map<String, dynamic>> allBooks = _getAllBooks();

    if (selectedCategory != 'All') {
      allBooks = allBooks.where((book) => book['category'] == selectedCategory).toList();
    }

    if (searchQuery.isNotEmpty) {
      allBooks = allBooks.where((book) {
        final title = book['title'].toString().toLowerCase();
        final authors = book['authors'].join(' ').toLowerCase();
        final query = searchQuery.toLowerCase();
        return title.contains(query) || authors.contains(query);
      }).toList();
    }

    return allBooks;
  }

  List<Map<String, dynamic>> _getAllBooks() {
    return [
      {
        'title': 'The Great Gatsby',
        'authors': ['F. Scott Fitzgerald'],
        'category': 'Fiction',
        'rating': 4.5,
        'year': 1925,
        'color': Colors.blue[300],
        'description': 'A classic American novel set in the Jazz Age.'
      },
      {
        'title': 'To Kill a Mockingbird',
        'authors': ['Harper Lee'],
        'category': 'Fiction',
        'rating': 4.8,
        'year': 1960,
        'color': Colors.green[300],
        'description': 'A gripping tale of racial injustice and childhood innocence.'
      },
      {
        'title': 'Sapiens',
        'authors': ['Yuval Noah Harari'],
        'category': 'Non-Fiction',
        'rating': 4.6,
        'year': 2011,
        'color': Colors.orange[300],
        'description': 'A brief history of humankind from the Stone Age to the present.'
      },
      {
        'title': 'A Brief History of Time',
        'authors': ['Stephen Hawking'],
        'category': 'Science',
        'rating': 4.4,
        'year': 1988,
        'color': Colors.purple[300],
        'description': 'An exploration of cosmology for the general reader.'
      },
      {
        'title': 'Clean Code',
        'authors': ['Robert C. Martin'],
        'category': 'Technology',
        'rating': 4.7,
        'year': 2008,
        'color': Colors.red[300],
        'description': 'A handbook of agile software craftsmanship.'
      },
      {
        'title': 'The Art of War',
        'authors': ['Sun Tzu'],
        'category': 'History',
        'rating': 4.3,
        'year': -500,
        'color': Colors.brown[300],
        'description': 'Ancient Chinese military treatise and philosophy.'
      },
      {
        'title': '1984',
        'authors': ['George Orwell'],
        'category': 'Fiction',
        'rating': 4.6,
        'year': 1949,
        'color': Colors.grey[400],
        'description': 'A dystopian social science fiction novel and cautionary tale.'
      },
      {
        'title': 'Cosmos',
        'authors': ['Carl Sagan'],
        'category': 'Science',
        'rating': 4.7,
        'year': 1980,
        'color': Colors.teal[300],
        'description': 'A personal voyage through the universe and our place in it.'
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final books = getFilteredBooks();

    if (books.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No books found',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            if (searchQuery.isNotEmpty || selectedCategory != 'All')
              TextButton(
                onPressed: () {
                  // This would need to be handled by the parent widget
                },
                child: const Text('Clear filters'),
              ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: books.length,
      itemBuilder: (context, index) {
        return BookCard(book: books[index]);
      },
    );
  }
}
