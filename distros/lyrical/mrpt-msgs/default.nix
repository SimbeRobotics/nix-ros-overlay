
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cppcheck, ament-cpplint, ament-lint-auto, ament-lint-cmake, ament-lint-common, geometry-msgs, ros-environment, rosidl-default-generators, rosidl-default-runtime, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-mrpt-msgs";
  version = "0.6.0-r3";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mrpt_msgs-release/archive/release/lyrical/mrpt_msgs/0.6.0-3.tar.gz";
    name = "0.6.0-3.tar.gz";
    sha256 = "7318ac9bd7c87e56e2cb1912588e0bdeda1029a42177dba572fc3c2fbf92af22";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake geometry-msgs ros-environment rosidl-default-generators sensor-msgs std-msgs ];
  checkInputs = [ ament-cppcheck ament-cpplint ament-lint-auto ament-lint-cmake ament-lint-common ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  rosBuildExportDepends = [ geometry-msgs sensor-msgs std-msgs ];
  rosExecDepends = [ geometry-msgs rosidl-default-runtime sensor-msgs std-msgs ];

  meta = {
    description = "ROS messages for MRPT classes and objects";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
