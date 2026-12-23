; ============================================================================
; Function: sub_FFF6F249
; Address:  0xFFF6F249 - 0xFFF6F253 (size=10 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF0C1D9 (sub_FFF0C1C0) [Code_Near_Call]
;   <- 0xFFF0C2F4 (sub_FFF0C2E8) [Code_Near_Call]
;   <- 0xFFF0C3E5 (sub_FFF0C3B9) [Code_Near_Call]
;   <- 0xFFF0D7C4 (sub_FFF0D799) [Code_Near_Call]
;   <- 0xFFF0D861 (sub_FFF0D83B) [Code_Near_Call]
;   <- 0xFFF1CC60 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF2918D (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF6A65C (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A73C (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6EF75 (sub_FFF6EF1D) [Code_Near_Call]
;   <- 0xFFF6EFC8 (sub_FFF6EF1D) [Code_Near_Call]
;   <- 0xFFF6EFEE (sub_FFF6EF1D) [Code_Near_Call]
;   <- 0xFFF6F00C (sub_FFF6EF1D) [Code_Near_Call]
; ============================================================================

sub_FFF6F249:
  ; XREF IN: 0xFFF0C1D9(Code_Near_Call), 0xFFF0C2F4(Code_Near_Call), 0xFFF0C3E5(Code_Near_Call), 0xFFF0D7C4(Code_Near_Call), 0xFFF0D861(Code_Near_Call), 0xFFF1CC60(Code_Near_Call), 0xFFF2918D(Code_Near_Call), 0xFFF6A65C(Code_Near_Call), ... (+5)
  FFF6F249  FB42E0270000      mov.l   #byte_27E0, r4  ; XREF OUT: 0x000027E0:byte_27E0
  FFF6F24F  3C4501            mov.b   #1, 5[r4]
  FFF6F252  02                rts
