; ============================================================================
; Function: sub_FFF68738
; Address:  0xFFF68738 - 0xFFF68757 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF687A4 (sub_FFF68757) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF65FF8 (sub_FFF65FF8) [Code_Near_Call]
; ============================================================================

sub_FFF68738:
  ; XREF IN: 0xFFF687A4(Code_Near_Call)
  FFF68738  FB5A1027          mov.l   #2710h, r5
  FFF6873C  7EA5              push.l  r5
  FFF6873E  6040              sub     #4, sp
  FFF68740  FB426479F8FF      mov.l   #byte_FFF87964, r4; BE32 data -> 0xFFF9F264  ; XREF OUT: 0xFFF87964:byte_FFF87964
  FFF68746  EC41              mov.l   [r4], r1
  FFF68748  6603              mov.l   #0, r3
  FFF6874A  F80401            mov.b   #1, 4+var_4[sp]
  FFF6874D  6614              mov.l   #1, r4
  FFF6874F  EF32              mov.l   r3, r2
  FFF68751  05A7D8FF          bsr.a   sub_FFF65FF8  ; XREF OUT: 0xFFF65FF8:sub_FFF65FF8
  FFF68755  6702              rtsd    #2
