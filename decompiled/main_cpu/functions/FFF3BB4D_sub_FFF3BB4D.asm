; ============================================================================
; Function: sub_FFF3BB4D
; Address:  0xFFF3BB4D - 0xFFF3BB62 (size=58 bytes, chunks=2)
; Callees (1):
;   -> 0xFFF2D05F (sub_FFF3BB16) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF3BB4D..0xFFF3BB62 ---
sub_FFF3BB4D:
  ; XREF IN: 0xFFF87210(Data_Offset)
  FFF3BB4D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3BB53  594540            movu.b  40h[r4], r5
  FFF3BB56  6661              mov.l   #6, r1
  FFF3BB58  6DA5              shll    #1Ah, r5
  FFF3BB5A  69C5              shlr    #1Ch, r5
  FFF3BB5C  5B52              movu.b  r5, r2
  FFF3BB5E  040115FF          bra.a   loc_FFF2D05F  ; XREF OUT: 0xFFF2D05F:loc_FFF2D05F
; --- Chunk 0xFFF2D05F..0xFFF2D084 ---
loc_FFF2D05F:
  ; XREF IN: 0xFFF3BB22(Code_Near_Jump), 0xFFF3BB2A(Code_Near_Jump), 0xFFF3BB32(Code_Near_Jump), 0xFFF3BB3A(Code_Near_Jump), 0xFFF3BB49(Code_Near_Jump), 0xFFF3BB5E(Code_Near_Jump), 0xFFF3BB88(Code_Near_Jump), 0xFFF3BB90(Code_Near_Jump), ... (+8)
  FFF2D05F  5B11              movu.b  r1, r1
  FFF2D061  6101              cmp     #0, r1
  FFF2D063  2020              beq.b   loc_FFF2D083  ; XREF OUT: 0xFFF2D083:loc_FFF2D083
  FFF2D065  EF15              mov.l   r1, r5
  FFF2D067  FB4252B10000      mov.l   #byte_B152, r4  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D06D  C341              mov.b   r1, [r4]
  FFF2D06F  804A              mov.b   r2, 1[r4]
  FFF2D071  FB42585BF8FF      mov.l   #unk_FFF85B58, r4  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D077  751524            mul     #24h, r5 ; '$'
  FFF2D07A  4B54              add     r5, r4
  FFF2D07C  A945              mov.l   10h[r4], r5
  FFF2D07E  6105              cmp     #0, r5
  FFF2D080  13                beq.s   loc_FFF2D083  ; XREF OUT: 0xFFF2D083:loc_FFF2D083
  FFF2D081  7F05              jmp     r5
loc_FFF2D083:
  ; XREF IN: 0xFFF2D063(Code_Near_Jump), 0xFFF2D080(Code_Near_Jump)
  FFF2D083  02                rts
