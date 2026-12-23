; ============================================================================
; Function: sub_FFF2CDF0
; Address:  0xFFF2CDF0 - 0xFFF2CE24 (size=52 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1F9F6 (sub_FFF1F9CC) [Code_Near_Call]
;   <- 0xFFF38C3A (sub_FFF38C30) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2AB29 (sub_FFF2AB29) [Code_Near_Call]
; ============================================================================

sub_FFF2CDF0:
  ; XREF IN: 0xFFF1F9F6(Code_Near_Call), 0xFFF38C3A(Code_Near_Call)
  FFF2CDF0  6E67              pushm   r6-r7
  FFF2CDF2  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2CDF8  B94D              movu.w  0Ah[r4], r5
  FFF2CDFA  6616              mov.l   #1, r6
  FFF2CDFC  755529            cmp     #29h, r5 ; ')'
  FFF2CDFF  2120              bne.b   loc_FFF2CE1F  ; XREF OUT: 0xFFF2CE1F:loc_FFF2CE1F
  FFF2CE01  6211              add     #1, r1
  FFF2CE03  5B17              movu.b  r1, r7
  FFF2CE05  6613              mov.l   #1, r3
  FFF2CE07  6622              mov.l   #2, r2
  FFF2CE09  EF71              mov.l   r7, r1
  FFF2CE0B  051EDDFF          bsr.a   sub_FFF2AB29  ; XREF OUT: 0xFFF2AB29:sub_FFF2AB29
  FFF2CE0F  6101              cmp     #0, r1
  FFF2CE11  210E              bne.b   loc_FFF2CE1F  ; XREF OUT: 0xFFF2CE1F:loc_FFF2CE1F
  FFF2CE13  6603              mov.l   #0, r3
  FFF2CE15  6622              mov.l   #2, r2
  FFF2CE17  EF71              mov.l   r7, r1
  FFF2CE19  0510DDFF          bsr.a   sub_FFF2AB29  ; XREF OUT: 0xFFF2AB29:sub_FFF2AB29
  FFF2CE1D  6606              mov.l   #0, r6
loc_FFF2CE1F:
  ; XREF IN: 0xFFF2CDFF(Code_Near_Jump), 0xFFF2CE11(Code_Near_Jump)
  FFF2CE1F  EF61              mov.l   r6, r1
  FFF2CE21  3F6702            rtsd    #8, r6-r7
