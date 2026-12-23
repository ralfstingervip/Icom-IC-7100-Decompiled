; ============================================================================
; Function: sub_FFF540CC
; Address:  0xFFF540CC - 0xFFF540EE (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF317C2 (sub_FFF317C2) [Code_Near_Call]
;   <- 0xFFF317D7 (sub_FFF317D7) [Code_Near_Call]
; ============================================================================

sub_FFF540CC:
  ; XREF IN: 0xFFF317C2(Code_Near_Call), 0xFFF317D7(Code_Near_Call)
  FFF540CC  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF540D2  FB22CEF10000      mov.l   #byte_F1CE, r2  ; XREF OUT: 0x0000F1CE:byte_F1CE
  FFF540D8  754310            mov.l   #10h, r3
  FFF540DB  7F8F              smovf
  FFF540DD  FB124C090000      mov.l   #byte_94C, r1  ; XREF OUT: 0x0000094C:byte_94C
  FFF540E3  FB22C6F10000      mov.l   #byte_F1C6, r2  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF540E9  6683              mov.l   #8, r3
  FFF540EB  7F8F              smovf
  FFF540ED  02                rts
