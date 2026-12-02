/// Mô hình dữ liệu cho một đoạn truyện tương tác kèm 2 lựa chọn rẽ nhánh
class Story {
  const Story({
    required this.storyTitle,
    required this.choice1,
    required this.choice2,
    required this.nextStory1,
    required this.nextStory2,
  });

  final String storyTitle;
  final String choice1;
  final String choice2;
  final int nextStory1;
  final int nextStory2;
}
