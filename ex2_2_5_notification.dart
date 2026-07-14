import 'dart:async';

void main() {
  var controller = StreamController<String>();

  controller.stream.listen(
    (message) {
      print("Notification: $message");
    },
    onDone: () {
      print("Stream closed");
    },
  );

  controller.add("New message");
  controller.add("New friend request");
  controller.add("Update completed");
  controller.close();
}
