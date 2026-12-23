; ============================================================================
; Function: sub_FFF0345A
; Address:  0xFFF0345A - 0xFFF0346F (size=21 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF104E6 (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF108E0 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF1DDBF (sub_FFF1DD75) [Code_Near_Call]
;   <- 0xFFF1E424 (sub_FFF1E125) [Code_Near_Call]
; ============================================================================

sub_FFF0345A:
  ; XREF IN: 0xFFF104E6(Code_Near_Call), 0xFFF108E0(Code_Near_Call), 0xFFF1DDBF(Code_Near_Call), 0xFFF1E424(Code_Near_Call)
  FFF0345A  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03460  B1C5              movu.b  6[r4], r5
  FFF03462  6611              mov.l   #1, r1
  FFF03464  6105              cmp     #0, r5
  FFF03466  18                bne.s   loc_FFF0346E  ; XREF OUT: 0xFFF0346E:loc_FFF0346E
  FFF03467  B245              movu.b  8[r4], r5
  FFF03469  6105              cmp     #0, r5
  FFF0346B  1B                bne.s   loc_FFF0346E  ; XREF OUT: 0xFFF0346E:loc_FFF0346E
  FFF0346C  6601              mov.l   #0, r1
loc_FFF0346E:
  ; XREF IN: 0xFFF03466(Code_Near_Jump), 0xFFF0346B(Code_Near_Jump)
  FFF0346E  02                rts
