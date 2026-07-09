; --- up_object_guard ----------------------------------------
; @done
; If the target cell holds no interactable object (value > $0F,
; e.g. empty $20) return; otherwise fall through to dispatch.
; In:  hl -> target cell
up_object_guard:
	ld a,$0F
	cp (hl)
	ret c

	jp up_object_dispatch
