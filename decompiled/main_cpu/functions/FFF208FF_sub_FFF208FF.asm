; ============================================================================
; Function: sub_FFF208FF
; Address:  0xFFF208FF - 0xFFF20941 (size=66 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF2076D (sub_FFF2076D) [Code_Near_Call]
; ============================================================================

sub_FFF208FF:
  ; XREF IN: 0xFFF208EB(Data_Offset)
  FFF208FF  0535E001          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF20903  050FE101          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF20907  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF2090D  B151              movu.b  4[r5], r1
  FFF2090F  64F1              and     #0Fh, r1
  FFF20911  0568DBFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF20915  FB529FB5F9FF      mov.l   #unk_FFF9B59F, r5  ; XREF OUT: 0xFFF9B59F:unk_FFF9B59F
  FFF2091B  6C11              shll    #1, r1
  FFF2091D  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF20923  FEC15F            movu.b  [r1, r5], r15
  FFF20926  5845              movu.b  [r4], r5
  FFF20928  6663              mov.l   #6, r3
  FFF2092A  6105              cmp     #0, r5
  FFF2092C  1B                bne.s   loc_FFF2092F  ; XREF OUT: 0xFFF2092F:loc_FFF2092F
  FFF2092D  6653              mov.l   #5, r3
loc_FFF2092F:
  ; XREF IN: 0xFFF2092C(Code_Near_Jump)
  FFF2092F  6614              mov.l   #1, r4
  FFF20931  6602              mov.l   #0, r2
  FFF20933  EFF1              mov.l   r15, r1
  FFF20935  0529A3FF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF20939  6612              mov.l   #1, r2
  FFF2093B  3932FE            bsr.w   sub_FFF2076D  ; XREF OUT: 0xFFF2076D:sub_FFF2076D
  FFF2093E  6601              mov.l   #0, r1
  FFF20940  02                rts
