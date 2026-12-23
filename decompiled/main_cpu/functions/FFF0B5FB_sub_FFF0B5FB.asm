; ============================================================================
; Function: sub_FFF0B5FB
; Address:  0xFFF0B5FB - 0xFFF0B635 (size=58 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A920 (sub_FFF1A920) [Code_Near_Call]
; ============================================================================

sub_FFF0B5FB:
  ; XREF IN: 0xFFF7DA78(Data_Offset)
  FFF0B5FB  7EA6              push.l  r6
  FFF0B5FD  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0B603  EF16              mov.l   r1, r6
  FFF0B605  B251              movu.b  8[r5], r1
  FFF0B607  F55709            btst    #7, 9[r5].b
  FFF0B60A  FCDB22            scgeu.l r2
  FFF0B60D  64F1              and     #0Fh, r1
  FFF0B60F  05782E00          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF0B613  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0B619  B253              movu.b  8[r5], r3
  FFF0B61B  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF0B621  EF12              mov.l   r1, r2
  FFF0B623  6843              shlr    #4, r3
  FFF0B625  5851              movu.b  [r5], r1
  FFF0B627  5B33              movu.b  r3, r3
  FFF0B629  05F7F200          bsr.a   sub_FFF1A920  ; XREF OUT: 0xFFF1A920:sub_FFF1A920
  FFF0B62D  C361              mov.b   r1, [r6]
  FFF0B62F  716101            add     #1, r6, r1
  FFF0B632  3F6601            rtsd    #4, r6-r6
