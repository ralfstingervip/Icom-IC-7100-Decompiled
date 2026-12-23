; ============================================================================
; Function: sub_FFF77628
; Address:  0xFFF77628 - 0xFFF7762D (size=5 bytes, chunks=1)
; Callers (46):
;   <- 0xFFF7259F (sub_FFF7254A) [Code_Near_Call]
;   <- 0xFFF7260C (sub_FFF725A8) [Code_Near_Call]
;   <- 0xFFF741C7 (sub_FFF74196) [Code_Near_Call]
;   <- 0xFFF744E2 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF74572 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF74EA9 (sub_FFF74BA4) [Code_Near_Call]
;   <- 0xFFF74FCC (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF7500A (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF7515E (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF751BA (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF751C5 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF7546F (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF75477 (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF75488 (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF75490 (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF7549B (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF754A3 (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF75575 (sub_FFF754AE) [Code_Near_Call]
;   <- 0xFFF75582 (sub_FFF754AE) [Code_Near_Call]
;   <- 0xFFF7559D (sub_FFF754AE) [Code_Near_Call]
;   <- 0xFFF75816 (sub_FFF7572D) [Code_Near_Call]
;   <- 0xFFF75848 (sub_FFF7572D) [Code_Near_Call]
;   <- 0xFFF758A3 (sub_FFF7572D) [Code_Near_Call]
;   <- 0xFFF76D66 (sub_FFF76D44) [Code_Near_Call]
;   <- 0xFFF76E1B (sub_FFF76DE7) [Code_Near_Call]
;   <- 0xFFF77D8A (sub_FFF77D5A) [Code_Near_Call]
;   <- 0xFFF78380 (sub_FFF78326) [Code_Near_Call]
;   <- 0xFFF78635 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF7870D (sub_FFF78653) [Code_Near_Call]
;   <- 0xFFF7894F (sub_FFF78801) [Code_Near_Call]
;   <- 0xFFF789BB (sub_FFF78801) [Code_Near_Call]
;   <- 0xFFF78A5A (sub_FFF789CE) [Code_Near_Call]
;   <- 0xFFF78A8B (sub_FFF789CE) [Code_Near_Call]
;   <- 0xFFF78BAB (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78C0E (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78D7A (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78DEA (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78E26 (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78EEE (sub_FFF78E48) [Code_Near_Call]
;   <- 0xFFF79067 (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF79072 (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF79146 (sub_FFF790A0) [Code_Near_Call]
;   <- 0xFFF79267 (sub_FFF79182) [Code_Near_Call]
;   <- 0xFFF793DE (sub_FFF79322) [Code_Near_Call]
;   <- 0xFFF79447 (sub_FFF79322) [Code_Near_Call]
;   <- 0xFFF7948A (sub_FFF7945D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF774B3 (sub_FFF774B3) [Code_Near_Jump]
; ============================================================================

sub_FFF77628:
  ; XREF IN: 0xFFF7259F(Code_Near_Call), 0xFFF7260C(Code_Near_Call), 0xFFF741C7(Code_Near_Call), 0xFFF744E2(Code_Near_Call), 0xFFF74572(Code_Near_Call), 0xFFF74EA9(Code_Near_Call), 0xFFF74FCC(Code_Near_Call), 0xFFF7500A(Code_Near_Call), ... (+38)
  FFF77628  6603              mov.l   #0, r3
  FFF7762A  3889FE            bra.w   sub_FFF774B3  ; XREF OUT: 0xFFF774B3:sub_FFF774B3
