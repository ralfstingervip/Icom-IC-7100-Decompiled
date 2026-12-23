; ============================================================================
; Function: sub_FFF18437
; Address:  0xFFF18437 - 0xFFF18461 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1269B (sub_FFF1268F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF18420 (sub_FFF18420) [Code_Near_Call]
; ============================================================================

sub_FFF18437:
  ; XREF IN: 0xFFF1269B(Code_Near_Call)
  FFF18437  6601              mov.l   #0, r1
  FFF18439  05F1B302          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF1843D  6605              mov.l   #0, r5
  FFF1843F  6101              cmp     #0, r1
  FFF18441  2117              bne.b   loc_FFF18458  ; XREF OUT: 0xFFF18458:loc_FFF18458
  FFF18443  FB4214C30000      mov.l   #byte_C314, r4  ; XREF OUT: 0x0000C314:byte_C314
  FFF18449  5845              movu.b  [r4], r5
  FFF1844B  6105              cmp     #0, r5
  FFF1844D  14                beq.s   loc_FFF18451  ; XREF OUT: 0xFFF18451:loc_FFF18451
  FFF1844E  B0C1              movu.b  2[r4], r1
  FFF18450  0B                bra.s   loc_FFF18453  ; XREF OUT: 0xFFF18453:loc_FFF18453
loc_FFF18451:
  ; XREF IN: 0xFFF1844D(Code_Near_Jump)
  FFF18451  B049              movu.b  1[r4], r1
loc_FFF18453:
  ; XREF IN: 0xFFF18450(Code_Near_Jump)
  FFF18453  39CDFF            bsr.w   sub_FFF18420  ; XREF OUT: 0xFFF18420:sub_FFF18420
  FFF18456  EF15              mov.l   r1, r5
loc_FFF18458:
  ; XREF IN: 0xFFF18441(Code_Near_Jump)
  FFF18458  FB427E8D0000      mov.l   #byte_8D7E, r4  ; XREF OUT: 0x00008D7E:byte_8D7E
  FFF1845E  C345              mov.b   r5, [r4]
  FFF18460  02                rts
