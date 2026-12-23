; ============================================================================
; Function: sub_FFF50C65
; Address:  0xFFF50C65 - 0xFFF50CA6 (size=65 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF513AC (sub_FFF5137C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Jump]
; ============================================================================

sub_FFF50C65:
  ; XREF IN: 0xFFF513AC(Code_Near_Call)
  FFF50C65  FB32618D0000      mov.l   #byte_8D61, r3  ; XREF OUT: 0x00008D61:byte_8D61
  FFF50C6B  5834              movu.b  [r3], r4
  FFF50C6D  5815              movu.b  [r1], r5
  FFF50C6F  75545E            cmp     #5Eh, r4 ; '^'
  FFF50C72  2122              bne.b   loc_FFF50C94  ; XREF OUT: 0xFFF50C94:loc_FFF50C94
  FFF50C74  6603              mov.l   #0, r3
  FFF50C76  6135              cmp     #3, r5
  FFF50C78  2112              bne.b   loc_FFF50C8A  ; XREF OUT: 0xFFF50C8A:loc_FFF50C8A
  FFF50C7A  FB227E0AF5FF      mov.l   #sub_FFF50A7E, r2  ; XREF OUT: 0xFFF50A7E:sub_FFF50A7E
  FFF50C80  6604              mov.l   #0, r4
  FFF50C82  6691              mov.l   #9, r1
  FFF50C84  05E902FC          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
  FFF50C88  2E12              bra.b   loc_FFF50C9A  ; XREF OUT: 0xFFF50C9A:loc_FFF50C9A
loc_FFF50C8A:
  ; XREF IN: 0xFFF50C78(Code_Near_Jump)
  FFF50C8A  6612              mov.l   #1, r2
  FFF50C8C  6621              mov.l   #2, r1
  FFF50C8E  052003FC          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF50C92  2E0E              bra.b   loc_FFF50CA0  ; XREF OUT: 0xFFF50CA0:loc_FFF50CA0
loc_FFF50C94:
  ; XREF IN: 0xFFF50C72(Code_Near_Jump)
  FFF50C94  6135              cmp     #3, r5
  FFF50C96  1F                bne.s   loc_FFF50C9D  ; XREF OUT: 0xFFF50C9D:loc_FFF50C9D
  FFF50C97  F83409            mov.b   #9, [r3]
loc_FFF50C9A:
  ; XREF IN: 0xFFF50C88(Code_Near_Jump)
  FFF50C9A  6611              mov.l   #1, r1
  FFF50C9C  0E                bra.s   loc_FFF50CA2  ; XREF OUT: 0xFFF50CA2:loc_FFF50CA2
loc_FFF50C9D:
  ; XREF IN: 0xFFF50C96(Code_Near_Jump)
  FFF50C9D  F83402            mov.b   #2, [r3]
loc_FFF50CA0:
  ; XREF IN: 0xFFF50C92(Code_Near_Jump)
  FFF50CA0  6621              mov.l   #2, r1
loc_FFF50CA2:
  ; XREF IN: 0xFFF50C9C(Code_Near_Jump)
  FFF50CA2  042E4FFB          bra.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
