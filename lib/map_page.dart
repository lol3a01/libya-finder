import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';

class OpenstreetmapScreen extends StatefulWidget {
  const OpenstreetmapScreen({super.key});

  @override
  State<OpenstreetmapScreen> createState() => _OpenstreetmapScreenState();
}

class _OpenstreetmapScreenState extends State<OpenstreetmapScreen> {
  final MapController _mapController = MapController(); 
  final Location _location = Location();
  final TextEditingController _locationController = TextEditingController();
  bool isLoading = true;
  LatLng ? _currentLocation;
  LatLng ? _destination;
  List<LatLng> _rout = [];

  @override
  void initState(){
    super.initState();
    _initializeLocation();
  }

Future <void> _initializeLocation() async{
  // 1. فحص الصلاحيات أولاً
  if (!await _checktheReqestPermissions()) {
    // إذا فشلت الصلاحيات، اخرج من وضع التحميل
    setState(() {
      isLoading = false;
    });
    return ;
  }

  // 2. محاولة الحصول على آخر موقع معروف (لتقليل التأخير)
  try {
    LocationData locationData = await _location.getLocation();
    if (locationData.latitude != null && locationData.longitude != null) {
      setState(() {
        _currentLocation = LatLng(locationData.latitude!, locationData.longitude!);
        isLoading = false; // <-- هنا نحول إلى False بعد الحصول على أول موقع
      });
    } else {
       // إذا فشل الحصول على موقع، اخرج من وضع التحميل وأظهر خطأ
      setState(() {
        isLoading = false;
      });
      errorMessage('Failed to get initial location data.');
    }
  } catch (e) {
    // التعامل مع أي خطأ في محاولة الحصول على الموقع
    setState(() {
      isLoading = false;
    });
    errorMessage('Error getting location: $e');
  }

  // 3. ابدأ بالاستماع للتحديثات المستقبلية (الآن بعد أن تم عرض الخريطة)
  _location.onLocationChanged.listen(
    (LocationData locationData){
      if(locationData.latitude != null && locationData.longitude != null){
        setState(() {
          _currentLocation = LatLng(locationData.latitude!, locationData.longitude!);
          // لا حاجة لتغيير isLoading هنا مرة أخرى
        });
      }
    }
  );
}

Future <void> _fetchCoordinatesPoint(String location) async {
   final url = Uri.parse
   ('https://nominatim.openstreetmap.org/search?q=$location&format=json&limit=1');
   final response = await http.get(url);

   if(response.statusCode == 200){
    final data = json.decode(response.body);
    if(data.isNotEmpty){

      final lat = double.parse(data[0]['lat']);
      final lon = double.parse(data[0]['lon']);

      setState(() {
        _destination = LatLng(lat, lon);
      });

      await fetchRoute();
    } else{
      errorMessage('Location not Found, Please try another search.');
    }
   } else{
    errorMessage('Failed to fetch location, Try again later');
   }
}

Future <void> fetchRoute() async {
  if(_currentLocation == null || _destination == null) return;
  final url = Uri.parse("http://router.project-osrm.org/route/v1/driving/"
  '${_currentLocation!.longitude},${_currentLocation!.latitude};'
  '${_destination!.longitude},${_destination!.latitude}?overview=full&geometries=polyline',
  );
  final response = await http.get(url);

  if(response.statusCode == 200){
    final data = json.decode(response.body);
    final geometry = data['routes'][0]['geometry'];
    _decodePolyline(
      geometry);
  }else{
    errorMessage('Failed to fetch route, Try again Later.');
  }
}

Future <void> _decodePolyline(String encodedPolyline) async {
  PolylinePoints polylinePoints = PolylinePoints();
  List<PointLatLng> decodedPoints =
  polylinePoints.decodePolyline(encodedPolyline);

  setState(() {
    _rout = decodedPoints
    .map((point) => LatLng(point.latitude, point.longitude))
    .toList();
  });
}

Future <bool> _checktheReqestPermissions() async {
  bool serviceEnabled = await _location.serviceEnabled();
  if(!serviceEnabled){
    serviceEnabled = await _location.requestService();
    if(!serviceEnabled) return false;
  }
  PermissionStatus permissionGranted = await _location.hasPermission();
    if(permissionGranted == PermissionStatus.denied){
      permissionGranted = await _location.requestPermission();
      if(permissionGranted != PermissionStatus.granted) return false;
    }
    return true;
}

Future <void> _userCurrentLocation() async{
  if(_currentLocation != null ){
    _mapController.move(_currentLocation!, 15);
  }else{
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Current Location not available.'),
      ),
    );
  }
}

void errorMessage (String message){
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 4, 134, 4),
        title: const Text(
          'Libya Finder',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            ),
            ),
            centerTitle: true,
      ),
      
      body: Stack(
        children: [
          isLoading
           ? const Center(
            child: CircularProgressIndicator(), 
            )
          : FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _currentLocation ?? const LatLng(0, 0),
              initialZoom: 2,
              minZoom: 0,
              maxZoom: 18,
            ),
            children: [
              TileLayer( 
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              ),
              
              CurrentLocationLayer(
                style: LocationMarkerStyle(
                  marker: const DefaultLocationMarker(
                    child: Icon(
                      Icons.location_pin, 
                      color: Color.fromARGB(255, 4, 134, 4),
                    ),
                  ),
                  markerSize: const Size(35,35),
                  markerDirection: MarkerDirection.heading,
                ),
              ),
              if(_destination!=null)
              MarkerLayer(markers: [Marker(
                point: _destination!,
                width: 50,
                height: 50,
                child:Icon(Icons.location_pin,
                size: 40,
                color: Colors.red,
                ),
                ),
                ],
                ),
                if(_currentLocation != null && _destination != null && _rout.isNotEmpty)
                PolylineLayer(
                  polylines:[
                    Polyline(
                      points: _rout,
                      strokeWidth: 5,
                      color: Colors.red
                      ),
                  ]
                  ),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            left: 0,
            child: Padding(padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(child: TextField(
                  controller: _locationController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: 'Enter A Location',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: 
                        const EdgeInsets.symmetric(horizontal: 20),
                  ),
                ),
                ),
                IconButton(
                  style: IconButton.styleFrom(backgroundColor: Colors.white),
                  onPressed: () {
                    final location = _locationController.text.trim();
                    if(location.isNotEmpty){
                      _fetchCoordinatesPoint(
                           location);
                    }
                },
                icon: const Icon(Icons.search),
                ),
              ],
            ),
            ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _userCurrentLocation,
        backgroundColor: Color.fromARGB(255, 4, 134, 4),
        child: Icon(
          Icons.my_location,
          color: Colors.white,
          ),
      ),
    );
  }
}