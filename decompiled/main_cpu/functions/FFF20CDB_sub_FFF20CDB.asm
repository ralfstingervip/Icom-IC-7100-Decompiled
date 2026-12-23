; ============================================================================
; Function: sub_FFF20CDB
; Address:  0xFFF20CDB - 0xFFF20D6A (size=143 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D8D (sub_FFF28C7C) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1D739 (sub_FFF1D739) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Jump]
;   -> 0xFFF20C9D (sub_FFF20C9D) [Code_Near_Jump]
; ============================================================================

sub_FFF20CDB:
  ; XREF IN: 0xFFF28D8D(Code_Near_Call)
  FFF20CDB  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF20CE1  F443              btst    #3, [r4].b
  FFF20CE3  3A8600            beq.w   loc_FFF20D69  ; XREF OUT: 0xFFF20D69:loc_FFF20D69
  FFF20CE6  FB42FCAA0000      mov.l   #byte_AAFC, r4  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF20CEC  F443              btst    #3, [r4].b
  FFF20CEE  10                beq.s   loc_FFF20CF6  ; XREF OUT: 0xFFF20CF6:loc_FFF20CF6
  FFF20CEF  394ACA            bsr.w   sub_FFF1D739  ; XREF OUT: 0xFFF1D739:sub_FFF1D739
  FFF20CF2  6161              cmp     #6, r1
  FFF20CF4  2031              beq.b   loc_FFF20D25  ; XREF OUT: 0xFFF20D25:loc_FFF20D25
loc_FFF20CF6:
  ; XREF IN: 0xFFF20CEE(Code_Near_Jump)
  FFF20CF6  FB52D8C20000      mov.l   #byte_C2D8, r5  ; XREF OUT: 0x0000C2D8:byte_C2D8
  FFF20CFC  5854              movu.b  [r5], r4
  FFF20CFE  61F4              cmp     #0Fh, r4
  FFF20D00  210D              bne.b   loc_FFF20D0D  ; XREF OUT: 0xFFF20D0D:loc_FFF20D0D
  FFF20D02  FB423FAA0000      mov.l   #byte_AA3F, r4  ; XREF OUT: 0x0000AA3F:byte_AA3F
  FFF20D08  F54601            btst    #6, 1[r4].b
  FFF20D0B  2113              bne.b   loc_FFF20D1E  ; XREF OUT: 0xFFF20D1E:loc_FFF20D1E
loc_FFF20D0D:
  ; XREF IN: 0xFFF20D00(Code_Near_Jump)
  FFF20D0D  B05C              movu.b  1[r5], r4
  FFF20D0F  61F4              cmp     #0Fh, r4
  FFF20D11  2153              bne.b   loc_FFF20D64  ; XREF OUT: 0xFFF20D64:loc_FFF20D64
  FFF20D13  FB423FAA0000      mov.l   #byte_AA3F, r4  ; XREF OUT: 0x0000AA3F:byte_AA3F
  FFF20D19  F54701            btst    #7, 1[r4].b
  FFF20D1C  2048              beq.b   loc_FFF20D64  ; XREF OUT: 0xFFF20D64:loc_FFF20D64
loc_FFF20D1E:
  ; XREF IN: 0xFFF20D0B(Code_Near_Jump)
  FFF20D1E  39BFC9            bsr.w   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF20D21  6141              cmp     #4, r1
  FFF20D23  2141              bne.b   loc_FFF20D64  ; XREF OUT: 0xFFF20D64:loc_FFF20D64
loc_FFF20D25:
  ; XREF IN: 0xFFF20CF4(Code_Near_Jump)
  FFF20D25  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF20D2B  F457              btst    #7, [r5].b
  FFF20D2D  2037              beq.b   loc_FFF20D64  ; XREF OUT: 0xFFF20D64:loc_FFF20D64
  FFF20D2F  FB527EDA0000      mov.l   #byte_DA7E, r5  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF20D35  F451              btst    #1, [r5].b
  FFF20D37  212D              bne.b   loc_FFF20D64  ; XREF OUT: 0xFFF20D64:loc_FFF20D64
  FFF20D39  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF20D3F  F457              btst    #7, [r5].b
  FFF20D41  2123              bne.b   loc_FFF20D64  ; XREF OUT: 0xFFF20D64:loc_FFF20D64
  FFF20D43  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF20D49  F457              btst    #7, [r5].b
  FFF20D4B  FCDB52            scgeu.l r5
  FFF20D4E  2116              bne.b   loc_FFF20D64  ; XREF OUT: 0xFFF20D64:loc_FFF20D64
  FFF20D50  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF20D56  5845              movu.b  [r4], r5
  FFF20D58  6105              cmp     #0, r5
  FFF20D5A  210F              bne.b   loc_FFF20D69  ; XREF OUT: 0xFFF20D69:loc_FFF20D69
  FFF20D5C  6602              mov.l   #0, r2
  FFF20D5E  6641              mov.l   #4, r1
  FFF20D60  047F4100          bra.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
loc_FFF20D64:
  ; XREF IN: 0xFFF20D11(Code_Near_Jump), 0xFFF20D1C(Code_Near_Jump), 0xFFF20D23(Code_Near_Jump), 0xFFF20D2D(Code_Near_Jump), 0xFFF20D37(Code_Near_Jump), 0xFFF20D41(Code_Near_Jump), 0xFFF20D4E(Code_Near_Jump)
  FFF20D64  6601              mov.l   #0, r1
  FFF20D66  3837FF            bra.w   sub_FFF20C9D  ; XREF OUT: 0xFFF20C9D:sub_FFF20C9D
loc_FFF20D69:
  ; XREF IN: 0xFFF20CE3(Code_Near_Jump), 0xFFF20D5A(Code_Near_Jump)
  FFF20D69  02                rts
