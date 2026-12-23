; ============================================================================
; Function: sub_FFF53CE1
; Address:  0xFFF53CE1 - 0xFFF53CF9 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B86F (sub_FFF3B86F) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF53FC6 (sub_FFF53FC6) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4C9CA (sub_FFF4C9CA) [Code_Near_Jump]
; ============================================================================

sub_FFF53CE1:
  ; XREF IN: 0xFFF3B86F(Code_Near_Call)
  FFF53CE1  FB427FF10000      mov.l   #byte_F17F, r4  ; XREF OUT: 0x0000F17F:byte_F17F
  FFF53CE7  C44445            mov.b   [r4], 45h[r4]
  FFF53CEA  39DC02            bsr.w   sub_FFF53FC6  ; XREF OUT: 0xFFF53FC6:sub_FFF53FC6
  FFF53CED  6611              mov.l   #1, r1
  FFF53CEF  059808FC          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF53CF3  6601              mov.l   #0, r1
  FFF53CF5  04D58CFF          bra.a   sub_FFF4C9CA  ; XREF OUT: 0xFFF4C9CA:sub_FFF4C9CA
