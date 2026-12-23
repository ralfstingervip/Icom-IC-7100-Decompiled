; ============================================================================
; Function: sub_FFF3B80F
; Address:  0xFFF3B80F - 0xFFF3B86F (size=96 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4C709 (sub_FFF4C6B3) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF54DC9 (sub_FFF54DC9) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF4D153 (sub_FFF4D153) [Code_Near_Call]
;   -> 0xFFF4C64E (sub_FFF4C64E) [Code_Near_Call]
;   -> 0xFFF4C75D (sub_FFF4C75D) [Code_Near_Call]
;   -> 0xFFF4C767 (sub_FFF4C767) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B80F:
  ; XREF IN: 0xFFF86DA8(Data_Offset)
  FFF3B80F  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B815  5845              movu.b  [r4], r5
  FFF3B817  6105              cmp     #0, r5
  FFF3B819  2124              bne.b   loc_FFF3B83D  ; XREF OUT: 0xFFF3B83D:loc_FFF3B83D
  FFF3B81B  051B9601          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF3B81F  6101              cmp     #0, r1
  FFF3B821  2114              bne.b   loc_FFF3B835  ; XREF OUT: 0xFFF3B835:loc_FFF3B835
  FFF3B823  05A69501          bsr.a   sub_FFF54DC9  ; XREF OUT: 0xFFF54DC9:sub_FFF54DC9
  FFF3B827  6101              cmp     #0, r1
  FFF3B829  210C              bne.b   loc_FFF3B835  ; XREF OUT: 0xFFF3B835:loc_FFF3B835
  FFF3B82B  6603              mov.l   #0, r3
  FFF3B82D  6612              mov.l   #1, r2
  FFF3B82F  66F1              mov.l   #0Fh, r1
  FFF3B831  057D57FD          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF3B835:
  ; XREF IN: 0xFFF3B821(Code_Near_Jump), 0xFFF3B829(Code_Near_Jump)
  FFF3B835  051E1901          bsr.a   sub_FFF4D153  ; XREF OUT: 0xFFF4D153:sub_FFF4D153
  FFF3B839  05150E01          bsr.a   sub_FFF4C64E  ; XREF OUT: 0xFFF4C64E:sub_FFF4C64E
loc_FFF3B83D:
  ; XREF IN: 0xFFF3B819(Code_Near_Jump), 0xFFF4C709(Code_Near_Call)
  FFF3B83D  05200F01          bsr.a   sub_FFF4C75D  ; XREF OUT: 0xFFF4C75D:sub_FFF4C75D
  FFF3B841  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B847  D351              mov.w   r1, [r5]
  FFF3B849  051E0F01          bsr.a   sub_FFF4C767  ; XREF OUT: 0xFFF4C767:sub_FFF4C767
  FFF3B84D  6101              cmp     #0, r1
  FFF3B84F  200D              beq.b   loc_FFF3B85C  ; XREF OUT: 0xFFF3B85C:loc_FFF3B85C
  FFF3B851  6011              sub     #1, r1
  FFF3B853  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B859  D341              mov.w   r1, [r4]
  FFF3B85B  0A                bra.s   loc_FFF3B865  ; XREF OUT: 0xFFF3B865:loc_FFF3B865
loc_FFF3B85C:
  ; XREF IN: 0xFFF3B84F(Code_Near_Jump)
  FFF3B85C  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B862  F84500            mov.w   #0, [r4]
loc_FFF3B865:
  ; XREF IN: 0xFFF3B85B(Code_Near_Jump)
  FFF3B865  6611              mov.l   #1, r1
  FFF3B867  054600FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B86B  047A3BFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
