import 'package:flutter/material.dart';

class ProfileAndLocation extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        // Profile Image
        CircleAvatar(
          radius: 24,
          backgroundImage: AssetImage('assets/profile_pic.png'),
          onBackgroundImageError: (exception, stackTrace) => {
          },
        ),
        SizedBox(width: 12),

        Flexible(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                'Ahmad Haikal',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Colors.black, // Use your primary text color
                ),
                overflow: TextOverflow.ellipsis,
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(
                    Icons.location_on,
                    size: 12,
                    color: Colors.grey,
                  ),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      'Alamat Rumah',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}