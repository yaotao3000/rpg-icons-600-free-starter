# 60 free RPG inventory icons & five rarity frames

**[Preview the icon collection](https://small-hours-assets.vercel.app/inventory-filter-icons)**  ·  [Download this free starter](https://github.com/yaotao3000/rpg-icons-600-free-starter/releases/tag/v2.0.0)  ·  [Full 600-icon collection on itch.io](https://yaotao3000.itch.io/inventory-filter-icons)

![60 free RPG inventory icons & five rarity frames in the working Godot 4 demo](preview.png)

Pick an item to see it at full size. Pin a few favorites, then replace a frame to change how an item reads. The grid above uses all **60 starter designs** across twelve categories.

## Open the backpack

Download [v2.0.0](https://github.com/yaotao3000/rpg-icons-600-free-starter/releases/tag/v2.0.0), extract the whole folder and import `engines/godot4/project.godot` into Godot 4. Press **F5**. Click a slot or use the arrow keys to inspect it. Pinned items glow mint until you unpin them or leave the demo. The preview was captured in Godot 4.6.

The demo loads PNGs from the neighboring `framed/` folder on desktop. For an exported game, copy the items you use under `res://` and reference the imported textures. You can use the art without the demo.

| Need | Start here |
| --- | --- |
| Edit line weight or color | [60 SVG masters](art/svg) on 64-unit canvases |
| Fill a toolbar | [360 transparent PNGs](art/png) in Light, Dark and Accent, each at 64 and 128 px |
| Populate a loot table | [60 pre-framed items](framed) at 128 px |
| Assign your own tiers | [Five empty bases](frames) in iron, emerald, sapphire, amethyst and gold |
| Use a database index | [RPG Maker sheet and JSON](rpg-maker) |

## Build a slot at 128 px

Center an 80 × 80 Light icon over a 128 × 128 frame. That leaves 24 px on each side. Swap the base to change rarity while keeping the same item ID. Use the Dark palette on paper and the Accent palette on a dark inventory panel.

**Unity and GameMaker** · Import a PNG as a sprite with transparency and use a centered pivot. Place the frame and glyph on separate layers for dynamic rarity. For a static slot, use the matching pre-framed PNG.

**RPG Maker MV/MZ** · The 512 px-wide sheet has 16 columns of 32 px cells. Cell 0 is clear, and IDs 1–60 map to the supplied JSON. In an existing game, back up `img/system/IconSet.png`. Append the starter below the existing sheet on a row boundary to keep old references intact. Add `16 × old row count` to each starter index. A sheet with eight old rows shifts the first design from 1 to 129.

Small Hours created these vector paths and procedural frames. AI assisted with SVG paths, code and documentation. The preview is a capture of this starter's Godot inventory.

## License

[MIT](LICENSE) for code and documentation. [CC BY 4.0](CREDITS.md) for the starter assets. Commercial use is welcome with the applicable notices. See the [copyable credit](CREDITS.md).
