; ============================================================================
; Function: sub_FFF4B6C2
; Address:  0xFFF4B6C2 - 0xFFF4B6D7 (size=21 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF43E5C (sub_FFF43DFA) [Code_Near_Call]
;   <- 0xFFF4439D (sub_FFF44368) [Code_Near_Call]
;   <- 0xFFF465FD (sub_FFF4655C) [Code_Near_Call]
;   <- 0xFFF47BF3 (sub_FFF47B13) [Code_Near_Call]
;   <- 0xFFF49BD0 (sub_FFF499A6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Jump]
; ============================================================================

sub_FFF4B6C2:
  ; XREF IN: 0xFFF43E5C(Code_Near_Call), 0xFFF4439D(Code_Near_Call), 0xFFF465FD(Code_Near_Call), 0xFFF47BF3(Code_Near_Call), 0xFFF49BD0(Code_Near_Call)
  FFF4B6C2  FB42D5E60000      mov.l   #byte_E6D5, r4  ; XREF OUT: 0x0000E6D5:byte_E6D5
  FFF4B6C8  F84400            mov.b   #0, [r4]
  FFF4B6CB  05F557FC          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF4B6CF  6141              cmp     #4, r1
  FFF4B6D1  1D                bne.s   loc_FFF4B6D6  ; XREF OUT: 0xFFF4B6D6:loc_FFF4B6D6
  FFF4B6D2  047C59FC          bra.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
loc_FFF4B6D6:
  ; XREF IN: 0xFFF4B6D1(Code_Near_Jump)
  FFF4B6D6  02                rts
