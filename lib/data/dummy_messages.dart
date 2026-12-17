import '../core/app_assets.dart';
import '../models/message.dart';

const dummyMessages = [
  Message(isIncoming: true, text: 'Hello !'),
  Message(isIncoming: false, text: 'Hello !'),
  Message(
    isIncoming: true,
    text: 'Hey! Have you ever thought about how random moments can '
        'sometimes turn into the best memories? It’s like the universe '
        'loves to surprise us when we least expect it!',
  ),
  Message(
    isIncoming: true,
    text: 'what a Great Content Tp learn Flutter',
    imagePath: AppAssets.routeImage,
  ),
  Message(isIncoming: false, text: 'what a Great Content Tp learn Flutter'),
];
