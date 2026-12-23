; ============================================================================
; Function: isr_vec_236
; Address:  0xFFF5300D - 0xFFF53033 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF003B0 (non-func) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF52F1B (sub_FFF52F1B) [Code_Near_Call]
; ============================================================================

isr_vec_236:
  ; XREF IN: 0xFFF003B0(Code_Near_Jump)
  FFF5300D  FB5260EB0000      mov.l   #byte_EB60, r5  ; XREF OUT: 0x0000EB60:byte_EB60
  FFF53013  FB120C0F0000      mov.l   #byte_F0C, r1  ; XREF OUT: 0x00000F0C:byte_F0C
  FFF53019  715401            add     #1, r5, r4
  FFF5301C  591F18            movu.b  18h[r1], r15
  FFF5301F  7EA4              push.l  r4
  FFF53021  7EA5              push.l  r5
  FFF53023  A91B              mov.l   14h[r1], r3
  FFF53025  A912              mov.l   10h[r1], r2
  FFF53027  FB1E688208        mov.l   #SCI5_BASE, r1  ; XREF OUT: 0x00088268:SCI5_BASE
  FFF5302C  EFF4              mov.l   r15, r4
  FFF5302E  39EDFE            bsr.w   sub_FFF52F1B  ; XREF OUT: 0xFFF52F1B:sub_FFF52F1B
  FFF53031  6702              rtsd    #2
