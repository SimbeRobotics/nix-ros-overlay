
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, cv-bridge, image-transport, libogg, libtheora, opencv, pkg-config, pluginlib, rclcpp, rcutils, rosidl-default-generators, rosidl-default-runtime, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-theora-image-transport";
  version = "6.2.6-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/image_transport_plugins-release/archive/release/lyrical/theora_image_transport/6.2.6-1.tar.gz";
    name = "6.2.6-1.tar.gz";
    sha256 = "d22f0df14f3fe94612be3eca82173cff54b2b7524ecc57f59064edcd0b2debdc";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake cv-bridge image-transport pkg-config pluginlib rclcpp rcutils rosidl-default-generators sensor-msgs std-msgs ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ libogg libtheora opencv opencv.cxxdev ];
  nativeBuildInputs = [ ament-cmake pkg-config rosidl-default-generators ];
  rosBuildExportDepends = [ cv-bridge image-transport pluginlib rclcpp rcutils sensor-msgs std-msgs ];
  rosExecDepends = [ cv-bridge image-transport pluginlib rclcpp rcutils rosidl-default-runtime sensor-msgs std-msgs ];

  meta = {
    description = "Theora_image_transport provides a plugin to image_transport for
    transparently sending an image stream encoded with the Theora codec.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
