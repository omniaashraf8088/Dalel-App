import 'package:flutter/material.dart';

showScaffoldSnackBar(BuildContext context,{String? snackBarText}){
            ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(snackBarText!))
            );
            }
