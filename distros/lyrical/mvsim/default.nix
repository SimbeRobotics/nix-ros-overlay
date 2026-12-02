
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gmock, ament-cmake-gtest, ament-cmake-xmllint, ament-lint-auto, ament-lint-common, cli11, cmake, controller-manager, cppzmq, diagnostic-msgs, diff-drive-controller, eigen, hardware-interface, joint-state-broadcaster, mrpt-imgui, mrpt-imgui-vendor, mrpt-libros-bridge, mrpt-maps, mrpt-tfest, mrpt-topography, nav-msgs, onetbb, protobuf, python3, python3Packages, robot-state-publisher, ros-environment, ros2launch, sensor-msgs, simulation-interfaces, stereo-msgs, tf2, tf2-geometry-msgs, unzip, visualization-msgs, wget }:
buildRosPackage {
  pname = "ros-lyrical-mvsim";
  version = "2.2.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mvsim-release/archive/release/lyrical/mvsim/2.2.0-1.tar.gz";
    name = "2.2.0-1.tar.gz";
    sha256 = "b8c60f97f4e53d4b1777a5d64f5f60f3f23eb596211b6400362e95f152d63a61";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake ament-cmake-gmock ament-cmake-gtest ament-cmake-xmllint cmake controller-manager diagnostic-msgs hardware-interface mrpt-imgui mrpt-imgui-vendor mrpt-libros-bridge mrpt-maps mrpt-tfest mrpt-topography nav-msgs ros-environment sensor-msgs simulation-interfaces stereo-msgs tf2 tf2-geometry-msgs visualization-msgs ];
  checkInputs = [ ament-lint-auto ament-lint-common ];
  propagatedBuildInputs = [ cli11 cppzmq eigen onetbb protobuf python3 python3Packages.pip python3Packages.protobuf python3Packages.pybind11 python3Packages.pyyaml unzip wget ];
  nativeBuildInputs = [ ament-cmake ament-cmake-gmock ament-cmake-gtest cmake ];
  rosBuildExportDepends = [ controller-manager diagnostic-msgs hardware-interface mrpt-imgui mrpt-imgui-vendor mrpt-libros-bridge mrpt-maps mrpt-tfest mrpt-topography nav-msgs sensor-msgs simulation-interfaces stereo-msgs tf2 tf2-geometry-msgs visualization-msgs ];
  rosExecDepends = [ controller-manager diagnostic-msgs diff-drive-controller hardware-interface joint-state-broadcaster mrpt-imgui mrpt-imgui-vendor mrpt-libros-bridge mrpt-maps mrpt-tfest mrpt-topography nav-msgs robot-state-publisher ros2launch sensor-msgs simulation-interfaces stereo-msgs tf2 tf2-geometry-msgs visualization-msgs ];

  meta = {
    description = "A lightweight multivehicle simulation framework.";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
