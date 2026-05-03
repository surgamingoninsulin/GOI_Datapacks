Namespacing[#](#namespacing "Permalink to this heading")
========================================================

**Summary**

Adding friendly prefixes to names of content in your pack

**Required**

On file paths, tags, scores, teams, and storage

**Example**

`tcc` as a namespace for the `tcc.dummy` scoreboard

Namespacing is when you prefix your content with something in order to prevent the collision of names.

Your packs should have a consistent and clear namespace which can be attributed towards you. These can be based off of your pack name, your author name, some sort of abbreviation commonly attributed towards your pack, etc.

Examples[#](#examples "Permalink to this heading")
--------------------------------------------------

Here are a short list of namespaces currently used in the pack ecosystem.

*   `tcc` for ["The Creeper's Code"](https://smithed.dev/packs/creepermagnet_/tcc)
    
*   `rx.playerdb` for ["PlayerDB"](https://github.com/rx-modules/PlayerDB)
    

### Scoreboard[#](#scoreboard "Permalink to this heading")

My pack's name is "The Creeper's Code", so I'll use "tcc" as my prefix

```mecfunction
# Instead of
scoreboard objectives add dummy dummy
# You need to use
scoreboard objectives add tcc.dummy dummy 

```


Changes like this prevent other packs from overwriting your scores and tags.

### Storage[#](#storage "Permalink to this heading")

Namespacing storage is similar..

```mcfunction
# Instead of
data merge storage data {foo: "bar"}
# You should use
data merge storage tcc:data {foo: "bar"}

```


Things required to be prefixed[#](#things-required-to-be-prefixed "Permalink to this heading")
----------------------------------------------------------------------------------------------

*   File paths (`namespace:function` or `author.namespace:function`)
    
*   Tags `@e[tag=namespace.example]`
    
*   Scores
    
*   Teams
    
*   Storage
    
