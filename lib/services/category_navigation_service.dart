import 'package:first_aid/models/firstAidCategory.dart';
import 'package:first_aid/data/symptom_data.dart';

class CategoryNavigationService {
  List<FirstAidCategory> getCategoriesForType(String categoryType) {
    if (categoryType == 'Body & Health') {
      return bodyHealthCategories;
    } else if (categoryType == 'Environment') {
      return environmentCategories;
    }
    return [];
  }

  String getCategoryTitle(String categoryType) {
    return 'First Aid ($categoryType)';
  }
}
