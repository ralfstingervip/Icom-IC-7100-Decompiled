; ============================================================================
; Function: sub_FFF7A54B
; Address:  0xFFF7A54B - 0xFFF7A551 (size=6 bytes, chunks=1)
; Callers (39):
;   <- 0xFFF76EC0 (sub_FFF76EA5) [Code_Near_Call]
;   <- 0xFFF76EFB (sub_FFF76EA5) [Code_Near_Call]
;   <- 0xFFF76F2F (sub_FFF76F15) [Code_Near_Call]
;   <- 0xFFF76F55 (sub_FFF76F3C) [Code_Near_Call]
;   <- 0xFFF76F83 (sub_FFF76F5E) [Code_Near_Call]
;   <- 0xFFF76FB7 (sub_FFF76F8C) [Code_Near_Call]
;   <- 0xFFF779CD (sub_FFF77924) [Code_Near_Call]
;   <- 0xFFF77AD1 (sub_FFF77A28) [Code_Near_Call]
;   <- 0xFFF77BD4 (sub_FFF77B49) [Code_Near_Call]
;   <- 0xFFF78139 (sub_FFF78105) [Code_Near_Call]
;   <- 0xFFF781C4 (sub_FFF78142) [Code_Near_Call]
;   <- 0xFFF781E1 (sub_FFF78142) [Code_Near_Call]
;   <- 0xFFF782A6 (sub_FFF781EA) [Code_Near_Call]
;   <- 0xFFF782B3 (sub_FFF781EA) [Code_Near_Call]
;   <- 0xFFF7831D (sub_FFF782BC) [Code_Near_Call]
;   <- 0xFFF78614 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF78645 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF78774 (sub_FFF78653) [Code_Near_Call]
;   <- 0xFFF78C46 (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78C6E (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78CE9 (sub_FFF78C7E) [Code_Near_Call]
;   <- 0xFFF78E02 (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78E3F (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78F11 (sub_FFF78E48) [Code_Near_Call]
;   <- 0xFFF79097 (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF79179 (sub_FFF790A0) [Code_Near_Call]
;   <- 0xFFF7927F (sub_FFF79182) [Code_Near_Call]
;   <- 0xFFF792E2 (sub_FFF61296) [Code_Near_Call]
;   <- 0xFFF79319 (sub_FFF792EB) [Code_Near_Call]
;   <- 0xFFF79432 (sub_FFF79322) [Code_Near_Call]
;   <- 0xFFF7944C (sub_FFF79322) [Code_Near_Call]
;   <- 0xFFF794E6 (sub_FFF7949F) [Code_Near_Call]
;   <- 0xFFF7967B (sub_FFF79655) [Code_Near_Call]
;   <- 0xFFF796B4 (sub_FFF79684) [Code_Near_Call]
;   <- 0xFFF796F3 (sub_FFF796BD) [Code_Near_Call]
;   <- 0xFFF79730 (sub_FFF796FC) [Code_Near_Call]
;   <- 0xFFF7987C (sub_FFF797BA) [Code_Near_Call]
;   <- 0xFFF798EA (sub_FFF79885) [Code_Near_Call]
;   <- 0xFFF79A3A (sub_FFF799CF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF7A54B:
  ; XREF IN: 0xFFF76EC0(Code_Near_Call), 0xFFF76EFB(Code_Near_Call), 0xFFF76F2F(Code_Near_Call), 0xFFF76F55(Code_Near_Call), 0xFFF76F83(Code_Near_Call), 0xFFF76FB7(Code_Near_Call), 0xFFF779CD(Code_Near_Call), 0xFFF77AD1(Code_Near_Call), ... (+31)
  FFF7A54B  5B11              movu.b  r1, r1
  FFF7A54D  040361F8          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
