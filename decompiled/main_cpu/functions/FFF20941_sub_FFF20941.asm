; ============================================================================
; Function: sub_FFF20941
; Address:  0xFFF20941 - 0xFFF20979 (size=56 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF2076D (sub_FFF2076D) [Code_Near_Call]
; ============================================================================

sub_FFF20941:
  ; XREF IN: 0xFFF208E5(Data_Offset)
  FFF20941  7EA6              push.l  r6
  FFF20943  05F1DF01          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF20947  05CBE001          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF2094B  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF20951  B151              movu.b  4[r5], r1
  FFF20953  6646              mov.l   #4, r6
  FFF20955  64F1              and     #0Fh, r1
  FFF20957  0522DBFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF2095B  FB429FB5F9FF      mov.l   #unk_FFF9B59F, r4  ; XREF OUT: 0xFFF9B59F:unk_FFF9B59F
  FFF20961  6C11              shll    #1, r1
  FFF20963  4B14              add     r1, r4
  FFF20965  B04D              movu.b  1[r4], r5
  FFF20967  6105              cmp     #0, r5
  FFF20969  11                beq.s   loc_FFF20972  ; XREF OUT: 0xFFF20972:loc_FFF20972
  FFF2096A  5841              movu.b  [r4], r1
  FFF2096C  6612              mov.l   #1, r2
  FFF2096E  39FFFD            bsr.w   sub_FFF2076D  ; XREF OUT: 0xFFF2076D:sub_FFF2076D
  FFF20971  0B                bra.s   loc_FFF20974  ; XREF OUT: 0xFFF20974:loc_FFF20974
loc_FFF20972:
  ; XREF IN: 0xFFF20969(Code_Near_Jump)
  FFF20972  6626              mov.l   #2, r6
loc_FFF20974:
  ; XREF IN: 0xFFF20971(Code_Near_Jump)
  FFF20974  EF61              mov.l   r6, r1
  FFF20976  3F6601            rtsd    #4, r6-r6
