import 'package:flutter/material.dart';

class Listing {
  final String title, price, date, image, kind;
  final int beds, parking, area;
  const Listing(this.title, this.price, this.date, this.image, this.kind,
      {this.beds = 2, this.parking = 1, this.area = 120});
}

const listings = [
  Listing('ویلا مدرن در رشت', '۲۵,۰۰۰,۰۰۰,۰۰۰ تومان', '۱۴۰۳/۰۹/۰۳',
      'assets/images/villa1.jpg', 'ویلا',
      beds: 3, parking: 2, area: 450),
  Listing('آپارتمان لوکس در گلسار', '۱۹,۵۰۰,۰۰۰,۰۰۰ تومان', '۱۴۰۳/۰۹/۰۲',
      'assets/images/villa2.jpg', 'آپارتمان',
      beds: 2, parking: 1, area: 120),
];

const adListings = [
  Listing('آپارتمان ۱۲۰ متری در گلسار', '۸,۸۰۰,۰۰۰,۰۰۰ تومان', '۱۴۰۳/۰۹/۰۳',
      'assets/images/ad1.jpg', 'فروش',
      beds: 2, parking: 1, area: 120),
  Listing('ویلا باغ در زیباکنار', '۱۸,۰۰۰,۰۰۰,۰۰۰ تومان', '۱۴۰۳/۰۹/۰۲',
      'assets/images/ad2.jpg', 'فروش',
      beds: 3, parking: 2, area: 600),
  Listing('زمین ۵۰۰ متری در خشکبیجار', '۲,۵۰۰,۰۰۰,۰۰۰ تومان', '۱۴۰۳/۰۹/۰۱',
      'assets/images/ad3.jpg', 'فروش',
      beds: 0, parking: 0, area: 500),
];

class Applicant {
  final String name, kind, detail, date, priority;
  final Color pc;
  const Applicant(this.name, this.kind, this.detail, this.date, this.priority,
      this.pc);
}

const applicants = [
  Applicant('علی رضایی', 'خریدار', 'گلسار - آپارتمان', '۱۴۰۳/۰۸/۱۷', 'بالا',
      Color(0xFFE5534B)),
  Applicant('مریم احمدی', 'مستأجر', 'خانه - سبزه میدان', '۱۴۰۳/۰۸/۲۵', 'متوسط',
      Color(0xFFD9A441)),
  Applicant('حسین کریمی', 'خریدار', 'خشکبیجار - زمین', '۱۴۰۳/۰۷/۲۸', 'بالا',
      Color(0xFFE5534B)),
  Applicant('نگار محمدی', 'مستأجر', 'بلوار - زیباکنار', '۱۴۰۳/۰۷/۲۵', 'متوسط',
      Color(0xFFD9A441)),
];

class Feature {
  final String label;
  final IconData icon;
  const Feature(this.label, this.icon);
}

const features = [
  Feature('فروش', Icons.home_rounded),
  Feature('اجاره', Icons.vpn_key_rounded),
  Feature('متقاضیان', Icons.groups_rounded),
  Feature('آگهی‌ها', Icons.campaign_rounded),
  Feature('فایل‌ها', Icons.description_rounded),
  Feature('بایگانی', Icons.inventory_2_rounded),
  Feature('قراردادها', Icons.assignment_rounded),
  Feature('حسابداری', Icons.calculate_rounded),
  Feature('گزارشات', Icons.bar_chart_rounded),
  Feature('پیگیری‌ها', Icons.manage_search_rounded),
  Feature('تقویم', Icons.event_rounded),
  Feature('تنظیمات', Icons.settings_rounded),
];

const menuItems = [
  Feature('خانه', Icons.home_rounded),
  Feature('فروش', Icons.home_work_rounded),
  Feature('اجاره', Icons.vpn_key_rounded),
  Feature('متقاضیان', Icons.groups_rounded),
  Feature('آگهی‌ها', Icons.campaign_rounded),
  Feature('فایل‌ها', Icons.description_rounded),
  Feature('ثبت فایل جدید', Icons.note_add_rounded),
  Feature('قراردادها', Icons.assignment_rounded),
  Feature('بایگانی', Icons.inventory_2_rounded),
  Feature('حسابداری', Icons.calculate_rounded),
  Feature('گزارشات', Icons.bar_chart_rounded),
  Feature('پیگیری و یادآوری', Icons.alarm_rounded),
  Feature('تقویم', Icons.event_rounded),
  Feature('تنظیمات', Icons.settings_rounded),
];
