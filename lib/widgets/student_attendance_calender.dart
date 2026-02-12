import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/colors.dart';

class SchoolEventCalendar extends StatefulWidget {
  final List<Map<String, dynamic>> events;
  final DateTime currentMonth;
  final ValueChanged<DateTime> onMonthChanged;
  final bool isAttenDance;

  const SchoolEventCalendar({
    super.key,
    required this.events,
    required this.currentMonth,
    required this.onMonthChanged,
    required this.isAttenDance,
  });

  @override
  State<SchoolEventCalendar> createState() => _SchoolEventCalendarState();
}

class _SchoolEventCalendarState extends State<SchoolEventCalendar> {
  DateTime _focusedMonth = DateTime.now();
  DateTime? _selectedDate;

  late DateTime _minMonth;
  late DateTime _maxMonth;

  final weekDays = const ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

  @override
  void initState() {
    super.initState();
    _setMinMaxMonths();

    _focusedMonth = widget.currentMonth;
  }

  @override
  void didUpdateWidget(covariant SchoolEventCalendar oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 🔥 EVENTS CHANGE HUE
    if (oldWidget.events != widget.events) {
      _setMinMaxMonths();

      // 👇 focused month ko bhi clamp karo
      if (_focusedMonth.isBefore(_minMonth)) {
        _focusedMonth = _minMonth;
      } else if (_focusedMonth.isAfter(_maxMonth)) {
        _focusedMonth = _maxMonth;
      }

      setState(() {});
    }

    // 🔥 CURRENT MONTH CHANGE HUA
    if (oldWidget.currentMonth != widget.currentMonth) {
      _focusedMonth = widget.currentMonth;
      setState(() {});
    }
  }

  void _showYearPicker() async {
    final size = MediaQuery.of(context).size;
    final currentYear = DateTime.now().year;
    final years = List.generate(15, (i) => currentYear - i);

    int selectedIndex = years
        .indexOf(_focusedMonth.year)
        .clamp(0, years.length - 1);
    int tempSelectedIndex = selectedIndex;
    Timer? _debounce;

    final selectedYear = await showDialog<int>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                width: size.width * 0.2,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                ),
                height: 200,
                child: Column(
                  children: [
                    Container(
                      width: size.width,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                        gradient: LinearGradient(
                          colors: [Color(0xFF3B6CB7), Color(0xFF4FA3D1)],
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const Text(
                            'Select Year',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Positioned(
                            right: 0,
                            child: GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        // Listen for double tap to select
                        onDoubleTap: () {
                          Navigator.pop(context, years[tempSelectedIndex]);
                        },
                        // Or single tap after a short delay
                        // onTap: () {
                        //   Future.delayed(const Duration(milliseconds: 300), () {
                        //     Navigator.pop(context, years[tempSelectedIndex]);
                        //   });
                        // },
                        child: CupertinoPicker(
                          scrollController: FixedExtentScrollController(
                            initialItem: selectedIndex,
                          ),
                          itemExtent: 40,
                          magnification: 1.1,
                          useMagnifier: true,
                          squeeze: 1.2,
                          onSelectedItemChanged: (index) {
                            setState(() {
                              tempSelectedIndex = index;
                            });
                          },
                          children: years
                              .map(
                                (y) => InkWell(
                                  onTap: () {
                                    Navigator.pop(
                                      context,
                                      years[tempSelectedIndex],
                                    );
                                  },
                                  child: SizedBox(
                                    width: size.width,
                                    height: 45,
                                    child: Center(
                                      child: Text(
                                        y.toString(),
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (selectedYear != null) {
      setState(() {
        _focusedMonth = DateTime(selectedYear, _focusedMonth.month);
      });
      widget.onMonthChanged(_focusedMonth);
    }
  }

  void _setMinMaxMonths() {
    final dates =
        widget.events.map((e) => DateTime.parse(e['eventDate'])).toList()
          ..sort();

    final first = dates.first;
    final last = dates.last;

    _minMonth = DateTime(first.year, first.month);
    _maxMonth = DateTime(last.year, last.month);
  }

  int _calculateRows(DateTime month) {
    final firstDay = DateTime(month.year, month.month, 1);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final startOffset = firstDay.weekday % 7;

    final totalCells = daysInMonth + startOffset;
    return (totalCells / 7).ceil(); // 4,5,6
  }

  Color _attendanceColor(String status) {
    switch (status) {
      case 'P':
        return Colors.green;
      case 'A':
        return Colors.red;
      case 'L':
        return Colors.orange;
      default:
        return Colors.transparent;
    }
  }

  Map<DateTime, Map<String, dynamic>> mapEventsByDate(
    List<Map<String, dynamic>> events,
  ) {
    final Map<DateTime, Map<String, dynamic>> map = {};

    for (var e in events) {
      final d = DateTime.parse(e['eventDate']);
      map[DateTime(d.year, d.month, d.day)] = e;
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final rows = _calculateRows(_focusedMonth);

    const double headerHeight = 48;
    const double weekHeight = 28;
    const double cellHeight = 48;

    final calendarHeight =
        headerHeight + weekHeight + (rows * cellHeight) + ((rows - 1));
    // padding
    final eventMap = mapEventsByDate(widget.events);

    final firstDay = DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    final daysInMonth = DateTime(
      _focusedMonth.year,
      _focusedMonth.month + 1,
      0,
    ).day;

    final startOffset = firstDay.weekday % 7;

    return Container(
      height: calendarHeight,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _header(),
          const SizedBox(height: 8),
          _weekRow(),
          const SizedBox(height: 6),

          /// CALENDAR GRID
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
              ),
              itemCount: daysInMonth + startOffset,
              itemBuilder: (context, index) {
                if (index < startOffset) return const SizedBox();

                final day = index - startOffset + 1;
                final date = DateTime(
                  _focusedMonth.year,
                  _focusedMonth.month,
                  day,
                );

                final key = DateTime(date.year, date.month, date.day);
                final hasEvent = eventMap.containsKey(key);
                final Map<String, dynamic>? eventData = hasEvent
                    ? eventMap[key]
                    : null;
                final String? status =
                    (widget.isAttenDance && eventData != null)
                    ? eventData['status'] as String?
                    : null;
                final isSelected =
                    _selectedDate != null && _isSameDay(date, _selectedDate!);
                final isToday = _isSameDay(date, DateTime.now());
                final isPast = date.isBefore(
                  DateTime.now().subtract(const Duration(days: 1)),
                );

                return GestureDetector(
                  onTap: isPast
                      ? null
                      : () => setState(() => _selectedDate = date),
                  child: Container(
                    decoration: BoxDecoration(
                      color: widget.isAttenDance && hasEvent
                          ? _attendanceColor(status!)
                          : hasEvent
                          ? AppColors.shineBlue
                          : isToday
                          ? AppColors.shineBlue
                          : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: widget.isAttenDance && hasEvent
                            ? _attendanceColor(status!)
                            : hasEvent
                            ? AppColors.shineBlue
                            : Colors.grey.shade300,
                        width: hasEvent ? 1.4 : 1,
                      ),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          '$day',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isPast
                                ? widget.isAttenDance && hasEvent
                                      ? Colors.white
                                      : Colors.grey
                                : widget.isAttenDance && hasEvent
                                ? Colors.white
                                : hasEvent
                                ? Colors.white
                                : isToday
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),

                        /// EVENT DOT
                        if (hasEvent && widget.isAttenDance == false)
                          Positioned(
                            bottom: 2.7,
                            child: Container(
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                color: isSelected ? Colors.green : Colors.green,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    final isBackDisabled =
        _focusedMonth.year == _minMonth.year &&
        _focusedMonth.month == _minMonth.month;

    final isForwardDisabled =
        _focusedMonth.year == _maxMonth.year &&
        _focusedMonth.month == _maxMonth.month;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        /// BACK BUTTON
        Expanded(
          child: IconButton(
            icon: Icon(
              Icons.chevron_left,
              color: isBackDisabled ? Colors.grey.shade400 : Colors.black,
            ),
            onPressed: isBackDisabled
                ? null
                : () {
                    setState(() {
                      _focusedMonth = DateTime(
                        _focusedMonth.year,
                        _focusedMonth.month - 1,
                      );
                    });
                    widget.onMonthChanged(_focusedMonth);
                  },
          ),
        ),

        /// MONTH TITLE
        Expanded(
          child: GestureDetector(
            onTap: widget.isAttenDance ? _showYearPicker : null,
            child: Text(
              "${_monthName(_focusedMonth.month)} ${_focusedMonth.year}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),

        /// FORWARD BUTTON
        Expanded(
          child: IconButton(
            icon: Icon(
              Icons.chevron_right,
              color: isForwardDisabled ? Colors.grey.shade400 : Colors.black,
            ),
            onPressed: isForwardDisabled
                ? null
                : () {
                    setState(() {
                      _focusedMonth = DateTime(
                        _focusedMonth.year,
                        _focusedMonth.month + 1,
                      );
                    });
                    widget.onMonthChanged(_focusedMonth);
                  },
          ),
        ),
      ],
    );
  }

  Widget _weekRow() {
    return Row(
      children: weekDays
          .map(
            (d) => Expanded(
              child: Center(
                child: Text(
                  d,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String _monthName(int m) => const [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ][m - 1];
}
