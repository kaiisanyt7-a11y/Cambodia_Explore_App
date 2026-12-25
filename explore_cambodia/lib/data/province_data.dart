import '../models/province.dart';

/// All content in this file comes from the "Cambodia 25 Provinces & Capital
/// Visual Guide" PDF supplied with the project.
const List<Region> regions = [
  Region(id: 'r1', number: 1, name: 'Central Plains & Capital', tagline: 'Heartland'),
  Region(id: 'r2', number: 2, name: 'Northwest & Northern Frontier', tagline: 'Ancient Empire'),
  Region(id: 'r3', number: 3, name: 'Northeast Highlands & Mekong', tagline: 'Highlands & Rivers'),
  Region(id: 'r4', number: 4, name: 'Eastern Mekong & Delta Plains', tagline: 'Eastern Plains'),
  Region(id: 'r5', number: 5, name: 'Southwest Coast & Cardamoms', tagline: 'Gulf of Thailand'),
];

const List<Province> provinces = [
  // Region 1 - Central Plains & Capital
  Province(
    id: 'phnom-penh', name: 'Phnom Penh', khmerName: 'ភ្នំពេញ', regionId: 'r1',
    capital: 'Khan Doun Penh', kicker: 'Autonomous capital municipality',
    isCapitalCity: true, facts: ['14 Khans', '679 km²'],
  ),
  Province(
    id: 'kandal', name: 'Kandal', khmerName: 'កណ្ដាល', regionId: 'r1',
    capital: 'Ta Khmau Municipality', kicker: 'Central provinces',
  ),
  Province(
    id: 'kampong-speu', name: 'Kampong Speu', khmerName: 'កំពង់ស្ពឺ', regionId: 'r1',
    capital: 'Chbar Mon Municipality', kicker: 'Central provinces',
  ),
  Province(
    id: 'kampong-chhnang', name: 'Kampong Chhnang', khmerName: 'កំពង់ឆ្នាំង', regionId: 'r1',
    capital: 'Kampong Chhnang Municipality', kicker: 'Tonle Sap basin',
  ),
  Province(
    id: 'kampong-thom', name: 'Kampong Thom', khmerName: 'កំពង់ធំ', regionId: 'r1',
    capital: 'Steung Saen Municipality', kicker: 'Central forest heartland',
  ),
  // Region 2 - Northwest & Northern Frontier
  Province(
    id: 'siem-reap', name: 'Siem Reap', khmerName: 'សៀមរាប', regionId: 'r2',
    capital: 'Siem Reap Municipality (and Run Ta Aek)', kicker: 'UNESCO World Heritage capital',
  ),
  Province(
    id: 'battambang', name: 'Battambang', khmerName: 'បាត់ដំបង', regionId: 'r2',
    capital: 'Battambang Municipality', kicker: 'Northwest rice bowl & borderlands',
  ),
  Province(
    id: 'banteay-meanchey', name: 'Banteay Meanchey', khmerName: 'បន្ទាយមានជ័យ', regionId: 'r2',
    capital: 'Serei Saophoan (Poipet border hub)', kicker: 'Northwest rice bowl & borderlands',
  ),
  Province(
    id: 'oddar-meanchey', name: 'Oddar Meanchey', khmerName: 'ឧត្តរមានជ័យ', regionId: 'r2',
    capital: 'Samraong Municipality', kicker: 'Northern & western frontiers',
  ),
  Province(
    id: 'pailin', name: 'Pailin', khmerName: 'ប៉ៃលិន', regionId: 'r2',
    capital: 'Pailin Municipality', kicker: 'Northern & western frontiers',
  ),
  Province(
    id: 'preah-vihear', name: 'Preah Vihear', khmerName: 'ព្រះវិហារ', regionId: 'r2',
    capital: 'Preah Vihear Municipality (Tbeng Meanchey)', kicker: 'Dangrek escarpment heritage',
  ),
  // Region 3 - Northeast Highlands & Mekong
  Province(
    id: 'mondulkiri', name: 'Mondulkiri', khmerName: 'មណ្ឌលគិរី', regionId: 'r3',
    capital: 'Senmonorom Municipality', kicker: 'Largest province by area',
    facts: ['14,288 km²'],
  ),
  Province(
    id: 'ratanakiri', name: 'Ratanakiri', khmerName: 'រតនគិរី', regionId: 'r3',
    capital: 'Banlung Municipality', kicker: 'Volcanic crater lakes & red earth',
  ),
  Province(
    id: 'kratie', name: 'Kratie', khmerName: 'ក្រចេះ', regionId: 'r3',
    capital: 'Kratie Municipality', kicker: 'Upper Mekong River corridor',
  ),
  Province(
    id: 'stung-treng', name: 'Stung Treng', khmerName: 'ស្ទឹងត្រែង', regionId: 'r3',
    capital: 'Stung Treng Municipality', kicker: 'Upper Mekong River corridor',
  ),
  // Region 4 - Eastern Mekong & Delta Plains
  Province(
    id: 'kampong-cham', name: 'Kampong Cham', khmerName: 'កំពង់ចាម', regionId: 'r4',
    capital: 'Kampong Cham Municipality', kicker: 'Central-eastern Mekong',
  ),
  Province(
    id: 'tboung-khmum', name: 'Tboung Khmum', khmerName: 'ត្បូងឃ្មុំ', regionId: 'r4',
    capital: 'Suong Municipality', kicker: 'Central-eastern Mekong',
  ),
  Province(
    id: 'prey-veng', name: 'Prey Veng', khmerName: 'ព្រៃវែង', regionId: 'r4',
    capital: 'Prey Veng Municipality', kicker: 'Southeastern lowland plains',
  ),
  Province(
    id: 'svay-rieng', name: 'Svay Rieng', khmerName: 'ស្វាយរៀង', regionId: 'r4',
    capital: 'Svay Rieng Municipality (Bavet border hub)', kicker: 'Southeastern lowland plains',
  ),
  Province(
    id: 'takeo', name: 'Takeo', khmerName: 'តាកែវ', regionId: 'r4',
    capital: 'Doun Kaev Municipality', kicker: 'Cradle of Khmer civilization',
  ),
  // Region 5 - Southwest Coast & Cardamoms
  Province(
    id: 'kampot', name: 'Kampot', khmerName: 'កំពត', regionId: 'r5',
    capital: 'Kampot Municipality', kicker: 'Southern coastal retreats',
  ),
  Province(
    id: 'kep', name: 'Kep', khmerName: 'កែប', regionId: 'r5',
    capital: 'Kep Municipality', kicker: 'Southern coastal retreats',
    facts: ['Smallest province: 336 km²'],
  ),
  Province(
    id: 'preah-sihanouk', name: 'Preah Sihanouk', khmerName: 'ព្រះសីហនុ', regionId: 'r5',
    capital: 'Sihanoukville Municipality (plus Koh Rong)', kicker: 'Deep-water port & tropical islands',
  ),
  Province(
    id: 'koh-kong', name: 'Koh Kong', khmerName: 'កោះកុង', regionId: 'r5',
    capital: 'Khemarak Phoumin Municipality', kicker: 'Cardamom mountain wilderness',
  ),
  Province(
    id: 'pursat', name: 'Pursat', khmerName: 'ពោធិ៍សាត់', regionId: 'r5',
    capital: 'Pursat Municipality', kicker: 'Cardamom mountain wilderness',
  ),
];

Province? provinceById(String id) {
  for (final p in provinces) {
    if (p.id == id) return p;
  }
  return null;
}

Region regionById(String id) => regions.firstWhere((r) => r.id == id);
