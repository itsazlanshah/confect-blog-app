import 'package:confect_app/core/models/article_model.dart';

class MockFeedRepository {
  static final List<ArticleModel> _articles = [
    ArticleModel(
      id: 'article_001',
      title: 'Why UX Design Is More Important Then UI Design.',
      authorName: 'Mansurul Haque',
      date: '8/18/2021',
      topic: 'UX Design',
      subHeading: 'Why thoughtful experiences outlast beautiful interfaces',
      snippet: 'A thoughtful experience makes every interface meaningful.',
      quote: 'Good design is about the experience, not just the appearance.',
      readTimeMinutes: 5,
      shareCount: 20,
      paragraphs: const [
        'A thoughtful experience makes every interface meaningful. The most successful digital products begin by understanding what people need, what frustrates them, and how they naturally move through a task.',
        'User experience design maps those needs into a clear journey. Research, information architecture, and small rounds of testing help teams discover friction before it becomes part of the product.',
        'Visual design then gives that journey a recognizable voice. Type, color, and composition can build trust, but they work best when they support a structure that already makes sense.',
        'When teams prioritize clear journeys, useful feedback, and accessible interactions, the interface becomes more than decoration: it becomes a guide people can rely on.',
      ],
    ),
    ArticleModel(
      id: 'article_002',
      title: 'Revealing The Uniqueness Of Your Business In Design & Text',
      authorName: 'Wahab Khan',
      date: '8/18/2021',
      topic: 'Business',
      subHeading: 'A distinctive brand begins with a clear point of view',
      snippet: 'Make your brand stand out with a clear visual voice.',
      quote: 'Distinctive brands tell their story in every detail.',
      readTimeMinutes: 10,
      shareCount: 20,
      paragraphs: const [
        'A distinctive business experience starts with a clear point of view. Before choosing colors or writing a headline, a business should understand the promise it wants people to remember.',
        'Design and language work together to make that promise tangible. A familiar visual system can set expectations, while concise copy makes the value easy to understand.',
        'Consistency across each customer touchpoint builds familiarity. From the first introduction to post-purchase support, every detail is another opportunity to keep the brand story coherent.',
        'The most memorable businesses do not imitate every trend. They focus on the qualities customers value and express them with enough clarity that the difference is easy to recognize.',
      ],
    ),
    ArticleModel(
      id: 'article_003',
      title: 'How To Make Your Visual Design Better!',
      authorName: 'Ahnaf Irfan',
      date: '8/18/2021',
      topic: 'Visual Design',
      subHeading: 'Practical ways to bring more clarity to your visual work',
      snippet: 'Small decisions can make a design feel more considered.',
      quote: 'Simplicity is the ultimate sophistication.',
      readTimeMinutes: 7,
      shareCount: 20,
      paragraphs: const [
        'Strong visual design is built from deliberate choices in hierarchy, spacing, color, and typography. The goal is not to decorate every space, but to help people understand what matters first.',
        'Start by giving each screen a clear focal point. Contrast and scale can establish order, while consistent spacing helps related ideas feel connected rather than crowded.',
        'Color should reinforce meaning and remain legible across different contexts. Pairing a restrained palette with accessible contrast makes an interface easier to scan and more comfortable to use.',
        'Reviewing a design in context reveals where a small adjustment can improve clarity. Revisit the work with fresh eyes and remove anything that competes with the core message.',
      ],
    ),
    ArticleModel(
      id: 'article_004',
      title: 'End Of The Line For Uber',
      authorName: 'Faysal Khan',
      date: '8/18/2021',
      topic: 'News',
      subHeading: 'How changing expectations are reshaping urban mobility',
      snippet: 'A look at what the latest changes mean for the platform.',
      quote: 'Every ending is also the beginning of a new direction.',
      readTimeMinutes: 7,
      isTrending: true,
      shareCount: 20,
      paragraphs: const [
        'The ride-sharing landscape is changing quickly. New expectations from riders and drivers are reshaping how platforms compete, build trust, and deliver value in crowded cities.',
        'Convenience once defined the category, but reliability, transparent pricing, and fair working conditions now shape how people judge each trip.',
        'Cities are also rethinking the role of private cars. Transit connections, shared rides, and new local rules are changing what a mobility service needs to provide.',
        'Looking at these pressures together helps explain why familiar business models evolve. The next chapter will belong to services that respond to communities as well as customers.',
      ],
    ),
    ArticleModel(
      id: 'article_005',
      title: 'Building Community....',
      authorName: 'Hasan Ahmed',
      date: '8/18/2021',
      topic: 'Community',
      subHeading: 'The small habits that help online communities thrive',
      snippet: 'Strong communities grow through shared ideas and trust.',
      quote: 'Alone we can do so little; together we can do so much.',
      readTimeMinutes: 8,
      isTrending: true,
      shareCount: 20,
      paragraphs: const [
        'A thriving community is built through shared purpose, respectful conversations, and room for every member to contribute. It is not simply a large audience; it is a network of people who feel welcome.',
        'Good foundations make participation easier. Clear guidelines, thoughtful introductions, and accessible ways to ask questions help new members understand how to take part.',
        'The daily habits matter just as much. Listening carefully, recognizing helpful contributions, and responding with care turn one-time interactions into lasting relationships.',
        'Communities grow stronger when responsibility is shared. Invite members to shape activities and decisions, then make sure their feedback can be seen in what happens next.',
      ],
    ),
  ];

  static List<ArticleModel> getFollowingArticles() =>
      List.unmodifiable(_articles.where((article) => !article.isTrending));

  static List<ArticleModel> getTrendingArticles() =>
      List.unmodifiable(_articles.where((article) => article.isTrending));

  static void toggleBookmark(String id) {
    final index = _articles.indexWhere((article) => article.id == id);
    if (index == -1) throw ArgumentError.value(id, 'id', 'Article not found');
    _articles[index].toggleBookmark();
  }

  static void toggleLike(String articleId) {
    final index = _articles.indexWhere((article) => article.id == articleId);
    if (index == -1) {
      throw ArgumentError.value(articleId, 'articleId', 'Article not found');
    }
    _articles[index].toggleLike();
  }

  static List<ArticleModel> getSavedArticles() =>
      List.unmodifiable(_articles.where((article) => article.isBookmarked));
}
