; ============================================================================
; Function: sub_FFF1681D
; Address:  0xFFF1681D - 0xFFF16847 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2423E (sub_FFF2423E) [Code_Near_Call]
; ============================================================================

sub_FFF1681D:
  ; XREF IN: 0xFFF2423E(Code_Near_Call)
  FFF1681D  FB2250050000      mov.l   #byte_550, r2  ; XREF OUT: 0x00000550:byte_550
  FFF16823  5925AF            movu.b  0AFh[r2], r5
  FFF16826  6611              mov.l   #1, r1
  FFF16828  6105              cmp     #0, r5
  FFF1682A  18                bne.s   loc_FFF16832  ; XREF OUT: 0xFFF16832:loc_FFF16832
  FFF1682B  5925AE            movu.b  0AEh[r2], r5
  FFF1682E  6135              cmp     #3, r5
  FFF16830  2804              bge.b   loc_FFF16834  ; XREF OUT: 0xFFF16834:loc_FFF16834
loc_FFF16832:
  ; XREF IN: 0xFFF1682A(Code_Near_Jump)
  FFF16832  6601              mov.l   #0, r1
loc_FFF16834:
  ; XREF IN: 0xFFF16830(Code_Near_Jump)
  FFF16834  5923AE            movu.b  0AEh[r2], r3
  FFF16837  FB42FA050000      mov.l   #byte_5FA, r4  ; XREF OUT: 0x000005FA:byte_5FA
  FFF1683D  FEC345            movu.b  [r3, r4], r5
  FFF16840  755520            cmp     #20h, r5 ; ' '
  FFF16843  1B                bne.s   loc_FFF16846  ; XREF OUT: 0xFFF16846:loc_FFF16846
  FFF16844  6611              mov.l   #1, r1
loc_FFF16846:
  ; XREF IN: 0xFFF16843(Code_Near_Jump)
  FFF16846  02                rts
