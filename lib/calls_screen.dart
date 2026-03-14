import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_bottom_nav.dart';
import 'dashboard_screen.dart';
import 'analytics_screen.dart';
import 'voice_settings_screen.dart';
import 'settings_screen.dart';

class CallsScreen extends StatefulWidget {
  const CallsScreen({super.key});

  @override
  State<CallsScreen> createState() => _CallsScreenState();
}

class _CallsScreenState extends State<CallsScreen> {
  int _selectedFilterIndex = 0; // 0: All, 1: AI, 2: You, 3: Missed
  String _searchQuery = '';
  String _selectedDateFilter = 'All Time'; // All Time, Today, Yesterday, Last 7 Days, Custom

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CallsHeader(
                selectedIndex: _selectedFilterIndex,
                selectedDateFilter: _selectedDateFilter,
                onFilterSelected: (index) {
                  setState(() {
                    _selectedFilterIndex = index;
                  });
                },
                onSearchChanged: (query) {
                  setState(() {
                    _searchQuery = query;
                  });
                },
                onDateFilterSelected: (dateFilter) {
                  setState(() {
                    _selectedDateFilter = dateFilter;
                  });
                },
              ),
              const SizedBox(height: 16),
              _CallsListSection(
                filterIndex: _selectedFilterIndex,
                searchQuery: _searchQuery,
                dateFilter: _selectedDateFilter,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        selectedIndex: 1,
        onHomeTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const DashboardScreen()),
          );
        },
        onCallsTap: () {},
        onAnalyticsTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const AnalyticsScreen()),
          );
        },
        onVoiceTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const VoiceSettingsScreen()),
          );
        },
        onSettingsTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const SettingsScreen()),
          );
        },
      ),
    );
  }
}

class _CallsHeader extends StatelessWidget {
  final int selectedIndex;
  final String selectedDateFilter;
  final ValueChanged<int> onFilterSelected;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onDateFilterSelected;

  const _CallsHeader({
    required this.selectedIndex,
    required this.selectedDateFilter,
    required this.onFilterSelected,
    required this.onSearchChanged,
    required this.onDateFilterSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.grey[400], size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    onChanged: onSearchChanged,
                    decoration: InputDecoration(
                      hintText: 'Search calls...',
                      hintStyle: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 15,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    style: const TextStyle(
                      fontSize: 15,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FilterChip(
                  label: 'All Calls',
                  selected: selectedIndex == 0,
                  onTap: () => onFilterSelected(0),
                ),
                _FilterChip(
                  label: 'AI Answered',
                  selected: selectedIndex == 1,
                  onTap: () => onFilterSelected(1),
                ),
                _FilterChip(
                  label: 'You Answered',
                  selected: selectedIndex == 2,
                  onTap: () => onFilterSelected(2),
                ),
                _FilterChip(
                  label: 'Missed',
                  selected: selectedIndex == 3,
                  onTap: () => onFilterSelected(3),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Filter Dropdown Button
          PopupMenuButton<String>(
            initialValue: selectedDateFilter,
            onSelected: onDateFilterSelected,
            offset: const Offset(0, 40),
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: 'All Time',
                child: Text('All Time', style: TextStyle(color: selectedDateFilter == 'All Time' ? const Color(0xFF1D4ED8) : const Color(0xFF374151))), 
              ),
              PopupMenuItem<String>(
                value: 'Today',
                child: Text('Today', style: TextStyle(color: selectedDateFilter == 'Today' ? const Color(0xFF1D4ED8) : const Color(0xFF374151))),
              ),
              PopupMenuItem<String>(
                value: 'Yesterday',
                child: Text('Yesterday', style: TextStyle(color: selectedDateFilter == 'Yesterday' ? const Color(0xFF1D4ED8) : const Color(0xFF374151))),
              ),
              PopupMenuItem<String>(
                value: 'Last 7 Days',
                child: Text('Last 7 Days', style: TextStyle(color: selectedDateFilter == 'Last 7 Days' ? const Color(0xFF1D4ED8) : const Color(0xFF374151))),
              ),
            ],
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Filter by Date: $selectedDateFilter',
                    style: const TextStyle(
                      color: Color(0xFF374151),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.keyboard_arrow_down, color: Color(0xFF374151), size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF1D4ED8) : const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF4B5563),
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _CallsListSection extends StatelessWidget {
  final int filterIndex;
  final String searchQuery;
  final String dateFilter;

  const _CallsListSection({
    required this.filterIndex,
    required this.searchQuery,
    required this.dateFilter,
  });

  @override
  Widget build(BuildContext context) {
    final List<_CallCard> allCalls = const [
      _CallCard(
        name: 'John Miller',
        status: CallStatus.aiAnswered,
        isNewCaller: true,
        date: 'Today · 3:42 PM',
        duration: '01:13',
        phone: '+1 (312) 984-1133',
        location: 'Chicago, IL',
        tags: [
          _TagInfo('Booking Inquiry', Color(0xFFEFF6FF), Color(0xFF1D4ED8)),
          _TagInfo('High', Color(0xFFFFF7ED), Color(0xFFC2410C)),
          _TagInfo('Lead', Color(0xFFFAF5FF), Color(0xFF7E22CE)),
        ],
        summary:
            'AI handled the call. Caller asked about pricing packages and next-day availability.',
        todosCount: 3,
        hasAppointment: true,
        hasLead: true,
        hasNotes: false,
      ),
      _CallCard(
        name: 'Sarah Chen',
        status: CallStatus.youAnswered,
        isNewCaller: false,
        date: 'Yesterday · 2:15 PM',
        duration: '03:24',
        phone: '+1 (415) 227-8945',
        location: 'San Francisco, CA',
        tags: [
          _TagInfo('Product Support', Color(0xFFEFF6FF), Color(0xFF1D4ED8)),
          _TagInfo('Medium', Color(0xFFFEF9C3), Color(0xFFA16207)),
          _TagInfo('Support', Color(0xFFFAF5FF), Color(0xFF7E22CE)),
        ],
        summary:
            'You answered this call. Customer needed help troubleshooting a product issue.',
        todosCount: 1,
        hasAppointment: false,
        hasLead: false,
        hasNotes: true,
      ),
      _CallCard(
        name: 'Unknown Caller',
        status: CallStatus.missed,
        isNewCaller: true,
        date: 'Oct 12 · 11:30 AM',
        duration: '00:00',
        phone: '+1 (555) 123-4567',
        location: '',
        tags: [
          _TagInfo('General Info', Color(0xFFEFF6FF), Color(0xFF1D4ED8)),
          _TagInfo('Low', Color(0xFFF3F4F6), Color(0xFF4B5563)),
        ],
        summary: 'Missed call. No voicemail left.',
        todosCount: 0,
        hasAppointment: false,
        hasLead: false,
        hasNotes: false,
      ),
    ];

    List<_CallCard> displayedCalls = allCalls.where((c) {
      final query = searchQuery.toLowerCase();
      return c.name.toLowerCase().contains(query) ||
             c.phone.toLowerCase().contains(query) ||
             c.location.toLowerCase().contains(query);
    }).toList();

    // Date Filtering Logic
    if (dateFilter == 'Today') {
      displayedCalls = displayedCalls.where((c) => c.date.startsWith('Today')).toList();
    } else if (dateFilter == 'Yesterday') {
      displayedCalls = displayedCalls.where((c) => c.date.startsWith('Yesterday')).toList();
    } else if (dateFilter == 'Last 7 Days') {
      displayedCalls = displayedCalls.where((c) => 
        c.date.startsWith('Today') || 
        c.date.startsWith('Yesterday') ||
        c.date.contains('Oct') 
      ).toList();
    }

    if (filterIndex == 1) {
      displayedCalls = displayedCalls.where((c) => c.status == CallStatus.aiAnswered).toList();
    } else if (filterIndex == 2) {
      displayedCalls = displayedCalls.where((c) => c.status == CallStatus.youAnswered).toList();
    } else if (filterIndex == 3) {
      displayedCalls = displayedCalls.where((c) => c.status == CallStatus.missed).toList();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: displayedCalls.isNotEmpty
            ? List.generate(
                displayedCalls.length * 2 - 1,
                (index) {
                  if (index.isEven) {
                    return displayedCalls[index ~/ 2];
                  } else {
                    return const SizedBox(height: 16);
                  }
                },
              )
            : [
                const Padding(
                  padding: EdgeInsets.all(32.0),
                  child: Center(
                    child: Text(
                      'No calls in this category.',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ),
                ),
              ],
      ),
    );
  }
}

enum CallStatus { aiAnswered, youAnswered, missed }

class _TagInfo {
  final String label;
  final Color bgColor;
  final Color textColor;

  const _TagInfo(this.label, this.bgColor, this.textColor);
}

class _CallCard extends StatelessWidget {
  final String name;
  final CallStatus status;
  final bool isNewCaller;
  final String date;
  final String duration;
  final String phone;
  final String location;
  final List<_TagInfo> tags;
  final String summary;
  final int todosCount;
  final bool hasAppointment;
  final bool hasLead;
  final bool hasNotes;

  const _CallCard({
    required this.name,
    required this.status,
    required this.isNewCaller,
    required this.date,
    required this.duration,
    required this.phone,
    required this.location,
    required this.tags,
    required this.summary,
    required this.todosCount,
    required this.hasAppointment,
    required this.hasLead,
    required this.hasNotes,
  });

  @override
  Widget build(BuildContext context) {
    Color statusBgColor;
    Color statusTextColor;
    String statusLabel;

    switch (status) {
      case CallStatus.aiAnswered:
        statusBgColor = const Color(0xFFDCFCE7); // green-100
        statusTextColor = const Color(0xFF166534); // green-800
        statusLabel = 'AI Answered';
        break;
      case CallStatus.youAnswered:
        statusBgColor = const Color(0xFFDBEAFE); // blue-100
        statusTextColor = const Color(0xFF1E3A8A); // blue-800
        statusLabel = 'You Answered';
        break;
      case CallStatus.missed:
        statusBgColor = const Color(0xFFFEE2E2); // red-100
        statusTextColor = const Color(0xFFB91C1C); // red-800
        statusLabel = 'Missed';
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: const Color(0xFF374151), // dark grey
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF111827),
                      ),
                    ),
                    _Badge(
                        label: statusLabel,
                        bgColor: statusBgColor,
                        textColor: statusTextColor),
                    if (isNewCaller)
                      const _Badge(
                        label: 'New Caller',
                        bgColor: Color(0xFFEFF6FF),
                        textColor: Color(0xFF2563EB),
                      ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    date,
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          size: 14, color: Color(0xFF6B7280)),
                      const SizedBox(width: 4),
                      Text(
                        duration,
                        style: const TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Row 2: Phone & Location
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Icon(Icons.phone_outlined,
                  size: 16, color: Color(0xFF6B7280)),
              const SizedBox(width: 6),
              Text(
                phone,
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 14,
                ),
              ),
              if (location.isNotEmpty) ...[
                const SizedBox(width: 12),
                Text(
                  location,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 14,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),

          // Row 3: Tags
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tags
                .map((t) => _Badge(
                      label: t.label,
                      bgColor: t.bgColor,
                      textColor: t.textColor,
                    ))
                .toList(),
          ),
          const SizedBox(height: 16),

          // Row 4: Summary Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB), // Very light grey
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              summary,
              style: const TextStyle(
                color: Color(0xFF4B5563),
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Row 5: Action indicators & Button
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.spaceBetween,
            spacing: 16,
            runSpacing: 12,
            children: [
              Wrap(
                spacing: 16,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (todosCount > 0)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.push_pin_outlined,
                            size: 16, color: Color(0xFF4B5563)),
                        const SizedBox(width: 4),
                        Text(
                          '$todosCount To-Do${todosCount > 1 ? 's' : ''}',
                          style: const TextStyle(
                              color: Color(0xFF4B5563), fontSize: 13),
                        ),
                      ],
                    ),
                  if (hasAppointment)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.calendar_today_outlined,
                            size: 16, color: Color(0xFF059669)),
                        SizedBox(width: 4),
                        Text(
                          'Appointment',
                          style: TextStyle(
                              color: Color(0xFF059669), fontSize: 13),
                        ),
                      ],
                    ),
                  if (hasLead)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.star, size: 16, color: Color(0xFFD97706)),
                        SizedBox(width: 4),
                        Text(
                          'Lead',
                          style: TextStyle(
                              color: Color(0xFFD97706), fontSize: 13),
                        ),
                      ],
                    ),
                  if (hasNotes)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.description_outlined,
                            size: 16, color: Color(0xFF2563EB)),
                        SizedBox(width: 4),
                        Text(
                          'Notes',
                          style: TextStyle(
                              color: Color(0xFF2563EB), fontSize: 13),
                        ),
                      ],
                    ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => const CallSummaryDialog(),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1D4ED8),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text('View Full Summary',
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w500)),
                    SizedBox(width: 4),
                    Icon(Icons.chevron_right, size: 18),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color bgColor;
  final Color textColor;

  const _Badge({
    required this.label,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
  }

class CallSummaryDialog extends StatelessWidget {
  const CallSummaryDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600, maxHeight: 800),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 12, top: 12, bottom: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Call Summary',
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF374151),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Color(0xFF6B7280)),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE5E7EB)),
            
            // Scrollable Content
            Flexible(
              child: ListView(
                padding: const EdgeInsets.all(24),
                shrinkWrap: true,
                children: [
                  // --- Caller Information ---
                  Row(
                    children: const [
                      Icon(Icons.person_outline, color: Color(0xFF3B82F6), size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Caller Information',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF374151),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'John Miller',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF111827),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: const [
                                  Icon(Icons.phone_outlined, size: 16, color: Color(0xFF6B7280)),
                                  SizedBox(width: 6),
                                  Text(
                                    '+1 (312) 984-1133',
                                    style: TextStyle(color: Color(0xFF6B7280), fontSize: 14),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: const [
                                  Icon(Icons.location_on_outlined, size: 16, color: Color(0xFF6B7280)),
                                  SizedBox(width: 6),
                                  Text(
                                    'Chicago, IL',
                                    style: TextStyle(color: Color(0xFF6B7280), fontSize: 14),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const _Badge(
                          label: 'New Caller',
                          bgColor: Color(0xFFDBEAFE),
                          textColor: Color(0xFF1E3A8A),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // --- Call Details ---
                  Row(
                    children: const [
                      Icon(Icons.description_outlined, color: Color(0xFF3B82F6), size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Call Details',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF374151),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: _InfoKV('Call Type', 'Incoming')),
                            const SizedBox(width: 16),
                            Expanded(child: _InfoKV('Handled By', 'AI')),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(child: _InfoKV('Status', 'Completed')),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Duration', style: TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: const [
                                      Icon(Icons.access_time, size: 16, color: Color(0xFF111827)),
                                      SizedBox(width: 6),
                                      Text('01:13', style: TextStyle(color: Color(0xFF111827), fontSize: 15)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Divider(height: 1, color: Color(0xFFE5E7EB)),
                        const SizedBox(height: 16),
                        _InfoKV('Date & Time', 'Today · 3:42 PM'),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Purpose', style: TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
                                  SizedBox(height: 6),
                                  _Badge(label: 'Booking Inquiry', bgColor: Color(0xFFEFF6FF), textColor: Color(0xFF1D4ED8)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Urgency', style: TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
                                  SizedBox(height: 6),
                                  _Badge(label: 'High', bgColor: Color(0xFFFFF7ED), textColor: Color(0xFFC2410C)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // --- AI-Generated Summary ---
                  const Text(
                    'AI-Generated Summary',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFDBEAFE)),
                    ),
                    child: const Text(
                      'Caller wanted to ask about next-day appointment availability and pricing. AI responded with standard pricing and offered to book a slot.',
                      style: TextStyle(
                        color: Color(0xFF374151),
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // --- Key Points ---
                  const Text(
                    'Key Points',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _BulletText('Interested in next-day service'),
                  const SizedBox(height: 8),
                  _BulletText('Asked for pricing clarification'),
                  const SizedBox(height: 8),
                  _BulletText('Needs follow-up confirmation'),
                  const SizedBox(height: 24),

                  // --- To-Do Items ---
                  const Text(
                    'To-Do Items (Auto-generated)',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF374151),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const _TodoItem(text: 'Follow up with pricing details'),
                  const SizedBox(height: 8),
                  const _TodoItem(text: 'Offer alternate appointment slot'),
                  const SizedBox(height: 8),
                  const _TodoItem(text: 'Add to CRM as a new lead'),
                  const SizedBox(height: 24),

                  // --- Actions ---
                  const Text(
                    'Actions',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF374151),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: [
                      _ActionButton(
                        icon: Icons.call_outlined,
                        label: 'Call Back',
                        bgColor: const Color(0xFF2563EB),
                        textColor: Colors.white,
                        width: double.infinity,
                      ),
                      _ActionButton(
                        icon:Icons.chat_bubble_outline,
                        label: 'Message',
                        bgColor: const Color(0xFF16A34A),
                        textColor: Colors.white,
                        width: double.infinity,
                      ),
                      _ActionButton(
                        icon: Icons.calendar_today_outlined,
                        label: 'Book Appointment',
                        bgColor: const Color(0xFF9333EA),
                        textColor: Colors.white,
                        width: double.infinity,
                      ),
                      _ActionButton(
                        icon: Icons.star,
                        label: 'Remove from Leads',
                        bgColor: const Color(0xFFFEF3C7),
                        textColor: const Color(0xFF92400E),
                        width: double.infinity,
                      ),
                      _ActionButton(
                        icon: Icons.description_outlined,
                        label: 'Add Notes',
                        bgColor: const Color(0xFFF3F4F6),
                        textColor: const Color(0xFF374151),
                        width: double.infinity,
                      ),
                      _ActionButton(
                        icon: Icons.block,
                        label: 'Block Number',
                        bgColor: const Color(0xFFFEE2E2),
                        textColor: const Color(0xFFB91C1C),
                        width: double.infinity,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Footer Action
            const Divider(height: 1, color: Color(0xFFE5E7EB)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: const Text('Close', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoKV extends StatelessWidget {
  final String keyString;
  final String valueString;
  const _InfoKV(this.keyString, this.valueString);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(keyString, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
        const SizedBox(height: 4),
        Text(valueString, style: const TextStyle(color: Color(0xFF111827), fontSize: 15)),
      ],
    );
  }
}

class _BulletText extends StatelessWidget {
  final String text;
  const _BulletText(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 6, right: 8),
          child: Icon(Icons.circle, size: 6, color: Color(0xFF3B82F6)),
        ),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Color(0xFF374151), fontSize: 14, height: 1.5),
          ),
        ),
      ],
    );
  }
}

class _TodoItem extends StatelessWidget {
  final String text;
  const _TodoItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: const Color(0xFF4B5563),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Color(0xFF374151), fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color bgColor;
  final Color textColor;
  final double? width;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.bgColor,
    required this.textColor,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    // Determine dynamic width (approx 50% for 2-column layout if wide enough, else full width)
    return LayoutBuilder(
      builder: (context, constraints) {
        final double btnWidth = constraints.maxWidth > 400 ? (constraints.maxWidth - 12) / 2 : constraints.maxWidth;
        return SizedBox(
          width: btnWidth,
          child: ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: bgColor,
              foregroundColor: textColor,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            icon: Icon(icon, size: 18),
            label: Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          ),
        );
      },
    );
  }
}
