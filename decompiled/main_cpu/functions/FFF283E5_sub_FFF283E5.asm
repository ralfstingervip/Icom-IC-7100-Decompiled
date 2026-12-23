; ============================================================================
; Function: sub_FFF283E5
; Address:  0xFFF283E5 - 0xFFF2842B (size=70 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF284F9 (sub_FFF284F7) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9BB4A: 'ADJID TX TX TX REFREFREFRX RX RX RX ADJTX REFRX "'
; ============================================================================

sub_FFF283E5:
  ; XREF IN: 0xFFF284F9(Code_Near_Call)
  FFF283E5  7EA6              push.l  r6
  FFF283E7  FB628EB20000      mov.l   #byte_B28E, r6  ; XREF OUT: 0x0000B28E:byte_B28E
  FFF283ED  EF61              mov.l   r6, r1
  FFF283EF  754314            mov.l   #14h, r3
  FFF283F2  754220            mov.l   #20h, r2 ; ' '
  FFF283F5  7F88              sstr.b
  FFF283F7  FB52102C0000      mov.l   #byte_2C10, r5  ; XREF OUT: 0x00002C10:byte_2C10
  FFF283FD  5854              movu.b  [r5], r4
  FFF283FF  EF61              mov.l   r6, r1
  FFF28401  6104              cmp     #0, r4
  FFF28403  2015              beq.b   loc_FFF28418  ; XREF OUT: 0xFFF28418:loc_FFF28418
  FFF28405  EF45              mov.l   r4, r5
  FFF28407  FB224ABBF9FF      mov.l   #aAdjidTxTxTxRef, r2; "ADJID TX TX TX REFREFREFRX RX RX RX ADJ"...  ; XREF OUT: 0xFFF9BB4A:aAdjidTxTxTxRef
  FFF2840D  6335              mul     #3, r5
  FFF2840F  4B52              add     r5, r2
  FFF28411  6633              mov.l   #3, r3
  FFF28413  7F8F              smovf
  FFF28415  3F6601            rtsd    #4, r6-r6
loc_FFF28418:
  ; XREF IN: 0xFFF28403(Code_Near_Jump)
  FFF28418  B3D5              movu.b  0Eh[r5], r5
  FFF2841A  FB226EBBF9FF      mov.l   #(aAdjidTxTxTxRef+24h), r2; "ADJTX REFRX \""  ; XREF OUT: 0xFFF9BB6E
  FFF28420  6335              mul     #3, r5
  FFF28422  4B52              add     r5, r2
  FFF28424  6633              mov.l   #3, r3
  FFF28426  7F8F              smovf
  FFF28428  3F6601            rtsd    #4, r6-r6
