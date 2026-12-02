
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-lint-auto, ament-lint-common, geographic-msgs, geometry-msgs, rcl-interfaces, rosidl-default-generators, rosidl-default-runtime, sensor-msgs }:
buildRosPackage {
  pname = "ros-lyrical-mavros-msgs";
  version = "2.17.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mavros-release/archive/release/lyrical/mavros_msgs/2.17.0-1.tar.gz";
    name = "2.17.0-1.tar.gz";
    sha256 = "5c57c1fbabd07687f282b000e80a6f50a049ba430d5836dfdb3195416c23b1af";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake geographic-msgs geometry-msgs rcl-interfaces rosidl-default-generators sensor-msgs ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  rosBuildExportDepends = [ geographic-msgs geometry-msgs rcl-interfaces sensor-msgs ];
  rosExecDepends = [ geographic-msgs geometry-msgs rcl-interfaces rosidl-default-runtime sensor-msgs ];

  meta = {
    description = "Messages for <a href=\"http://wiki.ros.org/mavros\">MAVROS</a>.";
    license = with lib.licenses; [ gpl3Only lgpl3Only bsdOriginal ];
  };
}
