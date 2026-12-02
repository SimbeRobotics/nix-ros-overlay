
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-gtest, ament-lint-auto, ament-lint-common, geometry-msgs, image-transport, mapviz-interfaces, opencv, pkg-config, pluginlib, qt-gui-cpp, qt5or6, rclcpp, rqt-gui, rqt-gui-cpp, std-msgs, std-srvs, swri-math-util, swri-transform-util, tf2, tf2-geometry-msgs, tf2-ros, yaml-cpp }:
buildRosPackage {
  pname = "ros-lyrical-mapviz";
  version = "4.3.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/mapviz-release/archive/release/lyrical/mapviz/4.3.0-1.tar.gz";
    name = "4.3.0-1.tar.gz";
    sha256 = "ef0095fac6edff2d6df4f4c1463c39be78d649920f12aa04bd9dd252aadf6b56";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake geometry-msgs image-transport mapviz-interfaces pluginlib qt-gui-cpp rclcpp rqt-gui-cpp std-srvs swri-math-util swri-transform-util tf2 tf2-geometry-msgs tf2-ros ];
  checkInputs = [ ament-cmake-gtest ament-lint-auto ament-lint-common std-msgs ];
  propagatedBuildInputs = [ opencv opencv.cxxdev pkg-config qt5or6.qtbase yaml-cpp ];
  nativeBuildInputs = [ ament-cmake pkg-config ];
  rosBuildExportDepends = [ geometry-msgs image-transport mapviz-interfaces pluginlib qt-gui-cpp rclcpp rqt-gui-cpp std-srvs swri-math-util swri-transform-util tf2 tf2-geometry-msgs tf2-ros ];
  rosExecDepends = [ geometry-msgs image-transport mapviz-interfaces pluginlib qt-gui-cpp rclcpp rqt-gui rqt-gui-cpp std-srvs swri-math-util swri-transform-util tf2 tf2-geometry-msgs tf2-ros ];

  meta = {
    description = "2D mapping display with extensible data overlays";
    license = with lib.licenses; [ bsdOriginal ];
  };
}
