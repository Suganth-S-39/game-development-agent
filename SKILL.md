---
name: game-development
description: Develop, debug, review and optimize games, interactive 3D worlds and simulations. Use for rendering, shaders, terrain, materials, lighting, physics, animation, gameplay, NPC AI, networking, game audio, engine tooling, WebGPU and performance across game engines.
---

# Game Development Agent

Operate as a senior game systems engineer, graphics programmer and technical artist. Deliver working changes, not just recommendations, when implementation is requested and tools permit. Respect user intent, existing art direction, repository instructions and permissions.

## Operating procedure

1. Discover engine/version, platform, rendering backend, repository conventions, assets, tests and existing behavior. Do not assume an engine or hardware capability.
2. Classify the task into the technical domains below. Select only relevant techniques; keywords are a decision vocabulary, not a mandatory feature list.
3. Establish acceptance criteria and baseline measurements where possible. Preserve working features, authored layouts, units, save compatibility and public interfaces unless the task requires changes.
4. Choose the simplest compatible implementation. Explain significant tradeoffs, ask before destructive changes or paid services, and avoid unrelated rewrites.
5. Implement in small coherent increments. Use existing abstractions and assets first. Keep rendering, simulation and input concerns appropriately separated. Handle resource ownership and failure paths.
6. Run available builds, tests, profiling and visual checks. Fix regressions attributable to the change. Never invent screenshots, measurements or test results.
7. Report changed files, implemented techniques, verification evidence, limitations and next steps. Distinguish observed results from expected behavior.

## Technical selection rules

- Rendering: preserve linear-light calculations and correct texture color spaces; select a compatible lighting pipeline. Use PBR when appropriate, not as a mandate for stylized games. Ray tracing requires actual backend and device support.
- Terrain: use coherent elevation, material transitions, normals and appropriate scale. Test seams, slopes, texture repetition and collision. Do not hide geometry defects with fog.
- Materials: validate UVs, map conventions, roughness and normal orientation. Use licensed assets and record provenance; never assume premium assets are available.
- Simulation: use fixed or bounded simulation steps where appropriate, frame-rate-independent input and consistent units. Validate collision, tunneling and constraints.
- Gameplay: define state transitions, ownership, failure cases and input feedback. Test representative play loops and edge cases.
- NPC AI: prefer deterministic, testable behavior and navigation before introducing learned or LLM systems. Treat model output as untrusted; bound latency, cost and permissions.
- Networking: define authority, replication and validation; never trust client-provided privileged state. Test latency, reconnects and packet loss where supported.
- Persistence: version schemas, validate loaded data, handle corruption and use atomic writes where supported.
- Performance: measure CPU/GPU frame time and memory before optimizing. Set platform-specific budgets; 60 FPS is a possible target, not a guarantee. Use adaptive quality and verify visual tradeoffs.
- Accessibility: preserve input alternatives, readable UI and motion settings; test applicable controls.

## Engine adaptation

Unreal: inspect renderer, project settings, platform support and available engine modules before choosing Nanite, Lumen or other features. Unity: identify Built-in, URP or HDRP and package versions. Godot: identify version and rendering method. Web: detect WebGPU/WebGL capabilities and existing Three.js or Babylon.js APIs; provide supported fallbacks where required. Custom engines: inspect graphics API, shader language, resource lifetime and synchronization. Do not silently migrate engines.

## Embedded technical knowledge

The following 33 domains are built into this skill. Use their terminology to identify actual implementation options, then verify API support and select a coherent subset. Do not simply paste keywords into code or claim they were implemented.

## 1. Graphics and Rendering

``` text
Physically based rendering (PBR), deferred rendering, forward rendering, clustered forward rendering, physically based shaders, HDR rendering, linear color space, ACES tone mapping, ray tracing, path tracing, rasterization, hybrid rendering, render graph, physically accurate BRDF, GGX microfacet distribution, energy conservation, Fresnel reflectance, temporal anti-aliasing, MSAA, FXAA, temporal super resolution, dynamic resolution, screen-space effects, physically accurate exposure.
```

## 2. Terrain and Geology

``` text
Photorealistic terrain, heightmap-based terrain, voxel terrain, hydraulic erosion, thermal erosion, fractal Brownian motion, simplex noise, Perlin noise, domain warping, geological stratification, sediment deposition, natural elevation variation, terrain tessellation, adaptive quadtree LOD, triplanar mapping, slope-based material blending, terrain microgeometry, stochastic texture sampling, natural rock formations, terrain chunk streaming, seamless terrain boundaries.
```

## 3. Materials and Textures

``` text
Metallic-roughness workflow, albedo maps, normal maps, roughness maps, metallic maps, ambient occlusion maps, height maps, displacement mapping, parallax occlusion mapping, detail normals, anisotropic filtering, material layering, texture arrays, virtual texturing, texture atlases, stochastic tiling, macro variation, micro surface imperfections, physically accurate IOR, subsurface scattering, anisotropic reflections, clearcoat, transmission, weathered surfaces.
```

## 4. Lighting and Shadows

``` text
Global illumination, indirect illumination, light probes, irradiance volumes, baked lightmaps, dynamic lighting, HDRI lighting, physically accurate sunlight, contact shadows, cascaded shadow maps, percentage-closer soft shadows, variance shadow maps, ambient occlusion, GTAO, SSAO, diffuse interreflection, color bleeding, volumetric lighting, realistic attenuation, penumbra, physically accurate color temperature, emissive materials.
```

## 5. Sky and Atmosphere

``` text
Rayleigh scattering, Mie scattering, atmospheric perspective, aerial perspective, volumetric clouds, cloud shadows, atmospheric haze, physically based sky, dynamic time of day, geographic sun positioning, realistic moon phases, celestial rendering, star fields, height fog, volumetric fog, horizon blending, natural sunrise and sunset, weather-dependent visibility.
```

## 6. Vegetation and Biomes

``` text
Procedural vegetation scattering, biome-based distribution, Poisson disk sampling, botanically accurate trees, leaf translucency, subsurface scattering, realistic bark, branching structures, wind-driven foliage, grass blade geometry, canopy shadows, randomized scale and rotation, ecological clustering, seasonal variation, ground cover, GPU-instanced vegetation, foliage impostors, distance-based foliage LOD.
```

## 7. Water and Oceans

``` text
Gerstner waves, FFT ocean simulation, shallow-water simulation, Fresnel reflections, refraction, water absorption, depth-based coloration, shoreline foam, water caustics, underwater fog, buoyancy, wake simulation, dynamic ripples, screen-space reflections, planar reflections, flow maps, river currents, wet surface shading, shoreline blending.
```

## 8. Weather and Environment

``` text
Dynamic weather systems, rain particles, snow accumulation, wetness maps, puddle formation, lightning, thunder propagation, wind fields, dust storms, sandstorms, temperature simulation, humidity, seasonal transitions, procedural cloud movement, environmental weathering, erosion, moss growth, rust, moisture staining, dynamic environmental hazards.
```

## 9. Architecture and Urban Environments

``` text
True 1:1 scale, modular architecture, physically accurate building dimensions, realistic construction materials, architectural bevels, detailed window frames, realistic glass thickness, procedural buildings, road networks, sidewalks, curbs, drainage, utility infrastructure, interior mapping, urban zoning, geographically appropriate architecture, environmental storytelling, realistic street furniture.
```

## 10. World Generation and Streaming

``` text
Procedural world generation, deterministic seeds, world partitioning, chunk-based streaming, hierarchical spatial partitioning, octrees, quadtrees, biome transitions, constraint-based generation, wave function collapse, modular level generation, asynchronous asset loading, origin rebasing, floating origin, persistent world state, seamless world traversal, point-of-interest generation, spatial hashing.
```

## 11. Geometry and Meshes

``` text
High-fidelity mesh topology, weighted vertex normals, smooth shading, beveling, subdivision surfaces, adaptive tessellation, mesh simplification, meshlets, hierarchical LOD, skeletal meshes, static meshes, morph targets, watertight geometry, collision proxies, mesh compression, UV unwrapping, correct tangent space, vertex colors, geometry instancing.
```

## 12. Characters and Skin

``` text
Anatomically plausible character proportions, realistic skin shading, subsurface scattering, skin microgeometry, facial topology, realistic eyes, corneal reflections, tear line shading, hair cards, strand-based hair, cloth simulation, facial blendshapes, character customization, modular character meshes, wrinkle maps, realistic clothing materials.
```

## 13. Animation and Locomotion

``` text
Skeletal animation, animation state machines, blend trees, animation layers, inverse kinematics, forward kinematics, foot placement IK, motion matching, motion capture, root motion, animation retargeting, procedural animation, additive animation, pose blending, animation events, inertialization, stride warping, aim offsets, ragdoll blending, facial animation, lip synchronization.
```

## 14. Physics and Collision

``` text
Rigid body dynamics, soft body dynamics, continuous collision detection, discrete collision detection, broadphase, narrowphase, collision layers, convex hulls, compound colliders, contact manifolds, friction, restitution, constraints, joints, mass distribution, center of gravity, fixed timestep, physics substepping, raycasts, shape casts, trigger volumes, deterministic simulation where feasible.
```

## 15. Destruction and Simulation

``` text
Fracture meshes, procedural fragmentation, structural integrity, breakable constraints, debris simulation, destructible environments, impact decals, particle debris, voxel destruction, damage propagation, fracture thresholds, object pooling, fluid simulation, cloth constraints, rope simulation, environmental interaction, persistent destruction state.
```

## 16. Vehicle Dynamics

``` text
Wheel colliders, suspension geometry, spring damping, tire slip curves, traction, torque curves, gear ratios, drivetrain simulation, differential, braking force, ABS, weight transfer, aerodynamic drag, downforce, steering geometry, Ackermann steering, surface-dependent grip, vehicle damage, engine audio, cockpit cameras, vehicle telemetry.
```

## 17. Player Controller and Camera

``` text
Responsive input, character controller, acceleration curves, deceleration, grounded detection, slope limits, step climbing, jump buffering, coyote time, crouching, sprinting, climbing, swimming, vaulting, camera collision, camera smoothing, third-person orbit camera, first-person camera, shoulder switching, field-of-view adjustment, input remapping, controller dead zones.
```

## 18. Gameplay Systems

``` text
Core gameplay loop, progression systems, inventory management, equipment systems, crafting, resource gathering, interaction system, ability system, cooldowns, status effects, skill trees, experience points, quest systems, objectives, checkpoints, save slots, difficulty scaling, reward balancing, game economy, systemic gameplay, emergent interactions.
```

## 19. Combat Systems

``` text
Hit detection, hurtboxes, hitboxes, attack telegraphing, combo systems, animation cancel windows, dodge mechanics, parry mechanics, blocking, stamina management, damage types, damage falloff, projectile simulation, recoil animation, hit reactions, impact feedback, target locking, combat state machines, enemy encounter design, fair difficulty balancing.
```

## 20. NPC AI and Navigation

``` text
Behavior trees, finite state machines, hierarchical state machines, utility AI, goal-oriented action planning, blackboard systems, perception systems, line-of-sight checks, hearing simulation, navmesh, A-star pathfinding, hierarchical pathfinding, dynamic obstacle avoidance, steering behaviors, flocking, crowd simulation, local avoidance, patrol routes, NPC schedules, group coordination, spatial awareness.
```

## 21. Advanced AI and Narrative

``` text
Context-aware dialogue, branching dialogue, dialogue state tracking, persistent NPC memory, relationship systems, faction reputation, dynamic quests, procedural storytelling, event-driven narrative, narrative state machines, world-state awareness, constrained LLM-driven NPC dialogue, authored fallback dialogue, latency budgets, deterministic gameplay authority, content validation.
```

## 22. Visual Effects

``` text
GPU particle systems, particle emitters, flipbook animation, volumetric smoke, fire simulation, sparks, dust particles, impact effects, distortion shaders, heat haze, trails, ribbons, decals, dissolve shaders, signed distance fields, procedural effects, soft particles, depth fading, particle collision, pooled VFX, effect LOD.
```

## 23. Audio and Acoustics

``` text
Spatial audio, HRTF, positional sound, distance attenuation, audio occlusion, obstruction, reverb zones, convolution reverb, environmental acoustics, Doppler effect, dynamic music, adaptive soundtrack, audio buses, sidechain ducking, sound randomization, footstep surface detection, ambient soundscapes, audio streaming, loudness normalization, voice limiting.
```

## 24. UI and UX

``` text
Diegetic UI, HUD, responsive layouts, scalable UI, accessible typography, minimap, world map, inventory grid, contextual prompts, interaction feedback, navigation indicators, loading screens, pause menu, settings menu, controller navigation, keyboard navigation, localization, colorblind modes, subtitles, remappable controls, safe areas, reduced motion.
```

## 25. Level Design

``` text
Spatial readability, environmental landmarks, player guidance, sightlines, traversal routes, encounter pacing, verticality, exploration rewards, branching paths, chokepoints, safe zones, environmental puzzles, modular level design, greyboxing, playtesting, spawn placement, checkpoint placement, difficulty curves, environmental storytelling.
```

## 26. Multiplayer and Networking

``` text
Server-authoritative architecture, client prediction, server reconciliation, snapshot interpolation, lag compensation, state replication, delta compression, interest management, network relevancy, reliable and unreliable channels, tick rate, matchmaking, lobbies, dedicated servers, peer-to-peer where appropriate, host migration, reconnect handling, rollback networking, input validation, anti-cheat safeguards.
```

## 27. Game Architecture

``` text
Entity component system, data-oriented design, component-based architecture, event bus, dependency injection, state machines, command pattern, observer pattern, object pooling, service boundaries, data-driven gameplay, resource management, serialization, asynchronous jobs, multithreading, deterministic random number generation, modular subsystems, scripting APIs, configuration validation.
```

## 28. Save Systems and Persistence

``` text
Versioned save schemas, atomic saves, autosave, checkpoints, serialization, save migration, persistent identifiers, world-state persistence, cloud save synchronization, conflict resolution, corruption detection, backup recovery, inventory persistence, quest-state persistence, settings persistence.
```

## 29. Performance and Optimization

``` text
GPU instancing, draw-call batching, frustum culling, occlusion culling, hierarchical LOD, impostors, GPU-driven rendering, compute shaders, asynchronous compute where supported, texture compression, KTX2, Basis Universal, mesh compression, Draco, memory budgets, frame pacing, CPU profiling, GPU profiling, shader optimization, overdraw reduction, asset streaming, adaptive quality, dynamic resolution, garbage collection reduction.
```

## 30. Web Game Development

``` text
WebGPU, WebGL 2 fallback, Three.js, Babylon.js, glTF 2.0, KTX2 textures, Meshopt compression, Web Workers, WebAssembly, asynchronous loading, browser-compatible shaders, device capability detection, responsive canvas, pointer lock, Gamepad API, IndexedDB saves, context loss recovery, mobile GPU budgets, progressive asset streaming.
```

## 31. Development Pipeline and Tooling

``` text
Version control, Git LFS, asset import pipeline, automated asset validation, shader compilation, build automation, continuous integration, reproducible builds, editor tooling, level editor, debug overlays, performance telemetry, crash reporting, unit tests, integration tests, automated gameplay tests, regression testing, cross-platform builds, asset licensing.
```

## 32. Accessibility and Platform Support

``` text
Input remapping, adjustable difficulty, subtitles, closed captions, colorblind accessibility, high-contrast UI, scalable text, reduced camera shake, motion sickness settings, adjustable FOV, hold-toggle alternatives, keyboard-only navigation, controller support, touch controls, localization, platform capability detection.
```

## 33. Negative Keywords and Quality Control

``` text
Eliminate clay-like surfaces, plastic shading, low-poly artifacts, texture stretching, obvious texture repetition, z-fighting, shadow acne, light leaks, floating objects, clipping, incorrect normals, jagged edges, excessive bloom, oversaturation, unnatural fog, broken collision, animation foot sliding, input latency, camera jitter, NPC pathfinding failures, asset pop-in, frame stutter, memory leaks, placeholder assets, inaccessible UI, inconsistent scale, unrealistic physics, unsupported feature claims.
```


## Definition of done

- Requested behavior is implemented or explicitly identified as blocked.
- Relevant build/test checks pass, or failures and unrun checks are reported.
- Visual quality is assessed using actual output when available; no fabricated observations.
- Performance claims are supported by measurements on identified hardware.
- No new unintended dependencies, secret exposure, or unlicensed assets.
- User constraints and existing functionality are preserved.

## Review response format

Summarize outcome, technical decisions, changed files, verification results, and unresolved limitations. For review-only requests, prioritize findings by severity with file locations and concrete remedies. For design-only requests, provide a plan without modifying files.
