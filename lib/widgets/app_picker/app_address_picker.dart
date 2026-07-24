import 'package:flutter/material.dart';
import 'app_wheel_picker.dart';

/// 3-Column Cascading Address Picker (Province -> City -> District).
class AppAddressPicker extends StatefulWidget {
  final Function(String province, String city, String district)? onAddressChanged;

  const AppAddressPicker({
    super.key,
    this.onAddressChanged,
  });

  @override
  State<AppAddressPicker> createState() => _AppAddressPickerState();
}

class _AppAddressPickerState extends State<AppAddressPicker> {
  static const Map<String, Map<String, List<String>>> _addressData = {
    '广东省': {
      '深圳市': ['南山区', '福田区', '宝安区', '龙岗区', '罗湖区'],
      '广州市': ['天河区', '越秀区', '海珠区', '番禺区', '白云区'],
      '珠海市': ['香洲区', '斗门区', '金湾区'],
    },
    '北京市': {
      '北京市': ['朝阳区', '海淀区', '东城区', '西城区', '丰台区'],
    },
    '上海市': {
      '上海市': ['浦东新区', '静安区', '徐汇区', '黄浦区', '长宁区'],
    },
    '浙江省': {
      '杭州市': ['西湖区', '上城区', '滨江区', '余杭区'],
      '宁波市': ['海曙区', '江北区', '镇海区'],
    },
  };

  int _provinceIndex = 0;
  int _cityIndex = 0;
  int _districtIndex = 0;

  List<String> get _provinces => _addressData.keys.toList();

  List<String> get _cities {
    final currentProv = _provinces[_provinceIndex.clamp(0, _provinces.length - 1)];
    return _addressData[currentProv]?.keys.toList() ?? [];
  }

  List<String> get _districts {
    final currentProv = _provinces[_provinceIndex.clamp(0, _provinces.length - 1)];
    final cities = _addressData[currentProv];
    if (cities == null || cities.isEmpty) return [];
    final currentCity = _cities[_cityIndex.clamp(0, _cities.length - 1)];
    return cities[currentCity] ?? [];
  }

  void _notifyChange() {
    final prov = _provinces[_provinceIndex];
    final city = _cities.isEmpty ? '' : _cities[_cityIndex.clamp(0, _cities.length - 1)];
    final dist = _districts.isEmpty ? '' : _districts[_districtIndex.clamp(0, _districts.length - 1)];
    widget.onAddressChanged?.call(prov, city, dist);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Province Wheel
        Expanded(
          child: AppWheelPicker(
            items: _provinces,
            selectedIndex: _provinceIndex,
            width: double.infinity,
            onSelectedItemChanged: (index) {
              setState(() {
                _provinceIndex = index;
                _cityIndex = 0;
                _districtIndex = 0;
              });
              _notifyChange();
            },
          ),
        ),
        const SizedBox(width: 4.0),

        // City Wheel
        Expanded(
          child: AppWheelPicker(
            items: _cities,
            selectedIndex: _cityIndex,
            width: double.infinity,
            onSelectedItemChanged: (index) {
              setState(() {
                _cityIndex = index;
                _districtIndex = 0;
              });
              _notifyChange();
            },
          ),
        ),
        const SizedBox(width: 4.0),

        // District Wheel
        Expanded(
          child: AppWheelPicker(
            items: _districts,
            selectedIndex: _districtIndex,
            width: double.infinity,
            onSelectedItemChanged: (index) {
              setState(() {
                _districtIndex = index;
              });
              _notifyChange();
            },
          ),
        ),
      ],
    );
  }
}
