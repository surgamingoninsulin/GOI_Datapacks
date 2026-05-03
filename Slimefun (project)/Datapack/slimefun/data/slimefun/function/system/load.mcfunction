scoreboard objectives add sf.state dummy
scoreboard objectives add sf.timer dummy
scoreboard objectives add sf.lock dummy
scoreboard objectives add sf.debug dummy
scoreboard objectives add slimefun_help trigger

function slimefun:system/register_recipes

tellraw @a [{"text":"[Slimefun] ","color":"gold"},{"text":"A0.0.1 loaded. Use ","color":"green"},{"text":"/function slimefun:player/give_activator","color":"aqua"},{"text":" and ","color":"green"},{"text":"/trigger slimefun_help","color":"aqua"},{"text":" for guidance.","color":"green"}]
