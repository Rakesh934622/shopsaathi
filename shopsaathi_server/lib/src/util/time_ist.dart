/// IST (UTC+05:30) helpers for daily closing, price effective dates, and promise badges.
class TimeIst {
  const TimeIst._();

  static const Duration istOffset = Duration(hours: 5, minutes: 30);

  static DateTime nowIst([DateTime? utcNow]) {
    final utc = (utcNow ?? DateTime.now()).toUtc();
    return utc.add(istOffset);
  }

  static DateTime startOfDayIst([DateTime? utcNow]) {
    final ist = nowIst(utcNow);
    return DateTime.utc(ist.year, ist.month, ist.day).subtract(istOffset);
  }

  static DateTime endOfDayIst([DateTime? utcNow]) {
    return startOfDayIst(utcNow).add(const Duration(days: 1));
  }

  static DateTime tomorrowIst([DateTime? utcNow]) {
    final ist = nowIst(utcNow);
    return DateTime.utc(ist.year, ist.month, ist.day).add(const Duration(days: 1));
  }

  static String promiseBadgeLabel(DateTime promisedDate, {DateTime? nowUtc}) {
    final istNow = nowIst(nowUtc);
    final today = DateTime.utc(istNow.year, istNow.month, istNow.day);
    final target = DateTime.utc(promisedDate.year, promisedDate.month, promisedDate.day);
    final diff = target.difference(today).inDays;
    if (diff == 0) return 'Promised: Today';
    if (diff == 1) return 'Promised: Tomorrow';
    if (diff > 1) return 'Promised: ${target.day}/${target.month}';
    return 'Promised: Overdue';
  }
}
