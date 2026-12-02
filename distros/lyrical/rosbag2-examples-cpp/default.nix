
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, example-interfaces, rclcpp, rosbag2-compression, rosbag2-cpp, rosbag2-transport }:
buildRosPackage {
  pname = "ros-lyrical-rosbag2-examples-cpp";
  version = "0.33.4-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosbag2-release/archive/release/lyrical/rosbag2_examples_cpp/0.33.4-1.tar.gz";
    name = "0.33.4-1.tar.gz";
    sha256 = "5276bcd61ffcefb2a361671527e82b1ee0108d397680e7706209caa2b0b5ea72";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake example-interfaces rclcpp rosbag2-compression rosbag2-cpp rosbag2-transport ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake ];
  rosBuildExportDepends = [ example-interfaces rclcpp rosbag2-compression rosbag2-cpp rosbag2-transport ];
  rosExecDepends = [ example-interfaces rclcpp rosbag2-compression rosbag2-cpp rosbag2-transport ];

  meta = {
    description = "rosbag2 C++ API tutorials and examples";
    license = with lib.licenses; [ asl20 ];
  };
}
