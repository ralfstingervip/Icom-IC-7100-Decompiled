; ============================================================================
; Function: sub_FFF4DF5F
; Address:  0xFFF4DF5F - 0xFFF4DF92 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BA5F (sub_FFF3BA5F) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF4DF0E (sub_FFF4DF0E) [Code_Near_Call]
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF4DF5F:
  ; XREF IN: 0xFFF3BA5F(Code_Near_Jump)
  FFF4DF5F  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF4DF65  5C45              movu.w  [r4], r5
  FFF4DF67  FB12ABD60000      mov.l   #byte_D6AB, r1  ; XREF OUT: 0x0000D6AB:byte_D6AB
  FFF4DF6D  5B52              movu.b  r5, r2
  FFF4DF6F  399FFF            bsr.w   sub_FFF4DF0E  ; XREF OUT: 0xFFF4DF0E:sub_FFF4DF0E
  FFF4DF72  FB5246DFF4FF      mov.l   #sub_FFF4DF46, r5  ; XREF OUT: 0xFFF4DF46:sub_FFF4DF46
  FFF4DF78  7EA5              push.l  r5
  FFF4DF7A  6040              sub     #4, sp
  FFF4DF7C  F80401            mov.b   #1, 8+var_8[sp]
  FFF4DF7F  FB32ABD60000      mov.l   #byte_D6AB, r3  ; XREF OUT: 0x0000D6AB:byte_D6AB
  FFF4DF85  754414            mov.l   #14h, r4
  FFF4DF88  6602              mov.l   #0, r2
  FFF4DF8A  6631              mov.l   #3, r1
  FFF4DF8C  058B76FC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF4DF90  6702              rtsd    #2
