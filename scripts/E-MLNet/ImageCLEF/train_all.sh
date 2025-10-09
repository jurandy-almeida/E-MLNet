#!/bin/bash

source $(dirname "${CONDA_PYTHON_EXE}")/activate E-MLNet
export OMP_NUM_THREADS=$(($(nproc --all)/$(nvidia-smi -L | wc -l)))
export CUDA_VISIBLE_DEVICES=$1
shift

python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/b2c.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/b2i.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/b2p.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/c2b.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/c2i.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/c2p.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/i2b.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/i2c.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/i2p.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/p2b.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/p2c.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/ODA/p2i.yaml $@

python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/b2c.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/b2i.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/b2p.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/c2b.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/c2i.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/c2p.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/i2b.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/i2c.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/i2p.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/p2b.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/p2c.yaml $@
python main.py --config-file configs/E-MLNet/ImageCLEF/OPDA/p2i.yaml $@
