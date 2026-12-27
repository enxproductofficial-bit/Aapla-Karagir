import 'package:flutter/material.dart';
import '../models/ak_models.dart';

/// Sample categories (SRS 12.2) used in the Stage 1 Component Gallery.
const List<AkCategoryItem> kSampleCategories = <AkCategoryItem>[
  AkCategoryItem(
    id: 'electrical',
    labelKey: 'catElectrical',
    icon: Icons.electrical_services_rounded,
  ),
  AkCategoryItem(
    id: 'plumbing',
    labelKey: 'catPlumbing',
    icon: Icons.plumbing_rounded,
  ),
  AkCategoryItem(
    id: 'painting',
    labelKey: 'catPainting',
    icon: Icons.format_paint_rounded,
  ),
  AkCategoryItem(
    id: 'carpentry',
    labelKey: 'catCarpentry',
    icon: Icons.handyman_rounded,
  ),
  AkCategoryItem(
    id: 'vehicle',
    labelKey: 'catVehicle',
    icon: Icons.two_wheeler_rounded,
  ),
  AkCategoryItem(
    id: 'other',
    labelKey: 'catOther',
    icon: Icons.home_repair_service_rounded,
  ),
];
