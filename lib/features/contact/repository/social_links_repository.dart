import '../../../core/constants/app_constants.dart';
import '../model/social_link_model.dart';

abstract class SocialLinksRepository {
  Future<List<SocialLinkModel>> getSocialLinks();
}

class SocialLinksRepositoryImpl implements SocialLinksRepository {
  @override
  Future<List<SocialLinkModel>> getSocialLinks() async {
    return const [
      SocialLinkModel(id: 'github', url: AppConstants.github, label: 'GitHub'),
      SocialLinkModel(
        id: 'linkedin',
        url: AppConstants.linkedin,
        label: 'LinkedIn',
      ),
      SocialLinkModel(
        id: 'telegram',
        url: AppConstants.telegram,
        label: 'Telegram',
      ),
      SocialLinkModel(
        id: 'email',
        url: 'mailto:${AppConstants.email}',
        label: 'Email',
      ),
    ];
  }
}
