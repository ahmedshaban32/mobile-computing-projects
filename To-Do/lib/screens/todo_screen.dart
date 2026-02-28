import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_constants.dart';
import '../models/goal_model.dart';
import '../widgets/goal_item.dart';
import '../widgets/goal_input_row.dart';

import '../widgets/empty_state.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  // ── State 1: text in the input field ─────────────────────
  String _inputText = '';

  // ── State 2: list of goals ────────────────────────────────
  List<Goal> _goals = [];

  // ── Bottom nav state ──────────────────────────────────────
  int _currentNavIndex = 0;

  final TextEditingController _textController = TextEditingController();

  // ── Getters ───────────────────────────────────────────────
  int get _pendingCount => _goals.where((g) => !g.isCompleted).length;

  // ── Event Handler: Add Goal ───────────────────────────────
  void _addGoal() {
    if (_inputText.trim().isEmpty) return;

    setState(() {
      _goals.add(Goal(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _inputText.trim(),
      ));
      _inputText = '';
      _textController.clear();
    });

    // Dismiss keyboard
    FocusScope.of(context).unfocus();
  }

  void _toggleGoal(int index) {
    setState(() {
      _goals[index].isCompleted = !_goals[index].isCompleted;
    });
  }

  void _removeGoal(int index) {
    final removed = _goals[index];
    setState(() => _goals.removeAt(index));

    // Snackbar undo
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Removed "${removed.title}"',
            style: GoogleFonts.poppins(fontSize: 13)),
        backgroundColor: AppColors.primaryDark,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        action: SnackBarAction(
          label: 'UNDO',
          textColor: AppColors.accent,
          onPressed: () {
            setState(() => _goals.insert(index, removed));
          },
        ),
      ),
    );
  }

  void _clearAll() {
    if (_goals.isEmpty) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Clear All Goals',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        content: Text('Are you sure you want to remove all goals?',
            style: GoogleFonts.poppins(
                fontSize: 14, color: AppColors.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: GoogleFonts.poppins(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => _goals.clear());
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: Text('Clear All',
                style: GoogleFonts.poppins(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top App Bar ──────────────────────────────────
            _buildAppBar(),

            // ── Scrollable Content ───────────────────────────
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Input + Button
                    GoalInputRow(
                      controller: _textController,
                      onChanged: (v) => setState(() => _inputText = v),
                      onAdd: _addGoal,
                    ),

                    const SizedBox(height: 8),

                    // Section header
                    if (_goals.isNotEmpty) _buildSectionHeader(),

                    // Goals List
                    _goals.isEmpty
                        ? const SizedBox(
                            height: 300,
                            child: EmptyState(),
                          )
                        : _buildGoalsList(),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Sub-Widgets ────────────────────────────────────────────

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          // Hamburger menu
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 6,
                    offset: const Offset(0, 2))
              ],
            ),
            child: Icon(Icons.menu_rounded,
                color: AppColors.textPrimary, size: 22),
          ),

          // Title
          Expanded(
            child: Text(
              AppStrings.appTitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),

          // Avatar
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryLight,
            ),
            child: Icon(Icons.person_outline_rounded,
                color: AppColors.primary, size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Row(
        children: [
          Text(
            AppStrings.todayTasks,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(width: 10),
          // Pending badge
          if (_pendingCount > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.badgeBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$_pendingCount ${AppStrings.pending}',
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
            ),
          const Spacer(),
          // Clear All
          GestureDetector(
            onTap: _clearAll,
            child: Text(
              AppStrings.clearAll,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalsList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _goals.length,
      itemBuilder: (context, index) {
        return GoalItem(
          goal: _goals[index],
          onToggle: () => _toggleGoal(index),
          onDelete: () => _removeGoal(index),
        );
      },
    );
  }
}
