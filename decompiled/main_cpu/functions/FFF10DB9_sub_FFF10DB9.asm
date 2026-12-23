; ============================================================================
; Function: sub_FFF10DB9
; Address:  0xFFF10DB9 - 0xFFF10DEE (size=53 bytes, chunks=1)
; Callers (33):
;   <- 0xFFF0F576 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF0F804 (sub_FFF0F7FF) [Code_Near_Call]
;   <- 0xFFF0F816 (sub_FFF0F811) [Code_Near_Call]
;   <- 0xFFF0F89A (sub_FFF0F85A) [Code_Near_Call]
;   <- 0xFFF0F8F3 (sub_FFF0F85A) [Code_Near_Call]
;   <- 0xFFF0FBD6 (sub_FFF0FBD1) [Code_Near_Call]
;   <- 0xFFF0FC01 (sub_FFF0FBFC) [Code_Near_Call]
;   <- 0xFFF0FC55 (sub_FFF0FC3C) [Code_Near_Call]
;   <- 0xFFF0FCCA (sub_FFF0FCB8) [Code_Near_Call]
;   <- 0xFFF0FD41 (sub_FFF0FD07) [Code_Near_Call]
;   <- 0xFFF0FD78 (sub_FFF0FD73) [Code_Near_Call]
;   <- 0xFFF0FDA7 (sub_FFF0FDA2) [Code_Near_Call]
;   <- 0xFFF0FDD4 (sub_FFF0FDCF) [Code_Near_Call]
;   <- 0xFFF0FE01 (sub_FFF0FDFC) [Code_Near_Call]
;   <- 0xFFF0FE26 (sub_FFF0FE1D) [Code_Near_Call]
;   <- 0xFFF0FE61 (sub_FFF0FE5C) [Code_Near_Call]
;   <- 0xFFF0FF1A (sub_FFF0FF15) [Code_Near_Call]
;   <- 0xFFF0FF75 (sub_FFF0FF68) [Code_Near_Call]
;   <- 0xFFF10003 (sub_FFF10000) [Code_Near_Call]
;   <- 0xFFF10066 (sub_FFF10061) [Code_Near_Call]
;   <- 0xFFF100EF (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF1010E (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF1017F (sub_FFF1017A) [Code_Near_Call]
;   <- 0xFFF101D5 (sub_FFF101CE) [Code_Near_Call]
;   <- 0xFFF10270 (sub_FFF10269) [Code_Near_Call]
;   <- 0xFFF1030E (sub_FFF10309) [Code_Near_Call]
;   <- 0xFFF1034A (sub_FFF10333) [Code_Near_Call]
;   <- 0xFFF1042E (sub_FFF103F4) [Code_Near_Call]
;   <- 0xFFF1046D (sub_FFF103F4) [Code_Near_Call]
;   <- 0xFFF104A5 (sub_FFF10487) [Code_Near_Call]
;   <- 0xFFF10504 (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF10778 (sub_FFF10760) [Code_Near_Call]
;   <- 0xFFF1079F (sub_FFF1078A) [Code_Near_Call]
; ============================================================================

sub_FFF10DB9:
  ; XREF IN: 0xFFF0F576(Code_Near_Call), 0xFFF0F804(Code_Near_Call), 0xFFF0F816(Code_Near_Call), 0xFFF0F89A(Code_Near_Call), 0xFFF0F8F3(Code_Near_Call), 0xFFF0FBD6(Code_Near_Call), 0xFFF0FC01(Code_Near_Call), 0xFFF0FC55(Code_Near_Call), ... (+25)
  FFF10DB9  FB52588D0000      mov.l   #byte_8D58, r5  ; XREF OUT: 0x00008D58:byte_8D58
  FFF10DBF  F457              btst    #7, [r5].b
  FFF10DC1  13                beq.s   loc_FFF10DC4  ; XREF OUT: 0xFFF10DC4:loc_FFF10DC4
  FFF10DC2  6611              mov.l   #1, r1
loc_FFF10DC4:
  ; XREF IN: 0xFFF10DC1(Code_Near_Jump)
  FFF10DC4  5B11              movu.b  r1, r1
  FFF10DC6  FB325B8D0000      mov.l   #byte_8D5B, r3  ; XREF OUT: 0x00008D5B:byte_8D5B
  FFF10DCC  4431              cmp     [r3], r1
  FFF10DCE  201F              beq.b   loc_FFF10DED  ; XREF OUT: 0xFFF10DED:loc_FFF10DED
  FFF10DD0  C331              mov.b   r1, [r3]
  FFF10DD2  6811              shlr    #1, r1
  FFF10DD4  5B14              movu.b  r1, r4
  FFF10DD6  6104              cmp     #0, r4
  FFF10DD8  200D              beq.b   loc_FFF10DE5  ; XREF OUT: 0xFFF10DE5:loc_FFF10DE5
  FFF10DDA  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10DE0  F457              btst    #7, [r5].b
  FFF10DE2  13                beq.s   loc_FFF10DE5  ; XREF OUT: 0xFFF10DE5:loc_FFF10DE5
  FFF10DE3  6014              sub     #1, r4
loc_FFF10DE5:
  ; XREF IN: 0xFFF10DD8(Code_Near_Jump), 0xFFF10DE2(Code_Near_Jump)
  FFF10DE5  FB525C8D0000      mov.l   #byte_8D5C, r5  ; XREF OUT: 0x00008D5C:byte_8D5C
  FFF10DEB  C354              mov.b   r4, [r5]
loc_FFF10DED:
  ; XREF IN: 0xFFF10DCE(Code_Near_Jump)
  FFF10DED  02                rts
