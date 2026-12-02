
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, ament-cmake, ament-cmake-pytest, roboplan-cartesian-planning, roboplan-core, roboplan-example-models, roboplan-oink, roboplan-rrt, roboplan-simple-ik, roboplan-toppra, xacro }:
buildRosPackage {
  pname = "ros-lyrical-roboplan-examples";
  version = "0.8.0-r1";

  src = fetchurl {
    url = "https://github.com/ros2-gbp/roboplan-release/archive/release/lyrical/roboplan_examples/0.8.0-1.tar.gz";
    name = "0.8.0-1.tar.gz";
    sha256 = "127c90cf1b2ce43c8a413cf172afccbed7b99aaf99039ce9ace2ea59a4864f4f";
  };

  buildType = "ament_cmake";
  buildInputs = [ ament-cmake roboplan-cartesian-planning roboplan-core roboplan-example-models roboplan-oink roboplan-rrt roboplan-simple-ik roboplan-toppra ];
  checkInputs = [ ament-cmake-pytest ];
  nativeBuildInputs = [ ament-cmake ];
  rosBuildExportDepends = [ roboplan-cartesian-planning roboplan-core roboplan-example-models roboplan-oink roboplan-rrt roboplan-simple-ik roboplan-toppra ];
  rosExecDepends = [ roboplan-cartesian-planning roboplan-core roboplan-example-models roboplan-oink roboplan-rrt roboplan-simple-ik roboplan-toppra xacro ];

  meta = {
    description = "Basic examples of RoboPlan.";
    license = with lib.licenses; [ mit ];
  };
}
