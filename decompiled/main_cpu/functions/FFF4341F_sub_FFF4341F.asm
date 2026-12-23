; ============================================================================
; Function: sub_FFF4341F
; Address:  0xFFF4341F - 0xFFF43463 (size=68 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0A060 (sub_FFF0A053) [Code_Near_Call]
;   <- 0xFFF0A0B6 (sub_FFF0A07C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4356F (sub_FFF4356F) [Code_Near_Call]
;   -> 0xFFF43463 (sub_FFF43463) [Code_Near_Jump]
; ============================================================================

sub_FFF4341F:
  ; XREF IN: 0xFFF0A060(Code_Near_Call), 0xFFF0A0B6(Code_Near_Call)
  FFF4341F  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF43425  F452              btst    #2, [r5].b
  FFF43427  213B              bne.b   loc_FFF43462  ; XREF OUT: 0xFFF43462:loc_FFF43462
  FFF43429  FB4216D60000      mov.l   #byte_D616, r4  ; XREF OUT: 0x0000D616:byte_D616
  FFF4342F  F447              btst    #7, [r4].b
  FFF43431  2115              bne.b   loc_FFF43446  ; XREF OUT: 0xFFF43446:loc_FFF43446
  FFF43433  FB42C4B50000      mov.l   #byte_B5C4, r4  ; XREF OUT: 0x0000B5C4:byte_B5C4
  FFF43439  5841              movu.b  [r4], r1
  FFF4343B  FB42ECB10000      mov.l   #byte_B1EC, r4  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF43441  C341              mov.b   r1, [r4]
  FFF43443  392C01            bsr.w   sub_FFF4356F  ; XREF OUT: 0xFFF4356F:sub_FFF4356F
loc_FFF43446:
  ; XREF IN: 0xFFF43431(Code_Near_Jump)
  FFF43446  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF4344C  F456              btst    #6, [r5].b
  FFF4344E  2114              bne.b   loc_FFF43462  ; XREF OUT: 0xFFF43462:loc_FFF43462
  FFF43450  FB52C4B50000      mov.l   #byte_B5C4, r5  ; XREF OUT: 0x0000B5C4:byte_B5C4
  FFF43456  B059              movu.b  1[r5], r1
  FFF43458  FB52ECB10000      mov.l   #byte_B1EC, r5  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF4345E  8059              mov.b   r1, 1[r5]
  FFF43460  2E03              bra.b   sub_FFF43463  ; XREF OUT: 0xFFF43463:sub_FFF43463
loc_FFF43462:
  ; XREF IN: 0xFFF43427(Code_Near_Jump), 0xFFF4344E(Code_Near_Jump)
  FFF43462  02                rts
