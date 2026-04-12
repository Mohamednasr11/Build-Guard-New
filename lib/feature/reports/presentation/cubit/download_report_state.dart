abstract class DownloadReportState {}

class DownloadReportInitial extends DownloadReportState {}
class DownloadReportLoading extends DownloadReportState {}
class DownloadReportSuccess extends DownloadReportState {
  final String filePath;
  DownloadReportSuccess(this.filePath);
}
class DownloadReportFailure extends DownloadReportState {
  final String message;
  DownloadReportFailure(this.message);
}