import 'package:flutter/material.dart';

class GovScheme {
  final String id;
  final String name;
  final String description;
  final String purpose;
  final String icon;
  final String category;
  final String ageRange;
  final List<String> ageGroups;
  final List<String> eligibility;
  final List<String> documents;
  final String applyLink;
  final String ministry;
  final List<String> benefits;

  GovScheme({
    required this.id,
    required this.name,
    required this.description,
    required this.purpose,
    required this.icon,
    required this.category,
    required this.ageRange,
    required this.ageGroups,
    required this.eligibility,
    required this.documents,
    required this.applyLink,
    required this.ministry,
    required this.benefits,
  });
}

class SchemesData {
  static List<GovScheme> allSchemes = [

    GovScheme(
      id: '1',
      name: 'Beti Bachao Beti Padhao',
      description: 'Promotes education & welfare of girls.',
      purpose: 'Girl child development',
      icon: '📚',
      category: 'education',
      ageRange: '0-18',
      ageGroups: ['16-20'],
      eligibility: ['Girl child'],
      documents: ['Aadhar'],
      applyLink: 'https://www.pmindia.gov.in/en/government_tr_rec/beti-bachao-beti-padhao-caring-for-the-girl-child/?utm_source=chatgpt.com',
      ministry: 'Govt of India',
      benefits: ['Education support'],
    ),

    GovScheme(
      id: '2',
      name: 'PM Matru Vandana Yojana',
      description: 'Cash incentive for pregnant women.',
      purpose: 'Maternity support',
      icon: '🤰',
      category: 'maternity',
      ageRange: '19-40',
      ageGroups: ['21-25', '26-30', '31-35'],
      eligibility: ['Pregnant women'],
      documents: ['Aadhar'],
      applyLink: 'https://pmmvy.wcd.gov.in/',
      ministry: 'Health Ministry',
      benefits: ['₹5000 benefit'],
    ),

    GovScheme(
      id: '3',
      name: 'Sukanya Samriddhi Yojana',
      description: 'Savings scheme for girl child.',
      purpose: 'Savings',
      icon: '💰',
      category: 'savings',
      ageRange: '0-10',
      ageGroups: ['16-20'],
      eligibility: ['Girl child'],
      documents: ['Birth certificate'],
      applyLink: 'https://www.indiapost.gov.in/Financial/Pages/Content/Sukanya-Samriddhi-Account.aspx',
      ministry: 'Finance Ministry',
      benefits: ['High interest'],
    ),

    GovScheme(
      id: '4',
      name: 'Skill India Mission',
      description: 'Free skill training for youth.',
      purpose: 'Employment',
      icon: '💼',
      category: 'employment',
      ageRange: '18-35',
      ageGroups: ['16-20', '21-25', '26-30'],
      eligibility: ['Indian citizens'],
      documents: ['Aadhar'],
      applyLink: 'https://www.skillindia.gov.in/',
      ministry: 'Skill Development',
      benefits: ['Job training'],
    ),

    GovScheme(
      id: '5',
      name: 'Ayushman Bharat',
      description: 'Health insurance for families.',
      purpose: 'Health',
      icon: '🩺',
      category: 'health',
      ageRange: 'All',
      ageGroups: ['16-20', '21-25', '26-30', '31-35'],
      eligibility: ['Low income families'],
      documents: ['Aadhar'],
      applyLink: 'https://pmjay.gov.in/',
      ministry: 'Health Ministry',
      benefits: ['Free treatment'],
    ),

    GovScheme(
      id: '6',
      name: 'Stand Up India',
      description: 'Loans for women entrepreneurs.',
      purpose: 'Business support',
      icon: '🏢',
      category: 'employment',
      ageRange: '18+',
      ageGroups: ['21-25', '26-30', '31-35'],
      eligibility: ['Women entrepreneurs'],
      documents: ['Aadhar'],
      applyLink: 'https://services.india.gov.in/service/detail/access-stand-up-india-supi-scheme?utm_source=chatgpt.com',
      ministry: 'Finance Ministry',
      benefits: ['Loan support'],
    ),

    GovScheme(
      id: '7',
      name: 'Janani Suraksha Yojana',
      description: 'Safe motherhood intervention.',
      purpose: 'Maternity',
      icon: '👶',
      category: 'maternity',
      ageRange: '19-40',
      ageGroups: ['21-25', '26-30'],
      eligibility: ['Pregnant women'],
      documents: ['Aadhar'],
      applyLink: 'https://nhm.gov.in/index1.php?lang=1&level=3&sublinkid=841&lid=309',
      ministry: 'Health Ministry',
      benefits: ['Cash assistance'],
    ),
  ];
}