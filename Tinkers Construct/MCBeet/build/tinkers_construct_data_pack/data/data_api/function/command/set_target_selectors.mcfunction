#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Set Target
$execute unless data $(type) $(target) $(nbt).target if data $(type) $(target) $(nbt).block run data modify $(type) $(target) $(nbt).target set from $(type) $(target) $(nbt).block
$execute unless data $(type) $(target) $(nbt).target if data $(type) $(target) $(nbt).entity run data modify $(type) $(target) $(nbt).target set from $(type) $(target) $(nbt).entity
$execute unless data $(type) $(target) $(nbt).target if data $(type) $(target) $(nbt).storage run data modify $(type) $(target) $(nbt).target set from $(type) $(target) $(nbt).storage
$execute unless data $(type) $(target) $(nbt).target if data $(type) $(target) $(nbt).slot run data modify $(type) $(target) $(nbt).target set value "@s"

# Set Type
$execute unless data $(type) $(target) $(nbt).type if data $(type) $(target) $(nbt).block run data modify $(type) $(target) $(nbt).type set value "block"
$execute unless data $(type) $(target) $(nbt).type if data $(type) $(target) $(nbt).entity run data modify $(type) $(target) $(nbt).type set value "entity"
$execute unless data $(type) $(target) $(nbt).type if data $(type) $(target) $(nbt).storage run data modify $(type) $(target) $(nbt).type set value "storage"
$execute unless data $(type) $(target) $(nbt).type if data $(type) $(target) $(nbt).slot run data modify $(type) $(target) $(nbt).type set value "entity"

# Close
$data remove $(type) $(target) $(nbt).block
$data remove $(type) $(target) $(nbt).entity
$data remove $(type) $(target) $(nbt).storage