abstract class ConstantsNetwork {
  static const String login = '/login';
  static const String refreshToken = '/refresh-token';
  static const String logout = '/logout';
  static const String forgetPassword = '/forgot-password';
  static const String verifyOtp = '/verify-otp';
  static const String resetPassword = '/reset-password';
  static const String updatePassword = '/profile/change-password';
  static const String permissions = '/admin/roles/permissions';
  static const String presignedUrl = '/storage/presigned-url';
  static const String getProfile = '/profile';
  static const String changeEmail = '/profile/email/change-request';
  static const String verifyEmailChange =
      '/profile/email/verify-change-request';
  static const String getHistoryAttendance = '/hr/attendance/my';
  static const String getTodayAttendance = '/hr/attendance/today';
  static const String getAvailablePeriods = '/hr/attendance/available-periods';
  static const String listSystem = '/settings/system';
  static const String checkInOut = '/hr/attendance/logs';
  static const String requestsType = '/hr/requests/types/active';
  static const String getTeamAttendance = '/hr/employees';
  static const String requests = '/hr/requests';
  static const String myRequests = '/hr/requests/my';
  static String requestById(int id) => '/hr/requests/$id';
  static String cancelRequest(String id) => '/hr/requests/$id/cancel';
  static String teamRequests = '/hr/requests/members';
  static String submitDecision(String id) => '/hr/requests/$id/decision';
}
