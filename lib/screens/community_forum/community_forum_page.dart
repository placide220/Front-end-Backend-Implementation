import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../features/auth/domain/entities/user_entity.dart';
import '../../features/community_forum/domain/entities/forum_post_entity.dart';

class CommunityForumPage extends StatefulWidget {
  final UserEntity user;

  const CommunityForumPage({super.key, required this.user});

  @override
  State<CommunityForumPage> createState() => _CommunityForumPageState();
}

class _CommunityForumPageState extends State<CommunityForumPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<ForumPostEntity> _womenPosts = [
    ForumPostEntity(
      id: 'post_401',
      authorName: 'Claudine Uwimana',
      district: 'Musanze District',
      category: 'Women Farmers Circle',
      title: 'How waiting for Friday soil moisture saved my bean crop',
      content:
          'I almost planted before Wednesday’s heavy rains. AgroSafe recommended waiting until Friday. The seed germination is the best I’ve seen in 3 years!',
      likesCount: 24,
      postedAt: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    ForumPostEntity(
      id: 'post_402',
      authorName: 'Vestine Mukamana',
      district: 'Nyabihu Sector',
      category: 'Women Farmers Circle',
      title: 'Group bio-pesticide bulk ordering for women cooperative',
      content:
          'We are purchasing certified Emamectin benzoate together to get 20% group discount. Turebe uko twazigama!',
      likesCount: 18,
      postedAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
  ];

  final List<ForumPostEntity> _generalPosts = [
    ForumPostEntity(
      id: 'post_403',
      authorName: 'Bizimana Faustin',
      district: 'Burera Sector',
      category: 'General Advice',
      title: 'Voice assistant feature made farming advice accessible',
      content:
          'As a farmer with limited vision, hearing Kinyarwanda voice guidance for spray timing gave me independence without waiting for help.',
      likesCount: 31,
      postedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ForumPostEntity(
      id: 'post_404',
      authorName: 'Niyonzima Jean',
      district: 'Musanze District',
      category: 'Pest Warning',
      title: 'Aphid early detection in Nyange Sector',
      content:
          'Check bean leaves daily after morning dew. Organic neem oil spray worked within 24 hours.',
      likesCount: 15,
      postedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showNewPostModal(BuildContext context, String defaultCategory) {
    final formKey = GlobalKey<FormState>();
    String title = '';
    String content = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Create New Community Post',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E5631),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Title / Subject',
                    prefixIcon: Icon(Icons.title_rounded),
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Title required' : null,
                  onSaved: (val) => title = val!,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Share your advice or story...',
                    alignLabelWithHint: true,
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Content required' : null,
                  onSaved: (val) => content = val!,
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  icon: const Icon(Icons.send_rounded),
                  label: const Text('Post to Community'),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      final newPost = ForumPostEntity(
                        id: 'post_${DateTime.now().millisecondsSinceEpoch}',
                        authorName: widget.user.fullName,
                        district: widget.user.farmLocation,
                        category: defaultCategory,
                        title: title,
                        content: content,
                        likesCount: 1,
                        postedAt: DateTime.now(),
                      );
                      setState(() {
                        if (defaultCategory == 'Women Farmers Circle') {
                          _womenPosts.insert(0, newPost);
                        } else {
                          _generalPosts.insert(0, newPost);
                        }
                      });
                      Navigator.pop(ctx);
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Forum & Circle'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: const [
            Tab(icon: Icon(Icons.female_rounded), text: "Women Farmers Circle"),
            Tab(icon: Icon(Icons.forum_outlined), text: "General Forum"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPostList(context, _womenPosts, 'Women Farmers Circle', theme),
          _buildPostList(context, _generalPosts, 'General Advice', theme),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          final isWomenTab = _tabController.index == 0;
          _showNewPostModal(
            context,
            isWomenTab ? 'Women Farmers Circle' : 'General Advice',
          );
        },
        backgroundColor: const Color(0xFF1E5631),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.edit_note_rounded),
        label: const Text('New Post'),
      ),
    );
  }

  Widget _buildPostList(
    BuildContext context,
    List<ForumPostEntity> posts,
    String category,
    ThemeData theme,
  ) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final item = posts[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 14),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: const Color(
                            0xFF1E5631,
                          ).withValues(alpha: 0.15),
                          child: Text(
                            item.authorName.isNotEmpty
                                ? item.authorName.substring(0, 1)
                                : 'F',
                            style: const TextStyle(
                              color: Color(0xFF1E5631),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.authorName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              item.district,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      DateFormat('MMM dd, HH:mm').format(item.postedAt),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  item.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.content,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.4,
                    color: theme.textTheme.bodyMedium?.color?.withValues(
                      alpha: 0.85,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.favorite_rounded,
                      size: 18,
                      color: Colors.pink.shade400,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${item.likesCount} likes',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
