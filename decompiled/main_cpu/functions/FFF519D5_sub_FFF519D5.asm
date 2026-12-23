; ============================================================================
; Function: sub_FFF519D5
; Address:  0xFFF519D5 - 0xFFF51A23 (size=78 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF509AD (sub_FFF509AB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4D0F5 (sub_FFF4D0F5) [Code_Near_Call]
;   -> 0xFFF4D22C (sub_FFF4D22C) [Code_Near_Call]
; ============================================================================

sub_FFF519D5:
  ; XREF IN: 0xFFF509AD(Code_Near_Call)
  FFF519D5  6E67              pushm   r6-r7
  FFF519D7  6606              mov.l   #0, r6
  FFF519D9  711701            add     #1, r1, r7
loc_FFF519DC:
  ; XREF IN: 0xFFF51A15(Code_Near_Jump)
  FFF519DC  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF519E2  5945EC            movu.b  0ECh[r4], r5
  FFF519E5  6115              cmp     #1, r5
  FFF519E7  2113              bne.b   loc_FFF519FA  ; XREF OUT: 0xFFF519FA:loc_FFF519FA
  FFF519E9  6602              mov.l   #0, r2
  FFF519EB  5B61              movu.b  r6, r1
  FFF519ED  0508B7FF          bsr.a   sub_FFF4D0F5  ; XREF OUT: 0xFFF4D0F5:sub_FFF4D0F5
  FFF519F1  7701FFFF00        cmp     #0FFFFh, r1
  FFF519F6  2117              bne.b   loc_FFF51A0D  ; XREF OUT: 0xFFF51A0D:loc_FFF51A0D
  FFF519F8  2E17              bra.b   loc_FFF51A0F  ; XREF OUT: 0xFFF51A0F:loc_FFF51A0F
loc_FFF519FA:
  ; XREF IN: 0xFFF519E7(Code_Near_Jump)
  FFF519FA  6125              cmp     #2, r5
  FFF519FC  15                beq.s   loc_FFF51A01  ; XREF OUT: 0xFFF51A01:loc_FFF51A01
  FFF519FD  6135              cmp     #3, r5
  FFF519FF  210E              bne.b   loc_FFF51A0D  ; XREF OUT: 0xFFF51A0D:loc_FFF51A0D
loc_FFF51A01:
  ; XREF IN: 0xFFF519FC(Code_Near_Jump)
  FFF51A01  5B61              movu.b  r6, r1
  FFF51A03  0529B8FF          bsr.a   sub_FFF4D22C  ; XREF OUT: 0xFFF4D22C:sub_FFF4D22C
  FFF51A07  7701FFFF00        cmp     #0FFFFh, r1
  FFF51A0C  13                beq.s   loc_FFF51A0F  ; XREF OUT: 0xFFF51A0F:loc_FFF51A0F
loc_FFF51A0D:
  ; XREF IN: 0xFFF519F6(Code_Near_Jump), 0xFFF519FF(Code_Near_Jump)
  FFF51A0D  6017              sub     #1, r7
loc_FFF51A0F:
  ; XREF IN: 0xFFF519F8(Code_Near_Jump), 0xFFF51A0C(Code_Near_Jump)
  FFF51A0F  5B77              movu.b  r7, r7
  FFF51A11  6216              add     #1, r6
  FFF51A13  6107              cmp     #0, r7
  FFF51A15  21C7              bne.b   loc_FFF519DC  ; XREF OUT: 0xFFF519DC:loc_FFF519DC
  FFF51A17  5B66              movu.b  r6, r6
  FFF51A19  6106              cmp     #0, r6
  FFF51A1B  13                beq.s   loc_FFF51A1E  ; XREF OUT: 0xFFF51A1E:loc_FFF51A1E
  FFF51A1C  6016              sub     #1, r6
loc_FFF51A1E:
  ; XREF IN: 0xFFF51A1B(Code_Near_Jump)
  FFF51A1E  5B61              movu.b  r6, r1
  FFF51A20  3F6702            rtsd    #8, r6-r7
