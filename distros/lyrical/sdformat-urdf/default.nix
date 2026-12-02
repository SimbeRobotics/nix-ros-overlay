
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-gtest, ament-cmake-ros, ament-lint-auto, ament-lint-common, pluginlib, rcutils, sdformat-test-files, sdformat-vendor, tinyxml-2, urdf, urdf-parser-plugin, urdfdom-headers }:
buildRosPackage {
  pname = "ros-lyrical-sdformat-urdf";
  version = "2.1.1-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/sdformat_urdf-release/archive/release/lyrical/sdformat_urdf/2.1.1-1.tar.gz";
    name = "2.1.1-1.tar.gz";
    sha256 = "ba98f7e03b9a9fed4ba3076992c2e52e3fd5714f28ee2cf4edeb9ce144ffd973";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-ros pluginlib rcutils sdformat-vendor urdf urdf-parser-plugin ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common sdformat-test-files ];
  propagatedBuildInputs = [ tinyxml-2 urdfdom-headers ];
  nativeBuildInputs = [ ament-cmake-ros ];
  rosBuildExportDepends = [ ament-cmake-ros pluginlib rcutils sdformat-vendor urdf urdf-parser-plugin ];
  rosExecDepends = [ sdformat-vendor urdf urdf-parser-plugin ];

  meta = {
    description = "URDF plugin to parse SDFormat XML into URDF C++ DOM objects.";
    license = with lib.licenses; [ asl20 ];
  };
}
