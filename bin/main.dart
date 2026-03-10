import '../services/api_service.dart';

void main() async {
  print("Fetching posts from API...\n");

  try {
    final posts = await ApiService.fetchPosts();

    for (var post in posts.take(5)) {
      print("ID: ${post.id}");
      print("Title: ${post.title}");
      print("Body: ${post.body}");
      print("-----------------------");
    }
  } catch (e) {
    print("Error: $e");
  }
}