; ============================================================================
; Function: boot_delay_ms
; Address:  0xFFFFC134 - 0xFFFFC14C (size=24 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF06021 (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF0605A (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF06179 (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF0637A (sub_FFF062B6) [Code_Near_Call]
;   <- 0xFFF06541 (sub_FFF0644B) [Code_Near_Call]
;   <- 0xFFF06845 (sub_FFF067C5) [Code_Near_Call]
;   <- 0xFFF06933 (sub_FFF067C5) [Code_Near_Call]
;   <- 0xFFFFC1A5 (sub_FFFFC18B) [Code_Near_Jump]
;   <- 0xFFFFC6C2 (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFC6CC (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFC760 (sub_FFFFC651) [Code_Near_Call]
; ============================================================================

boot_delay_ms:
  ; XREF IN: 0xFFF06021(Code_Near_Call), 0xFFF0605A(Code_Near_Call), 0xFFF06179(Code_Near_Call), 0xFFF0637A(Code_Near_Call), 0xFFF06541(Code_Near_Call), 0xFFF06845(Code_Near_Call), 0xFFF06933(Code_Near_Call), 0xFFFFC1A5(Code_Near_Jump), ... (+3)
  FFFFC134  6040              sub     #4, sp
loc_FFFFC136:
  ; XREF IN: 0xFFFFC148(Code_Near_Jump)
  FFFFC136  F80A5C12          mov.l   #125Ch, 4+var_4[sp]
loc_FFFFC13A:
  ; XREF IN: 0xFFFFC144(Code_Near_Jump)
  FFFFC13A  EC0E              mov.l   4+var_4[sp], r14
  FFFFC13C  601E              sub     #1, r14
  FFFFC13E  E30E              mov.l   r14, 4+var_4[sp]
  FFFFC140  EC05              mov.l   4+var_4[sp], r5
  FFFFC142  6105              cmp     #0, r5
  FFFFC144  21F6              bne.b   loc_FFFFC13A  ; XREF OUT: 0xFFFFC13A:loc_FFFFC13A
  FFFFC146  6011              sub     #1, r1
  FFFFC148  21EE              bne.b   loc_FFFFC136  ; XREF OUT: 0xFFFFC136:loc_FFFFC136
  FFFFC14A  6701              rtsd    #1
