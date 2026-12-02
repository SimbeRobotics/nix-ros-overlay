
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gmock, backward-ros, controller-interface, controller-manager, eigen, generate-parameter-library, hardware-interface, pluginlib, rclcpp, rclcpp-lifecycle, realtime-tools, ros2-control-cmake, ros2-control-test-assets, sensor-msgs }:
buildRosPackage {
  pname = "ros-lyrical-magnetometer-broadcaster";
  version = "6.10.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/ros2_controllers-release/archive/release/lyrical/magnetometer_broadcaster/6.10.1-1.tar.gz";
    name = "6.10.1-1.tar.gz";
    sha256 = "1ab861d0711c24e82a5a9f2b75be71118a134f0ce8eb65c0b133c71999eb4ca9";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake backward-ros controller-interface generate-parameter-library hardware-interface pluginlib rclcpp rclcpp-lifecycle realtime-tools ros2-control-cmake sensor-msgs ];
  checkInputs = [ ament-cmake-gmock controller-manager ros2-control-test-assets ];
  propagatedBuildInputs = [ eigen ];
  nativeBuildInputs = [ ament-cmake ];
  rosBuildExportDepends = [ backward-ros controller-interface generate-parameter-library hardware-interface pluginlib rclcpp rclcpp-lifecycle realtime-tools sensor-msgs ];
  rosExecDepends = [ backward-ros controller-interface generate-parameter-library hardware-interface pluginlib rclcpp rclcpp-lifecycle realtime-tools sensor-msgs ];

  meta = {
    description = "Controller to publish readings of a magnetometer.";
    license = with lib.licenses; [ asl20 ];
  };
}
