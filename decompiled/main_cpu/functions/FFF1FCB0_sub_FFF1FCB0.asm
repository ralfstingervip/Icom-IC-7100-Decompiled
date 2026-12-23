; ============================================================================
; Function: sub_FFF1FCB0
; Address:  0xFFF1FCB0 - 0xFFF1FD08 (size=88 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF6BCCA (sub_FFF6BCCA) [Code_Near_Call]
;   -> 0xFFF6BCC6 (sub_FFF6BCC6) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1FCB0:
  ; XREF IN: 0xFFF7F7A4(Data_Offset)
  FFF1FCB0  7EA6              push.l  r6
  FFF1FCB2  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF1FCB8  6606              mov.l   #0, r6
  FFF1FCBA  F456              btst    #6, [r5].b
  FFF1FCBC  2138              bne.b   loc_FFF1FCF4  ; XREF OUT: 0xFFF1FCF4:loc_FFF1FCF4
  FFF1FCBE  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF1FCC4  B04D              movu.b  1[r4], r5
  FFF1FCC6  6115              cmp     #1, r5
  FFF1FCC8  2021              beq.b   loc_FFF1FCE9  ; XREF OUT: 0xFFF1FCE9:loc_FFF1FCE9
  FFF1FCCA  6135              cmp     #3, r5
  FFF1FCCC  2013              beq.b   loc_FFF1FCDF  ; XREF OUT: 0xFFF1FCDF:loc_FFF1FCDF
  FFF1FCCE  6145              cmp     #4, r5
  FFF1FCD0  211E              bne.b   loc_FFF1FCEE  ; XREF OUT: 0xFFF1FCEE:loc_FFF1FCEE
  FFF1FCD2  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF1FCD8  F55318            btst    #3, 18h[r5].b
  FFF1FCDB  210E              bne.b   loc_FFF1FCE9  ; XREF OUT: 0xFFF1FCE9:loc_FFF1FCE9
  FFF1FCDD  2E11              bra.b   loc_FFF1FCEE  ; XREF OUT: 0xFFF1FCEE:loc_FFF1FCEE
loc_FFF1FCDF:
  ; XREF IN: 0xFFF1FCCC(Code_Near_Jump)
  FFF1FCDF  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF1FCE5  F55318            btst    #3, 18h[r5].b
  FFF1FCE8  16                beq.s   loc_FFF1FCEE  ; XREF OUT: 0xFFF1FCEE:loc_FFF1FCEE
loc_FFF1FCE9:
  ; XREF IN: 0xFFF1FCC8(Code_Near_Jump), 0xFFF1FCDB(Code_Near_Jump)
  FFF1FCE9  05E1BF04          bsr.a   sub_FFF6BCCA  ; XREF OUT: 0xFFF6BCCA:sub_FFF6BCCA
  FFF1FCED  0D                bra.s   loc_FFF1FCF2  ; XREF OUT: 0xFFF1FCF2:loc_FFF1FCF2
loc_FFF1FCEE:
  ; XREF IN: 0xFFF1FCD0(Code_Near_Jump), 0xFFF1FCDD(Code_Near_Jump), 0xFFF1FCE8(Code_Near_Jump)
  FFF1FCEE  05D8BF04          bsr.a   sub_FFF6BCC6  ; XREF OUT: 0xFFF6BCC6:sub_FFF6BCC6
loc_FFF1FCF2:
  ; XREF IN: 0xFFF1FCED(Code_Near_Jump)
  FFF1FCF2  6616              mov.l   #1, r6
loc_FFF1FCF4:
  ; XREF IN: 0xFFF1FCBC(Code_Near_Jump)
  FFF1FCF4  6602              mov.l   #0, r2
  FFF1FCF6  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1FCFC  6614              mov.l   #1, r4
  FFF1FCFE  EF23              mov.l   r2, r3
  FFF1FD00  3950EF            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FD03  EF61              mov.l   r6, r1
  FFF1FD05  3F6601            rtsd    #4, r6-r6
