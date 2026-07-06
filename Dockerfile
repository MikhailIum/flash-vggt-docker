FROM nvidia/cuda:11.8.0-runtime-ubuntu22.04 AS base

SHELL [ "/bin/bash", "-c" ]

ENV DEBIAN_FRONTEND noninteractive
ENV USER=user

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3.10 \
    python3-pip \
    git \
    libgl1-mesa-glx \
    libglib2.0-0 \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt /tmp/requirements.txt

RUN pip install -r /tmp/requirements.txt

WORKDIR /home/${USER}/flash-vggt

# RUN mkdir -p ckpts && \
#     huggingface-cli download ZipW/FlashVGGT flashvggt.pt --local-dir ckpts && \
#     huggingface-cli download ZipW/FlashVGGT flashvggt_stream.pt --local-dir ckpts


CMD ["/bin/bash"]
