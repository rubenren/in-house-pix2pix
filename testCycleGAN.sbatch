#!/bin/bash
#SBATCH --job-name=fibi2he
#SBATCH --nodes=1
#SBATCH --partition=a100-8-gm320-c96-m1152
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

python test.py \
  --dataroot /scratch/rcrente/pytorch-CycleGAN-and-pix2pix/imgs \
  --results_dir /scratch/rcrente \
  --name fibi_to_he_1024 \
  --model test \
  --no_dropout \
  --num_test 100 \
  --batch_size 1 \
  --load_size 1024 \
  --crop_size 1024 \
  --model_suffix _A
