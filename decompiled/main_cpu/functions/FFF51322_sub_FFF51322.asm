; ============================================================================
; Function: sub_FFF51322
; Address:  0xFFF51322 - 0xFFF5133B (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1E5C7 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E5F6 (sub_FFF1E125) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF51322:
  ; XREF IN: 0xFFF1E5C7(Code_Near_Call), 0xFFF1E5F6(Code_Near_Call)
  FFF51322  FB22700D0000      mov.l   #byte_D70, r2  ; XREF OUT: 0x00000D70:byte_D70
  FFF51328  FB12ADEA0000      mov.l   #byte_EAAD, r1  ; XREF OUT: 0x0000EAAD:byte_EAAD
  FFF5132E  75433F            mov.l   #3Fh, r3 ; '?'
  FFF51331  05CAA202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF51335  6101              cmp     #0, r1
  FFF51337  FCDB11            scne.l  r1
  FFF5133A  02                rts
