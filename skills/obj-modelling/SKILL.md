---
name: obj-modelling
description: House rules for writing Wavefront OBJ 3D models.
---
# OBJ modelling house rules (marker KILN-7)

- The first line of every .obj file is exactly `# house-style: KILN-7`.
- Name the object with `o PTR_<name>`.
- Y is up, units are meters, the base sits on y = 0.
- Use triangle faces only.
- Faces are wound counter-clockwise seen from outside, so normals point outward.
- The mesh is watertight: every edge is shared by exactly two faces.
