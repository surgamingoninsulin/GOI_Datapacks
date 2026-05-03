#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Tellraw
$tellraw @a ["", \
    {bold: true, color: "gray", translate: "\n|"}, " ", {color: "yellow", fallback: "%s has been reloaded", translate: "dataPack.minecraft.reload", with: [{translate: "Data API"}]}, \
    {bold: true, color: "gray", translate: "\n|"}, " ", {color: "aqua", fallback: "Build v%s", translate: "dataPack.minecraft.build_number", with: ["$(build)"]}, \
    {bold: true, color: "gray", translate: "\n|"}, " ", {color: "green", translate: "%s $(minecraft)\n", with: [{translate: "advancements.story.root.title"}]}]