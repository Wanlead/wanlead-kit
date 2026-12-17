# Vocabulary map: Game development (realistic 3D + game feel)

Depth standard: every map in this folder should match this one (15-20 groups, 10-40 terms each).
Engine fit: [UE] = Unreal-named feature (Lumen, Nanite, MegaLights, Niagara, Control Rig, World Partition) — ask for the
"-style" technique on other engines. Browser engines (three.js, Babylon, PlayCanvas) have no hardware ray tracing:
use baked GI, light probes, SSAO/GTAO, SSR, IBL instead. Models build scenery, voxel, low-poly and stylized art well;
realistic human faces poorly.

## Lighting
Global Illumination (GI), Real-time GI, Baked GI, Lightmaps, Light Probes, Irradiance Volumes, DDGI (Dynamic Diffuse GI),
Radiance Cache, Surfel GI, Voxel GI (VXGI), Screen-Space GI (SSGI), Lumen-style Hybrid GI [UE], Multi-Bounce Indirect Light,
Color Bleeding, Sky Light, Skylight Occlusion, Bent Normals, Spherical Harmonics (SH) Lighting, Image-Based Lighting (IBL),
HDRI Environment Lighting, Physical Sun & Sky, Directional Light, Point / Spot / Rect / Area Lights, LTC Area Lights,
IES Light Profiles, Light Functions / Gobos / Cookies, Emissive Lighting, Practical Lights, Motivated Lighting,
Three-Point Lighting, Rim Light, Bounce Card / Fill Light, Light Portals, Clustered Forward / Deferred Lighting,
Tiled Lighting, Many-Light Sampling, ReSTIR, MegaLights-style Stochastic Lighting [UE], Light Leaking Prevention,
Physically Based Light Units (Lux, Lumens, Candela), Kelvin Color Temperature, Time-of-Day Lighting

## Shadows & Occlusion
Shadow Maps, Cascaded Shadow Maps (CSM), Cascade Blending, Virtual Shadow Maps, PCF Soft Shadows, PCSS, Contact Shadows,
Screen-Space Shadows, Distance Field Shadows, Capsule Shadows, Ray-Traced Shadows, Cloud Shadows, Shadow Bias / Slope Bias,
Ambient Occlusion (AO), SSAO, HBAO+, GTAO, Ray-Traced AO (RTAO), Distance Field AO, Baked AO, Specular Occlusion,
Micro-Shadowing, Horizon-Based Occlusion

## Reflections
Screen-Space Reflections (SSR), Hi-Z SSR, Reflection Probes, Reflection Captures, Box-Projected / Parallax-Corrected Cubemaps,
Planar Reflections, Ray-Traced Reflections, Hybrid Reflections (SSR + RT Fallback), Stochastic SSR, Glossy Reflections,
Fresnel, Specular Highlights, Specular Anti-Aliasing

## Ray Tracing & Path Tracing
Hardware Ray Tracing, Ray Queries / Inline Ray Tracing, BVH, TLAS / BLAS, RTGI, RT Reflections, RT Shadows, RT Translucency,
RT Caustics, Path Tracing, Denoising, SVGF / Temporal Denoiser, NRD-style Denoising, Importance Sampling, Blue Noise Sampling

## Materials & Surfaces
PBR, Metallic / Roughness Workflow, Albedo / Base Color, Normal Maps, Detail Normal Maps, Roughness Maps, Height Maps,
Parallax Occlusion Mapping (POM), Displacement, Tessellation, Micro-Displacement, Triplanar Mapping, Layered Materials,
Material Blending, Vertex Color Blending, Height-Based Blending, Clear Coat, Anisotropy, Sheen, Thin-Film Iridescence,
Subsurface Scattering (SSS), Screen-Space SSS, Translucency, Two-Sided Foliage Shading, Transmission,
Multi-Scatter Energy Compensation, GGX / Microfacet BRDF, Detail Textures, Texture Atlases, Trim Sheets, Tileable Textures,
Texture Bombing / Anti-Tiling, Stochastic Texturing, Decals, Deferred Decals, Mesh Decals, Wear & Tear / Edge Wear,
Weathering, Grime / Dirt Masks, Curvature Maps, Wetness / Rain Puddles, Snow Accumulation, Moss / Age Layers,
Procedural Materials

## Shaders & Stylization
Vertex / Fragment Shader, Compute Shader, Toon / Cel Shading, Outline Pass, Dithering, Flat Shading, Low-Poly, Voxel,
Pixel Art (integer scaling, nearest-neighbor filtering)

## Geometry & Detail
LOD, HLOD, Virtual Geometry (Nanite-style) [UE], Meshlets / Cluster Culling, GPU-Driven Rendering, Indirect Draw,
Instancing, Hierarchical Instanced Meshes, Impostors, Octahedral Impostors, Billboards, Mesh Simplification,
Bevel / Chamfer Edges, Weighted Normals, Smoothing Groups, Silhouette Detail, Kitbashing, Modular Assets, Frustum Culling,
Occlusion Culling, Hi-Z Occlusion, Distance Culling, Streaming, Virtual Texturing, Runtime Virtual Texturing, Mipmapping,
Texture Streaming

## Atmosphere & Sky
Physical Sky Atmosphere, Rayleigh Scattering, Mie Scattering, Aerial Perspective, Height Fog, Exponential Height Fog,
Volumetric Fog, Froxel Fog, God Rays / Light Shafts, Crepuscular Rays, Volumetric Clouds, Cloud Shadows, Sky Dome,
Star Field / Night Sky, Moonlight, Weather System, Rain / Snow Particles, Wind System, Dust / Haze, Heat Shimmer

## Water
FFT Ocean, Gerstner Waves, Water Caustics, Underwater Fog, Refraction, Foam, Shoreline Waves, Flow Maps,
Depth-Based Water Color, Water Reflections, Wet Surfaces, Ripples

## Foliage & Nature
Foliage Wind Animation, Vertex Wind, Pivot Painter, Grass Instancing, Grass Interaction, Tree Impostors,
Foliage Translucency, Leaf Backlighting, Alpha-to-Coverage, Dithered LOD Transition, Procedural Scattering, Biome Rules,
Ground Cover, Rocks & Debris Scattering, Terrain Blending, Landscape Layers

## Post-Processing & Camera
HDR Rendering, Tone Mapping, ACES, Filmic Tone Curve, AgX, Color Grading, LUTs, Auto-Exposure / Eye Adaptation,
EV100 Exposure, Local Exposure, Bloom, Lens Flare, Anamorphic Flare, Depth of Field (DoF), Bokeh, Motion Blur,
Per-Object Motion Blur, Chromatic Aberration, Vignette, Film Grain, Lens Distortion, Sharpening,
Physical Camera (Aperture, Shutter, ISO), Cine Camera, Focal Length / Sensor Size, Camera Shake, White Balance

## Gameplay Camera
Follow Camera, Camera Lag / Damping, Look-Ahead, Dead Zone, FOV Kick, Framing / Rule of Thirds, Camera Collision Avoidance,
Orthographic vs Perspective, Spring Arm

## Anti-Aliasing & Upscaling
TAA, TSR, DLSS, FSR, XeSS, MSAA, FXAA, SMAA, Temporal Reprojection, Jitter, Motion Vectors, Dynamic Resolution,
Frame Generation

## Animation & Characters
Skeletal Animation, Control Rig [UE], IK, Full-Body IK, Foot IK / Foot Placement, Motion Matching, Animation Blending,
Blend Spaces, State Machines, Root Motion, Motion Warping, Procedural Animation, Additive Animation, Ragdoll,
Physical Animation, Cloth Simulation, Hair / Groom, Strand Hair, Facial Animation, Blend Shapes / Morph Targets,
Eye Shading, Skin Shading, Secondary Motion, Retargeting

## VFX & Physics
Particle Systems, GPU Particles, Niagara-style VFX [UE], Flipbook Textures, Soft Particles, Fluid Simulation,
Smoke / Fire Simulation, Destruction, Fracture, Rigid Body Physics, Soft Body, Debris, Impact Effects, Screen-Space Effects,
Rigidbody / Collider / Mass / Drag / Center of Mass / Torque, Fixed Timestep, Physics Substeps, Interpolation,
Tunneling / Continuous Collision Detection (CCD), Joints / Constraints

## Vehicle Physics
Wheel Colliders, Raycast Suspension, Suspension Spring / Damper / Travel, Tire Friction Curves (Pacejka), Traction,
Downforce, Weight Transfer, Wheelie (pitch torque vs center of mass), Air Control, Landing Alignment

## Game Feel
Hit Stop, Screen Shake (trauma-based), Camera Lag / Smoothing, Camera Look-Ahead, Coyote Time, Input Buffering,
Jump Buffering, Variable Jump Height, Apex Hang Time, Fast-Fall, Animation Canceling, Juice, Haptics / Rumble,
Responsive Controls, Input Latency, Dead Zones, Easing Curves (ease-out, exponential, damped spring), Squash & Stretch,
Anticipation, Follow-Through, Knockback

## Audio
Spatial Audio, HRTF, Occlusion / Obstruction, Reverb Zones, Convolution Reverb, Ambisonics, Procedural Audio,
Adaptive Music, Dynamic Mixing, Footstep Surface Detection, Doppler Effect, Ambient Soundscapes

## World Building & Design
World Partition / Streaming [UE], Open World Streaming, Procedural Content Generation (PCG), Data Layers, Level Instances,
Landscape Sculpting, Spline Tools, Road Generation, Set Dressing, Environmental Storytelling, Composition, Leading Lines,
Value Hierarchy, Color Scripting, Silhouette Readability, Scale Reference, Clutter / Props, Greybox / Whitebox,
Vertical Slice, Core Loop, Difficulty Curve, Onboarding, Playtest

## Architecture & Tooling
Game Loop, Update vs FixedUpdate, ECS (Entity Component System), State Machine, Scene Graph, Object Pooling,
Debug Overlay, Tweak Panel (lil-gui / ImGui), Live-Tunable Constants, Gizmos, Slow-Mo, Frame Step, Replay Recording

## Performance & Quality Checks
Frame Budget (16.6 ms @ 60 fps), GPU Profiling, Draw Call Batching, Async Compute, Shader Caching, PSO Precaching,
Variable Rate Shading, Overdraw Reduction, Memory Streaming, Bindless Rendering, Render Graph,
1% Low FPS, Frame-Time Graph, Shader Compile Stutter, VRAM Budget
