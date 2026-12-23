; ============================================================================
; Function: sub_FFF0801F
; Address:  0xFFF0801F - 0xFFF08046 (size=39 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF07EF9 (sub_FFF07EF7) [Code_Near_Call]
;   <- 0xFFF07F4E (sub_FFF07F4C) [Code_Near_Call]
;   <- 0xFFF07FBD (sub_FFF07FAC) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF05884 (sub_FFF05884) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
; ============================================================================

sub_FFF0801F:
  ; XREF IN: 0xFFF07EF9(Code_Near_Call), 0xFFF07F4E(Code_Near_Call), 0xFFF07FBD(Code_Near_Call)
  FFF0801F  0565D8FF          bsr.a   sub_FFF05884  ; XREF OUT: 0xFFF05884:sub_FFF05884
  FFF08023  6101              cmp     #0, r1
  FFF08025  200C              beq.b   loc_FFF08031  ; XREF OUT: 0xFFF08031:loc_FFF08031
  FFF08027  050D6903          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF0802B  05E76903          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF0802F  2E14              bra.b   loc_FFF08043  ; XREF OUT: 0xFFF08043:loc_FFF08043
loc_FFF08031:
  ; XREF IN: 0xFFF08025(Code_Near_Jump)
  FFF08031  055A2103          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF08035  6101              cmp     #0, r1
  FFF08037  210C              bne.b   loc_FFF08043  ; XREF OUT: 0xFFF08043:loc_FFF08043
  FFF08039  056AA303          bsr.a   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF0803D  6101              cmp     #0, r1
  FFF0803F  1C                bne.s   loc_FFF08043  ; XREF OUT: 0xFFF08043:loc_FFF08043
  FFF08040  6601              mov.l   #0, r1
  FFF08042  02                rts
loc_FFF08043:
  ; XREF IN: 0xFFF0802F(Code_Near_Jump), 0xFFF08037(Code_Near_Jump), 0xFFF0803F(Code_Near_Jump)
  FFF08043  6611              mov.l   #1, r1
  FFF08045  02                rts
