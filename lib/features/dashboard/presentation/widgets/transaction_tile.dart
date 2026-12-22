import 'package:material_ui/material_ui.dart';
import 'package:flutter_cloud_lab/core/utils/currency_formatter.dart';
import 'package:flutter_cloud_lab/core/utils/date_formatter.dart';
import 'package:flutter_cloud_lab/features/dashboard/domain/entities/lab_transaction.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction});

  final LabTransaction transaction;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final amountColor = transaction.isIncome
        ? const Color(0xFF15803D)
        : colorScheme.onSurface;

    return Card(
      key: Key('transaction-${transaction.id}'),
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: colorScheme.secondaryContainer,
          child: Icon(
            _iconFor(transaction.category),
            color: colorScheme.onSecondaryContainer,
          ),
        ),
        title: Text(
          transaction.title,
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${transaction.category} · ${formatShortDate(transaction.occurredAt)}',
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              formatUsd(transaction.signedAmount, signed: true),
              style: textTheme.titleSmall?.copyWith(
                color: amountColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (transaction.isPending)
              Text(
                'Pending',
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.tertiary,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      ),
    );
  }

  IconData _iconFor(String category) {
    switch (category) {
      case 'Funding':
        return Icons.savings_outlined;
      case 'Infrastructure':
        return Icons.cloud_outlined;
      case 'Tools':
        return Icons.build_outlined;
      case 'Testing':
        return Icons.science_outlined;
      case 'Events':
        return Icons.event_outlined;
      case 'Monitoring':
        return Icons.monitor_heart_outlined;
      default:
        return Icons.receipt_long_outlined;
    }
  }
}
