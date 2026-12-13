#!/bin/bash

#===================================================================================
# Description: configuration file. This file is used to determine if you are going
# to build, run, use simulation and other options for your ros2 project.
# Author: Ivan Diniz Dobbin
#===================================================================================

set -euo pipefail
scripts_path=$(dirname "${BASH_SOURCE[0]}") # Path to the scripts folder
. $scripts_path/signal_handler.bash # imports menu function
trap Handler SIGINT

export INSTALL_DEPENDENCIES=false # true: updates the system, updates rosdep and install ros2 dependencies.
export BUILD_PROJECT=true # true: builds ros2 project | false: does not build ros2 project
export RUN_PROJECT=true # true: runs ros2 project with a launch file | false: does not run the ros2 project
export USE_SIMULATION=true # true: runs project with a gazebo simulation | false: runs project with the real robot.
export BUILD_MICROROS=false # true: build and configurate micro-ROS for communication with stm32board| false: will not build and configurate the micro-ROS,
# however, if this was already done before, the micro-ROS communication will probably work after the ros2 launch.

export BUILD_TYPE="Release"
# true: use the ros2 launch file for simulations and define correct gazebo version| false: use the ros2 launch file for the real robot
if [[ "$USE_SIMULATION" = true ]]; then
    export LAUNCH_FILE="amr_launch_simulation.py"
    export GZ_VERSION=harmonic
    #sudo apt install python3-vcstool python3-colcon-common-extensions git wget
else 
    export LAUNCH_FILE="amr_launch.py" 
fi    

