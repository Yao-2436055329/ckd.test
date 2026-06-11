#!/bin/sh
# ----------------------------------------------------------------------------
# Licensed to the Apache Software Foundation (ASF) under one
# or more contributor license agreements.  See the NOTICE file
# distributed with this work for additional information
# regarding copyright ownership.  The ASF licenses this file
# to you under the Apache License, Version 2.0 (the
# "License"); you may not use this file except in compliance
# with the License.  You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.
# ----------------------------------------------------------------------------

# shellcheck disable=SC2030
if [ -z "${MAVEN_PROJECTBASEDIR}" ]; then
  BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
else
  BASE_DIR="${MAVEN_PROJECTBASEDIR}"
fi

# shellcheck disable=SC2031
export MAVEN_PROJECTBASEDIR="${BASE_DIR}"

WRAPPER_JAR="${MAVEN_PROJECTBASEDIR}/.mvn/wrapper/maven-wrapper.jar"
WRAPPER_LAUNCHER=org.apache.maven.wrapper.MavenWrapperMain

# Download maven-wrapper.jar if it does not exist
if [ ! -f "${WRAPPER_JAR}" ]; then
  DOWNLOAD_URL=$(grep -A1 "wrapperUrl" "${MAVEN_PROJECTBASEDIR}/.mvn/wrapper/maven-wrapper.properties" | tail -n1 | cut -d'=' -f2-)
  if [ -z "${DOWNLOAD_URL}" ]; then
    DOWNLOAD_URL="https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.2.0/maven-wrapper-3.2.0.jar"
  fi
  
  echo "Downloading Maven Wrapper from ${DOWNLOAD_URL}"
  
  if command -v curl > /dev/null 2>&1; then
    curl -fsSL -o "${WRAPPER_JAR}" "${DOWNLOAD_URL}"
  elif command -v wget > /dev/null 2>&1; then
    wget -q -O "${WRAPPER_JAR}" "${DOWNLOAD_URL}"
  else
    echo "Error: Neither curl nor wget is available. Please install one of them."
    exit 1
  fi
fi

exec java \
  ${MAVEN_OPTS} \
  -classpath "${WRAPPER_JAR}" \
  "-Dmaven.multiModuleProjectDirectory=${MAVEN_PROJECTBASEDIR}" \
  "${WRAPPER_LAUNCHER}" \
  "$@"
