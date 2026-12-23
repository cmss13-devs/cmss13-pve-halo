// Weapons

/datum/equipment_preset/proc/add_vk78(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/rifle/halo/vk78(new_human), WEAR_J_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/storage/webbing/m52b/mag/vk78(new_human), WEAR_ACCESSORY)
	var/random_magcount = rand(6, 10)
	for(var/i in 1 to random_magcount)
		new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/halo/vk78(new_human), WEAR_IN_BELT)

/datum/equipment_preset/proc/add_ma3a(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/rifle/halo/ma3a(new_human), WEAR_J_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/storage/webbing/m52b/mag/ma3a(new_human), WEAR_ACCESSORY)
	var/random_magcount = rand(6, 10)
	for(var/i in 1 to random_magcount)
		new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/halo/ma3a(new_human), WEAR_IN_BELT)

/datum/equipment_preset/proc/add_dmr(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/rifle/halo/dmr(new_human), WEAR_J_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/storage/webbing/m52b/mag/dmr(new_human), WEAR_ACCESSORY)
	var/random_magcount = rand(5, 8)
	for(var/i in 1 to random_magcount)
		new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/halo/dmr(new_human), WEAR_IN_BELT)

// Partisans. They aren't as uniform as the other insurgent type.

//suits
/datum/equipment_preset/proc/add_innie_ueg_suit(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return
	var/suitpath = pick(
		/obj/item/clothing/suit/marine/unsc/insurrection,
		/obj/item/clothing/suit/marine/unsc/police,
		/obj/item/clothing/suit/marine/lamp,
		/obj/item/clothing/suit/armor/bulletproof,
		/obj/item/clothing/suit/armor/vest/pilot,
		/obj/item/clothing/suit/armor/vest/ballistic,
		/obj/item/clothing/suit/storage/windbreaker/windbreaker_green,
		/obj/item/clothing/suit/storage/windbreaker/windbreaker_brown,
		/obj/item/clothing/suit/storage/windbreaker/windbreaker_blue,
		)
	new_human.equip_to_slot_or_del(new suitpath, WEAR_JACKET)

//hats
/datum/equipment_preset/proc/add_innie_ueg_helmet(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return
	var/helmetpath = pick(
		/obj/item/clothing/head/durag/black,
		/obj/item/clothing/head/durag,
		/obj/item/clothing/head/skullcap,
		/obj/item/clothing/head/cmcap,
		/obj/item/clothing/head/cmcap/khaki,
		/obj/item/clothing/head/cmcap/bridge,
		/obj/item/clothing/head/cmcap/boonie,
		/obj/item/clothing/head/cmcap/boonie/tan,
		/obj/item/clothing/head/headband,
		/obj/item/clothing/head/headband/red,
		/obj/item/clothing/head/headband/red,
		/obj/item/clothing/head/headband/tan,
		/obj/item/clothing/head/headband/gray,
		/obj/item/clothing/head/headband/rebel,
		/obj/item/clothing/head/cowboy,
		/obj/item/clothing/head/cowboy/light,
		/obj/item/clothing/head/uppcap/beret/guerilla,
		/obj/item/clothing/head/headset,
		/obj/item/clothing/head/welding,
		/obj/item/clothing/head/hardhat/white,
		/obj/item/clothing/head/hardhat/dblue,
		/obj/item/clothing/head/helmet/marine/unsc/insurrection,
		/obj/item/clothing/head/helmet/marine/unsc/police,
		)
	new_human.equip_to_slot_or_del(new helmetpath, WEAR_HEAD)

// Insurgents. Uniformed and somewhat trained.

/datum/equipment_preset/proc/add_insurgent_basics(mob/living/carbon/human/new_human)
	new_human.undershirt = "undershirt"
	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/distress/CLF(new_human), WEAR_L_EAR)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/under/colonist/boilersuit/khaki(new_human), WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/marine, WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/marine/civilian/knife(new_human), WEAR_FEET)

/datum/equipment_preset/proc/add_insurgent_backpack(mob/living/carbon/human/new_human, insurgent_backpack_type)
	if(!istype(new_human))
		return
	switch(insurgent_backpack_type)
		if("regular")
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/marine/satchel(new_human), WEAR_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/tool/shovel/etool/folded(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/mre(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/drinks/flask/canteen(new_human), WEAR_IN_BACK)
		if("covsupply")
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/marine/satchel(new_human), WEAR_BACK)
		if("technician")
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/marine/engineerpack/welder_chestrig(new_human), WEAR_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/mre(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/drinks/flask/canteen(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/roller/bedroll(new_human), WEAR_IN_BACK)
		if("medic")
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/marine/satchel/medic(new_human), WEAR_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/mre(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/drinks/flask/canteen, WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/tool/surgery/surgical_line(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/tool/surgery/synthgraft(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/device/healthanalyzer/halo(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/syringe/halo(new_human), WEAR_IN_BACK)
		if("marksman")
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/marine/satchel(new_human), WEAR_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/tool/shovel/etool/folded(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/mre(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/drinks/flask/canteen(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/roller/bedroll(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/pistol/halo/m6c(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/pistol/halo/m6c(new_human), WEAR_IN_BACK)
		if("squadleader")
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/marine/satchel(new_human), WEAR_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/mre(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/drinks/flask/canteen(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/tear_packet/medical_packet(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/tool/crowbar(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/tool/shovel/etool/folded(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/device/binoculars/civ(new_human), WEAR_IN_BACK)
		if("elite")
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/marine/satchel/unsc(new_human), WEAR_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/mre(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/drinks/flask/canteen(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/tear_packet/medical_packet(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/tool/crowbar/tactical(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/tool/shovel/etool/folded(new_human), WEAR_IN_BACK)

/datum/equipment_preset/proc/add_standard_insurgent_gear(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return
	if(prob(90)) // if the insurgent wears a helmet or not
		new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/unsc/insurrection(new_human), WEAR_HEAD)
	if(prob(20))
		new_human.equip_to_slot_or_del(new /obj/item/clothing/mask/rebreather/scarf, WEAR_FACE)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/marine/unsc/insurrection(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/greaves/insurrection(new_human), WEAR_ACCESSORY)

	new_human.equip_to_slot_or_del(new /obj/item/storage/belt/marine(new_human), WEAR_WAIST)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/flare/unsc/full(new_human), WEAR_R_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid/full/alternate, WEAR_L_STORE)

/datum/equipment_preset/proc/add_technician_insurgent_gear(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return

	new_human.equip_to_slot_or_del(new /obj/item/clothing/head/cmcap/halo/insurrection(new_human), WEAR_HEAD)

	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/marine/unsc/insurrection(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/greaves/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/groin/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/storage/tool_webbing/small/equipped(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/armband/engine(new_human), WEAR_ACCESSORY)

	new_human.equip_to_slot_or_del(new /obj/item/storage/belt/marine(new_human), WEAR_WAIST)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid/full/alternate, WEAR_L_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/construction/sandbag_pouch(new_human), WEAR_R_STORE)

/datum/equipment_preset/proc/add_medic_insurgent_gear(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return
	if(prob(50))
		new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/unsc/insurrection/variant_2(new_human), WEAR_HEAD)
	else
		new_human.equip_to_slot_or_del(new /obj/item/clothing/head/cmcap/halo/insurrection(new_human), WEAR_HEAD)

	if(prob(20))
		new_human.equip_to_slot_or_del(new /obj/item/clothing/mask/rebreather/scarf, WEAR_FACE)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/hud/health(new_human), WEAR_EYES)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/marine/unsc/insurrection(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/greaves/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/groin/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/neckguard/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/armband/medgreen(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/storage/belt/medical/unsc/full(new_human), WEAR_WAIST)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid/full/alternate, WEAR_L_STORE)

/datum/equipment_preset/proc/add_specialist_insurgent_gear(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return

	if(prob(60))
		new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/unsc/insurrection/variant_2(new_human), WEAR_HEAD)
	else
		new_human.equip_to_slot_or_del(new /obj/item/clothing/head/beret/cm/tan(new_human), WEAR_HEAD)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/marine/unsc/insurrection(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/greaves/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/groin/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/neckguard/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/bracers/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/storage/belt/marine(new_human), WEAR_WAIST)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/storage/droppouch, WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/storage/box/mre(new_human), WEAR_IN_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid/full/alternate, WEAR_L_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/flare/unsc/full(new_human), WEAR_R_STORE)

/datum/equipment_preset/proc/add_marksman_insurgent_gear(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return

	if(prob(25))
		new_human.equip_to_slot_or_del(new /obj/item/clothing/mask/rebreather/scarf/tacticalmask/tan, WEAR_FACE)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/head/cmcap/boonie/tan(new_human), WEAR_HEAD)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/marine/unsc/insurrection(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/greaves/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/storage/belt/marine(new_human), WEAR_WAIST)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid/full/alternate(new_human), WEAR_L_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/pistol/unsc(new_human), WEAR_R_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/pistol/halo/m6c/m4a(new_human), WEAR_IN_R_STORE)

/datum/equipment_preset/proc/add_squadleader_insurgent_gear(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return

	if(prob(50))
		new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/unsc/insurrection/variant_2(new_human), WEAR_HEAD)
	else
		new_human.equip_to_slot_or_del(new /obj/item/clothing/head/cmcap/halo/insurrection(new_human), WEAR_HEAD)

	if(prob(25))
		new_human.equip_to_slot_or_del(new /obj/item/clothing/mask/cigarette/cigar, WEAR_FACE)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/marine/unsc/insurrection(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/greaves/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/pads/unsc/bracers/insurrection(new_human), WEAR_ACCESSORY)
	new_human.equip_to_slot_or_del(new /obj/item/storage/belt/marine(new_human), WEAR_WAIST)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid/full/alternate, WEAR_L_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/flare/unsc/full(new_human), WEAR_R_STORE)

/datum/equipment_preset/proc/add_elite_insurgent_gear(mob/living/carbon/human/new_human)
	if(!istype(new_human))
		return
	if(prob(90)) // if the insurgent wears a helmet or not
		var/random_elite_helmet = pick(/obj/item/clothing/head/helmet/marine/unsc/insurrection/odst,
			/obj/item/clothing/head/helmet/marine/unsc/insurrection/odst/variant_2,
			/obj/item/clothing/head/helmet/marine/unsc/insurrection/odst/variant_3,
			/obj/item/clothing/head/helmet/marine/unsc/insurrection/odst/variant_4,
			/obj/item/clothing/head/helmet/marine/unsc/insurrection/odst/variant_5,
			/obj/item/clothing/head/cmcap/halo/insurrection,
			/obj/item/clothing/head/durag,
			/obj/item/clothing/head/beret/cm/tan,
			/obj/item/clothing/head/helmet/marine/unsc/insurrection,
			/obj/item/clothing/head/helmet/marine/unsc/insurrection/variant_2,
			/obj/item/clothing/head/headband/red,
			/obj/item/clothing/head/headband/tan,
			/obj/item/clothing/head/headband,
			/obj/item/clothing/head/cowboy)
		new_human.equip_to_slot_or_del(new random_elite_helmet(new_human), WEAR_HEAD)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/marine/unsc/odst/insurrection(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/storage/belt/marine(new_human), WEAR_WAIST)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/flare/unsc/full(new_human), WEAR_R_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid/full/alternate, WEAR_L_STORE)
