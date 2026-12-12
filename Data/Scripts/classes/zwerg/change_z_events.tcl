$start
$replace
	handle_event evt_task_useitem {
		evt_task_useitem_proc
	}
$with
	// Recycling: the Alt-click sends evt_task_useitem with -text1 recycle or recyclebuilding.
	// No own events: the game has room for only 128 event names and the vanilla scripts already use 125.
	handle_event evt_task_useitem {
		switch -- [event_get this -text1] {
			recycle {evt_task_recycle_proc}
			recyclebuilding {evt_task_recyclebuilding_proc}
			default {evt_task_useitem_proc}
		}
	}
$end

$start
$before

	// Benutzten von Items
$put
	proc recycle_preparation {} {
		global event_log
		global last_event event_repeat last_userevent_time

		if {$event_log} {
			log "[get_objname this] getting event EVT_TASK_RECYCLE"
		}

		set evtitem [event_get this -subject1]
		if {[obj_valid $evtitem] == 0} {
			return -1
		}

		//remove all tasks
		gnome_failed_work this
		tasklist_clear this
		kill_all_ghosts
		stop_prod
		state_triggerfresh this task

		set this_event "recycle $evtitem"
		if {$this_event==$last_event} {set event_repeat 1}
		set last_event $this_event
		notify_userevent

		//set icons
		set_objworkicons this recycling [get_objclass $evtitem]
		
		//change hat
		prod_change_muetze metal
		
		return $evtitem
	}

	proc evt_task_recycle_proc {} {
		set evtitem [recycle_preparation]
		if {$evtitem >= 0} {
			//recycle it
			tasklist_add this "call_method $evtitem recycle [get_ref this]"
		}
	}
	proc evt_task_recyclebuilding_proc {} {
		set evtitem [recycle_preparation]
		if {$evtitem >= 0} {
			//recycle it
			tasklist_add this "call_method $evtitem recycle_building [get_ref this]"
			log "after task"
		}
	}


$end