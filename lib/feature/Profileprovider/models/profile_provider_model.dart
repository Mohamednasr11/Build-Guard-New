
class ProfileProviderModel  {
final String id;
final String name;
final String profession;
final double rating;
final String location;
final int countReview;
final String imageUrl;
final bool isAvailable;
final bool isVerified;
const ProfileProviderModel({
  required this.id,
  required this.name,
  required this.isVerified,
  required this.profession,
  required this.rating,
  required this.location,
  required this.countReview,
  required this.imageUrl,
  required this.isAvailable,

});
}
