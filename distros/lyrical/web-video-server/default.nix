
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-clang-tidy, ament-cmake-copyright, ament-cmake-lint-cmake, ament-cmake-ros, ament-cmake-uncrustify, ament-cmake-xmllint, ament-lint-auto, async-web-server-cpp, boost, cv-bridge, ffmpeg, image-transport, opencv, pkg-config, pluginlib, rclcpp, rclcpp-components, rmw, ros-environment, sensor-msgs }:
buildRosPackage {
  pname = "ros-lyrical-web-video-server";
  version = "3.1.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/web_video_server-release/archive/release/lyrical/web_video_server/3.1.1-1.tar.gz";
    name = "3.1.1-1.tar.gz";
    sha256 = "e103486faad970af9735c7eac61e63dc3426fe2efa9dd9030785a046d44626f1";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-ros async-web-server-cpp cv-bridge image-transport pkg-config pluginlib rclcpp rclcpp-components rmw sensor-msgs ];
  checkInputs = [ ament-cmake-clang-tidy ament-cmake-copyright ament-cmake-lint-cmake ament-cmake-uncrustify ament-cmake-xmllint ament-lint-auto ros-environment ];
  propagatedBuildInputs = [ boost ffmpeg opencv opencv.cxxdev ];
  nativeBuildInputs = [ ament-cmake-ros pkg-config ];
  rosBuildExportDepends = [ async-web-server-cpp cv-bridge image-transport pluginlib rclcpp rclcpp-components rmw sensor-msgs ];
  rosExecDepends = [ async-web-server-cpp cv-bridge image-transport pluginlib rclcpp rclcpp-components rmw sensor-msgs ];

  meta = {
    description = "HTTP Streaming of ROS Image Topics in Multiple Formats";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
