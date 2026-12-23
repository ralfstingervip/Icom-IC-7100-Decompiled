; ============================================================================
; Function: sub_FFF58C82
; Address:  0xFFF58C82 - 0xFFF58C9A (size=24 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF1F637 (sub_FFF1F60A) [Code_Near_Call]
;   <- 0xFFF262C0 (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF4D135 (sub_FFF4D11F) [Code_Near_Call]
;   <- 0xFFF50F27 (sub_FFF50F09) [Code_Near_Call]
;   <- 0xFFF51B0E (sub_FFF51ABD) [Code_Near_Call]
;   <- 0xFFF570B9 (sub_FFF57094) [Code_Near_Call]
;   <- 0xFFF572E0 (sub_FFF572B9) [Code_Near_Call]
;   <- 0xFFF598A0 (sub_FFF4D0E7) [Code_Near_Call]
;   <- 0xFFF59921 (sub_FFF4D0F5) [Code_Near_Call]
;   <- 0xFFF599B1 (sub_FFF59960) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF58C82:
  ; XREF IN: 0xFFF1F637(Code_Near_Call), 0xFFF262C0(Code_Near_Call), 0xFFF4D135(Code_Near_Call), 0xFFF50F27(Code_Near_Call), 0xFFF51B0E(Code_Near_Call), 0xFFF570B9(Code_Near_Call), 0xFFF572E0(Code_Near_Call), 0xFFF598A0(Code_Near_Call), ... (+2)
  FFF58C82  FB5299C70000      mov.l   #byte_C799, r5  ; XREF OUT: 0x0000C799:byte_C799
  FFF58C88  5F11              movu.w  r1, r1
  FFF58C8A  FED152            movu.w  [r1, r5], r2
  FFF58C8D  FB12D3CE0000      mov.l   #byte_CED3, r1  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF58C93  05F61DFC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF58C97  5B11              movu.b  r1, r1
  FFF58C99  02                rts
