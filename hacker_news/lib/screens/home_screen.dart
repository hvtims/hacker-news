import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hacker_news/models/hacker_news_item.dart';
import 'package:http/http.dart' as http;
import '../screens/web_view_screen.dart';
import '../screens/login_screen.dart';
import 'package:html/parser.dart' as parser;

Future<HackerNewsItem> fetchStory(int id) async {
  final response = await http.get(
    Uri.parse('https://hacker-news.firebaseio.com/v0/item/$id.json'),
  );

  if (response.statusCode == 200) {
    return HackerNewsItem.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  } else {
    throw Exception('Failed to load story');
  }
}

Future<List<int>> fetchData() async {
  final response = await http.get(
    Uri.parse('https://hacker-news.firebaseio.com/v0/topstories.json'),
  );

  if (response.statusCode == 200) {
    return List<int>.from(jsonDecode(response.body) as List<dynamic>);
  } else {
    throw Exception('Failed to load data');
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<int> _data = [];
  List<HackerNewsItem> _storyData = [];

  @override
  void initState() {
    super.initState();
    _loadStories();
  }

  Future<void> _loadStories() async {
    final data = await fetchData();
    final storyIds = data.take(30).toList();
    final stories = await Future.wait(
      storyIds.map((id) => fetchStory(id)),
    );

    setState(() {
      _data = data;
      _storyData = stories;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen())), icon: Icon(Icons.login)),
        centerTitle: true,
        backgroundColor: Colors.blue[200],
        title: const Text('Hacker News'),
      ),
      body: ListView.builder(
        itemCount: _storyData.length,
        itemBuilder: (context, index) {
          final story = _storyData[index];
          String _parseHtmlString(String htmlString) {
            final document = parser.parse(htmlString);
            return document.body?.text ?? '';
          }
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0) ,

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Scaffold(
                    appBar: AppBar(
                      title: Text(story.title),
                      backgroundColor: Colors.blue[200],
                    ),
                    body: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── TITLE ──
                          Text(
                            story.title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          // ── META (author, score, comments) ──
                          Text(
                            'by ${story.by}  •  ${story.score} pts  •  ${story.kids.length} comments',
                            style: TextStyle(color: Colors.grey[600], fontSize: 13),
                          ),

                          const Divider(height: 24),

                          // ── BODY TEXT (if exists) ──
                          if (story.text != null && story.text!.isNotEmpty)
                            Expanded(
                              child: SingleChildScrollView(
                                child: Text(
                                  _parseHtmlString(story.text!),
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                            )
                          else
                            const Expanded(
                              child: Center(
                                child: Text(
                                  'No body text for this post.',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                            ),

                          // ── OPEN URL BUTTON (if exists) ──
                          if (story.url.isNotEmpty)
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => WebbiewScreen(url: story.url),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.open_in_browser),
                                label: const Text('Open Link'),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
            title: Text('Username: ${story.by} \n\nTitle: ${story.title}'),
            subtitle: Text('Number of comments: ${story.kids.length.toString()} \nTime: ${DateTime.fromMillisecondsSinceEpoch(story.time * 1000)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              
            ),),
            
            leading: Text(index.toString()),
            trailing: Text(story.score.toString()),
          );
        },
      ),
    );
  }
}
