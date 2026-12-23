; ============================================================================
; Function: sub_FFF3EEE5
; Address:  0xFFF3EEE5 - 0xFFF3EEF8 (size=19 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF07B1E (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF22321 (sub_FFF222FA) [Code_Near_Call]
;   <- 0xFFF223C3 (sub_FFF2237E) [Code_Near_Call]
;   <- 0xFFF3EED8 (sub_FFF3EED3) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF3EDC7 (sub_FFF3EDC7) [Code_Near_Call]
;   -> 0xFFF3D9C6 (sub_FFF3D9C6) [Code_Near_Call]
;   -> 0xFFF06ECA (sub_FFF06ECA) [Code_Near_Call]
;   -> 0xFFF06F11 (sub_FFF06F11) [Code_Near_Call]
;   -> 0xFFF3EF3B (sub_FFF3EF3B) [Code_Near_Jump]
; ============================================================================

sub_FFF3EEE5:
  ; XREF IN: 0xFFF07B1E(Code_Near_Call), 0xFFF22321(Code_Near_Call), 0xFFF223C3(Code_Near_Call), 0xFFF3EED8(Code_Near_Jump)
  FFF3EEE5  39E2FE            bsr.w   sub_FFF3EDC7  ; XREF OUT: 0xFFF3EDC7:sub_FFF3EDC7
  FFF3EEE8  05DEEAFF          bsr.a   sub_FFF3D9C6  ; XREF OUT: 0xFFF3D9C6:sub_FFF3D9C6
  FFF3EEEC  05DE7FFC          bsr.a   sub_FFF06ECA  ; XREF OUT: 0xFFF06ECA:sub_FFF06ECA
  FFF3EEF0  052180FC          bsr.a   sub_FFF06F11  ; XREF OUT: 0xFFF06F11:sub_FFF06F11
  FFF3EEF4  6611              mov.l   #1, r1
  FFF3EEF6  2E45              bra.b   sub_FFF3EF3B  ; XREF OUT: 0xFFF3EF3B:sub_FFF3EF3B
