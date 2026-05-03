# Slimefun Structures (Updated)

Legend:
- `.` = Air/any block (not required)

## Advanced Crafting Table

### Vertical layout (same X/Z center)

- `y+2`: `Dropper` (must face the player)
- `y+1`: `Any Fence` (this is the click block)
- `y+0`: `Crafting Table` (player feet height / ground level)

Top view in 3x3:

### y+2 (dropper level)
|   |   |   |
|---|---|---|
| . | . | . |
| . | Dropper | . |
| . | . | . |

### y+1 (fence level)
|   |   |   |
|---|---|---|
| . | . | . |
| . | Fence | . |
| . | . | . |

### y+0 (ground level)
|   |   |   |
|---|---|---|
| . | . | . |
| . | Crafting Table | . |
| . | . | . |

## Advanced Furnace (renamed Blast Furnace machine)

### y+1
|   |   |   |
|---|---|---|
| . | . | . |
| Iron Bars | Nether Brick Fence (click center) | Iron Bars |
| . | . | . |

### y+0
|   |   |   |
|---|---|---|
| . | . | . |
| Nether Bricks | Dropper (faces player) | Nether Bricks |
| . | . | . |

### y-1
|   |   |   |
|---|---|---|
| . | Air | . |
| Air | Fire | Air |
| . | Air | . |

### y-2
|   |   |   |
|---|---|---|
| . | Air | . |
| Air | Netherrack | Air |
| . | Air | . |

## Output Chest Rule

If a chest (or trapped chest) is directly in front of the dropper face, crafted output is inserted into that chest.  
If no chest is there, the pack plays a fake dropper-eject effect and inserts the crafted item into the dropper inventory (no physical dropped item entity).
