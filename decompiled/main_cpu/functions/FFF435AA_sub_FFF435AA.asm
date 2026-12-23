; ============================================================================
; Function: sub_FFF435AA
; Address:  0xFFF435AA - 0xFFF435B5 (size=11 bytes, chunks=1)
; Callers (77):
;   <- 0xFFF07238 (sub_FFF070F8) [Code_Near_Call]
;   <- 0xFFF078E4 (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF07A61 (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF07B3A (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07BAC (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07C46 (sub_FFF07C12) [Code_Near_Call]
;   <- 0xFFF07C82 (sub_FFF07C70) [Code_Near_Call]
;   <- 0xFFF07CF8 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07DAD (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07E94 (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF07F13 (sub_FFF07EF7) [Code_Near_Call]
;   <- 0xFFF07F68 (sub_FFF07F4C) [Code_Near_Call]
;   <- 0xFFF07FD2 (sub_FFF07FAC) [Code_Near_Call]
;   <- 0xFFF0805C (sub_FFF08046) [Code_Near_Call]
;   <- 0xFFF08120 (sub_FFF080D7) [Code_Near_Call]
;   <- 0xFFF081B2 (sub_FFF0818E) [Code_Near_Call]
;   <- 0xFFF08227 (sub_FFF081E9) [Code_Near_Call]
;   <- 0xFFF0829B (sub_FFF08244) [Code_Near_Call]
;   <- 0xFFF08349 (sub_FFF0832A) [Code_Near_Call]
;   <- 0xFFF0882B (sub_FFF087F7) [Code_Near_Call]
;   <- 0xFFF08E26 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF09A25 (sub_FFF099E7) [Code_Near_Call]
;   <- 0xFFF09B72 (sub_FFF09B4C) [Code_Near_Call]
;   <- 0xFFF09D30 (sub_FFF09D0F) [Code_Near_Call]
;   <- 0xFFF09DA4 (sub_FFF09D8E) [Code_Near_Call]
;   <- 0xFFF09E20 (sub_FFF09E05) [Code_Near_Call]
;   <- 0xFFF09E89 (sub_FFF09E69) [Code_Near_Call]
;   <- 0xFFF0A2B7 (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF0A52F (sub_FFF0A529) [Code_Near_Call]
;   <- 0xFFF0A5B9 (sub_FFF0A5A9) [Code_Near_Call]
;   <- 0xFFF0A5F3 (sub_FFF0A5E1) [Code_Near_Call]
;   <- 0xFFF0A6E5 (sub_FFF0A6E5) [Code_Near_Jump]
;   <- 0xFFF0A6FA (sub_FFF0A6E9) [Code_Near_Call]
;   <- 0xFFF0A822 (sub_FFF0A7F9) [Code_Near_Call]
;   <- 0xFFF0A83D (sub_FFF0A830) [Code_Near_Call]
;   <- 0xFFF0A864 (sub_FFF0A84B) [Code_Near_Call]
;   <- 0xFFF0A8EF (sub_FFF0A8D4) [Code_Near_Call]
;   <- 0xFFF0A91C (sub_FFF0A91C) [Code_Near_Jump]
;   <- 0xFFF0A97C (sub_FFF0A97C) [Code_Near_Jump]
;   <- 0xFFF0A980 (sub_FFF0A980) [Code_Near_Jump]
;   <- 0xFFF0E653 (sub_FFF0E62F) [Code_Near_Call]
;   <- 0xFFF0E6AE (sub_FFF0E697) [Code_Near_Call]
;   <- 0xFFF0ECF7 (sub_FFF0EC95) [Code_Near_Call]
;   <- 0xFFF0F1A5 (sub_FFF0F189) [Code_Near_Call]
;   <- 0xFFF0F748 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF19B98 (sub_FFF19934) [Code_Near_Call]
;   <- 0xFFF19BC4 (sub_FFF19934) [Code_Near_Call]
;   <- 0xFFF1C930 (sub_FFF1C924) [Code_Near_Call]
;   <- 0xFFF1E86B (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1F39B (sub_FFF1F38B) [Code_Near_Call]
;   ... (27 more callers)
; ============================================================================

sub_FFF435AA:
  ; XREF IN: 0xFFF07238(Code_Near_Call), 0xFFF078E4(Code_Near_Call), 0xFFF07A61(Code_Near_Call), 0xFFF07B3A(Code_Near_Call), 0xFFF07BAC(Code_Near_Call), 0xFFF07C46(Code_Near_Call), 0xFFF07C82(Code_Near_Call), 0xFFF07CF8(Code_Near_Call), ... (+69)
  FFF435AA  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF435B0  5A41B205          movu.b  5B2h[r4], r1
  FFF435B4  02                rts
