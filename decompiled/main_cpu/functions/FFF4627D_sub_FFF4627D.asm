; ============================================================================
; Function: sub_FFF4627D
; Address:  0xFFF4627D - 0xFFF46298 (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF505F9 (sub_FFF505CB) [Code_Near_Call]
;   <- 0xFFF50613 (sub_FFF505CB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DF0E (sub_FFF4DF0E) [Code_Near_Call]
; ============================================================================

sub_FFF4627D:
  ; XREF IN: 0xFFF505F9(Code_Near_Call), 0xFFF50613(Code_Near_Call)
  FFF4627D  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF46283  5852              movu.b  [r5], r2
  FFF46285  FB12D0DC0000      mov.l   #byte_DCD0, r1  ; XREF OUT: 0x0000DCD0:byte_DCD0
  FFF4628B  05837C00          bsr.a   sub_FFF4DF0E  ; XREF OUT: 0xFFF4DF0E:sub_FFF4DF0E
  FFF4628F  FB52BADC0000      mov.l   #byte_DCBA, r5  ; XREF OUT: 0x0000DCBA:byte_DCBA
  FFF46295  F057              bset    #7, [r5].b
  FFF46297  02                rts
