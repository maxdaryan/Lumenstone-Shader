# Lumenstone Shader

A Metal shader pack for **Minecraft Java 26.3 on Apple Silicon**. It traces sunlight, bounces light off nearby blocks, and lets stained glass color the light that reaches the other side.

**0.4.1** · [Download the shader ZIP](https://raw.githubusercontent.com/maxdaryan/Lumenstone-Shader/main/dist/Lumenstone.zip) · [Download the required runtime JAR](https://raw.githubusercontent.com/maxdaryan/Lumenstone-Mod/main/dist/lumenstone-runtime-0.4.1+26.3.jar) · [Installation](#installation)

## Stained glass

![Three sea lanterns shine through blue, lime and red glass panes, casting overlapping colors across a quartz floor.](screenshots/stained-glass.png)

**Follow the light across the floor.** The three sea lanterns are identical. The panes filter their light, and **Glass diffusion** softens the boundaries where the colors meet. The image above uses the default 80% setting.

| Glass tint off | Glass tint on, diffusion at 0% |
| --- | --- |
| ![The floor stays pale under all three colors of glass.](screenshots/glass-neutral.png) | ![Blue, green and red bands have sharp edges on the floor.](screenshots/glass-sharp.png) |

## Installation

Use an Apple Silicon Mac with hardware ray tracing (Apple GPU family 9 or newer). Tested on an M4 with arm64 Java 25, Fabric Loader 0.19.5, Fabric API 0.168.0+26.3 and Sodium 0.9.3.

1. Close Minecraft and open your Fabric 26.3 instance’s Minecraft folder.
2. Put Fabric API and `lumenstone-runtime-0.4.1+26.3.jar` in `mods/`. Remove older Lumenstone runtime JARs from that folder.
3. Put **`Lumenstone.zip`** in `shaderpacks/`. Keep the filename and leave the ZIP intact.
4. Launch with **Vulkan** selected in Video Settings. Restart Minecraft if you change the backend.
5. Enter a world and press **U**. On **Overview**, switch **Shaders** on and select **Apply**. Press **K** to compare with the original lighting.

The [Lumenstone runtime](https://github.com/maxdaryan/Lumenstone-Mod) loads this pack directly. Sodium is optional. If you use Iris, disable its active shader pack to let Lumenstone run.

## What the settings change

These in-game comparisons use the same camera with one setting changed. Open either image for the full-size view.

### Sunlight through small openings

| Gap shadows off | Gap shadows on |
| --- | --- |
| ![A few straight shadows fall across the left side of the quartz floor.](screenshots/gaps-off.png) | ![The grates and trapdoors project rows of small bright openings onto the right side.](screenshots/gaps-on.png) |

Look at the right half of the floor. **Optics → Gap shadows** checks the shape and transparent parts of overhead blocks. Sunlight passes through the holes in the copper grates and oak trapdoors.

### Shadow edges on grass

| Crisp shadows off | Crisp shadows on |
| --- | --- |
| ![A soft transition leads into the shade under a stone overhang.](screenshots/sun-soft.png) | ![The overhang casts a darker shadow with a distinct edge beside the sunlit grass.](screenshots/sun-crisp.png) |

Follow the diagonal edge to the right of the crosshair. **Lighting → Crisp shadows** keeps the sunlit patch bright while deepening the shade. Set **Softness** to **0** for the hardest sunlight. Plant shadows are on in both shots.

### Light underwater

| Underwater off | Underwater on |
| --- | --- |
| ![Two sea lanterns sit on a blue pool floor in front of a visible wall.](screenshots/water-off.png) | ![Bands of light cross the pool floor and the distant wall fades into blue haze.](screenshots/water-on.png) |

Look between the two sea lanterns. Slots in the roof let sunlight through. **Optics → Underwater** scatters that light through the water. **Water density** controls how quickly distant details fade.

| Plant shadows off | Plant shadows on |
| --- | --- |
| ![A lantern lights gravel on both sides of a row of seagrass.](screenshots/seagrass-off.png) | ![Seagrass casts narrow shadows across the gravel to the right of the lantern.](screenshots/seagrass-on.png) |

At midnight the lantern is the only light here. **Optics → Plant shadows** lets individual blades interrupt the light. Look at the gravel beyond the nearest clump. Very thin or animated blades can differ from their shadows because the shader samples a 16 × 16 mask from the first texture frame.

### Iron, diamond and gold

| Luster off | Luster on |
| --- | --- |
| ![Iron, diamond and gold blocks have a dark band along the bottom row.](screenshots/luster-off.png) | ![The bright floor reflects along the lower blocks, with a warm highlight on gold.](screenshots/luster-on.png) |

Look along the bottom row. **Optics → Luster** adds reflections of solid terrain and highlights that shift as you move. Turn down **Luster strength** for a more matte finish.

## Choosing a tracing mode

**Hybrid RT** traces sunlight and shadows. Start with **Balanced** for everyday play. **Limited Path Tracing** adds indirect light. Select **Quality** and enable **Lighting → Indirect** to see color bounce between nearby surfaces. Start with one sample and one bounce. Increase **Bounces** to two for a second transfer of light.

See the [runtime controls and screenshots](https://github.com/maxdaryan/Lumenstone-Mod#controls) for handheld lights, foliage and performance settings.

## Build the shader

On a supported Mac with Apple’s command-line developer tools installed, run the following from the repository root.

```sh
./scripts/build.sh
```

The script compiles [the Metal source](native/lumen.metal), checks a ray hit and miss on the GPU, and writes `build/shaderpacks/Lumenstone.zip`. The pack uses [format 5](pack/lumenstone.json). Pair it with the matching 0.4.1 runtime.

[Apache License 2.0](LICENSE)
