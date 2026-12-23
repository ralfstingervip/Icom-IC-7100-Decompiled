; ============================================================================
; Function: sub_FFF3EED3
; Address:  0xFFF3EED3 - 0xFFF3EEE5 (size=18 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF07AC4 (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF09A91 (sub_FFF099E7) [Code_Near_Call]
;   <- 0xFFF20887 (sub_FFF2076D) [Code_Near_Call]
;   <- 0xFFF209BF (sub_FFF20979) [Code_Near_Call]
;   <- 0xFFF20C68 (sub_FFF20C2A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3EC8D (sub_FFF3EC8D) [Code_Near_Call]
;   -> 0xFFF3EEE5 (sub_FFF3EEE5) [Code_Near_Jump]
;   -> 0xFFF3EDC7 (sub_FFF3EDC7) [Code_Near_Call]
;   -> 0xFFF06F11 (sub_FFF06F11) [Code_Near_Call]
;   -> 0xFFF3EF3B (sub_FFF3EF3B) [Code_Near_Jump]
; ============================================================================

sub_FFF3EED3:
  ; XREF IN: 0xFFF07AC4(Code_Near_Call), 0xFFF09A91(Code_Near_Call), 0xFFF20887(Code_Near_Call), 0xFFF209BF(Code_Near_Call), 0xFFF20C68(Code_Near_Call)
  FFF3EED3  39BAFD            bsr.w   sub_FFF3EC8D  ; XREF OUT: 0xFFF3EC8D:sub_FFF3EC8D
  FFF3EED6  6101              cmp     #0, r1
  FFF3EED8  210D              bne.b   sub_FFF3EEE5  ; XREF OUT: 0xFFF3EEE5:sub_FFF3EEE5
  FFF3EEDA  39EDFE            bsr.w   sub_FFF3EDC7  ; XREF OUT: 0xFFF3EDC7:sub_FFF3EDC7
  FFF3EEDD  053480FC          bsr.a   sub_FFF06F11  ; XREF OUT: 0xFFF06F11:sub_FFF06F11
  FFF3EEE1  6601              mov.l   #0, r1
  FFF3EEE3  2E58              bra.b   sub_FFF3EF3B  ; XREF OUT: 0xFFF3EF3B:sub_FFF3EF3B
