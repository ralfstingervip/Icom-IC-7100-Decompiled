; ============================================================================
; Function: sub_FFF569AA
; Address:  0xFFF569AA - 0xFFF569C3 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38AFA (sub_FFF38AF6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF56E91 (sub_FFF56E91) [Code_Near_Call]
; ============================================================================

sub_FFF569AA:
  ; XREF IN: 0xFFF38AFA(Code_Near_Call)
  FFF569AA  6040              sub     #4, sp
  FFF569AC  FB52C4420000      mov.l   #byte_42C4, r5  ; XREF OUT: 0x000042C4:byte_42C4
  FFF569B2  59516D            movu.b  6Dh[r5], r1
  FFF569B5  39DC04            bsr.w   sub_FFF56E91  ; XREF OUT: 0xFFF56E91:sub_FFF56E91
  FFF569B8  E301              mov.l   r1, 4+var_4[sp]
  FFF569BA  5805              movu.b  4+var_4[sp], r5
  FFF569BC  6105              cmp     #0, r5
  FFF569BE  FCDB10            sceq.l  r1
  FFF569C1  6701              rtsd    #1
