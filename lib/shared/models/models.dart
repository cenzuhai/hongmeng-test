class ChildProfile {
  ChildProfile({
    required this.id,
    required this.nickname,
    required this.ageGroup,
    required this.interests,
    required this.avatar,
  });

  final String id;
  final String nickname;
  final String ageGroup;
  final List<String> interests;
  final String avatar;
}

class ContentItem {
  ContentItem({
    required this.id,
    required this.title,
    required this.coverUrl,
    required this.videoUrl,
    required this.durationSec,
    required this.ageTags,
    required this.category,
    required this.isApproved,
  });

  final String id;
  final String title;
  final String coverUrl;
  final String videoUrl;
  final int durationSec;
  final List<String> ageTags;
  final String category;
  final bool isApproved;
}

class ParentControl {
  ParentControl({
    required this.dailyLimitMin,
    required this.sleepStart,
    required this.sleepEnd,
    required this.whitelistCategories,
    required this.blockedContentIds,
  });

  final int dailyLimitMin;
  final String sleepStart;
  final String sleepEnd;
  final List<String> whitelistCategories;
  final List<String> blockedContentIds;
}
