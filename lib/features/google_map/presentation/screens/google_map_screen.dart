import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shop_app/core/services/services_locator.dart';
import 'package:shop_app/core/utils/common/app_color.dart';
import 'package:shop_app/core/utils/common/constant.dart';
import 'package:shop_app/features/cart/presentation/screens/cart_screen.dart';
import 'package:shop_app/features/google_map/domain/entities/place_details_google_maps.dart';
import 'package:shop_app/features/google_map/domain/entities/search_maps.dart';
import 'package:shop_app/features/google_map/presentation/component/location_helper.dart';
import 'package:shop_app/features/google_map/presentation/component/placeItem_widget.dart';
import 'package:shop_app/features/google_map/presentation/controller/google_maps_cubit.dart';
import 'package:uuid/uuid.dart';

class GoogleMapScreen extends StatefulWidget {
  const GoogleMapScreen({Key? key}) : super(key: key);

  @override
  State<GoogleMapScreen> createState() => _GoogleMapScreenState();
}

class _GoogleMapScreenState extends State<GoogleMapScreen> {
  Completer<GoogleMapController> _mapController = Completer();
  List<SearchMaps> places = [];
  static final CameraPosition myCurrentLocationCameraPosition = CameraPosition(
    bearing: 0,
    tilt: 0,
    zoom: 15,
    target: LatLng(position!.latitude, position!.longitude),
  );
  static Position? position;

  Future<void> getMyCurrentLocation() async {
    position = await LocationHelper.determineCurrentLocation().whenComplete(() {
      setState(() {});
    });
  }

  Widget buildMap() {
    return GoogleMap(
      initialCameraPosition: myCurrentLocationCameraPosition,
      mapType: MapType.normal,
      zoomControlsEnabled: false,
      markers: markers,
      myLocationButtonEnabled: false,
      myLocationEnabled: true,
      onMapCreated: (GoogleMapController controller)
      {
        _mapController.complete(controller);
        buildCurrentLocationMarkerPlaceDetails();

      },
    );
  }

  void buildCurrentLocationMarkerPlaceDetails() {
    currentLocationMarker = Marker(
      position: LatLng(position!.latitude, position!.longitude),
      markerId: MarkerId('2'),
      onTap: () {},
      infoWindow: InfoWindow(
        title: 'your current location',
      ),
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),

    );

    addMarkerToMarkersAndUpdateUi(currentLocationMarker);
  }

  Future<void> _goToMyCurrentLocation() async {
    final GoogleMapController controller = await _mapController.future;
    controller.animateCamera(
        CameraUpdate.newCameraPosition(myCurrentLocationCameraPosition));
  }

  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  Timer? _debounce;
  bool _showSuggestions = false;

  @override
  void dispose() {
    _debounce?.cancel();
    searchController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }

  void _onQueryChanged(String query, BuildContext blocContext) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.trim().isEmpty) return;
      getPlacesSuggestions(query, blocContext);
    });
  }

  /// Search box with a suggestions list under it (replaces the discontinued
  /// material_floating_search_bar package).
  Widget buildFloatingSearchBar() {
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;

    return BlocBuilder<GoogleMapsCubit, GoogleMapsState>(
      builder: (context, state) {
        return Align(
          alignment: Alignment.topCenter,
          child: Container(
            width: isPortrait ? 420.w : 500.w,
            margin: const EdgeInsets.fromLTRB(20, 70, 20, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Material(
                  elevation: 6,
                  borderRadius: BorderRadius.circular(24.r),
                  child: TextField(
                    controller: searchController,
                    focusNode: searchFocusNode,
                    style: const TextStyle(fontSize: 18),
                    onChanged: (query) {
                      setState(() => _showSuggestions = true);
                      _onQueryChanged(query, context);
                    },
                    decoration: InputDecoration(
                      hintText: 'Find a place...',
                      hintStyle: Theme.of(context).textTheme.headlineSmall,
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 16),
                      border: InputBorder.none,
                      suffixIcon:
                          Icon(Icons.place, color: AppColors.primaryColor),
                    ),
                  ),
                ),
                if (_showSuggestions)
                  Flexible(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Material(
                        color: Colors.white,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              buildSuggestionsBloc(),
                              buildSelectedPlaceLocationBloc(),
                            ],
                          ),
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

  Widget buildSuggestionsBloc() {
    return BlocBuilder<GoogleMapsCubit, GoogleMapsState>(
        builder: (context, state) {
          if (state is SearchGoogleMapsSuccessState) {
            places = (state).searchMaps;
            if (places.length != 0) {

              return buildPlacesList();
            } else {

              return Container();
            }
          } else {
            return Container();
          }
        });
  }

  Widget buildPlacesList() {
    return ListView.builder(
      itemBuilder: (context, index) {
        return BlocBuilder<GoogleMapsCubit, GoogleMapsState>(
          builder: (context, state) {
            return InkWell(
              onTap: () async {
                searchMapsPlaceSuggestion = places[index];
                searchFocusNode.unfocus();
                setState(() => _showSuggestions = false);
                getSelectedPlacedLocation(context);
              },
              child: PlaceItemWidget(
                placeSuggestion: places[index],
              ),
            );
          },
        );
      },
      itemCount: places.length,
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
    );
  }

  void getPlacesSuggestions(String query, context) {
    final sessionToken = Uuid().v4();


    BlocProvider.of<GoogleMapsCubit>(context)
        .searchInGoogleMaps(place: query, sessionToken: sessionToken);

  }

  //ToDo: these variables for getPlaceLocation
  Set<Marker> markers = Set();
  late SearchMaps searchMapsPlaceSuggestion;
  late PlaceDetailsGoogleMaps selectedPlace;
  late Marker searchPlaceMarker;
  late Marker currentLocationMarker;
  late CameraPosition goToSearchedForPlace;

  void buildCameraNewPosition() {
    goToSearchedForPlace = CameraPosition(
      bearing: 0,
      tilt: 0,
      target: LatLng(selectedPlace.lat, selectedPlace.long),
      zoom: 14,
    );
  }

  void getSelectedPlacedLocation(BuildContext context) {
    final sessionToken = Uuid().v4();
    BlocProvider.of<GoogleMapsCubit>(context).getPlaceDetails(
      placeId: searchMapsPlaceSuggestion.placeId,
      sessionToken: sessionToken,
    );
  }

  Widget buildSelectedPlaceLocationBloc() {
    return BlocListener<GoogleMapsCubit, GoogleMapsState>(
      listener: (context, state) {
        if (state is PlaceDetailsGoogleMapsSuccessState) {
          selectedPlace = (state).placeDetailsGoogleMaps;

          goToMySearchedForLocationPlaceDetails();
        }
      },
      child: Container(),
    );
  }

  Future<void> goToMySearchedForLocationPlaceDetails() async
  {
    buildCameraNewPosition();
    final GoogleMapController controller = await _mapController.future;
    controller.animateCamera(
        CameraUpdate.newCameraPosition(goToSearchedForPlace));
    buildSearchedPlaceMarker();
  }

  void buildSearchedPlaceMarker() {
    searchPlaceMarker = Marker(
      position: goToSearchedForPlace.target,
      markerId: MarkerId('1'),
      onTap: ()
      {
        navigateTo(context, CartScreen(placeDes: searchMapsPlaceSuggestion.description , openDialog: true,));
        // Navigator.of(context).toDiagnosticsNode();
      },
      infoWindow: InfoWindow(
        title: '${searchMapsPlaceSuggestion.description}',
      ),
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),

    );

    addMarkerToMarkersAndUpdateUi(searchPlaceMarker);
  }


  void addMarkerToMarkersAndUpdateUi(Marker marker) {
    setState(() {
      markers.add(marker);
    });
  }


  @override
  void initState() {
    super.initState();
    getMyCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<GoogleMapsCubit>(),
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            position != null
                ? buildMap()
                : Center(child: Container(child: CircularProgressIndicator())),
            buildFloatingSearchBar(),
          ],
        ),
        floatingActionButton: Container(
          margin: EdgeInsets.fromLTRB(0, 0, 8, 30),
          child: FloatingActionButton(
            backgroundColor: AppColors.primaryColor,
            onPressed: _goToMyCurrentLocation,
            child: Icon(Icons.place),
          ),
        ),
      ),
    );
  }
}