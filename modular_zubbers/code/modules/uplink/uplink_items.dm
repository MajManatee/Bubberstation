/datum/uplink_item/New()
	. = ..()
	if(limited_stock > 0 || limited_discount_stock > 1)
		limited_discount_stock = 1

/datum/uplink_item/device_tools/illegal_ammo_disk
	name = "Illegal Ammo Design Disk"
	desc = "A design disk for an autolathe that permits it to print all types of 10mm and .357 ammunition."
	item = /obj/item/disk/design_disk/illegal_ammo
	cost = 4

/obj/item/disk/design_disk/illegal_ammo
	name = "Illegal Ammo Design Disk"
	desc = "A disk containing designs for both standard and non-standard 10mm and .357 bullet designs."
	icon_state = "datadisk1"
	var/list/ammo_types = list(/datum/design/c10mm/disk, /datum/design/c10mm/cs/disk, /datum/design/c10mm/sp/disk, /datum/design/c10mm/ap, /datum/design/c10mm/hp, /datum/design/c10mm/inc, /datum/design/c10mm/emp,
								/datum/design/box_a357/disk, /datum/design/box_a357/ironfeather/disk, /datum/design/box_a357/nutcracker, /datum/design/box_a357/metalshock, /datum/design/box_a357/heartpiercer, /datum/design/box_a357/wallstake)

/obj/item/disk/design_disk/illegal_ammo/Initialize(mapload)
	. = ..()
	max_blueprints = ammo_types.len
	for(var/design in ammo_types)
		var/datum/design/new_design = design
		blueprints += new new_design
