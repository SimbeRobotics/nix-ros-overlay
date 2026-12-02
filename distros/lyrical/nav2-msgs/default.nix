
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, backward-ros, builtin-interfaces, geographic-msgs, geometry-msgs, nav-msgs, nav2-common, rclcpp, rosidl-default-generators, rosidl-default-runtime, std-msgs, unique-identifier-msgs }:
buildRosPackage {
  pname = "ros-lyrical-nav2-msgs";
  version = "1.5.3-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/navigation2-release/archive/release/lyrical/nav2_msgs/1.5.3-1.tar.gz";
    name = "1.5.3-1.tar.gz";
    sha256 = "bf7085732bbba4a612fc00268c905521d97ee305e5c9f202eb8b2f9df8825c67";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake backward-ros builtin-interfaces geographic-msgs geometry-msgs nav-msgs nav2-common rclcpp rosidl-default-generators std-msgs unique-identifier-msgs ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  rosBuildExportDepends = [ backward-ros builtin-interfaces geographic-msgs geometry-msgs nav-msgs rclcpp std-msgs unique-identifier-msgs ];
  rosExecDepends = [ backward-ros builtin-interfaces geographic-msgs geometry-msgs nav-msgs rclcpp rosidl-default-runtime std-msgs unique-identifier-msgs ];

  meta = {
    description = "Messages and service files for the Nav2 stack";
    license = with lib.licenses; [ asl20 ];
  };
}
