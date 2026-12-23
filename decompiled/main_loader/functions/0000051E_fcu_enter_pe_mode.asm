; ============================================================================
; Function: fcu_enter_pe_mode
; Address:  0x0000051E - 0x0000053D (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0x00000548 (fcu_program_256b) [Code_Near_Call]
; Callees (1):
;   -> 0x00000480 (fcu_wait_ready) [Code_Near_Jump]
; ============================================================================

fcu_enter_pe_mode:
  ; XREF IN: 0x00000548(Code_Near_Call)
  0000051E  FB3E88C208        mov.l   #FLASH_FMODR, r3  ; XREF OUT: 0x0008C288:FLASH_FMODR
  00000523  FB4E2A3D77        mov.l   #773D2Ah, r4
  00000528  FF2534            add     r3, r4, r5
  0000052B  4B34              add     r3, r4
  0000052D  6601              mov.l   #0, r1
  0000052F  F85900AA          mov.w   #-5600h, [r5]
  00000533  F84901AA          mov.w   #-55FFh, [r4]
  00000537  3C3101            mov.b   #1, 1[r3]
  0000053A  3846FF            bra.w   fcu_wait_ready  ; XREF OUT: 0x00000480:fcu_wait_ready
