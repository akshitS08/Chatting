import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  late IO.Socket socket;

  Function(String name)? onUserJoined;
  Function(String name)? onUserLeft;
  Function(String name, String message)? onMessageReceived;

  void connect() {
    socket = IO.io(
      "http://192.168.1.9:8000",
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .build(),
    );

    socket.connect();

    socket.onConnect((_) {
      print("✓ Connected to Node.js server");
    });

    // ✔ FIXED EVENT NAME
    socket.on("user-joined", (name) {
      print("User joined event received: $name");
      if (onUserJoined != null) onUserJoined!(name);
    });

    socket.on("receive", (data) {
      if (onMessageReceived != null) {
        onMessageReceived!(data['name'], data['message']);
      }
    });

    socket.on("left", (name) {
      if (onUserLeft != null) onUserLeft!(name);
    });
  }

  void joinChat(String name) {
    // correct emit
    socket.emit("new-users-joined", name);
  }

  void send(String message) {
    socket.emit("send", message);
  }
}
