import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../models/book.dart';
import '../models/loan.dart';
import '../models/loan_form_validators.dart';
import '../models/loan_submission_result.dart';
import '../state/library_store.dart';
import '../theme/app_spacing.dart';
import '../theme/app_strings.dart';
import '../utils/text_sanitizer.dart';
import '../widgets/book_cover.dart';

class LoanFormScreen extends StatefulWidget {
  const LoanFormScreen({required this.book, super.key});

  final Book book;

  @override
  State<LoanFormScreen> createState() => _LoanFormScreenState();
}

class _LoanFormScreenState extends State<LoanFormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String _borrowerName = '';
  String _studentId = '';
  int? _durationDays;
  bool _isSubmitting = false;

  Future<void> _submit() async {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;
    form.save();
    final now = DateTime.now();
    final loan = Loan(
      id: 'loan-${now.microsecondsSinceEpoch}',
      book: widget.book,
      borrowerName: sanitizePlainText(_borrowerName),
      studentId: sanitizePlainText(_studentId),
      durationDays: _durationDays!,
      borrowedAt: now,
      dueAt: now.add(Duration(days: _durationDays!)),
    );

    setState(() => _isSubmitting = true);
    final result = await LibraryStore.of(context).submitLoan(loan);
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    await _showConfirmation(result, loan);
  }

  Future<void> _showConfirmation(LoanSubmissionResult result, Loan loan) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.task_alt_rounded, size: 34),
        title: const Text(AppStrings.confirmationTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              loan.book.title,
              style: Theme.of(dialogContext).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              AppStrings.dueDate(_formatDate(loan.dueAt)),
              style: Theme.of(dialogContext).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              result.cloudSaved
                  ? AppStrings.cloudLoanMessage
                  : AppStrings.localLoanMessage,
              style: Theme.of(dialogContext).textTheme.bodyMedium,
            ),
          ],
        ),
        actions: <Widget>[
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text(AppStrings.finish),
          ),
        ],
      ),
    );
    if (mounted) Navigator.of(context).pop(true);
  }

  String _formatDate(DateTime value) =>
      '${value.day.toString().padLeft(2, '0')}-${value.month.toString().padLeft(2, '0')}-${value.year}';

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text(AppStrings.borrowForm)),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppSpacing.maxContentWidth,
          ),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: <Widget>[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Row(
                      children: <Widget>[
                        BookCover(book: widget.book, width: 62, height: 88),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                widget.book.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                widget.book.author,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  AppStrings.borrowerData,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: AppStrings.fullName,
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  inputFormatters: const <TextInputFormatter>[
                    EmojiStripTextInputFormatter(),
                  ],
                  validator: LoanFormValidators.validateName,
                  onSaved: (value) => _borrowerName = value?.trim() ?? '',
                ),
                const SizedBox(height: AppSpacing.md),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: AppStrings.studentId,
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly,
                    const EmojiStripTextInputFormatter(),
                  ],
                  validator: LoanFormValidators.validateStudentId,
                  onSaved: (value) => _studentId = value?.trim() ?? '',
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<int>(
                  initialValue: _durationDays,
                  decoration: const InputDecoration(
                    labelText: AppStrings.duration,
                    prefixIcon: Icon(Icons.calendar_month_outlined),
                  ),
                  items: const <DropdownMenuItem<int>>[
                    DropdownMenuItem(
                      value: 7,
                      child: Text(AppStrings.sevenDays),
                    ),
                    DropdownMenuItem(
                      value: 14,
                      child: Text(AppStrings.fourteenDays),
                    ),
                    DropdownMenuItem(
                      value: 21,
                      child: Text(AppStrings.twentyOneDays),
                    ),
                  ],
                  onChanged: (value) => setState(() => _durationDays = value),
                  validator: LoanFormValidators.validateDuration,
                  onSaved: (value) => _durationDays = value,
                ),
                const SizedBox(height: AppSpacing.xl),
                SizedBox(
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: _isSubmitting ? null : _submit,
                    icon: _isSubmitting
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.send_rounded),
                    label: Text(
                      _isSubmitting
                          ? AppStrings.submittingLoan
                          : AppStrings.submitBorrow,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
