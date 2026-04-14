#!/bin/bash
#SBATCH --job-name=fibi2he
#SBATCH --nodes=1
#SBATCH --partition=h200-8-gm1128-c192-m2048
#SBATCH --gpus=1
#SBATCH --output=%x_%j.out
#SBATCH --error=%x_%j.err
#SBATCH --mem=32G
#SBATCH --time=55:00:00
#SBATCH --mail-user=rcrente@emory.edu
#SBATCH --mail-type=END,FAIL

source ~/.bashrc
conda activate pytorch-img2img

cd /scratch/rcrente/pytorch-CycleGAN-and-pix2pix

python train.py \
  --dataroot /scratch/rcrente/pytorch-CycleGAN-and-pix2pix/imgs \
  --name fibi_to_he_1024 \
  --model cycle_gan \
  --dataset_mode unaligned \
  --batch_size 1 \
  --load_size 1024 \
  --crop_size 1024 \
  --continue_train \
  --epoch_count 200 \
  --n_epochs 300
