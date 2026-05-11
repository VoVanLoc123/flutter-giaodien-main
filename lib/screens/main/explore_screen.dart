import 'package:flutter/material.dart';
import 'widgets/explore_header.dart';
import 'widgets/explore_section_header.dart';
import 'widgets/explore_guide_item.dart';
import 'widgets/explore_guide_card.dart';
import 'widgets/explore_experience_card.dart';
import 'widgets/explore_tour_item.dart';
import 'widgets/explore_news_item.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const ExploreHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const ExploreSectionHeader(
                    title: 'Finding a Guide',
                    actionText: 'SEE MORE',
                  ),
                  _buildFindingGuideList(context),
                  const SizedBox(height: 24),
                  const ExploreSectionHeader(
                    title: 'Guides in Danang',
                    actionText: 'SEE MORE',
                  ),
                  _buildHorizontalGuideList(context),
                  const SizedBox(height: 24),
                  const ExploreSectionHeader(title: 'Top Experiences'),
                  _buildTopExperiencesList(context),
                  const SizedBox(height: 24),
                  const ExploreSectionHeader(
                    title: 'Featured Tours',
                    actionText: 'SEE MORE',
                  ),
                  _buildFeaturedToursList(context),
                  const SizedBox(height: 24),
                  const ExploreSectionHeader(
                    title: 'Travel News',
                    actionText: 'SEE MORE',
                  ),
                  _buildTravelNewsList(),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFindingGuideList(BuildContext context) {
    return Column(
      children: const [
        ExploreGuideListItem(
          name: 'Yoo Jin',
          from: 'Seoul, Korea',
          date: 'Jan 30, 2020',
          to: 'Danang, Vietnam',
          imagePath: 'assets/images/yoojin.png',
        ),
        ExploreGuideListItem(
          name: 'Jon Mark',
          from: 'Spain',
          date: 'Jan 30, 2020',
          to: 'Danang, Vietnam',
          imagePath: 'assets/images/jonmark.png',
        ),
        ExploreGuideListItem(
          name: 'Lynd Nguyen',
          from: 'US',
          date: 'Jan 30, 2020',
          to: 'Danang, Vietnam',
          imagePath: 'assets/images/lynd nguyen.png',
        ),
        ExploreGuideListItem(
          name: 'Patrick',
          from: 'Italy',
          date: 'Jan 30, 2020',
          to: 'Hochiminh, Vietnam',
          imagePath: 'assets/images/patrick.png',
        ),
      ],
    );
  }

  Widget _buildHorizontalGuideList(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: const [
          ExploreGuideCard(
            name: 'Tuan Tran',
            location: 'Danang, Vietnam',
            imagePath: 'assets/images/Tuan Tran 1.png',
          ),
          ExploreGuideCard(
            name: 'Emmy',
            location: 'Hanoi, Vietnam',
            imagePath: 'assets/images/Emmy 1.png',
          ),
          ExploreGuideCard(
            name: 'Linh Hana',
            location: 'Danang, Vietnam',
            imagePath: 'assets/images/Linh Hana.png',
          ),
          ExploreGuideCard(
            name: 'Khai Ho',
            location: 'HCM, Vietnam',
            imagePath: 'assets/images/Khai Ho.png',
          ),
        ],
      ),
    );
  }

  Widget _buildTopExperiencesList(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Expanded(
          flex: 1,
          child: SizedBox(
            height: 260,
            child: ExploreExperienceCard(
              title: '2 Hour Bicycle Tour exploring Hoian',
              location: 'Hoian, Vietnam',
              guideName: 'Tuan Tran',
              backgroundImagePath: 'assets/images/hoian 1.png',
              avatarImagePath: 'assets/images/Tuan Tran 1.png',
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 260,
            child: ExploreExperienceCard(
              title: '1 day at Bana Hill',
              location: 'Bana, Vietnam',
              guideName: 'Linh Hana',
              backgroundImagePath: 'assets/images/hoian 2.png',
              avatarImagePath: 'assets/images/Linh Hana.png',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedToursList(BuildContext context) {
    return Column(
      children: const [
        ExploreTourListItem(
          title: 'Danang - Ba Na - Hoi An',
          duration: '3 days',
          price: '\$400.00',
          imagePath: 'assets/images/sunrise.png',
        ),
        ExploreTourListItem(
          title: 'Melbourne - Sydney',
          duration: '3 days',
          price: '\$600.00',
          imagePath: 'assets/images/sydney.png',
        ),
        ExploreTourListItem(
          title: 'Hanoi - Ha Long Bay',
          duration: '3 days',
          price: '\$300.00',
          imagePath: 'assets/images/halongbay.png',
        ),
      ],
    );
  }

  Widget _buildTravelNewsList() {
    return Column(
      children: const [
        ExploreNewsItem(
          title: 'New destination in Danang City',
          date: 'Feb 5, 2020',
          imagePath: 'assets/images/cungvanhoathieunhi-danang-vntrip 1.png',
        ),
        ExploreNewsItem(
          title: 'Visit Korea For This Holiday',
          date: 'Jan 28, 2020',
          imagePath: 'assets/images/korean.png',
        ),
        ExploreNewsItem(
          title: '\$1 Flight Ticket',
          date: 'Feb 5, 2020',
          imagePath: 'assets/images/afternoon-plane.png',
        ),
      ],
    );
  }
}