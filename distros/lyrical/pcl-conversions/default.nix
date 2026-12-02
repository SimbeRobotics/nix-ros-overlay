
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, eigen, message-filters, pcl, pcl-msgs, rclcpp, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-pcl-conversions";
  version = "2.11.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/perception_pcl-release/archive/release/lyrical/pcl_conversions/2.11.0-1.tar.gz";
    name = "2.11.0-1.tar.gz";
    sha256 = "32178321517b8244dcc1c5fca69823eba16be49fb431ad83d3285e4ba8ed549f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake message-filters pcl-msgs rclcpp sensor-msgs std-msgs ];
  checkInputs = [ ament-cmake-gtest ];
  propagatedBuildInputs = [ eigen pcl ];
  nativeBuildInputs = [ ament-cmake ];
  rosBuildExportDepends = [ message-filters pcl-msgs rclcpp sensor-msgs std-msgs ];
  rosExecDepends = [ message-filters pcl-msgs rclcpp sensor-msgs std-msgs ];

  meta = {
    description = "Provides conversions from PCL data types and ROS message types";
    license = with lib.licenses; [ bsd3 ];
  };
}
