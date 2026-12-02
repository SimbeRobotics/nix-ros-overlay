
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, action-msgs, ament-cmake, ament-lint-common, builtin-interfaces, rosidl-default-generators, rosidl-default-runtime, sensor-msgs, std-msgs }:
buildRosPackage {
  pname = "ros-lyrical-realsense2-camera-msgs";
  version = "4.59.2-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/realsense-ros-release/archive/release/lyrical/realsense2_camera_msgs/4.59.2-1.tar.gz";
    name = "4.59.2-1.tar.gz";
    sha256 = "4ee7525bb1194198f53707ad1e83e18237e39eedb4da8ee335b13cb5fa873af3";
  };

  buildType = "ament_cmake";
  buildInputs = [ action-msgs ament-cmake builtin-interfaces rosidl-default-generators sensor-msgs std-msgs ];
  checkInputs = [ ament-lint-common ];
  nativeBuildInputs = [ ament-cmake rosidl-default-generators ];
  rosBuildExportDepends = [ action-msgs builtin-interfaces sensor-msgs std-msgs ];
  rosExecDepends = [ action-msgs builtin-interfaces rosidl-default-runtime sensor-msgs std-msgs ];

  meta = {
    description = "RealSense camera_msgs package containing realsense camera messages definitions";
    license = with lib.licenses; [ asl20 ];
  };
}
