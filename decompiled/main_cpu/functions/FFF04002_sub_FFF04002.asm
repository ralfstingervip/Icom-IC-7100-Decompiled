; ============================================================================
; Function: sub_FFF04002
; Address:  0xFFF04002 - 0xFFF04093 (size=145 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF356A7 (sub_FFF356A7) [Code_Near_Call]
;   -> 0xFFF047D4 (sub_FFF047D4) [Code_Near_Jump]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF04002:
  ; XREF IN: 0xFFF7CFE0(Data_Offset)
  FFF04002  5B11              movu.b  r1, r1
  FFF04004  6101              cmp     #0, r1
  FFF04006  203C              beq.b   loc_FFF04042  ; XREF OUT: 0xFFF04042:loc_FFF04042
  FFF04008  6111              cmp     #1, r1
  FFF0400A  2010              beq.b   loc_FFF0401A  ; XREF OUT: 0xFFF0401A:loc_FFF0401A
  FFF0400C  6121              cmp     #2, r1
  FFF0400E  201A              beq.b   loc_FFF04028  ; XREF OUT: 0xFFF04028:loc_FFF04028
  FFF04010  6131              cmp     #3, r1
  FFF04012  2024              beq.b   loc_FFF04036  ; XREF OUT: 0xFFF04036:loc_FFF04036
  FFF04014  6141              cmp     #4, r1
  FFF04016  202F              beq.b   loc_FFF04045  ; XREF OUT: 0xFFF04045:loc_FFF04045
  FFF04018  2E7A              bra.b   loc_FFF04092  ; XREF OUT: 0xFFF04092:loc_FFF04092
loc_FFF0401A:
  ; XREF IN: 0xFFF0400A(Code_Near_Jump)
  FFF0401A  058D1603          bsr.a   sub_FFF356A7  ; XREF OUT: 0xFFF356A7:sub_FFF356A7
  FFF0401E  FB52202C0000      mov.l   #byte_2C20, r5  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04024  D351              mov.w   r1, [r5]
  FFF04026  2E1C              bra.b   loc_FFF04042  ; XREF OUT: 0xFFF04042:loc_FFF04042
loc_FFF04028:
  ; XREF IN: 0xFFF0400E(Code_Near_Jump)
  FFF04028  057F1603          bsr.a   sub_FFF356A7  ; XREF OUT: 0xFFF356A7:sub_FFF356A7
  FFF0402C  FB52202C0000      mov.l   #byte_2C20, r5  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04032  9059              mov.w   r1, 2[r5]
  FFF04034  2E0E              bra.b   loc_FFF04042  ; XREF OUT: 0xFFF04042:loc_FFF04042
loc_FFF04036:
  ; XREF IN: 0xFFF04012(Code_Near_Jump)
  FFF04036  05711603          bsr.a   sub_FFF356A7  ; XREF OUT: 0xFFF356A7:sub_FFF356A7
  FFF0403A  FB52202C0000      mov.l   #byte_2C20, r5  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04040  90D1              mov.w   r1, 4[r5]
loc_FFF04042:
  ; XREF IN: 0xFFF04006(Code_Near_Jump), 0xFFF04026(Code_Near_Jump), 0xFFF04034(Code_Near_Jump)
  FFF04042  389207            bra.w   sub_FFF047D4  ; XREF OUT: 0xFFF047D4:sub_FFF047D4
loc_FFF04045:
  ; XREF IN: 0xFFF04016(Code_Near_Jump)
  FFF04045  FB52202C0000      mov.l   #byte_2C20, r5  ; XREF OUT: 0x00002C20:byte_2C20
  FFF0404B  5C53              movu.w  [r5], r3
  FFF0404D  5D5F01            movu.w  2[r5], r15
  FFF04050  6621              mov.l   #2, r1
  FFF04052  47F3              cmp     r15, r3
  FFF04054  283B              bge.b   loc_FFF0408F  ; XREF OUT: 0xFFF0408F:loc_FFF0408F
  FFF04056  B8D4              movu.w  4[r5], r4
  FFF04058  474F              cmp     r4, r15
  FFF0405A  2835              bge.b   loc_FFF0408F  ; XREF OUT: 0xFFF0408F:loc_FFF0408F
  FFF0405C  FB12E8D50000      mov.l   #byte_D5E8, r1  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF04062  5812              movu.b  [r1], r2
  FFF04064  FB52DF73F8FF      mov.l   #unk_FFF873DF, r5  ; XREF OUT: 0xFFF873DF:unk_FFF873DF
  FFF0406A  6C42              shll    #4, r2
  FFF0406C  FEC252            movu.b  [r2, r5], r2
  FFF0406F  FB12B9D40000      mov.l   #byte_D4B9, r1  ; XREF OUT: 0x0000D4B9:byte_D4B9
  FFF04075  6C12              shll    #1, r2
  FFF04077  FDC125            shll    #1, r2, r5
  FFF0407A  4B51              add     r5, r1
  FFF0407C  71355D            add     #5Dh, r3, r5 ; ']'
  FFF0407F  D315              mov.w   r5, [r1]
  FFF04081  FB52C9D40000      mov.l   #byte_D4C9, r5  ; XREF OUT: 0x0000D4C9:byte_D4C9
  FFF04087  901C              mov.w   r4, 2[r1]
  FFF04089  6611              mov.l   #1, r1
  FFF0408B  4B25              add     r2, r5
  FFF0408D  D35F              mov.w   r15, [r5]
loc_FFF0408F:
  ; XREF IN: 0xFFF04054(Code_Near_Jump), 0xFFF0405A(Code_Near_Jump)
  FFF0408F  386D07            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
loc_FFF04092:
  ; XREF IN: 0xFFF04018(Code_Near_Jump)
  FFF04092  02                rts
