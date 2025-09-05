import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/strings.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/provider/expanded_provider.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

class MapWidget extends StatefulWidget {
  const MapWidget({super.key});

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  final LatLng _center = LatLng(51.5331, 46.0342);

  @override
  Widget build(BuildContext context) {
    bool isExpanded = Provider.of<ExpandedProvider>(context, listen: true).getMap();

    return Container(
      decoration: BoxDecoration(
        color: AppColor.secondaryTextColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppStrings.map, style: Styles.headline620),
                IconButton(
                  icon: Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: 24,
                    color: AppColor.mainColor,
                  ),
                  onPressed: () {
                    Provider.of<ExpandedProvider>(context, listen: false).explainMap();
                  },
                ),
              ],
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            constraints: BoxConstraints(
              maxHeight: isExpanded ? 300 : 0,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: FlutterMap(
                options: MapOptions(
                  initialCenter: _center,
                ),
                children: [
                  TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.flutter_map_example',
                  ),
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: _center,
                        width: 40,
                        height: 40,
                        child:  const Icon(Icons.location_pin, color: Colors.red, size: 40),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
