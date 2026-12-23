; ============================================================================
; Function: sub_FFF0474E
; Address:  0xFFF0474E - 0xFFF04789 (size=59 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF356AF (sub_FFF356AF) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Call]
;   -> 0xFFF047D4 (sub_FFF047D4) [Code_Near_Call]
; ============================================================================

sub_FFF0474E:
  ; XREF IN: 0xFFF7D01C(Data_Offset)
  FFF0474E  7EA6              push.l  r6
  FFF04750  5B11              movu.b  r1, r1
  FFF04752  6101              cmp     #0, r1
  FFF04754  202F              beq.b   loc_FFF04783  ; XREF OUT: 0xFFF04783:loc_FFF04783
  FFF04756  6111              cmp     #1, r1
  FFF04758  2110              bne.b   loc_FFF04768  ; XREF OUT: 0xFFF04768:loc_FFF04768
  FFF0475A  05550F03          bsr.a   sub_FFF356AF  ; XREF OUT: 0xFFF356AF:sub_FFF356AF
  FFF0475E  FB42202C0000      mov.l   #byte_2C20, r4  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04764  D341              mov.w   r1, [r4]
  FFF04766  2E1D              bra.b   loc_FFF04783  ; XREF OUT: 0xFFF04783:loc_FFF04783
loc_FFF04768:
  ; XREF IN: 0xFFF04758(Code_Near_Jump)
  FFF04768  FB42202C0000      mov.l   #byte_2C20, r4  ; XREF OUT: 0x00002C20:byte_2C20
  FFF0476E  5C46              movu.w  [r4], r6
  FFF04770  053F0F03          bsr.a   sub_FFF356AF  ; XREF OUT: 0xFFF356AF:sub_FFF356AF
  FFF04774  4716              cmp     r1, r6
  FFF04776  2B05              ble.b   loc_FFF0477B  ; XREF OUT: 0xFFF0477B:loc_FFF0477B
  FFF04778  6611              mov.l   #1, r1
  FFF0477A  0B                bra.s   loc_FFF0477D  ; XREF OUT: 0xFFF0477D:loc_FFF0477D
loc_FFF0477B:
  ; XREF IN: 0xFFF04776(Code_Near_Jump)
  FFF0477B  6621              mov.l   #2, r1
loc_FFF0477D:
  ; XREF IN: 0xFFF0477A(Code_Near_Jump)
  FFF0477D  397F00            bsr.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
  FFF04780  3F6601            rtsd    #4, r6-r6
loc_FFF04783:
  ; XREF IN: 0xFFF04754(Code_Near_Jump), 0xFFF04766(Code_Near_Jump)
  FFF04783  395100            bsr.w   sub_FFF047D4  ; XREF OUT: 0xFFF047D4:sub_FFF047D4
  FFF04786  3F6601            rtsd    #4, r6-r6
