import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final VoidCallback? leadingOnTap;

  const CustomAppBar({super.key, this.title, this.leadingOnTap, this.actions});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      titleSpacing: 0,
      automaticallyImplyLeading: false,
      centerTitle: false,
      leading: leadingOnTap != null
          ? GestureDetector(
              onTap: leadingOnTap,
              child: const Padding(
                padding: EdgeInsetsDirectional.only(
                  top: 10,
                  bottom: 10,
                  start: 20,
                ),
                child: Icon(Icons.arrow_back_ios),
              ),
            )
          : null,
      title: title != null
          ? Padding(
              padding: EdgeInsetsDirectional.only(
                start: leadingOnTap != null ? 10 : 20,
              ),
              child: Text(
                title!,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            )
          : null,
      actions: actions,
    );
  }
}
