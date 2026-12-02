
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake-core, ament-cmake-ros-core, ament-index-python, fmt, nlohmann_json, rcpputils, rcutils, ros-environment, rosidl-cli, rosidl-generator-c, rosidl-pycommon, rosidl-runtime-c, rosidl-typesupport-interface, rosidl-typesupport-introspection-c, rosidlcpp-generator-core, rosidlcpp-parser }:
buildRosPackage {
  pname = "ros-lyrical-rosidlcpp-typesupport-c";
  version = "0.6.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/rosidlcpp-release/archive/release/lyrical/rosidlcpp_typesupport_c/0.6.0-1.tar.gz";
    name = "0.6.0-1.tar.gz";
    sha256 = "e2552437407f91619cd3c27c937cafe46e1061aaf48dde0ac7f6d11fb0558c86";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake-ros-core rcpputils rcutils ros-environment rosidl-runtime-c rosidl-typesupport-introspection-c rosidlcpp-generator-core rosidlcpp-parser ];
  propagatedBuildInputs = [ fmt nlohmann_json ];
  nativeBuildInputs = [ ament-cmake-ros-core ];
  rosBuildExportDepends = [ ament-cmake-core rcpputils rcutils rosidl-runtime-c rosidlcpp-generator-core rosidlcpp-parser ];
  rosExecDepends = [ ament-index-python rcpputils rcutils rosidl-cli rosidl-generator-c rosidl-pycommon rosidl-typesupport-interface rosidlcpp-generator-core rosidlcpp-parser ];

  meta = {
    description = "Generate the type support for C messages.";
    license = with lib.licenses; [ asl20 ];
  };
}
