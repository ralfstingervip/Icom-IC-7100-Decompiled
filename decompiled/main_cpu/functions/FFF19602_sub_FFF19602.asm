; ============================================================================
; Function: sub_FFF19602
; Address:  0xFFF19602 - 0xFFF19636 (size=52 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF1C028 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF36C84 (sub_FFF36C71) [Code_Near_Call]
;   <- 0xFFF3A823 (sub_FFF3A7FA) [Code_Near_Call]
;   <- 0xFFF3A860 (sub_FFF3A7FA) [Code_Near_Call]
;   <- 0xFFF3AE58 (sub_FFF3AE1C) [Code_Near_Call]
;   <- 0xFFF4374D (sub_FFF43730) [Code_Near_Call]
;   <- 0xFFF437B2 (sub_FFF43768) [Code_Near_Call]
; ============================================================================

sub_FFF19602:
  ; XREF IN: 0xFFF1C028(Code_Near_Call), 0xFFF36C84(Code_Near_Call), 0xFFF3A823(Code_Near_Call), 0xFFF3A860(Code_Near_Call), 0xFFF3AE58(Code_Near_Call), 0xFFF4374D(Code_Near_Call), 0xFFF437B2(Code_Near_Call)
  FFF19602  6615              mov.l   #1, r5
  FFF19604  FB42B4D50000      mov.l   #byte_D5B4, r4  ; XREF OUT: 0x0000D5B4:byte_D5B4
  FFF1960A  C345              mov.b   r5, [r4]
  FFF1960C  FB42B5D50000      mov.l   #byte_D5B5, r4  ; XREF OUT: 0x0000D5B5:byte_D5B5
  FFF19612  C345              mov.b   r5, [r4]
  FFF19614  FB42B6D50000      mov.l   #byte_D5B6, r4  ; XREF OUT: 0x0000D5B6:byte_D5B6
  FFF1961A  C345              mov.b   r5, [r4]
  FFF1961C  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF19622  3C5300            mov.b   #0, 3[r5]
  FFF19625  FB523DAA0000      mov.l   #byte_AA3D, r5  ; XREF OUT: 0x0000AA3D:byte_AA3D
  FFF1962B  C351              mov.b   r1, [r5]
  FFF1962D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF19633  F056              bset    #6, [r5].b
  FFF19635  02                rts
