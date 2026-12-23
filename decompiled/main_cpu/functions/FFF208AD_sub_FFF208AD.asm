; ============================================================================
; Function: sub_FFF208AD
; Address:  0xFFF208AD - 0xFFF208FF (size=82 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF208AD:
  ; XREF IN: 0xFFF7F34C(Data_Offset)
  FFF208AD  0587E001          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF208B1  0561E101          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF208B5  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF208BB  F457              btst    #7, [r5].b
  FFF208BD  213F              bne.b   loc_FFF208FC  ; XREF OUT: 0xFFF208FC:loc_FFF208FC
  FFF208BF  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF208C5  B145              movu.b  4[r4], r5
  FFF208C7  64F5              and     #0Fh, r5
  FFF208C9  6185              cmp     #8, r5
  FFF208CB  210C              bne.b   loc_FFF208D7  ; XREF OUT: 0xFFF208D7:loc_FFF208D7
  FFF208CD  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF208D3  F457              btst    #7, [r5].b
  FFF208D5  2127              bne.b   loc_FFF208FC  ; XREF OUT: 0xFFF208FC:loc_FFF208FC
loc_FFF208D7:
  ; XREF IN: 0xFFF208CB(Code_Near_Jump)
  FFF208D7  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF208DD  5A45B105          movu.b  5B1h[r4], r5
  FFF208E1  6105              cmp     #0, r5
  FFF208E3  2119              bne.b   loc_FFF208FC  ; XREF OUT: 0xFFF208FC:loc_FFF208FC
  FFF208E5  FB224109F2FF      mov.l   #sub_FFF20941, r2  ; XREF OUT: 0xFFF20941:sub_FFF20941
  FFF208EB  FB12FF08F2FF      mov.l   #sub_FFF208FF, r1  ; XREF OUT: 0xFFF208FF:sub_FFF208FF
  FFF208F1  6604              mov.l   #0, r4
  FFF208F3  75437D            mov.l   #7Dh, r3 ; '}'
  FFF208F6  395AE3            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF208F9  6611              mov.l   #1, r1
  FFF208FB  02                rts
loc_FFF208FC:
  ; XREF IN: 0xFFF208BD(Code_Near_Jump), 0xFFF208D5(Code_Near_Jump), 0xFFF208E3(Code_Near_Jump)
  FFF208FC  6621              mov.l   #2, r1
  FFF208FE  02                rts
