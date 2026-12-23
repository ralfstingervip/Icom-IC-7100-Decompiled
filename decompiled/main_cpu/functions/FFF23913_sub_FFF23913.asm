; ============================================================================
; Function: sub_FFF23913
; Address:  0xFFF23913 - 0xFFF2398F (size=124 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF3E53F (sub_FFF3E53F) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3E4DD (sub_FFF3E4DD) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23913:
  ; XREF IN: 0xFFF7F5B4(Data_Offset)
  FFF23913  6E67              pushm   r6-r7
  FFF23915  05B0AB01          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF23919  6101              cmp     #0, r1
  FFF2391B  11                beq.s   loc_FFF23924  ; XREF OUT: 0xFFF23924:loc_FFF23924
  FFF2391C  0523AC01          bsr.a   sub_FFF3E53F  ; XREF OUT: 0xFFF3E53F:sub_FFF3E53F
  FFF23920  6646              mov.l   #4, r6
  FFF23922  2E59              bra.b   loc_FFF2397B  ; XREF OUT: 0xFFF2397B:loc_FFF2397B
loc_FFF23924:
  ; XREF IN: 0xFFF2391B(Code_Near_Jump)
  FFF23924  058CBD01          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF23928  05ADBB01          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF2392C  EF17              mov.l   r1, r7
  FFF2392E  0506B001          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF23932  05E0B001          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF23936  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF2393C  B145              movu.b  4[r4], r5
  FFF2393E  6626              mov.l   #2, r6
  FFF23940  64F5              and     #0Fh, r5
  FFF23942  6185              cmp     #8, r5
  FFF23944  210C              bne.b   loc_FFF23950  ; XREF OUT: 0xFFF23950:loc_FFF23950
  FFF23946  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2394C  F457              btst    #7, [r5].b
  FFF2394E  212D              bne.b   loc_FFF2397B  ; XREF OUT: 0xFFF2397B:loc_FFF2397B
loc_FFF23950:
  ; XREF IN: 0xFFF23944(Code_Near_Jump)
  FFF23950  6117              cmp     #1, r7
  FFF23952  15                beq.s   loc_FFF23957  ; XREF OUT: 0xFFF23957:loc_FFF23957
  FFF23953  6127              cmp     #2, r7
  FFF23955  2110              bne.b   loc_FFF23965  ; XREF OUT: 0xFFF23965:loc_FFF23965
loc_FFF23957:
  ; XREF IN: 0xFFF23952(Code_Near_Jump)
  FFF23957  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF2395D  B3CD              movu.b  0Fh[r4], r5
  FFF2395F  64F5              and     #0Fh, r5
  FFF23961  6165              cmp     #6, r5
  FFF23963  2018              beq.b   loc_FFF2397B  ; XREF OUT: 0xFFF2397B:loc_FFF2397B
loc_FFF23965:
  ; XREF IN: 0xFFF23955(Code_Near_Jump)
  FFF23965  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF2396B  B3CD              movu.b  0Fh[r4], r5
  FFF2396D  64F5              and     #0Fh, r5
  FFF2396F  6195              cmp     #9, r5
  FFF23971  12                beq.s   loc_FFF2397B  ; XREF OUT: 0xFFF2397B:loc_FFF2397B
  FFF23972  056BAB01          bsr.a   sub_FFF3E4DD  ; XREF OUT: 0xFFF3E4DD:sub_FFF3E4DD
  FFF23976  6101              cmp     #0, r1
  FFF23978  1B                bne.s   loc_FFF2397B  ; XREF OUT: 0xFFF2397B:loc_FFF2397B
  FFF23979  6616              mov.l   #1, r6
loc_FFF2397B:
  ; XREF IN: 0xFFF23922(Code_Near_Jump), 0xFFF2394E(Code_Near_Jump), 0xFFF23963(Code_Near_Jump), 0xFFF23971(Code_Near_Jump), 0xFFF23978(Code_Near_Jump)
  FFF2397B  6602              mov.l   #0, r2
  FFF2397D  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23983  6614              mov.l   #1, r4
  FFF23985  EF23              mov.l   r2, r3
  FFF23987  39C9B2            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2398A  EF61              mov.l   r6, r1
  FFF2398C  3F6702            rtsd    #8, r6-r7
