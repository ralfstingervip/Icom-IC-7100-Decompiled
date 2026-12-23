; ============================================================================
; Function: sub_FFF3F4A2
; Address:  0xFFF3F4A2 - 0xFFF3F4D5 (size=51 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF054C2 (sub_FFF054C2) [Code_Near_Call]
;   <- 0xFFF089F9 (sub_FFF0894A) [Code_Near_Call]
;   <- 0xFFF2A764 (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2A78D (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF3E59B (sub_FFF3E55A) [Code_Near_Call]
;   <- 0xFFF3E714 (sub_FFF3E6A9) [Code_Near_Call]
;   <- 0xFFF3F25B (sub_FFF3F253) [Code_Near_Call]
;   <- 0xFFF3F2A9 (sub_FFF3F28A) [Code_Near_Call]
;   <- 0xFFF3F2BC (sub_FFF3F28A) [Code_Near_Call]
;   <- 0xFFF3F349 (sub_FFF3F28A) [Code_Near_Call]
;   <- 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   <- 0xFFF3FA4C (sub_FFF3F9EA) [Code_Near_Call]
;   <- 0xFFF3FA5B (sub_FFF3F9EA) [Code_Near_Call]
; ============================================================================

sub_FFF3F4A2:
  ; XREF IN: 0xFFF054C2(Code_Near_Call), 0xFFF089F9(Code_Near_Call), 0xFFF2A764(Code_Near_Call), 0xFFF2A78D(Code_Near_Call), 0xFFF3E59B(Code_Near_Call), 0xFFF3E714(Code_Near_Call), 0xFFF3F25B(Code_Near_Call), 0xFFF3F2A9(Code_Near_Call), ... (+5)
  FFF3F4A2  FB32D073F8FF      mov.l   #unk_FFF873D0, r3  ; XREF OUT: 0xFFF873D0:unk_FFF873D0
  FFF3F4A8  EF12              mov.l   r1, r2
  FFF3F4AA  06853170          cmp     1C0h[r3].l, r1
  FFF3F4AE  2307              bltu.b  loc_FFF3F4B5  ; XREF OUT: 0xFFF3F4B5:loc_FFF3F4B5
  FFF3F4B0  75411C            mov.l   #1Ch, r1
  FFF3F4B3  2E1F              bra.b   loc_FFF3F4D2  ; XREF OUT: 0xFFF3F4D2:loc_FFF3F4D2
loc_FFF3F4B5:
  ; XREF IN: 0xFFF3F4AE(Code_Near_Jump)
  FFF3F4B5  713410            add     #10h, r3, r4
  FFF3F4B8  6601              mov.l   #0, r1
  FFF3F4BA  06853238          cmp     0E0h[r3].l, r2
  FFF3F4BE  2308              bltu.b  loc_FFF3F4C6  ; XREF OUT: 0xFFF3F4C6:loc_FFF3F4C6
  FFF3F4C0  7244E000          add     #0E0h, r4, r4
  FFF3F4C4  66E1              mov.l   #0Eh, r1
loc_FFF3F4C6:
  ; XREF IN: 0xFFF3F4BE(Code_Near_Jump), 0xFFF3F4D0(Code_Near_Jump)
  FFF3F4C6  068442            cmp     [r4].l, r2
  FFF3F4C9  2309              bltu.b  loc_FFF3F4D2  ; XREF OUT: 0xFFF3F4D2:loc_FFF3F4D2
  FFF3F4CB  714410            add     #10h, r4, r4
  FFF3F4CE  6211              add     #1, r1
  FFF3F4D0  2EF6              bra.b   loc_FFF3F4C6  ; XREF OUT: 0xFFF3F4C6:loc_FFF3F4C6
loc_FFF3F4D2:
  ; XREF IN: 0xFFF3F4B3(Code_Near_Jump), 0xFFF3F4C9(Code_Near_Jump)
  FFF3F4D2  5B11              movu.b  r1, r1
  FFF3F4D4  02                rts
