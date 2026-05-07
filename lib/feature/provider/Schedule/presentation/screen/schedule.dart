// import 'package:build_guard/feature/provider/Schedule/data/inspaction.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart'; // تأكد من إضافة intl: ^0.19.0 في pubspec.yaml

// // موديل البيانات المحدث ليتعامل مع DateTime
// class MyScheduleScreen extends StatefulWidget {
//   @override
//   _MyScheduleScreenState createState() => _MyScheduleScreenState();
// }

// class _MyScheduleScreenState extends State<MyScheduleScreen> {
//   // الحالة: التاريخ المختار (افتراضياً تاريخ اليوم)
//   DateTime selectedDate = DateTime.now();

//   // قائمة أيام الشهر التي سيتم توليدها
//   late List<DateTime> calendarDays;
//   final ScrollController _scrollController = ScrollController();

//   // قائمة البيانات التجريبية (استخدام DateTime حقيقي)
//   final List<Inspection> allInspections = [
//     Inspection(
//       title: "Structural Safety Audit - Villa 45",
//       time: "10:00 AM - 12:00 PM",
//       location: "Mansoura, Dakahlia",
//       status: "In Progress",
//       date: DateTime(2026, 4, 25), // أبريل 25
//     ),
//     Inspection(
//       title: "Foundation Inspection - Tower B",
//       time: "02:00 PM - 04:30 PM",
//       location: "Cairo, New Capital",
//       status: "In Progress",
//       date: DateTime(2026, 4, 25),
//     ),
//     Inspection(
//       title: "Electrical System - Building 12",
//       time: "09:00 AM - 11:00 AM",
//       location: "Alexandria",
//       status: "Confirmed",
//       date: DateTime(2026, 4, 28), // تاريخ اليوم مثلاً
//     ),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _generateMonthDays();

//     // جعل القائمة تبدأ من اليوم الحالي بعد بناء الـ Widget
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _scrollToCurrentDay();
//     });
//   }

//   // دالة لتوليد كل أيام الشهر الحالي
//   void _generateMonthDays() {
//     final now = DateTime.now();
//     final firstDayOfMonth = DateTime(now.year, now.month, 1);
//     final lastDayOfMonth = DateTime(now.year, now.month + 1, 0);

//     calendarDays = List.generate(
//       lastDayOfMonth.day,
//       (index) => DateTime(now.year, now.month, index + 1),
//     );
//   }

//   // تحريك السكرول لليوم الحالي
//   void _scrollToCurrentDay() {
//     int todayIndex = DateTime.now().day - 1;
//     if (todayIndex > 0) {
//       _scrollController.animateTo(
//         todayIndex * 77.0, // عرض الـ Item + الـ Margin
//         duration: const Duration(seconds: 1),
//         curve: Curves.easeInOut,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // فلترة القائمة بناءً على التاريخ المختار (مطابقة اليوم والشهر والسنة)
//     final filteredList = allInspections.where((inspection) {
//       return inspection.date.year == selectedDate.year &&
//           inspection.date.month == selectedDate.month &&
//           inspection.date.day == selectedDate.day;
//     }).toList();

//     return Scaffold(
//       backgroundColor: const Color(0xFFF2F2F2),
//       body: Column(
//         children: [
//           _buildHeader(),
//           SizedBox(height: 24),
//           _buildDateSelector(),
//           Expanded(child: _buildInspectionList(filteredList)),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.only(top: 60, bottom: 25),
//       width: double.infinity,
//       decoration: const BoxDecoration(
//         color: Color(0xFF003F5F),
//         borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)),
//       ),
//       child: Column(
//         children: [
//           const Text(
//             "My Schedule",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Widget _buildDateSelector() {
//   //   return Container(
//   //     height: 110,
//   //     padding: const EdgeInsets.symmetric(vertical: 15),
//   //     child: ListView.builder(
//   //       controller: _scrollController,
//   //       scrollDirection: Axis.horizontal,
//   //       padding: const EdgeInsets.symmetric(horizontal: 15),
//   //       itemCount: calendarDays.length,
//   //       itemBuilder: (context, index) {
//   //         final dateItem = calendarDays[index];
//   //         bool isSelected = dateItem.day == selectedDate.day;
//   //         bool isToday = dateItem.day == DateTime.now().day;

//   //         return GestureDetector(
//   //           onTap: () {
//   //             setState(() {
//   //               selectedDate = dateItem;
//   //             });
//   //           },
//   //           child: AnimatedContainer(
//   //             duration: const Duration(milliseconds: 300),
//   //             width: 65,
//   //             margin: const EdgeInsets.only(right: 12),
//   //             decoration: BoxDecoration(
//   //               color: isSelected ? const Color(0xFF003F5F) : Colors.grey[400],
//   //               borderRadius: BorderRadius.circular(24),
//   //               border: isToday && !isSelected
//   //                   ? Border.all(color: const Color(0xFF003F5F), width: 2)
//   //                   : null,
//   //               boxShadow: isSelected
//   //                   ? [
//   //                       BoxShadow(
//   //                         color: Colors.black26,
//   //                         blurRadius: 8,
//   //                         offset: const Offset(0, 4),
//   //                       ),
//   //                     ]
//   //                   : [],
//   //             ),
//   //             child: Column(
//   //               mainAxisAlignment: MainAxisAlignment.center,
//   //               children: [
//   //                 Text(
//   //                   DateFormat(
//   //                     'E',
//   //                     'en',
//   //                   ).format(dateItem), // اسم اليوم Mon, Tue...
//   //                   style: const TextStyle(color: Colors.white, fontSize: 12),
//   //                 ),
//   //                 const SizedBox(height: 6),
//   //                 Text(
//   //                   "${dateItem.day}",
//   //                   style: const TextStyle(
//   //                     color: Colors.white,
//   //                     fontWeight: FontWeight.bold,
//   //                     fontSize: 18,
//   //                   ),
//   //                 ),
//   //               ],
//   //             ),
//   //           ),
//   //         );
//   //       },
//   //     ),
//   //   );
//   // }

//   Widget _buildDateSelector() {
//     return Container(
//       height: 110,
//       padding: const EdgeInsets.symmetric(vertical: 15),
//       child: ListView.builder(
//         controller: _scrollController,
//         scrollDirection: Axis.horizontal,
//         // الـ padding هنا هو اللي بيعمل المسافة في بداية ونهاية السكرول
//         padding: const EdgeInsets.symmetric(horizontal: 15),
//         itemCount: calendarDays.length,
//         // دي بتخلي العناصر "تختفي" لما تخرج بره حدود الـ Padding
//         clipBehavior: Clip.antiAlias,
//         itemBuilder: (context, index) {
//           final dateItem = calendarDays[index];
//           bool isSelected = dateItem.day == selectedDate.day;

//           return GestureDetector(
//             onTap: () {
//               setState(() {
//                 selectedDate = dateItem;
//               });
//             },
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               width: 70, // زودت العرض شوية عشان الكلام ميبقاش محشور
//               margin: const EdgeInsets.only(right: 12),
//               decoration: BoxDecoration(
//                 color: isSelected ? const Color(0xFF003F5F) : Colors.grey[300],
//                 borderRadius: BorderRadius.circular(
//                   20,
//                 ), // خليتها rounded أكتر زي الصورة
//                 border: isSelected
//                     ? Border.all(color: const Color(0xFF003F5F), width: 2)
//                     : null,
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     // الحــــــــل هنا: ضفنا 'en' عشان تظهر Monday بدل الاثنين
//                     DateFormat('E', 'en').format(dateItem),
//                     style: TextStyle(
//                       color: isSelected ? Colors.white : Colors.white70,
//                       fontSize: 13,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     "${dateItem.day}",
//                     style: TextStyle(
//                       color: isSelected ? Colors.white : Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 20,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildInspectionList(List<Inspection> list) {
//     String headerText =
//         DateFormat('yMMMMd', 'en').format(selectedDate) ==
//             DateFormat('yMMMMd', 'en').format(DateTime.now())
//         ? "Today's Inspections"
//         : DateFormat('EEEE, MMM d', 'en').format(selectedDate);

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             headerText,
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 18,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(height: 15),
//           Expanded(
//             child: list.isEmpty
//                 ? _buildEmptyState()
//                 : ListView.builder(
//                     padding: EdgeInsets.zero,
//                     itemCount: list.length,
//                     itemBuilder: (context, index) =>
//                         _inspectionCard(list[index]),
//                   ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _inspectionCard(Inspection item) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 15),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 10,
//             spreadRadius: 1,
//           ),
//         ],
//         border: Border.all(color: Colors.grey.withOpacity(0.1)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               const Icon(
//                 Icons.access_time_filled,
//                 size: 16,
//                 color: Colors.grey,
//               ),
//               const SizedBox(width: 6),
//               Text(
//                 item.time,
//                 style: const TextStyle(color: Colors.grey, fontSize: 13),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Text(
//             item.title,
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 15,
//               color: Color(0xFF2D2D2D),
//             ),
//           ),
//           const SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               _statusBadge(item.status),
//               Row(
//                 children: [
//                   const Icon(Icons.location_on, size: 14, color: Colors.grey),
//                   const SizedBox(width: 4),
//                   Text(
//                     item.location,
//                     style: const TextStyle(color: Colors.grey, fontSize: 12),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _statusBadge(String text) {
//     bool isInProgress = text == "In Progress";
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
//       decoration: BoxDecoration(
//         color: isInProgress ? const Color(0xFFFFF4E5) : const Color(0xFFE8F5E9),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           color: isInProgress ? Colors.orange[800] : Colors.green[800],
//           fontSize: 11,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.event_busy, size: 50, color: Colors.grey[300]),
//           const SizedBox(height: 10),
//           const Text(
//             "No inspections scheduled for this day.",
//             style: TextStyle(color: Colors.grey),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:build_guard/feature/provider/Schedule/data/inspaction.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MyScheduleScreen extends StatefulWidget {
  @override
  _MyScheduleScreenState createState() => _MyScheduleScreenState();
}

class _MyScheduleScreenState extends State<MyScheduleScreen> {
  DateTime selectedDate = DateTime.now();
  late List<DateTime> calendarDays;
  final ScrollController _scrollController = ScrollController();

  final List<Inspection> allInspections = [
    Inspection(
      title: "Structural Safety Audit - Villa 45",
      time: "10:00 AM - 12:00 PM",
      location: "Mansoura, Dakahlia",
      status: "In Progress",
      date: DateTime(2026, 4, 25),
    ),
    Inspection(
      title: "Foundation Inspection - Tower B",
      time: "02:00 PM - 04:30 PM",
      location: "Cairo, New Capital",
      status: "In Progress",
      date: DateTime(2026, 4, 25),
    ),
    Inspection(
      title: "Electrical System - Building 12",
      time: "09:00 AM - 11:00 AM",
      location: "Alexandria",
      status: "Confirmed",
      date: DateTime(2026, 4, 28),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _generateMonthDays();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToCurrentDay();
    });
  }

  void _generateMonthDays() {
    final now = DateTime.now();
    final lastDayOfMonth = DateTime(now.year, now.month + 1, 0);

    calendarDays = List.generate(
      lastDayOfMonth.day,
      (index) => DateTime(now.year, now.month, index + 1),
    );
  }

  void _scrollToCurrentDay() {
    int todayIndex = DateTime.now().day - 1;
    if (todayIndex > 0) {
      _scrollController.animateTo(
        todayIndex * 82.0, // العرض + المارجن
        duration: const Duration(seconds: 1),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredList = allInspections.where((inspection) {
      return inspection.date.year == selectedDate.year &&
          inspection.date.month == selectedDate.month &&
          inspection.date.day == selectedDate.day;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(
        0xFFE5E5E5,
      ), // لون الخلفية الرمادي الفاتح جداً
      body: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 20),
          _buildDateSelector(),
          Expanded(child: _buildInspectionList(filteredList)),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 60, bottom: 41),
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF003F5F),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
      ),
      child: const Center(
        child: Text(
          "My Schedule",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildDateSelector() {
    return Container(
      height: 120,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        itemCount: calendarDays.length,
        clipBehavior: Clip.antiAlias,
        itemBuilder: (context, index) {
          final dateItem = calendarDays[index];
          bool isSelected = dateItem.day == selectedDate.day;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedDate = dateItem;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 70,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                // اللون الرمادي الغامق لليوم غير المختار، والكحلي للمختار حسب الصورة
                color: isSelected
                    ? const Color(0xFF003F5F)
                    : const Color(0xFF8E8E8E),
                borderRadius: BorderRadius.circular(
                  24,
                ), // شكل بيضاوي (Oval) زي الصورة
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('E', 'en').format(dateItem),
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "${dateItem.day}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInspectionList(List<Inspection> list) {
    String headerText =
        DateFormat('yMMMMd', 'en').format(selectedDate) ==
            DateFormat('yMMMMd', 'en').format(DateTime.now())
        ? "Today's Inspections"
        : DateFormat('EEEE, MMM d', 'en').format(selectedDate);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            headerText,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: list.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: list.length,
                    itemBuilder: (context, index) =>
                        _inspectionCard(list[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _inspectionCard(Inspection item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.access_time_filled,
                size: 16,
                color: Colors.grey,
              ),
              const SizedBox(width: 6),
              Text(
                item.time,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            item.title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Color(0xFF2D2D2D),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _statusBadge(item.status),
              Row(
                children: [
                  const Icon(Icons.location_on, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    item.location,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String text) {
    bool isInProgress = text == "In Progress";
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: isInProgress ? const Color(0xFFFFF4E5) : const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isInProgress ? Colors.orange[800] : Colors.green[800],
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_busy, size: 60, color: Colors.grey[400]),
          const SizedBox(height: 15),
          const Text(
            "No inspections scheduled for this day.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
