import 'package:flutter/material.dart';

import '../../services/api_service.dart';
import '../../services/session.dart';
import '../../theme/app_theme.dart';
import 'edit_profile_screen.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_section_header.dart';
import 'widgets/profile_language_chip.dart';
import 'widgets/profile_experience_card.dart';
import 'widgets/profile_review_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = true;
  String? _errorMessage;
  String _avatarUrl =
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400';
  String _firstName = 'User';
  String _lastName = '';
  String _role = '';
  String _bio = '';
  String _phone = '';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final userId = Session.currentUserId;
    if (userId == null) {
      setState(() {
        _errorMessage = 'Không tìm thấy người dùng. Vui lòng đăng nhập lại.';
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await ApiService.getProfile(userId);
      if (response['success'] == true) {
        final data = response['data'] as Map<String, dynamic>?;
        if (data != null) {
          setState(() {
            _firstName = data['firstName'] ?? _firstName;
            _lastName = data['lastName'] ?? _lastName;
            _role = data['role'] ?? _role;
            _bio = data['bio'] ?? '';
            _phone = data['phone'] ?? '';
            _avatarUrl =
                data['avatarUrl'] != null &&
                    data['avatarUrl'].toString().isNotEmpty
                ? data['avatarUrl'] as String
                : _avatarUrl;
            _isLoading = false;
          });
          return;
        }
      }
      setState(() {
        _errorMessage = response['message'] ?? 'Không thể tải profile.';
        _isLoading = false;
      });
    } catch (error) {
      setState(() {
        _errorMessage = 'Lỗi kết nối. Vui lòng thử lại.';
        _isLoading = false;
      });
    }
  }

  Future<void> _pickAvatar() async {
    // This used to navigate to PhotoPickerScreen which I deleted earlier per user request.
    // I should probably check if the user wants a new way to pick photos or just ignore it.
    // For now, I'll keep the logic but it might fail if PhotoPickerScreen is missing.
    // Wait, I deleted PhotoPickerScreen in the first turn! 
    // I should probably just show a snackbar or placeholder.
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Photo picking is currently unavailable.')),
    );
  }

  Future<void> _openEditProfile() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(
          firstName: _firstName,
          lastName: _lastName,
          bio: _bio,
          phone: _phone,
          avatarUrl: _avatarUrl,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        _firstName = result['firstName'] ?? _firstName;
        _lastName = result['lastName'] ?? _lastName;
        _bio = result['bio'] ?? _bio;
        _phone = result['phone'] ?? _phone;
        if (result['avatarUrl'] != null &&
            result['avatarUrl'].toString().isNotEmpty) {
          _avatarUrl = result['avatarUrl'] as String;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_errorMessage != null) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              _errorMessage!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red, fontSize: 16),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProfileHeader(
              avatarUrl: _avatarUrl,
              onPickAvatar: _pickAvatar,
            ),
            const SizedBox(height: 16),
            _buildNameSection(),
            const SizedBox(height: 24),
            ProfileSectionHeader(
              title: 'Languages',
              onEdit: _openEditProfile,
            ),
            _buildLanguageSection(),
            const SizedBox(height: 24),
            ProfileSectionHeader(
              title: 'Introduction',
              onEdit: _openEditProfile,
            ),
            _buildIntroSection(),
            const SizedBox(height: 16),
            _buildPhoneSection(),
            const SizedBox(height: 16),
            _buildVideoSection(),
            const SizedBox(height: 32),
            ProfileSectionHeader(
              title: 'My Experiences',
              showArrow: true,
              onTap: () {},
            ),
            _buildExperiencesSection(),
            const SizedBox(height: 32),
            _buildReviewsHeader(),
            _buildReviewsList(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildNameSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$_firstName $_lastName',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimaryColor,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              ...List.generate(5, (_) => const Icon(Icons.star, color: Colors.amber, size: 16)),
              const SizedBox(width: 8),
              Text(
                '127 Reviews',
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Wrap(
        spacing: 8,
        children: const [
          ProfileLanguageChip(label: 'Vietnamese'),
          ProfileLanguageChip(label: 'English'),
          ProfileLanguageChip(label: 'Korean'),
        ],
      ),
    );
  }

  Widget _buildIntroSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        _bio.isNotEmpty
            ? _bio
            : 'Chưa có thông tin giới thiệu. Nhấn biểu tượng sửa để cập nhật.',
        style: const TextStyle(
          fontSize: 14,
          color: AppTheme.textSecondaryColor,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildPhoneSection() {
    if (_phone.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        'Phone: $_phone',
        style: const TextStyle(
          fontSize: 14,
          color: AppTheme.textSecondaryColor,
        ),
      ),
    );
  }

  Widget _buildVideoSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=800',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Container(
              height: 180,
              width: double.infinity,
              color: Colors.black.withValues(alpha: 0.2),
            ),
            const Icon(
              Icons.play_circle_fill,
              color: Colors.white,
              size: 48,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExperiencesSection() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 24, bottom: 8),
      child: Row(
        children: const [
          ProfileExperienceCard(
            title: '2 Hour Bicycle Tour exploring Hoi An',
            location: 'Hoi An, Vietnam',
            date: 'Jan 25, 2020',
            likes: '1234',
            imageUrl: 'https://images.unsplash.com/photo-1555412654-72a95a495858?w=400',
          ),
          SizedBox(width: 16),
          ProfileExperienceCard(
            title: 'Food tour in Danang',
            location: 'Danang, Vietnam',
            date: 'Jan 20, 2020',
            likes: '234',
            imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400',
          ),
          SizedBox(width: 24),
        ],
      ),
    );
  }

  Widget _buildReviewsHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Reviews',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimaryColor,
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              'SEE MORE',
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewsList() {
    return Column(
      children: const [
        ProfileReviewItem(
          name: 'Pena Valdez',
          rating: 5,
          date: 'Jan 22, 2020',
          review: 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s.',
          imageUrl: 'https://i.pravatar.cc/150?img=32',
        ),
        ProfileReviewItem(
          name: 'Daebyun',
          rating: 4,
          date: 'Jan 20, 2020',
          review: 'Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for \'lorem ipsum\'',
          imageUrl: 'https://i.pravatar.cc/150?img=44',
        ),
      ],
    );
  }
}
