
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-cmake-pytest, ament-lint-auto, ament-lint-common, geometry-msgs, orocos-kdl, python3Packages, rclcpp, tf2, tf2-ros, tf2-ros-py }:
buildRosPackage {
  pname = "ros-lyrical-tf2-geometry-msgs";
  version = "0.45.10-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/geometry2-release/archive/release/lyrical/tf2_geometry_msgs/0.45.10-1.tar.gz";
    name = "0.45.10-1.tar.gz";
    sha256 = "a5dff0aa6524f5bc2117e074e19536d3efe67c3f694e63c10c9685acf6d59eb8";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake geometry-msgs tf2 tf2-ros ];
  checkInputs = [ ament-cmake-gtest ament-cmake-pytest ament-lint-auto ament-lint-common rclcpp ];
  propagatedBuildInputs = [ orocos-kdl python3Packages.numpy ];
  nativeBuildInputs = [ ament-cmake ];
  rosBuildExportDepends = [ geometry-msgs tf2 tf2-ros ];
  rosExecDepends = [ geometry-msgs tf2 tf2-ros tf2-ros-py ];

  meta = {
    description = "tf2_geometry_msgs";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
