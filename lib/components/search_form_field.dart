
import 'package:common_app/constants/app_common_style.dart';
import 'package:common_app/generated/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchFormField extends StatelessWidget {
  const SearchFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        child: TextFormField(
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xff414141),
          ),
          controller: TextEditingController(),
          decoration: InputDecoration(
            fillColor: Color(0xffF7FCF5),
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(62),
              borderSide: const BorderSide(
                color: Color(0xffE7E7E7),
              ),
            ),
            hintStyle: AppCommonStyle.textStatus,
            hintText: 'Tìm kiếm cuộc trò chuyện...',
            prefixIcon: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
              child: SvgPicture.asset(
                Assets.icons.icSearch.path,
                package: 'common_app',
                height: 20,
                width: 20,
                colorFilter:
                    ColorFilter.mode(Color(0xff414141), BlendMode.srcIn),
              ),
            ),
            suffixIcon: Icon(
              Icons.mic,
              color: Color(
                0xff414141,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(62),
              borderSide: const BorderSide(
                color: Color(0xffE7E7E7),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(62),
              borderSide: const BorderSide(
                color: Color(0xffE7E7E7),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
