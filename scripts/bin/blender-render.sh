#! /usr/bin/env bash

while true; do
    blender --background "$1" --render-anim && break
done