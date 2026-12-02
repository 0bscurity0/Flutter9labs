import 'story.dart';

/// Lớp quản lý toàn bộ kịch bản 6 đoạn truyện "đi nhờ xe" và 3 kết thúc
class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = const [
    // Đoạn 0: Mở đầu
    Story(
      storyTitle:
          'Xe máy của bạn bất ngờ chết máy trên đoạn đường đèo vắng giữa cơn mưa tối. '
          'Một chiếc ô tô cũ chậm lại bên lề, bác tài hạ kính hỏi: '
          '"Trời mưa to quá, cháu có cần đi nhờ một đoạn không?"',
      choice1: 'Lên xe ngay, dù sao cũng đang lạnh cóng.',
      choice2: 'Hỏi kỹ xem bác tài định chạy tới đâu trước đã.',
      nextStory1: 2,
      nextStory2: 1,
    ),
    // Đoạn 1: Hỏi thăm trước khi lên
    Story(
      storyTitle:
          'Bác tài gật đầu bình tĩnh: "Bác chạy thẳng ra bến xe trung tâm, '
          'không rẽ vào đường tắt đâu, cháu yên tâm."',
      choice1: 'Tin tưởng và mở cửa lên ghế sau ngồi.',
      choice2: 'Cảm ơn rồi từ chối, tự đi bộ tới trạm xăng phía trước.',
      nextStory1: 2,
      nextStory2: 3,
    ),
    // Đoạn 2: Tình huống trên xe
    Story(
      storyTitle:
          'Xe lăn bánh được một lúc, bác tài mở bản nhạc nhẹ rồi chỉ vào hộp giấy '
          'trong hộc xe và nhờ bạn mở giúp vì bác đang tập trung lái dưới mưa.',
      choice1: 'Mở hộp giấy giúp bác ấy xem bên trong có gì.',
      choice2: 'Lịch sự từ chối và xin xuống xe ở ngã tư sáng đèn phía trước.',
      nextStory1: 5,
      nextStory2: 4,
    ),
    // Đoạn 3: Kết thúc 1
    Story(
      storyTitle:
          'Kết thúc 1: Bạn đội mưa đi bộ khoảng 15 phút tới trạm xăng sáng đèn, '
          'gọi được người quen ra đón và về nhà an toàn.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    // Đoạn 4: Kết thúc 2
    Story(
      storyTitle:
          'Kết thúc 2: Bác tài mỉm cười gật đầu và cho xe tấp vào lề ngay ngã tư đông người. '
          'Bạn cảm ơn bác rồi bắt chuyến xe buýt cuối cùng về nhà bình an.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    // Đoạn 5: Kết thúc 3
    Story(
      storyTitle:
          'Kết thúc 3: Bên trong hộp chỉ có mấy chiếc bánh mì nóng và bình trà gừng. '
          'Bác tài chia cho bạn một nửa cho ấm bụng rồi chở thẳng bạn về tận đầu ngõ.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
  ];

  /// Trả về nội dung đoạn truyện hiện tại
  String getStory() {
    return _storyData[_storyNumber].storyTitle;
  }

  /// Trả về nội dung nút lựa chọn 1
  String getChoice1() {
    return _storyData[_storyNumber].choice1;
  }

  /// Trả về nội dung nút lựa chọn 2
  String getChoice2() {
    return _storyData[_storyNumber].choice2;
  }

  /// Điều hướng sang đoạn truyện tiếp theo dựa trên lựa chọn (1 hoặc 2), hoặc quay về đầu khi ở đoạn kết
  void nextStory(int choice) {
    if (!buttonShouldBeVisible()) {
      restart();
      return;
    }

    final Story current = _storyData[_storyNumber];
    _storyNumber = choice == 1 ? current.nextStory1 : current.nextStory2;
  }

  /// Đặt lại câu chuyện về đoạn mở đầu
  void restart() {
    _storyNumber = 0;
  }

  /// Ẩn nút lựa chọn 2 khi đã đi đến một trong 3 đoạn kết (chỉ số 3, 4, 5)
  bool buttonShouldBeVisible() {
    return _storyNumber == 0 || _storyNumber == 1 || _storyNumber == 2;
  }
}
