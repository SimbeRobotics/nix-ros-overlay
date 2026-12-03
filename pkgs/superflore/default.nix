{ lib, buildPythonPackage, fetchFromGitHub, xmltodict, termcolor, setuptools
, setuptools-scm
, rosinstall-generator, rosdistro, rosdep, gitpython, requests, docker, pyyaml
, pygithub, catkin-pkg, rospkg
}:

buildPythonPackage rec {
  pname = "superflore";
  version = "0.3.3-unstable-2026-12-02";

  src = fetchFromGitHub {
    owner = "SimbeRobotics";
    repo = "superflore";
    # ref = "refs/heads/simbe-devel";
    rev = "a35e28e54f4c80ef34ad23a44170ecb2c9732410";
    hash = "sha256-MNoaln4clJKKEk1igX0txC1wLdjCduw5wMubt7WEeb4=";
    # date = "2026-12-02T20:18:56-05:00";
  };

  pyproject = true;
  build-system = [ setuptools setuptools-scm ];

  # The GitHub tarball has no tags for setuptools-scm to read.
  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.3.3";

  propagatedBuildInputs = [
    xmltodict
    termcolor
    setuptools
    rosinstall-generator
    rosdistro
    rosdep
    gitpython
    requests
    docker
    pyyaml
    pygithub
    catkin-pkg
    rospkg
  ];

  # Tests require internet
  doCheck = false;

  meta = with lib; {
    description = "Extended release manager for ROS";
    homepage = "https://github.com/ros-infrastructure/superflore";
    license = licenses.asl20;
    maintainers = with maintainers; [ lopsided98 ];
  };
}
