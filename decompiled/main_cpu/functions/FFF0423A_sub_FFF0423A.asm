; ============================================================================
; Function: sub_FFF0423A
; Address:  0xFFF0423A - 0xFFF042AF (size=117 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF356AF (sub_FFF356AF) [Code_Near_Call]
;   -> 0xFFF356B7 (sub_FFF356B7) [Code_Near_Call]
;   -> 0xFFF047D4 (sub_FFF047D4) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Call]
; ============================================================================

sub_FFF0423A:
  ; XREF IN: 0xFFF7D024(Data_Offset)
  FFF0423A  7EA6              push.l  r6
  FFF0423C  5B11              movu.b  r1, r1
  FFF0423E  6101              cmp     #0, r1
  FFF04240  2036              beq.b   loc_FFF04276  ; XREF OUT: 0xFFF04276:loc_FFF04276
  FFF04242  6111              cmp     #1, r1
  FFF04244  200C              beq.b   loc_FFF04250  ; XREF OUT: 0xFFF04250:loc_FFF04250
  FFF04246  6121              cmp     #2, r1
  FFF04248  201C              beq.b   loc_FFF04264  ; XREF OUT: 0xFFF04264:loc_FFF04264
  FFF0424A  6131              cmp     #3, r1
  FFF0424C  2030              beq.b   loc_FFF0427C  ; XREF OUT: 0xFFF0427C:loc_FFF0427C
  FFF0424E  2E5E              bra.b   loc_FFF042AC  ; XREF OUT: 0xFFF042AC:loc_FFF042AC
loc_FFF04250:
  ; XREF IN: 0xFFF04244(Code_Near_Jump)
  FFF04250  055F1403          bsr.a   sub_FFF356AF  ; XREF OUT: 0xFFF356AF:sub_FFF356AF
  FFF04254  FB62202C0000      mov.l   #byte_2C20, r6  ; XREF OUT: 0x00002C20:byte_2C20
  FFF0425A  D361              mov.w   r1, [r6]
  FFF0425C  055B1403          bsr.a   sub_FFF356B7  ; XREF OUT: 0xFFF356B7:sub_FFF356B7
  FFF04260  9069              mov.w   r1, 2[r6]
  FFF04262  2E14              bra.b   loc_FFF04276  ; XREF OUT: 0xFFF04276:loc_FFF04276
loc_FFF04264:
  ; XREF IN: 0xFFF04248(Code_Near_Jump)
  FFF04264  054B1403          bsr.a   sub_FFF356AF  ; XREF OUT: 0xFFF356AF:sub_FFF356AF
  FFF04268  FB62202C0000      mov.l   #byte_2C20, r6  ; XREF OUT: 0x00002C20:byte_2C20
  FFF0426E  90E1              mov.w   r1, 4[r6]
  FFF04270  05471403          bsr.a   sub_FFF356B7  ; XREF OUT: 0xFFF356B7:sub_FFF356B7
  FFF04274  90E9              mov.w   r1, 6[r6]
loc_FFF04276:
  ; XREF IN: 0xFFF04240(Code_Near_Jump), 0xFFF04262(Code_Near_Jump)
  FFF04276  395E05            bsr.w   sub_FFF047D4  ; XREF OUT: 0xFFF047D4:sub_FFF047D4
  FFF04279  3F6601            rtsd    #4, r6-r6
loc_FFF0427C:
  ; XREF IN: 0xFFF0424C(Code_Near_Jump)
  FFF0427C  FB62202C0000      mov.l   #byte_2C20, r6  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04282  5D6F01            movu.w  2[r6], r15
  FFF04285  FB32DFD40000      mov.l   #byte_D4DF, r3  ; XREF OUT: 0x0000D4DF:byte_D4DF
  FFF0428B  6621              mov.l   #2, r1
  FFF0428D  06C53F01          cmp     2[r3].uw, r15
  FFF04291  2B18              ble.b   loc_FFF042A9  ; XREF OUT: 0xFFF042A9:loc_FFF042A9
  FFF04293  B8EA              movu.w  6[r6], r2
  FFF04295  06C53205          cmp     0Ah[r3].uw, r2
  FFF04299  2B10              ble.b   loc_FFF042A9  ; XREF OUT: 0xFFF042A9:loc_FFF042A9
  FFF0429B  D46302            mov.w   [r6], 4[r3]
  FFF0429E  D73F03            mov.w   r15, 6[r3]
  FFF042A1  D5630206          mov.w   4[r6], 0Ch[r3]
  FFF042A5  91BA              mov.w   r2, 0Eh[r3]
  FFF042A7  6611              mov.l   #1, r1
loc_FFF042A9:
  ; XREF IN: 0xFFF04291(Code_Near_Jump), 0xFFF04299(Code_Near_Jump)
  FFF042A9  395305            bsr.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
loc_FFF042AC:
  ; XREF IN: 0xFFF0424E(Code_Near_Jump)
  FFF042AC  3F6601            rtsd    #4, r6-r6
