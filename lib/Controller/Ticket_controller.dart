import 'package:get/get.dart';
import 'package:myapp/DB/DBHelper.dart';

class TicketController extends GetxController {
  var selectedTime = ''.obs;              
  var selectedSeats = <String>[].obs;     
  var bookedSeats = <String>[].obs;       

  final seats = List.generate(40, (index) => '${index + 1}'); 
  String currentMovie = '';               

  Future<void> loadBookedSeats(String movie, String time) async {
    currentMovie = movie;
    selectedTime.value = time;
    selectedSeats.clear();
    bookedSeats.assignAll(await DBHelper.getBookedSeats(movie, time));
  }

  bool isSeatBooked(String seat) => bookedSeats.contains(seat);

  // Toggle seat selection
  void toggleSeat(String seat) {
    if (isSeatBooked(seat)) return; // Cannot select already booked seat
    if (selectedSeats.contains(seat)) {
      selectedSeats.remove(seat);
    } else {
      selectedSeats.add(seat);
    }
  }

  Future<List<String>> confirmBooking() async {
  print("Saving seats: $selectedSeats"); 
  if (currentMovie.isEmpty || selectedTime.value.isEmpty || selectedSeats.isEmpty) {
    print('Error: movie, time, or seats not selected');
    return [];
  }

  final booked = List<String>.from(selectedSeats); // copy current selection

  for (var seat in booked) {
    await DBHelper.insertSeat(currentMovie, selectedTime.value, seat);
  }

  bookedSeats.addAll(booked);  
  selectedSeats.clear();    

  return booked;
}

}
