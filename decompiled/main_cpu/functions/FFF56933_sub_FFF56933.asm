; ============================================================================
; Function: sub_FFF56933
; Address:  0xFFF56933 - 0xFFF569AA (size=119 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24D39 (sub_FFF24B9F) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF56E91 (sub_FFF56E91) [Code_Near_Call]
;   -> 0xFFF4FAB6 (sub_FFF4FAB6) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF56933:
  ; XREF IN: 0xFFF24D39(Code_Near_Jump)
  FFF56933  6E6A              pushm   r6-r10
  FFF56935  6040              sub     #4, sp
  FFF56937  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF5693D  B94D              movu.w  0Ah[r4], r5
  FFF5693F  6609              mov.l   #0, r9
  FFF56941  755589            cmp     #-77h, r5
  FFF56944  12                beq.s   loc_FFF5694E  ; XREF OUT: 0xFFF5694E:loc_FFF5694E
  FFF56945  75559A            cmp     #-66h, r5
  FFF56948  16                beq.s   loc_FFF5694E  ; XREF OUT: 0xFFF5694E:loc_FFF5694E
  FFF56949  75558D            cmp     #-73h, r5
  FFF5694C  215B              bne.b   loc_FFF569A7  ; XREF OUT: 0xFFF569A7:loc_FFF569A7
loc_FFF5694E:
  ; XREF IN: 0xFFF56944(Code_Near_Jump), 0xFFF56948(Code_Near_Jump)
  FFF5694E  664A              mov.l   #4, r10
  FFF56950  FB82C9420000      mov.l   #byte_42C9, r8  ; XREF OUT: 0x000042C9:byte_42C9
  FFF56956  FB72C5420000      mov.l   #byte_42C5, r7  ; XREF OUT: 0x000042C5:byte_42C5
  FFF5695C  FB62D1420000      mov.l   #byte_42D1, r6  ; XREF OUT: 0x000042D1:byte_42D1
loc_FFF56962:
  ; XREF IN: 0xFFF56990(Code_Near_Jump)
  FFF56962  5871              movu.b  [r7], r1
  FFF56964  7551FF            cmp     #-1, r1
  FFF56967  2020              beq.b   loc_FFF56987  ; XREF OUT: 0xFFF56987:loc_FFF56987
  FFF56969  392805            bsr.w   sub_FFF56E91  ; XREF OUT: 0xFFF56E91:sub_FFF56E91
  FFF5696C  5885              movu.b  [r8], r5
  FFF5696E  E301              mov.l   r1, 4+var_4[sp]
  FFF56970  6105              cmp     #0, r5
  FFF56972  2015              beq.b   loc_FFF56987  ; XREF OUT: 0xFFF56987:loc_FFF56987
  FFF56974  5805              movu.b  4+var_4[sp], r5
  FFF56976  6105              cmp     #0, r5
  FFF56978  200F              beq.b   loc_FFF56987  ; XREF OUT: 0xFFF56987:loc_FFF56987
  FFF5697A  EC02              mov.l   4+var_4[sp], r2
  FFF5697C  F88400            mov.b   #0, [r8]
  FFF5697F  EF61              mov.l   r6, r1
  FFF56981  053591FF          bsr.a   sub_FFF4FAB6  ; XREF OUT: 0xFFF4FAB6:sub_FFF4FAB6
  FFF56985  6619              mov.l   #1, r9
loc_FFF56987:
  ; XREF IN: 0xFFF56967(Code_Near_Jump), 0xFFF56972(Code_Near_Jump), 0xFFF56978(Code_Near_Jump)
  FFF56987  6217              add     #1, r7
  FFF56989  716610            add     #10h, r6, r6
  FFF5698C  6218              add     #1, r8
  FFF5698E  601A              sub     #1, r10
  FFF56990  21D2              bne.b   loc_FFF56962  ; XREF OUT: 0xFFF56962:loc_FFF56962
  FFF56992  6109              cmp     #0, r9
  FFF56994  2013              beq.b   loc_FFF569A7  ; XREF OUT: 0xFFF569A7:loc_FFF569A7
  FFF56996  6601              mov.l   #0, r1
  FFF56998  05C11DFD          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF5699C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF569A2  F054              bset    #4, [r5].b
  FFF569A4  3F6A06            rtsd    #18h, r6-r10
loc_FFF569A7:
  ; XREF IN: 0xFFF5694C(Code_Near_Jump), 0xFFF56994(Code_Near_Jump)
  FFF569A7  3F6A06            rtsd    #18h, r6-r10
