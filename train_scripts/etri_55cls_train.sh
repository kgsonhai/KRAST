#!/bin/bash

# echo "Continue running num_frames=32 from previous checkpoint"

exp_dir=train_output/etri_activity

export MASTER_PORT=$(python3 -c "import socket; s=socket.socket(); s.bind(('',0)); print(s.getsockname()[1]); s.close()")

mkdir -p "${exp_dir}"
python3.8 -u -m torch.distributed.run --nproc_per_node 1 --master_port $MASTER_PORT \
  ./training/train.py \
    --type AR \
    --data_root etri3D \
    --text_prompt_classes_path "./classes/etri3D_classes.txt" \
    --checkpoint_dir "${exp_dir}" \
    --num_steps 10 \
    --save_freq 1 \
    --eval_freq 1 \
    --batch_size 16 \
    --backbone_path "./pretrained/clip_pretrained.pth" \
    --mean 0.48145466 0.4578275 0.40821073 \
    --std 0.26862954 0.26130258 0.27577711 \
    --lr "1e-4" \
    --num_workers 6 \
    --num_frames 8 \
    --no_mirror \
    --spatial_size 224 \
    --use_summary_token \
    --use_local_prompts \
    --use_global_prompts \
    --num_global_prompts 8 \
    --use_focal_ordinal_loss \
    --memory_sampler "./data/memory_sampler.pkl" \
    --use_text_prompt_learning \
    --text_num_prompts 8 \
    --use_text_prompt_CSC \
    --text_prompt_init "cntn_split_uni_disc" \
    --knowledge_version "v80" \
    --knowledge_version "v90" \
    --knowledge_version "v100" \
  2>&1 | tee "${exp_dir}/train-$(date +"%Y%m%d_%H%M%S").log"
