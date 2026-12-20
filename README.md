# Lumenstone Shader

A Metal shader pack for **Minecraft Java 26.3 on Apple Silicon**. It traces sunlight, bounces light off nearby blocks, and lets stained glass color the light that reaches the other side.

**0.5.0** · [Download the shader ZIP](https://raw.githubusercontent.com/maxdaryan/Lumenstone-Shader/main/dist/Lumenstone.zip) · [Installation](#installation) · [Grass in shade](#grass-under-a-roof)

**Runtime required.** This shader uses pack format 6 and needs `lumenstone-runtime-0.5.0+26.3.jar`. Check the [runtime downloads](https://github.com/maxdaryan/Lumenstone-Mod/tree/main/dist) for that version. The 0.4.1 runtime cannot load this ZIP.

If you use **0.4.1**, download its [matching shader ZIP](https://raw.githubusercontent.com/maxdaryan/Lumenstone-Shader/6639b2962684b35b153d665a7eee70f23d8a776a/dist/Lumenstone.zip) and [runtime JAR](https://raw.githubusercontent.com/maxdaryan/Lumenstone-Mod/main/dist/lumenstone-runtime-0.4.1+26.3.jar).

## Grass shadows

Press **J** in a world to toggle the shadows cast by grass and seagrass. Grass under a tree or roof still takes on a darker, cooler green with this switch off. The shortcut saves the change. Rebind it under **Controls → Key Binds → Miscellaneous → Toggle grass shadows**. For a preview, use **U → Optics → Grass shadows** and choose **Apply** or **Cancel**. The adjacent **Other plants** switch controls flowers, ferns, crops, vines and kelp. Grass block textures stay the same.

## Shadow edges and colored light

| Previous shadow | Filtered shadow |
|---|---|
| ![Visible steps and breaks where the blue wall meets the floor](screenshots/shadow-63-before.png) | ![A continuous thin contact shadow and cleaner diagonal on the quartz](screenshots/shadow-63.png) |

Open the images at full size. These captures use the same 63% tracing resolution and zero softness. Look along the blue wall and the right edge of the large shadow. **U → Performance → Denoiser**, **History** and **Filter mix** control smoothing. **Lighting → Crisp shadows** controls contrast separately.

![Sixteen stained glass colors lit by sea lanterns above polished iron](screenshots/glass-palette.png)

The upper rows are full blocks. The bottom row uses connected panes. **Optics → Glass tint** filters the rays crossing each dye. **Luster** shows the filtered reflections in the iron floor. Water also picks up nearby glass in its sky and shoreline reflections. The final color depends on the source, the reflecting surface and the angle.

| Previous off-hand torch | Updated off-hand torch |
|---|---|
| ![A washed out quartz floor in mixed light](screenshots/mixed-torch-before.png) | ![Visible brick joints in the floor and different colors around the two lanterns](screenshots/mixed-torch.png) |

The torch is in the off hand in both images. Look at the quartz floor and the white calcite panel between the lanterns. **Lights → Hand lights** controls held sources in either hand.

## Water and sky in 0.5.0

![Sunset colors reflected in a pond beside a wooden pier](screenshots/look-dusk.png)

Press **U → Look** to control the Overworld sky, volumetric clouds, haze, bloom, voxel glow and water. The sun and moon keep their Minecraft textures.

| Sunlit clouds | Moonlit clouds |
|---|---|
| ![Bright tops and shaded cloud bases](screenshots/look-clouds.png) | ![Moonlight on a blue cloud bank](screenshots/look-moon.png) |

The same reef changes color and clarity across 56 Overworld biomes. Compare the coral under warm, cold and murky water. The last image shows a continuous transition. Switch **Biome water** off to use tropical colors everywhere.

| Warm ocean | Frozen ocean |
|---|---|
| ![Turquoise over sand](screenshots/look-water-warm_ocean.png) | ![Pale blue over the same sand](screenshots/look-water-frozen_ocean.png) |
| Swamp | Warm ocean meeting ocean |
| ![Muted olive water](screenshots/look-water-swamp.png) | ![Blended water colors across a biome boundary](screenshots/look-water-border.png) |

Reflections approximate nearby banks and sky on still water. The shader uses its own Metal implementation inspired by [Photon](https://github.com/sixthsurge/photon) and Rethinking Voxels. Neither reference pack is required.

## Stained glass

![Three sea lanterns shine through blue, lime and red glass panes, casting overlapping colors across a quartz floor.](screenshots/stained-glass.png)

**Follow the light across the floor.** The three sea lanterns are identical. The panes filter their light, and **Glass diffusion** softens the boundaries where the colors meet. The image above uses the default 80% setting.

| Glass tint off | Glass tint on, diffusion at 0% |
| --- | --- |
| ![The floor stays pale under all three colors of glass.](screenshots/glass-neutral.png) | ![Blue, green and red bands have sharp edges on the floor.](screenshots/glass-sharp.png) |

## Installation

Use an Apple Silicon Mac with hardware ray tracing (Apple GPU family 9 or newer). Tested on an M4 with arm64 Java 25, Fabric Loader 0.19.5, Fabric API 0.168.0+26.3 and Sodium 0.9.3.

1. Close Minecraft and open your Fabric 26.3 instance’s Minecraft folder.
2. Put Fabric API and `lumenstone-runtime-0.5.0+26.3.jar` in `mods/`. Remove older Lumenstone runtime JARs from that folder.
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

### Grass under a roof

| Open sky | Roof overhead |
|---|---|
| ![The grass clump on the right in direct sun.](screenshots/grass-open.png) | ![With a roof in place the clump and ground both darken.](screenshots/grass-roof.png) |

The camera stays in the same spot. Look at the grass on the right. Both shots have grass shadows turned off with **J**. The roof still shades the blades.

### Shadow edges on grass

| Crisp shadows off | Crisp shadows on |
| --- | --- |
| ![A soft transition leads into the shade under a stone overhang.](screenshots/sun-soft.png) | ![The overhang casts a darker shadow with a distinct edge beside the sunlit grass.](screenshots/sun-crisp.png) |

Follow the diagonal edge to the right of the crosshair. **Lighting → Crisp shadows** keeps the sunlit patch bright while deepening the shade. Set **Softness** to **0** for the hardest sunlight. Grass shadows are on in both shots.

### Light underwater

| Underwater off | Underwater on |
| --- | --- |
| ![Two sea lanterns sit on a blue pool floor in front of a visible wall.](screenshots/water-off.png) | ![Bands of light cross the pool floor and the distant wall fades into blue haze.](screenshots/water-on.png) |

Look between the two sea lanterns. Slots in the roof let sunlight through. **Optics → Underwater** scatters that light through the water. **Water density** controls how quickly distant details fade.

| Grass shadows off | Grass shadows on |
| --- | --- |
| ![A lantern lights gravel on both sides of a row of seagrass.](screenshots/seagrass-off.png) | ![Seagrass casts narrow shadows across the gravel to the right of the lantern.](screenshots/seagrass-on.png) |

At midnight the lantern is the only light here. **Optics → Grass shadows** lets individual blades interrupt the light. Look at the gravel beyond the nearest clump. Very thin or animated blades can differ from their shadows because the shader samples a 16 × 16 mask from the first texture frame.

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

The script compiles [the Metal source](native/lumen.metal), checks a ray hit and miss on the GPU, and writes `build/shaderpacks/Lumenstone.zip`. The pack uses [format 6](pack/lumenstone.json). Pair it with the matching 0.5.0 runtime.

[Apache License 2.0](LICENSE)
