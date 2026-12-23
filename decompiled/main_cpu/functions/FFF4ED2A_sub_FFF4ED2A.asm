; ============================================================================
; Function: sub_FFF4ED2A
; Address:  0xFFF4ED2A - 0xFFF4ED9B (size=113 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECC8 (sub_FFF4EBC0) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4E04A (sub_FFF4E04A) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4E082 (sub_FFF4E082) [Code_Near_Call]
;   -> 0xFFF4E0BC (sub_FFF4E0BC) [Code_Near_Call]
;   -> 0xFFF43B83 (sub_FFF43B83) [Code_Near_Jump]
; ============================================================================

sub_FFF4ED2A:
  ; XREF IN: 0xFFF4ECC8(Code_Near_Call)
  FFF4ED2A  0520F3FF          bsr.a   sub_FFF4E04A  ; XREF OUT: 0xFFF4E04A:sub_FFF4E04A
  FFF4ED2E  FB22F8E60000      mov.l   #byte_E6F8, r2  ; XREF OUT: 0x0000E6F8:byte_E6F8
  FFF4ED34  6673              mov.l   #7, r3
  FFF4ED36  05C5C802          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4ED3A  6101              cmp     #0, r1
  FFF4ED3C  212A              bne.b   loc_FFF4ED66  ; XREF OUT: 0xFFF4ED66:loc_FFF4ED66
  FFF4ED3E  0544F3FF          bsr.a   sub_FFF4E082  ; XREF OUT: 0xFFF4E082:sub_FFF4E082
  FFF4ED42  FB22F1E60000      mov.l   #byte_E6F1, r2  ; XREF OUT: 0x0000E6F1:byte_E6F1
  FFF4ED48  6673              mov.l   #7, r3
  FFF4ED4A  05B1C802          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4ED4E  6101              cmp     #0, r1
  FFF4ED50  2116              bne.b   loc_FFF4ED66  ; XREF OUT: 0xFFF4ED66:loc_FFF4ED66
  FFF4ED52  056AF3FF          bsr.a   sub_FFF4E0BC  ; XREF OUT: 0xFFF4E0BC:sub_FFF4E0BC
  FFF4ED56  FB22EAE60000      mov.l   #byte_E6EA, r2  ; XREF OUT: 0x0000E6EA:byte_E6EA
  FFF4ED5C  6673              mov.l   #7, r3
  FFF4ED5E  059DC802          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4ED62  6101              cmp     #0, r1
  FFF4ED64  2036              beq.b   loc_FFF4ED9A  ; XREF OUT: 0xFFF4ED9A:loc_FFF4ED9A
loc_FFF4ED66:
  ; XREF IN: 0xFFF4ED3C(Code_Near_Jump), 0xFFF4ED50(Code_Near_Jump)
  FFF4ED66  05E4F2FF          bsr.a   sub_FFF4E04A  ; XREF OUT: 0xFFF4E04A:sub_FFF4E04A
  FFF4ED6A  EF12              mov.l   r1, r2
  FFF4ED6C  FB12F8E60000      mov.l   #byte_E6F8, r1  ; XREF OUT: 0x0000E6F8:byte_E6F8
  FFF4ED72  6673              mov.l   #7, r3
  FFF4ED74  7F8F              smovf
  FFF4ED76  050CF3FF          bsr.a   sub_FFF4E082  ; XREF OUT: 0xFFF4E082:sub_FFF4E082
  FFF4ED7A  EF12              mov.l   r1, r2
  FFF4ED7C  FB12F1E60000      mov.l   #byte_E6F1, r1  ; XREF OUT: 0x0000E6F1:byte_E6F1
  FFF4ED82  6673              mov.l   #7, r3
  FFF4ED84  7F8F              smovf
  FFF4ED86  0536F3FF          bsr.a   sub_FFF4E0BC  ; XREF OUT: 0xFFF4E0BC:sub_FFF4E0BC
  FFF4ED8A  EF12              mov.l   r1, r2
  FFF4ED8C  FB12EAE60000      mov.l   #byte_E6EA, r1  ; XREF OUT: 0x0000E6EA:byte_E6EA
  FFF4ED92  6673              mov.l   #7, r3
  FFF4ED94  7F8F              smovf
  FFF4ED96  04ED4DFF          bra.a   sub_FFF43B83  ; XREF OUT: 0xFFF43B83:sub_FFF43B83
loc_FFF4ED9A:
  ; XREF IN: 0xFFF4ED64(Code_Near_Jump)
  FFF4ED9A  02                rts
