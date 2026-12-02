
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-python, ament-cmake-ros, ament-lint-auto, ament-lint-common, image-transport, python3, python3Packages, rclcpp, rpyutils, sensor-msgs }:
buildRosPackage {
  pname = "ros-lyrical-image-transport-py";
  version = "6.4.10-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/image_common-release/archive/release/lyrical/image_transport_py/6.4.10-1.tar.gz";
    name = "6.4.10-1.tar.gz";
    sha256 = "20af2aa8ab865f687282ffddf01f4b6870a2cdf2f5004432147e24155ddfa429";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-python ament-cmake-ros image-transport python3 python3Packages.pybind11 rclcpp sensor-msgs ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  nativeBuildInputs = [ ament-cmake-python ament-cmake-ros ];
  rosBuildExportDepends = [ image-transport rclcpp sensor-msgs ];
  rosExecDepends = [ image-transport rclcpp rpyutils sensor-msgs ];

  meta = {
    description = "Python API for image_transport";
    license = with lib.licenses; [ bsd3 ];
  };
}
