import 'package:flutter/material.dart';

class Bookmark {
  final String id;
  final String name;
  final String description;
  final int coinCost;
  final bool isFree;

  Bookmark({
    required this.id,
    required this.name,
    required this.description,
    this.coinCost = 0,
    this.isFree = false,
  });
}

class BookmarkScreen extends StatefulWidget {
  const BookmarkScreen({super.key});

  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
  // Dummy bookmarks data
  final List<Bookmark> bookmarks = [
    Bookmark(
      id: 'default',
      name: 'Default Bookmark',
      description: 'Free to use on one book only (one-time use)',
      isFree: true,
    ),
    Bookmark(
      id: 'smart_highlight',
      name: 'Smart Highlight',
      description: 'Highlight important parts quickly',
      coinCost: 10,
    ),
    Bookmark(
      id: 'quick_return',
      name: 'Quick Return',
      description: 'Return quickly to last read position',
      coinCost: 12,
    ),
    Bookmark(
      id: 'deep_note',
      name: 'Deep Note',
      description: 'Add detailed notes',
      coinCost: 15,
    ),
    Bookmark(
      id: 'color_tab',
      name: 'Color Tab',
      description: 'Mark pages with colors',
      coinCost: 8,
    ),
    Bookmark(
      id: 'reminder_pin',
      name: 'Reminder Pin',
      description: 'Pin reminders on pages',
      coinCost: 10,
    ),
    Bookmark(
      id: 'page_saver_pro',
      name: 'Page Saver Pro',
      description: 'Save pages for offline quick access',
      coinCost: 18,
    ),
    Bookmark(
      id: 'chapter_mark',
      name: 'Chapter Mark',
      description: 'Bookmark chapters easily',
      coinCost: 12,
    ),
    Bookmark(
      id: 'golden_clip',
      name: 'Golden Clip',
      description: 'Clip best parts of the book',
      coinCost: 20,
    ),
    Bookmark(
      id: 'secret_tag',
      name: 'Secret Tag',
      description: 'Private bookmarks only you can see',
      coinCost: 25,
    ),
  ];

  // Simulated user unlocked bookmarks (only free unlocked by default)
  final Set<String> unlockedBookmarks = {'default'};

  // Simulated user used free bookmark once?
  bool usedFreeBookmark = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bookmarks')),
      body: ListView.builder(
        itemCount: bookmarks.length,
        itemBuilder: (context, index) {
          final bookmark = bookmarks[index];
          final isUnlocked = unlockedBookmarks.contains(bookmark.id);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Icon(
                isUnlocked ? Icons.bookmark : Icons.lock,
                color: isUnlocked ? Colors.amber : Colors.grey,
                size: 32,
              ),
              title: Text(
                bookmark.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isUnlocked ? Colors.black : Colors.grey[700],
                ),
              ),
              subtitle: Text(bookmark.description),
              trailing: isUnlocked
                  ? (bookmark.isFree
                        ? ElevatedButton(
                            onPressed: usedFreeBookmark
                                ? null
                                : () {
                                    setState(() {
                                      usedFreeBookmark = true;
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Free bookmark used on a book!',
                                        ),
                                      ),
                                    );
                                  },
                            child: Text(usedFreeBookmark ? 'Used' : 'Use'),
                          )
                        : ElevatedButton(
                            onPressed: () {
                              // Use premium bookmark logic here
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${bookmark.name} used on a book!',
                                  ),
                                ),
                              );
                            },
                            child: const Text('Use'),
                          ))
                  : ElevatedButton(
                      onPressed: () {
                        // Unlock bookmark with coins logic placeholder
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Unlocking "${bookmark.name}" costs ${bookmark.coinCost} coins.',
                            ),
                          ),
                        );
                      },
                      child: Text('Unlock (${bookmark.coinCost} coins)'),
                    ),
            ),
          );
        },
      ),
    );
  }
}
