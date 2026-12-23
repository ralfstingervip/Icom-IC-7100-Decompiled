; ============================================================================
; Function: sub_FFF11D35
; Address:  0xFFF11D35 - 0xFFF11D3E (size=9 bytes, chunks=1)
; Callers (31):
;   <- 0xFFF0FC15 (sub_FFF0FBFC) [Code_Near_Call]
;   <- 0xFFF0FC5F (sub_FFF0FC3C) [Code_Near_Call]
;   <- 0xFFF0FF24 (sub_FFF0FF15) [Code_Near_Call]
;   <- 0xFFF0FFC5 (sub_FFF0FFC5) [Code_Near_Call]
;   <- 0xFFF1000D (sub_FFF10000) [Code_Near_Call]
;   <- 0xFFF10070 (sub_FFF10061) [Code_Near_Call]
;   <- 0xFFF100FA (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF10118 (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF10189 (sub_FFF1017A) [Code_Near_Call]
;   <- 0xFFF101E0 (sub_FFF101CE) [Code_Near_Call]
;   <- 0xFFF1027B (sub_FFF10269) [Code_Near_Call]
;   <- 0xFFF10318 (sub_FFF10309) [Code_Near_Call]
;   <- 0xFFF123F4 (sub_FFF123AE) [Code_Near_Call]
;   <- 0xFFF1DB90 (sub_FFF1DA7C) [Code_Near_Call]
;   <- 0xFFF1E790 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E7EB (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E852 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E8C4 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E8F1 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E932 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E998 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E9F9 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1EA7A (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1EAB0 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF21AC7 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF233E4 (sub_FFF233E4) [Code_Near_Call]
;   <- 0xFFF26851 (sub_FFF26811) [Code_Near_Call]
;   <- 0xFFF26AA5 (sub_FFF26A6F) [Code_Near_Call]
;   <- 0xFFF26B1F (sub_FFF26A6F) [Code_Near_Call]
;   <- 0xFFF26BA4 (sub_FFF26A6F) [Code_Near_Call]
;   <- 0xFFF27FF7 (sub_FFF27FF7) [Code_Near_Call]
; ============================================================================

sub_FFF11D35:
  ; XREF IN: 0xFFF0FC15(Code_Near_Call), 0xFFF0FC5F(Code_Near_Call), 0xFFF0FF24(Code_Near_Call), 0xFFF0FFC5(Code_Near_Call), 0xFFF1000D(Code_Near_Call), 0xFFF10070(Code_Near_Call), 0xFFF100FA(Code_Near_Call), 0xFFF10118(Code_Near_Call), ... (+23)
  FFF11D35  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11D3B  B0C1              movu.b  2[r4], r1
  FFF11D3D  02                rts
