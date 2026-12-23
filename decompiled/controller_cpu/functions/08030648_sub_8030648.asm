; ============================================================================
; Function: sub_8030648
; Address:  0x08030648 - 0x0803064E (size=6 bytes, chunks=1)
; Callers (21):
;   <- 0x080042AA (sub_8004258) [Code_Near_Call]
;   <- 0x0802E2D0 (sub_802E2C4) [Code_Near_Call]
;   <- 0x0802ED78 (sub_802ED60) [Code_Near_Call]
;   <- 0x0802FCAA (sub_802FC9C) [Code_Near_Call]
;   <- 0x0803311E (sub_8033114) [Code_Near_Call]
;   <- 0x080339A2 (sub_8033990) [Code_Near_Call]
;   <- 0x08034B68 (sub_80348F4) [Code_Near_Call]
;   <- 0x08037E38 (sub_8036142) [Code_Near_Call]
;   <- 0x080381BE (sub_8036142) [Code_Near_Call]
;   <- 0x08038E46 (sub_8036142) [Code_Near_Call]
;   <- 0x0803ACE0 (sub_803AC68) [Code_Near_Call]
;   <- 0x0803C876 (sub_803C850) [Code_Near_Call]
;   <- 0x0803CB50 (sub_803CA42) [Code_Near_Call]
;   <- 0x0803CB58 (sub_803CA42) [Code_Near_Call]
;   <- 0x080402CE (sub_80402C2) [Code_Near_Call]
;   <- 0x080587B0 (sub_80587A8) [Code_Near_Call]
;   <- 0x0805FE7E (sub_805FE70) [Code_Near_Call]
;   <- 0x08064DD2 (sub_8064DA4) [Code_Near_Call]
;   <- 0x08064FFE (sub_8064F6A) [Code_Near_Call]
;   <- 0x080650CC (sub_8064F6A) [Code_Near_Call]
;   <- 0x0806519E (sub_8064F6A) [Code_Near_Call]
; Callees (1):
;   -> 0x08030614 (sub_8030614) [Code_Near_Jump]
; ============================================================================

sub_8030648:
  ; XREF IN: 0x080042AA(Code_Near_Call), 0x0802E2D0(Code_Near_Call), 0x0802ED78(Code_Near_Call), 0x0802FCAA(Code_Near_Call), 0x0803311E(Code_Near_Call), 0x080339A2(Code_Near_Call), 0x08034B68(Code_Near_Call), 0x08037E38(Code_Near_Call), ... (+13)
  08030648  0022              MOVS    R2, #0
  0803064A  FFF7E3BF          B.W     sub_8030614  ; XREF OUT: 0x08030614:sub_8030614
