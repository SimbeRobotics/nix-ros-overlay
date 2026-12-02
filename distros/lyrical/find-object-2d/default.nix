
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, builtin-interfaces, cv-bridge, geometry-msgs, image-transport, message-filters, qt5, rclcpp, ros-environment, rosidl-default-generators, rosidl-default-runtime, sensor-msgs, std-msgs, std-srvs, tf2, tf2-geometry-msgs, tf2-ros, zlib }:
buildRosPackage {
  pname = "ros-lyrical-find-object-2d";
  version = "0.7.5-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/find_object_2d-release/archive/release/lyrical/find_object_2d/0.7.5-1.tar.gz";
    name = "0.7.5-1.tar.gz";
    sha256 = "cc305c31afa62469d7d7e8c9f3d81596ae004022897f2c97d40d90815d185151";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake builtin-interfaces cv-bridge geometry-msgs image-transport message-filters rclcpp ros-environment rosidl-default-generators sensor-msgs std-msgs std-srvs tf2 tf2-geometry-msgs tf2-ros ];
  propagatedBuildInputs = [ qt5.qtbase zlib ];
  nativeBuildInputs = [ ament-cmake ];
  rosBuildExportDepends = [ builtin-interfaces cv-bridge geometry-msgs image-transport message-filters rclcpp sensor-msgs std-msgs std-srvs tf2 tf2-geometry-msgs tf2-ros ];
  rosExecDepends = [ builtin-interfaces cv-bridge geometry-msgs image-transport message-filters rclcpp rosidl-default-runtime sensor-msgs std-msgs std-srvs tf2 tf2-geometry-msgs tf2-ros ];

  meta = {
    description = "The find_object_2d package";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
