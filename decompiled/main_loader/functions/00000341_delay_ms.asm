; ============================================================================
; Function: delay_ms
; Address:  0x00000341 - 0x00000359 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0x000003F2 (cmd_dispatch) [Code_Near_Call]
; ============================================================================

delay_ms:
  ; XREF IN: 0x000003F2(Code_Near_Call)
  00000341  6040              sub     #4, sp
loc_343:
  ; XREF IN: 0x00000355(Code_Near_Jump)
  00000343  F80A5C12          mov.l   #125Ch, 4+var_4[sp]
loc_347:
  ; XREF IN: 0x00000351(Code_Near_Jump)
  00000347  EC0E              mov.l   4+var_4[sp], r14
  00000349  601E              sub     #1, r14
  0000034B  E30E              mov.l   r14, 4+var_4[sp]
  0000034D  EC05              mov.l   4+var_4[sp], r5
  0000034F  6105              cmp     #0, r5
  00000351  21F6              bne.b   loc_347  ; XREF OUT: 0x00000347:loc_347
  00000353  6011              sub     #1, r1
  00000355  21EE              bne.b   loc_343  ; XREF OUT: 0x00000343:loc_343
  00000357  6701              rtsd    #1
