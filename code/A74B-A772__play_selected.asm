; --- play_selected -----------------------------------------
; @done
; Plays a three-note flourish by patching play_note's two self-
; modified loop counts before each of three calls: (5,1)-ish pairs
; ($03/$03, $04/$02, $05/$01) give three descending/rising tones.
; Out: three-note sequence played via play_note
; Note: writes the SMC bytes at play_note.smc_hi+1 and play_note.smc_lo+1
play_selected:
	ld a,$03
	ld (play_note.smc_hi+1),a ; !!! set SMC
	ld a,$03
	ld (play_note.smc_lo+1),a ; !!! set SMC

	call play_note

	ld a,$04
	ld (play_note.smc_hi+1),a ; !!! set SMC
	ld a,$02
	ld (play_note.smc_lo+1),a ; !!! set SMC
	call play_note

	ld a,$05
	ld (play_note.smc_hi+1),a ; !!! set SMC
	ld a,$01
	ld (play_note.smc_lo+1),a ; !!! set SMC
	call play_note

	ret
