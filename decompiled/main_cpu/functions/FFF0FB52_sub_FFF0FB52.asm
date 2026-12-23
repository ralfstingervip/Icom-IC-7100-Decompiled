; ============================================================================
; Function: sub_FFF0FB52
; Address:  0xFFF0FB52 - 0xFFF0FBD1 (size=127 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0F946 (sub_FFF0F940) [Code_Near_Call]
;   <- 0xFFF0F959 (sub_FFF0F940) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0E548 (sub_FFF0E548) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF0FB52:
  ; XREF IN: 0xFFF0F946(Code_Near_Call), 0xFFF0F959(Code_Near_Call)
  FFF0FB52  7EA6              push.l  r6
  FFF0FB54  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0FB5A  B15C              movu.b  5[r5], r4
  FFF0FB5C  EF16              mov.l   r1, r6
  FFF0FB5E  6104              cmp     #0, r4
  FFF0FB60  206E              beq.b   loc_FFF0FBCE  ; XREF OUT: 0xFFF0FBCE:loc_FFF0FBCE
  FFF0FB62  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0FB68  F457              btst    #7, [r5].b
  FFF0FB6A  1D                bne.s   loc_FFF0FB6F  ; XREF OUT: 0xFFF0FB6F:loc_FFF0FB6F
  FFF0FB6B  F456              btst    #6, [r5].b
  FFF0FB6D  200E              beq.b   loc_FFF0FB7B  ; XREF OUT: 0xFFF0FB7B:loc_FFF0FB7B
loc_FFF0FB6F:
  ; XREF IN: 0xFFF0FB6A(Code_Near_Jump)
  FFF0FB6F  FB32AFD50000      mov.l   #byte_D5AF, r3  ; XREF OUT: 0x0000D5AF:byte_D5AF
  FFF0FB75  5835              movu.b  [r3], r5
  FFF0FB77  6105              cmp     #0, r5
  FFF0FB79  2117              bne.b   loc_FFF0FB90  ; XREF OUT: 0xFFF0FB90:loc_FFF0FB90
loc_FFF0FB7B:
  ; XREF IN: 0xFFF0FB6D(Code_Near_Jump)
  FFF0FB7B  6602              mov.l   #0, r2
  FFF0FB7D  6124              cmp     #2, r4
  FFF0FB7F  2904              blt.b   loc_FFF0FB83  ; XREF OUT: 0xFFF0FB83:loc_FFF0FB83
  FFF0FB81  6612              mov.l   #1, r2
loc_FFF0FB83:
  ; XREF IN: 0xFFF0FB7F(Code_Near_Jump)
  FFF0FB83  FB524C080000      mov.l   #byte_84C, r5  ; XREF OUT: 0x0000084C:byte_84C
  FFF0FB89  EC51              mov.l   [r5], r1
  FFF0FB8B  05BDE9FF          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF0FB8F  0C                bra.s   loc_FFF0FB93  ; XREF OUT: 0xFFF0FB93:loc_FFF0FB93
loc_FFF0FB90:
  ; XREF IN: 0xFFF0FB79(Code_Near_Jump)
  FFF0FB90  754180            mov.l   #-80h, r1
loc_FFF0FB93:
  ; XREF IN: 0xFFF0FB8F(Code_Near_Jump)
  FFF0FB93  5B66              movu.b  r6, r6
  FFF0FB95  FB525E8D0000      mov.l   #byte_8D5E, r5  ; XREF OUT: 0x00008D5E:byte_8D5E
  FFF0FB9B  6106              cmp     #0, r6
  FFF0FB9D  202C              beq.b   loc_FFF0FBC9  ; XREF OUT: 0xFFF0FBC9:loc_FFF0FBC9
  FFF0FB9F  5854              movu.b  [r5], r4
  FFF0FBA1  EF15              mov.l   r1, r5
  FFF0FBA3  FC3745            xor     r4, r5
  FFF0FBA6  76218000          and     #80h, r1
  FFF0FBAA  7C75              btst    #7, r5
  FFF0FBAC  12                beq.s   loc_FFF0FBB6  ; XREF OUT: 0xFFF0FBB6:loc_FFF0FBB6
  FFF0FBAD  6101              cmp     #0, r1
  FFF0FBAF  2011              beq.b   loc_FFF0FBC0  ; XREF OUT: 0xFFF0FBC0:loc_FFF0FBC0
  FFF0FBB1  754110            mov.l   #10h, r1
  FFF0FBB4  2E0E              bra.b   loc_FFF0FBC2  ; XREF OUT: 0xFFF0FBC2:loc_FFF0FBC2
loc_FFF0FBB6:
  ; XREF IN: 0xFFF0FBAC(Code_Near_Jump)
  FFF0FBB6  6101              cmp     #0, r1
  FFF0FBB8  2116              bne.b   loc_FFF0FBCE  ; XREF OUT: 0xFFF0FBCE:loc_FFF0FBCE
  FFF0FBBA  FD74C57F          tst     #7Fh, r5
  FFF0FBBE  2010              beq.b   loc_FFF0FBCE  ; XREF OUT: 0xFFF0FBCE:loc_FFF0FBCE
loc_FFF0FBC0:
  ; XREF IN: 0xFFF0FBAF(Code_Near_Jump)
  FFF0FBC0  66F1              mov.l   #0Fh, r1
loc_FFF0FBC2:
  ; XREF IN: 0xFFF0FBB4(Code_Near_Jump)
  FFF0FBC2  050E60FF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF0FBC6  3F6601            rtsd    #4, r6-r6
loc_FFF0FBC9:
  ; XREF IN: 0xFFF0FB9D(Code_Near_Jump)
  FFF0FBC9  C351              mov.b   r1, [r5]
  FFF0FBCB  3F6601            rtsd    #4, r6-r6
loc_FFF0FBCE:
  ; XREF IN: 0xFFF0FB60(Code_Near_Jump), 0xFFF0FBB8(Code_Near_Jump), 0xFFF0FBBE(Code_Near_Jump)
  FFF0FBCE  3F6601            rtsd    #4, r6-r6
