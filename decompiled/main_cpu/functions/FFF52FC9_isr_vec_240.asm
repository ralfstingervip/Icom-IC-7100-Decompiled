; ============================================================================
; Function: isr_vec_240
; Address:  0xFFF52FC9 - 0xFFF52FEF (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF003C0 (non-func) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF52F1B (sub_FFF52F1B) [Code_Near_Call]
; ============================================================================

isr_vec_240:
  ; XREF IN: 0xFFF003C0(Code_Near_Jump)
  FFF52FC9  FB525EEB0000      mov.l   #byte_EB5E, r5  ; XREF OUT: 0x0000EB5E:byte_EB5E
  FFF52FCF  FB12EC0E0000      mov.l   #byte_EEC, r1  ; XREF OUT: 0x00000EEC:byte_EEC
  FFF52FD5  715401            add     #1, r5, r4
  FFF52FD8  591F18            movu.b  18h[r1], r15
  FFF52FDB  7EA4              push.l  r4
  FFF52FDD  7EA5              push.l  r5
  FFF52FDF  A91B              mov.l   14h[r1], r3
  FFF52FE1  A912              mov.l   10h[r1], r2
  FFF52FE3  FB1E708208        mov.l   #SCI6_BASE, r1  ; XREF OUT: 0x00088270:SCI6_BASE
  FFF52FE8  EFF4              mov.l   r15, r4
  FFF52FEA  3931FF            bsr.w   sub_FFF52F1B  ; XREF OUT: 0xFFF52F1B:sub_FFF52F1B
  FFF52FED  6702              rtsd    #2
