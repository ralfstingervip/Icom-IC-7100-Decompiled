; ============================================================================
; Function: sub_FFF3EF15
; Address:  0xFFF3EF15 - 0xFFF3EF3B (size=38 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF2A939 (sub_FFF2A90F) [Code_Near_Call]
;   <- 0xFFF2AA6B (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AC2C (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF2AC98 (sub_FFF2AC55) [Code_Near_Call]
;   <- 0xFFF2ACD9 (sub_FFF2ACBA) [Code_Near_Jump]
;   <- 0xFFF2AD14 (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2AD50 (sub_FFF2AD40) [Code_Near_Call]
;   <- 0xFFF2ADBC (sub_FFF2AD84) [Code_Near_Call]
;   <- 0xFFF3F0BD (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF3F126 (sub_FFF3F0DB) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF3E8D8 (sub_FFF3E8D8) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3ED2C (sub_FFF3ED2C) [Code_Near_Call]
;   -> 0xFFF3C4DD (sub_FFF3C4DD) [Code_Near_Call]
;   -> 0xFFF3C51B (sub_FFF3C51B) [Code_Near_Call]
;   -> 0xFFF3D9D0 (sub_FFF3D9D0) [Code_Near_Call]
;   -> 0xFFF06EED (sub_FFF06EED) [Code_Near_Call]
;   -> 0xFFF06F1B (sub_FFF06F1B) [Code_Near_Call]
;   -> 0xFFF06EFF (sub_FFF06EFF) [Code_Near_Call]
; ============================================================================

sub_FFF3EF15:
  ; XREF IN: 0xFFF2A939(Code_Near_Call), 0xFFF2AA6B(Code_Near_Call), 0xFFF2AC2C(Code_Near_Call), 0xFFF2AC98(Code_Near_Call), 0xFFF2ACD9(Code_Near_Jump), 0xFFF2AD14(Code_Near_Call), 0xFFF2AD50(Code_Near_Call), 0xFFF2ADBC(Code_Near_Call), ... (+2)
  FFF3EF15  39C3F9            bsr.w   sub_FFF3E8D8  ; XREF OUT: 0xFFF3E8D8:sub_FFF3E8D8
  FFF3EF18  391CFA            bsr.w   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3EF1B  39F7FA            bsr.w   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3EF1E  390EFE            bsr.w   sub_FFF3ED2C  ; XREF OUT: 0xFFF3ED2C:sub_FFF3ED2C
  FFF3EF21  05BCD5FF          bsr.a   sub_FFF3C4DD  ; XREF OUT: 0xFFF3C4DD:sub_FFF3C4DD
  FFF3EF25  05F6D5FF          bsr.a   sub_FFF3C51B  ; XREF OUT: 0xFFF3C51B:sub_FFF3C51B
  FFF3EF29  05A7EAFF          bsr.a   sub_FFF3D9D0  ; XREF OUT: 0xFFF3D9D0:sub_FFF3D9D0
  FFF3EF2D  05C07FFC          bsr.a   sub_FFF06EED  ; XREF OUT: 0xFFF06EED:sub_FFF06EED
  FFF3EF31  05EA7FFC          bsr.a   sub_FFF06F1B  ; XREF OUT: 0xFFF06F1B:sub_FFF06F1B
  FFF3EF35  05CA7FFC          bsr.a   sub_FFF06EFF  ; XREF OUT: 0xFFF06EFF:sub_FFF06EFF
  FFF3EF39  6611              mov.l   #1, r1
