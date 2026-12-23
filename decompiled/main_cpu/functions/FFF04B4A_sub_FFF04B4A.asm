; ============================================================================
; Function: sub_FFF04B4A
; Address:  0xFFF04B4A - 0xFFF04B7D (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C888 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF04B4A:
  ; XREF IN: 0xFFF1C888(Code_Near_Call)
  FFF04B4A  6E67              pushm   r6-r7
  FFF04B4C  6677              mov.l   #7, r7
  FFF04B4E  6606              mov.l   #0, r6
loc_FFF04B50:
  ; XREF IN: 0xFFF04B68(Code_Near_Jump)
  FFF04B50  FB222574F9FF      mov.l   #unk_FFF97425, r2  ; XREF OUT: 0xFFF97425:unk_FFF97425
  FFF04B56  FB127EC10000      mov.l   #byte_C17E, r1  ; XREF OUT: 0x0000C17E:byte_C17E
  FFF04B5C  4B62              add     r6, r2
  FFF04B5E  4B61              add     r6, r1
  FFF04B60  6633              mov.l   #3, r3
  FFF04B62  7F8F              smovf
  FFF04B64  6236              add     #3, r6
  FFF04B66  6017              sub     #1, r7
  FFF04B68  21E8              bne.b   loc_FFF04B50  ; XREF OUT: 0xFFF04B50:loc_FFF04B50
  FFF04B6A  FB223A74F9FF      mov.l   #unk_FFF9743A, r2  ; XREF OUT: 0xFFF9743A:unk_FFF9743A
  FFF04B70  FB1293C10000      mov.l   #byte_C193, r1  ; XREF OUT: 0x0000C193:byte_C193
  FFF04B76  6673              mov.l   #7, r3
  FFF04B78  7F8F              smovf
  FFF04B7A  3F6702            rtsd    #8, r6-r7
