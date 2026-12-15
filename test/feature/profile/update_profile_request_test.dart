import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/request/update_profile_request.dart';
import 'package:lpdv_tv/feature/profile/domaine/entities/subscription.dart';

void main() {
  group('UpdateProfileRequest.toJson', () {
    test('omits every field when none is provided', () {
      expect(const UpdateProfileRequest().toJson(), isEmpty);
    });

    test('includes only provided fields', () {
      final json = const UpdateProfileRequest(
        name: 'Jean Dupont',
        city: 'Abidjan',
      ).toJson();

      expect(json, {'name': 'Jean Dupont', 'city': 'Abidjan'});
    });

    test('keeps an explicit null to clear a field', () {
      final json = const UpdateProfileRequest(
        name: 'Jean Dupont',
        bio: null,
      ).toJson();

      expect(json.containsKey('bio'), isTrue);
      expect(json['bio'], isNull);
      expect(json, {'name': 'Jean Dupont', 'bio': null});
    });
  });

  test('ChangePasswordRequest serializes both password fields', () {
    final request = ChangePasswordRequest(
      currentPassword: 'old',
      newPassword: 'new',
    );

    expect(request.toJson(), {'currentPassword': 'old', 'newPassword': 'new'});
  });

  test('SubscriptionActionRequest serializes target type name and id', () {
    final request = SubscriptionActionRequest(
      targetType: SubscriptionTargetType.category,
      targetId: 'target-1',
    );

    expect(request.toJson(), {
      'targetType': 'category',
      'targetId': 'target-1',
    });
  });
}
