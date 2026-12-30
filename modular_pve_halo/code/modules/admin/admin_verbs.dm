/datum/controller/global_vars/Initialize()
	..()
	GLOB.admin_verbs_default += list(
		/client/proc/play_chapter_title,
	)

/client/add_admin_verbs()
	if(!admin_holder)
		return
	. = ..()
	if(CLIENT_HAS_RIGHTS(src, R_BUILDMODE))
		add_verb(src, list(
			/client/proc/toggle_droppod_menu,
		))

/client/remove_admin_verbs()
	. = ..()
	remove_verb(src, list(
		/client/proc/toggle_droppod_menu,
	))
