; ============================================================================
; Function: sub_FFF2D2EF
; Address:  0xFFF2D2EF - 0xFFF2D34E (size=95 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF2D2EF:
  ; XREF IN: 0xFFF85C64(Data_Offset)
  FFF2D2EF  6E67              pushm   r6-r7
  FFF2D2F1  7100F0            add     #-10h, sp, sp
  FFF2D2F4  FB3252B10000      mov.l   #byte_B152, r3  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D2FA  5835              movu.b  [r3], r5
  FFF2D2FC  FB62585BF8FF      mov.l   #unk_FFF85B58, r6  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D302  751524            mul     #24h, r5 ; '$'
  FFF2D305  4B56              add     r5, r6
  FFF2D307  B03D              movu.b  1[r3], r5
  FFF2D309  FB32A8170000      mov.l   #byte_17A8, r3  ; XREF OUT: 0x000017A8:byte_17A8
  FFF2D30F  EF57              mov.l   r5, r7
  FFF2D311  751518            mul     #18h, r5
  FFF2D314  FEC534            movu.b  [r5, r3], r4
  FFF2D317  EF01              mov.l   sp, r1
  FFF2D319  6114              cmp     #1, r4
  FFF2D31B  2112              bne.b   loc_FFF2D32D  ; XREF OUT: 0xFFF2D32D:loc_FFF2D32D
  FFF2D31D  EF75              mov.l   r7, r5
  FFF2D31F  751518            mul     #18h, r5
  FFF2D322  713201            add     #1, r3, r2
  FFF2D325  4B52              add     r5, r2
  FFF2D327  754310            mov.l   #10h, r3
  FFF2D32A  7F8F              smovf
  FFF2D32C  09                bra.s   loc_FFF2D335  ; XREF OUT: 0xFFF2D335:loc_FFF2D335
loc_FFF2D32D:
  ; XREF IN: 0xFFF2D31B(Code_Near_Jump)
  FFF2D32D  754310            mov.l   #10h, r3
  FFF2D330  754220            mov.l   #20h, r2 ; ' '
  FFF2D333  7F88              sstr.b
loc_FFF2D335:
  ; XREF IN: 0xFFF2D32C(Code_Near_Jump)
  FFF2D335  F56A05            push.l  14h[r6]
  FFF2D338  6040              sub     #4, sp
  FFF2D33A  C1600D            mov.b   0Dh[r6], 18h+var_18[sp]
  FFF2D33D  B361              movu.b  0Ch[r6], r1
  FFF2D33F  710308            add     #18h+var_10, sp, r3
  FFF2D342  754410            mov.l   #10h, r4
  FFF2D345  EF72              mov.l   r7, r2
  FFF2D347  05D082FE          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF2D34B  3F6708            rtsd    #20h, r6-r7
