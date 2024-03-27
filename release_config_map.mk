# Copyright (C) 2023 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Get the directory for this file, and use that instead of a fixed path.
local_dir := $(dir $(lastword $(MAKEFILE_LIST)))

# FLAG_DECLARATION_FILES gives the path(s) of flag declaration files that
# should be included in the build.  This project has NONE.
FLAG_DECLARATION_FILES :=

# NEXT, aka AP3A
$(call declare-release-config, next, $(local_dir)build_config/next.scl)
$(call alias-release-config, ap3a, next)

$(call declare-release-config, trunk, $(local_dir)build_config/trunk.scl)
$(call declare-release-config, trunk_food, $(local_dir)build_config/trunk_food.scl, trunk)

# 24Q3 beta, aka AP31
$(call declare-release-config, ap31, $(local_dir)build_config/ap31.scl, next)

local_dir :=
