import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  // Dummy student data - feel free to replace with real values.
  static const String studentName = 'Mike Rack';
  static const String studentId = 'STU-2025-0042';
  static const String department = 'Computer Science & Engineering';

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _startLoading();
  }

  // Simulates a network/data fetch delay of ~2.5 seconds before
  // showing the actual profile card.
  Future<void> _startLoading() async {
    await Future.delayed(const Duration(milliseconds: 2500));
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // ---- Custom Dialog ----
  void _showDetailsDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.school, color: Colors.blue, size: 22.sp),
                    SizedBox(width: 8.w),
                    Text(
                      'Student Details',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                _buildDetailRow(Icons.person, 'Name', studentName),
                SizedBox(height: 10.h),
                _buildDetailRow(Icons.badge, 'ID', studentId,),
                SizedBox(height: 10.h),
                _buildDetailRow(Icons.apartment, 'Dept', department),
                SizedBox(height: 20.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.of(dialogContext).pop(),
                    child: Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 13.5.sp,
                        color: Colors.blue[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16.sp, color: Colors.blue[600]),
        SizedBox(width: 8.w),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 14.sp, color: Colors.black87),
              children: [
                TextSpan(
                  text: '$label: ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: value),
              ],
            ),
          ),
        ),
      ],
    );
  }

  
  void _showMarkPresentSnackBar(BuildContext context) {
    final snackBar = SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xFF1B1B1B),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.r),
      ),
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      duration: const Duration(seconds: 2),
      content: Row(
        children: [
          Expanded(
            child: Text(
              '$studentName marked as Present',
              style: TextStyle(fontSize: 13.5.sp, color: Colors.white),
            ),
          ),
          SizedBox(width: 6.w),
          Icon(Icons.check_circle, color: Colors.greenAccent, size: 18.sp),
        ],
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Student Profile',
          style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600, color: Colors.white),
        ),
        backgroundColor: Colors.blue[800],
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: _isLoading ? _buildShimmerCard() : _buildProfileCard(context),
      ),
    );
  }


  Widget _buildShimmerCard() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: 320.w,
        height: 360.h,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    return Container(
      width: 320.w,
      padding: EdgeInsets.symmetric(vertical: 28.h, horizontal: 20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Avatar with "New" badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 42.r,
                backgroundColor: Colors.indigo[100],
                child: Icon(
                  Icons.person,
                  size: 42.sp,
                  color: Colors.blue[500],
                ),
              ),
              Positioned(
                top: -4.h,
                right: -6.w,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 7.w,
                    vertical: 3.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  child: Text(
                    'New',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),

          // Student Name
          Text(
            studentName,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.blue[900],
            ),
          ),
          SizedBox(height: 4.h),

          // Student ID
          Text(
            'ID: $studentId',
            style: TextStyle(fontSize: 13.sp, color: Colors.grey[700]),
          ),
          SizedBox(height: 2.h),

          // Department
          Text(
            department,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5.sp, color: Colors.grey[500]),
          ),
          SizedBox(height: 20.h),

          // View Details button
          SizedBox(
            width: double.infinity,
            height: 40.h,
            child: ElevatedButton.icon(
              onPressed: () => _showDetailsDialog(context),
              icon: Icon(Icons.info_outline, size: 16.sp),
              label: Text(
                'View Details',
                style: TextStyle(fontSize: 13.5.sp, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[800],
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                elevation: 0,
              ),
            ),
          ),
          SizedBox(height: 10.h),

          // Mark Present button
          SizedBox(
            width: double.infinity,
            height: 40.h,
            child: OutlinedButton.icon(
              onPressed: () => _showMarkPresentSnackBar(context),
              icon: Icon(Icons.check_circle_outline,
                  size: 16.sp, color: Colors.green[800]),
              label: Text(
                'Mark Present',
                style: TextStyle(
                  fontSize: 13.5.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.green[800],
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.green[600]!),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
