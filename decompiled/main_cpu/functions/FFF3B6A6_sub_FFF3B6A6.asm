; ============================================================================
; Function: sub_FFF3B6A6
; Address:  0xFFF3B6A6 - 0xFFF3B6FA (size=84 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF50D47 (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF50EC7 (sub_FFF50E1C) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF509BE (sub_FFF509BE) [Code_Near_Call]
;   -> 0xFFF5147E (sub_FFF5147E) [Code_Near_Call]
;   -> 0xFFF51C15 (sub_FFF51C15) [Code_Near_Call]
;   -> 0xFFF5149F (sub_FFF5149F) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B6A6:
  ; XREF IN: 0xFFF86C28(Data_Offset)
  FFF3B6A6  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF3B6AC  5C53              movu.w  [r5], r3
  FFF3B6AE  FB42FC080000      mov.l   #byte_8FC, r4  ; XREF OUT: 0x000008FC:byte_8FC
  FFF3B6B4  6433              and     #3, r3
  FFF3B6B6  6C13              shll    #1, r3
  FFF3B6B8  4B34              add     r3, r4
  FFF3B6BA  5C41              movu.w  [r4], r1
  FFF3B6BC  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B6C2  5845              movu.b  [r4], r5
  FFF3B6C4  6105              cmp     #0, r5
  FFF3B6C6  19                bne.s   loc_FFF3B6CF  ; XREF OUT: 0xFFF3B6CF:loc_FFF3B6CF
  FFF3B6C7  6612              mov.l   #1, r2
  FFF3B6C9  5B11              movu.b  r1, r1
  FFF3B6CB  05F35201          bsr.a   sub_FFF509BE  ; XREF OUT: 0xFFF509BE:sub_FFF509BE
loc_FFF3B6CF:
  ; XREF IN: 0xFFF3B6C6(Code_Near_Jump), 0xFFF50D47(Code_Near_Call), 0xFFF50EC7(Code_Near_Call)
  FFF3B6CF  05AF5D01          bsr.a   sub_FFF5147E  ; XREF OUT: 0xFFF5147E:sub_FFF5147E
  FFF3B6D3  05426501          bsr.a   sub_FFF51C15  ; XREF OUT: 0xFFF51C15:sub_FFF51C15
  FFF3B6D7  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B6DD  D351              mov.w   r1, [r5]
  FFF3B6DF  05C05D01          bsr.a   sub_FFF5149F  ; XREF OUT: 0xFFF5149F:sub_FFF5149F
  FFF3B6E3  6101              cmp     #0, r1
  FFF3B6E5  13                beq.s   loc_FFF3B6E8  ; XREF OUT: 0xFFF3B6E8:loc_FFF3B6E8
  FFF3B6E6  6011              sub     #1, r1
loc_FFF3B6E8:
  ; XREF IN: 0xFFF3B6E5(Code_Near_Jump)
  FFF3B6E8  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B6EE  D341              mov.w   r1, [r4]
  FFF3B6F0  6611              mov.l   #1, r1
  FFF3B6F2  05BB01FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B6F6  04EF3CFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
