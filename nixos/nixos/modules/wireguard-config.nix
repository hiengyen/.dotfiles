  # Enable Wireguard
  # enable NAT
  # networking.nat.enable = true;
  # networking.nat.externalInterface = "enp0s20f0u1";
  # networking.nat.internalInterfaces = [ "wg0" ];
  # networking.wireguard.interfaces = {
  #   # "wg0" is the network interface name. You can name the interface arbitrarily.
  #   wg0 = {
  #     # Determines the IP address and subnet of the server's end of the tunnel interface.
  #     ips = [ "10.0.0.1/24" ];
  #
  #     # The port that WireGuard listens to. Must be accessible by the client.
  #     listenPort = 51820;
  #
  #     # This allows the wireguard server to route your traffic to the internet and hence be like a VPN
  #     # For this to work you have to set the dnsserver IP of your router (or dnsserver of choice) in your clients
  #     postSetup = ''
  #       ${pkgs.iptables}/bin/iptables -t nat -A POSTROUTING -s 10.0.0.0/24 -o enp0s20f0u1 -j MASQUERADE
  #     '';
  #     # This undoes the above command
  #     postShutdown = ''
  #       ${pkgs.iptables}/bin/iptables -t nat -D POSTROUTING -s 10.0.0.0/24 -o enp0s20f0u1 -j MASQUERADE
  #     '';
  #
  #     # Path to the private key file.
  #     #
  #     # Note: The private key can also be included inline via the privateKey option,
  #     # but this makes the private key world-readable; thus, using privateKeyFile is
  #     # recommended.
  #     privateKeyFile = "/etc/wireguard/server_private.key";
  #
  #     peers = [
  #       # List of allowed peers.
  #       { # Feel free to give a meaningful name
  #         # Public key of the peer (not a file path).
  #         publicKey = "yd1YcjVF/25CxQshRAIy13hv0CUtyRP5xLOlilzlD0o=";
  #         # List of IPs assigned to this peer within the tunnel subnet. Used to configure routing.
  #         allowedIPs = [ "10.0.0.2/32" ];
  #       }
  #       # { # John Doe
  #       #   publicKey = "{john doe's public key}";
  #       #   allowedIPs = [ "10.100.0.3/32" ];
  #       # }
  #     ];
  #   };
  # };
  # Like LittleSnitch on MacOS
  # services.opensnitch.enable = true;
  # Open ports in the firewall.
  # networking.nameservers = [
  #   "8.8.8.8"
  #   "1.1.1.1"
  # ];
  # networking.networkmanager.insertNameservers = [
  #   "8.8.8.8"
  #   "1.1.1.1"
  # ];

