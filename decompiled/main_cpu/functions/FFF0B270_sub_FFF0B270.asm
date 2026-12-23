; ============================================================================
; Function: sub_FFF0B270
; Address:  0xFFF0B270 - 0xFFF0B29E (size=46 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF0ABCD (sub_FFF0ABCD) [Code_Near_Jump]
; ============================================================================

sub_FFF0B270:
  ; XREF IN: 0xFFF7DB38(Data_Offset)
  FFF0B270  7EA6              push.l  r6
  FFF0B272  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0B278  EF16              mov.l   r1, r6
  FFF0B27A  B251              movu.b  8[r5], r1
  FFF0B27C  64F1              and     #0Fh, r1
  FFF0B27E  05FB3100          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF0B282  EF15              mov.l   r1, r5
  FFF0B284  6335              mul     #3, r5
  FFF0B286  FB22FFD50000      mov.l   #byte_D5FF, r2  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF0B28C  4825              add     [r2], r5
  FFF0B28E  FB427EC10000      mov.l   #byte_C17E, r4  ; XREF OUT: 0x0000C17E:byte_C17E
  FFF0B294  FEC542            movu.b  [r5, r4], r2
  FFF0B297  EF61              mov.l   r6, r1
  FFF0B299  7EB6              pop     r6
  FFF0B29B  3832F9            bra.w   sub_FFF0ABCD  ; XREF OUT: 0xFFF0ABCD:sub_FFF0ABCD
