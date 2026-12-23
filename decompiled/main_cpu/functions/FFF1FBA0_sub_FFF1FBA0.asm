; ============================================================================
; Function: sub_FFF1FBA0
; Address:  0xFFF1FBA0 - 0xFFF1FBCB (size=43 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2C42E (sub_FFF2C42E) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1FBA0:
  ; XREF IN: 0xFFF7F76C(Data_Offset)
  FFF1FBA0  7EA6              push.l  r6
  FFF1FBA2  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF1FBA8  5C51              movu.w  [r5], r1
  FFF1FBAA  6606              mov.l   #0, r6
  FFF1FBAC  0582C800          bsr.a   sub_FFF2C42E  ; XREF OUT: 0xFFF2C42E:sub_FFF2C42E
  FFF1FBB0  6101              cmp     #0, r1
  FFF1FBB2  2014              beq.b   loc_FFF1FBC6  ; XREF OUT: 0xFFF1FBC6:loc_FFF1FBC6
  FFF1FBB4  FB22CBFBF1FF      mov.l   #sub_FFF1FBCB, r2  ; XREF OUT: 0xFFF1FBCB:sub_FFF1FBCB
  FFF1FBBA  6604              mov.l   #0, r4
  FFF1FBBC  754325            mov.l   #25h, r3 ; '%'
  FFF1FBBF  EF21              mov.l   r2, r1
  FFF1FBC1  398FF0            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FBC4  6636              mov.l   #3, r6
loc_FFF1FBC6:
  ; XREF IN: 0xFFF1FBB2(Code_Near_Jump)
  FFF1FBC6  EF61              mov.l   r6, r1
  FFF1FBC8  3F6601            rtsd    #4, r6-r6
