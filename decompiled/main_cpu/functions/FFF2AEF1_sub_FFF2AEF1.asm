; ============================================================================
; Function: sub_FFF2AEF1
; Address:  0xFFF2AEF1 - 0xFFF2AF18 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3FA90 (sub_FFF3F9EA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF299C5 (sub_FFF299C5) [Code_Near_Call]
;   -> 0xFFF2AE7B (sub_FFF2AE7B) [Code_Near_Call]
; ============================================================================

sub_FFF2AEF1:
  ; XREF IN: 0xFFF3FA90(Code_Near_Call)
  FFF2AEF1  6E67              pushm   r6-r7
  FFF2AEF3  EF17              mov.l   r1, r7
  FFF2AEF5  FB121FAF0000      mov.l   #byte_AF1F, r1  ; XREF OUT: 0x0000AF1F:byte_AF1F
  FFF2AEFB  EF26              mov.l   r2, r6
  FFF2AEFD  05C8EAFF          bsr.a   sub_FFF299C5  ; XREF OUT: 0xFFF299C5:sub_FFF299C5
  FFF2AF01  6040              sub     #4, sp
  FFF2AF03  F80400            mov.b   #0, 4+var_4[sp]
  FFF2AF06  FB321FAF0000      mov.l   #byte_AF1F, r3  ; XREF OUT: 0x0000AF1F:byte_AF1F
  FFF2AF0C  6614              mov.l   #1, r4
  FFF2AF0E  5B71              movu.b  r7, r1
  FFF2AF10  5B62              movu.b  r6, r2
  FFF2AF12  3969FF            bsr.w   sub_FFF2AE7B  ; XREF OUT: 0xFFF2AE7B:sub_FFF2AE7B
  FFF2AF15  3F6703            rtsd    #0Ch, r6-r7
