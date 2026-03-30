
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

SHELL ["/bin/bash", "-lc"]

# Install dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    wget \
    git \
    gdb \
    libxerces-c-dev \
    libexpat1-dev \
    libgl1-mesa-dev \
    libxmu-dev \
    libxi-dev \
    libmotif-dev \
    emacs \
    vim \
    patch \
    gcc g++ gfortran unzip \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt

# Install Spack
ENV SPACK_ROOT=/opt/spack
RUN git clone --depth=2 https://github.com/spack/spack.git ${SPACK_ROOT}
ENV PATH=${SPACK_ROOT}/bin:${PATH}

# Keep the environment definition in its own cached layer

WORKDIR /opt/spack-env
COPY spack.yaml .

# Install ROOT via Spack
RUN --mount=type=cache,target=/root/.spack/cache \
    --mount=type=cache,target=/opt/spack/var/spack/cache \
    source ${SPACK_ROOT}/share/spack/setup-env.sh && \
    spack env activate . && \
    spack concretize -f && \
    spack install --fail-fast

# Make ROOT available in later shells
RUN echo 'source /opt/spack/share/spack/setup-env.sh' >> /etc/bash.bashrc && \
    echo 'spack env activate /opt/spack-env >/dev/null 2>&1 || true' >> /etc/bash.bashrc

CMD ["/bin/bash"]

# install spack
# using spack to install root
# using spack to install geant4
#RUN spack install geant4@11.0.4 +opengl +qt +x11

#RUN wget https://root.cern.ch/download/root_v6.28.12.Linux-ubuntu22-x86_64-gcc11.4.tar.gz && \
#    tar -xzf root_v6.28.12.Linux-ubuntu22-x86_64-gcc11.4.tar.gz && \
#    rm root_v6.28.12.Linux-ubuntu22-x86_64-gcc11.4.tar.gz
#RUN wget https://root.cern.ch/download/root_v6.28.12.Linux-ubuntu22-x86_64-gcc11.4.tar.gz && \
#    tar -xzf root_v6.28.12.Linux-ubuntu22-x86_64-gcc11.4.tar.gz && \
#    rm root_v6.28.12.Linux-ubuntu22-x86_64-gcc11.4.tar.gz
    
# Download Geant4
#RUN wget https://gitlab.cern.ch/geant4/geant4/-/archive/v11.0.4/geant4-v11.0.4.tar.gz \
# && tar -xzf geant4-v11.0.4.tar.gz
#
## Build Geant4
#RUN mkdir geant4-build && cd geant4-build && \
#    cmake ../geant4-v11.0.4 \
#      -DCMAKE_BUILD_TYPE=Debug \
#      -DGEANT4_USE_NEUTRINO=ON \
#      -DGEANT4_USE_G4NDL=ON \
#      -DGEANT4_USE_RADIOACTIVE_DECAY=ON \
#      -DGEANT4_BUILD_MULTITHREADED=ON \
#      -DGEANT4_USE_GDML=ON \
#      -DGEANT4_USE_OPENGL_X11=OFF \
#      -DGEANT4_USE_QT=OFF \
#      -DGEANT4_USE_UISESSION=ON \
#      -DGEANT4_INSTALL_DATA=ON \
#      -DCMAKE_INSTALL_PREFIX=/opt/geant4-install \
# && make -j4 && make install
#
## Setup environment
#ENV GEANT4_DIR=/opt/geant4-install
#ENV PATH=/opt/geant4-install/bin:$PATH
#ENV LD_LIBRARY_PATH=/opt/geant4-install/lib:$LD_LIBRARY_PATH

WORKDIR /workspace

