; ============================================================================
; Function: sub_FFF041D6
; Address:  0xFFF041D6 - 0xFFF0423A (size=100 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF356AF (sub_FFF356AF) [Code_Near_Call]
;   -> 0xFFF356B7 (sub_FFF356B7) [Code_Near_Call]
;   -> 0xFFF047D4 (sub_FFF047D4) [Code_Near_Jump]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF041D6:
  ; XREF IN: 0xFFF7CFE8(Data_Offset)
  FFF041D6  5B11              movu.b  r1, r1
  FFF041D8  6101              cmp     #0, r1
  FFF041DA  2024              beq.b   loc_FFF041FE  ; XREF OUT: 0xFFF041FE:loc_FFF041FE
  FFF041DC  6111              cmp     #1, r1
  FFF041DE  17                beq.s   loc_FFF041E5  ; XREF OUT: 0xFFF041E5:loc_FFF041E5
  FFF041DF  6121              cmp     #2, r1
  FFF041E1  2020              beq.b   loc_FFF04201  ; XREF OUT: 0xFFF04201:loc_FFF04201
  FFF041E3  2E56              bra.b   loc_FFF04239  ; XREF OUT: 0xFFF04239:loc_FFF04239
loc_FFF041E5:
  ; XREF IN: 0xFFF041DE(Code_Near_Jump)
  FFF041E5  05CA1403          bsr.a   sub_FFF356AF  ; XREF OUT: 0xFFF356AF:sub_FFF356AF
  FFF041E9  FBF2202C0000      mov.l   #byte_2C20, r15  ; XREF OUT: 0x00002C20:byte_2C20
  FFF041EF  D3F1              mov.w   r1, [r15]
  FFF041F1  05C61403          bsr.a   sub_FFF356B7  ; XREF OUT: 0xFFF356B7:sub_FFF356B7
  FFF041F5  FBF2202C0000      mov.l   #byte_2C20, r15  ; XREF OUT: 0x00002C20:byte_2C20
  FFF041FB  D7F101            mov.w   r1, 2[r15]
loc_FFF041FE:
  ; XREF IN: 0xFFF041DA(Code_Near_Jump)
  FFF041FE  38D605            bra.w   sub_FFF047D4  ; XREF OUT: 0xFFF047D4:sub_FFF047D4
loc_FFF04201:
  ; XREF IN: 0xFFF041E1(Code_Near_Jump)
  FFF04201  FB32E8D50000      mov.l   #byte_D5E8, r3  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF04207  5835              movu.b  [r3], r5
  FFF04209  FB42DE73F8FF      mov.l   #unk_FFF873DE, r4  ; XREF OUT: 0xFFF873DE:unk_FFF873DE
  FFF0420F  6C45              shll    #4, r5
  FFF04211  FEC545            movu.b  [r5, r4], r5
  FFF04214  FBF2202C0000      mov.l   #byte_2C20, r15  ; XREF OUT: 0x00002C20:byte_2C20
  FFF0421A  FB22DFD40000      mov.l   #byte_D4DF, r2  ; XREF OUT: 0x0000D4DF:byte_D4DF
  FFF04220  6C35              shll    #3, r5
  FFF04222  5DF301            movu.w  2[r15], r3
  FFF04225  4B52              add     r5, r2
  FFF04227  6621              mov.l   #2, r1
  FFF04229  06C52301          cmp     2[r2].uw, r3
  FFF0422D  2B09              ble.b   loc_FFF04236  ; XREF OUT: 0xFFF04236:loc_FFF04236
  FFF0422F  D4F202            mov.w   [r15], 4[r2]
  FFF04232  90AB              mov.w   r3, 6[r2]
  FFF04234  6611              mov.l   #1, r1
loc_FFF04236:
  ; XREF IN: 0xFFF0422D(Code_Near_Jump)
  FFF04236  38C605            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
loc_FFF04239:
  ; XREF IN: 0xFFF041E3(Code_Near_Jump)
  FFF04239  02                rts
