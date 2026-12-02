
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, rclcpp, sensor-msgs }:
buildRosPackage {
  pname = "ros-lyrical-dummy-sensors";
  version = "0.37.10-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/demos-release/archive/release/lyrical/dummy_sensors/0.37.10-1.tar.gz";
    name = "0.37.10-1.tar.gz";
    sha256 = "905260a8da7a409ea464306e7af27a9a12bd41d1271e842bf16a958d3f607eb7";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake rclcpp sensor-msgs ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake ];
  rosBuildExportDepends = [ rclcpp sensor-msgs ];
  rosExecDepends = [ rclcpp sensor-msgs ];

  meta = {
    description = "dummy sensor nodes";
    license = with lib.licenses; [ asl20 ];
  };
}
