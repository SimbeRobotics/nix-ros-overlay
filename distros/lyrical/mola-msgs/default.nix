
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, mrpt-msgs, nav-msgs, rosidl-default-generators, rosidl-default-runtime }:
buildRosPackage {
  pname = "ros-lyrical-mola-msgs";
  version = "3.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mola-release/archive/release/lyrical/mola_msgs/3.6.0-1.tar.gz";
    name = "3.6.0-1.tar.gz";
    sha256 = "1b8a244b1b995b19adc67a6eefe991bd92210f07a5a46eb35a18194bdfc5e42c";
  };

  buildType = "ament_cmake";
  buildInputs = [ action-msgs ament-cmake mrpt-msgs nav-msgs rosidl-default-generators ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  rosBuildExportDepends = [ action-msgs mrpt-msgs nav-msgs ];
  rosExecDepends = [ action-msgs mrpt-msgs nav-msgs rosidl-default-runtime ];

  meta = {
    description = "ROS message, services, and actions used in other MOLA packages.";
    license = with lib.licenses; [ gpl3Only ];
  };
}
