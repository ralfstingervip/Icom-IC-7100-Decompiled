; ============================================================================
; Function: sub_FFF23107
; Address:  0xFFF23107 - 0xFFF2313F (size=56 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23107:
  ; XREF IN: 0xFFF7F554(Data_Offset)
  FFF23107  7EA6              push.l  r6
  FFF23109  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF2310F  B04D              movu.b  1[r4], r5
  FFF23111  6626              mov.l   #2, r6
  FFF23113  6105              cmp     #0, r5
  FFF23115  2116              bne.b   loc_FFF2312B  ; XREF OUT: 0xFFF2312B:loc_FFF2312B
  FFF23117  FB223F31F2FF      mov.l   #sub_FFF2313F, r2  ; XREF OUT: 0xFFF2313F:sub_FFF2313F
  FFF2311D  6604              mov.l   #0, r4
  FFF2311F  754325            mov.l   #25h, r3 ; '%'
  FFF23122  EF21              mov.l   r2, r1
  FFF23124  392CBB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23127  6616              mov.l   #1, r6
  FFF23129  2E11              bra.b   loc_FFF2313A  ; XREF OUT: 0xFFF2313A:loc_FFF2313A
loc_FFF2312B:
  ; XREF IN: 0xFFF23115(Code_Near_Jump)
  FFF2312B  6602              mov.l   #0, r2
  FFF2312D  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23133  6614              mov.l   #1, r4
  FFF23135  EF23              mov.l   r2, r3
  FFF23137  3919BB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF2313A:
  ; XREF IN: 0xFFF23129(Code_Near_Jump)
  FFF2313A  EF61              mov.l   r6, r1
  FFF2313C  3F6601            rtsd    #4, r6-r6
