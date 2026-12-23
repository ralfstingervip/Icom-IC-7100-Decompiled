; ============================================================================
; Function: fcu_enter_read_mode
; Address:  0x000004F9 - 0x0000051E (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0x00000591 (fcu_program_256b) [Code_Near_Call]
; Callees (1):
;   -> 0x00000480 (fcu_wait_ready) [Code_Near_Call]
; ============================================================================

fcu_enter_read_mode:
  ; XREF IN: 0x00000591(Code_Near_Call)
  000004F9  FB1E002436        mov.l   #362400h, r1
  000004FE  3982FF            bsr.w   fcu_wait_ready  ; XREF OUT: 0x00000480:fcu_wait_ready
  00000501  FB3E88C208        mov.l   #FLASH_FMODR, r3  ; XREF OUT: 0x0008C288:FLASH_FMODR
  00000506  73352A3D77        add     #773D2Ah, r3, r5
  0000050B  F85900AA          mov.w   #-5600h, [r5]
loc_50F:
  ; XREF IN: 0x00000518(Code_Near_Jump)
  0000050F  73342A3D77        add     #773D2Ah, r3, r4
  00000514  5C45              movu.w  [r4], r5
  00000516  6105              cmp     #0, r5
  00000518  21F7              bne.b   loc_50F  ; XREF OUT: 0x0000050F:loc_50F
  0000051A  3C3102            mov.b   #2, 1[r3]
  0000051D  02                rts
