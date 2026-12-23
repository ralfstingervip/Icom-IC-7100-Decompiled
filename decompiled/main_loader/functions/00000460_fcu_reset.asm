; ============================================================================
; Function: fcu_reset
; Address:  0x00000460 - 0x00000480 (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0x0000049A (fcu_wait_ready) [Code_Near_Call]
;   <- 0x000004EF (fcu_wait_ready) [Code_Near_Call]
; ============================================================================

fcu_reset:
  ; XREF IN: 0x0000049A(Code_Near_Call), 0x000004EF(Code_Near_Call)
  00000460  FB4E88C208        mov.l   #FLASH_FMODR, r4  ; XREF OUT: 0x0008C288:FLASH_FMODR
  00000465  73452E3D77        add     #773D2Eh, r4, r5
  0000046A  F85901CC          mov.w   #-33FFh, [r5]
  0000046E  FB5A8602          mov.l   #286h, r5
loc_472:
  ; XREF IN: 0x00000474(Code_Near_Jump)
  00000472  6015              sub     #1, r5
  00000474  21FE              bne.b   loc_472  ; XREF OUT: 0x00000472:loc_472
  00000476  73452E3D77        add     #773D2Eh, r4, r5
  0000047B  F85900CC          mov.w   #-3400h, [r5]
  0000047F  02                rts
