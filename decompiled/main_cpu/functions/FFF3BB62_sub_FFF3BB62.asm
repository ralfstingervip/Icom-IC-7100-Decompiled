; ============================================================================
; Function: sub_FFF3BB62
; Address:  0xFFF3BB62 - 0xFFF3BB8C (size=79 bytes, chunks=2)
; Callees (1):
;   -> 0xFFF2D05F (sub_FFF3BB16) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF3BB62..0xFFF3BB8C ---
sub_FFF3BB62:
  ; XREF IN: 0xFFF87228(Data_Offset)
  FFF3BB62  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3BB68  5845              movu.b  [r4], r5
  FFF3BB6A  6105              cmp     #0, r5
  FFF3BB6C  2112              bne.b   loc_FFF3BB7E  ; XREF OUT: 0xFFF3BB7E:loc_FFF3BB7E
  FFF3BB6E  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF3BB74  5C45              movu.w  [r4], r5
  FFF3BB76  FB420DC10000      mov.l   #byte_C10D, r4  ; XREF OUT: 0x0000C10D:byte_C10D
  FFF3BB7C  C345              mov.b   r5, [r4]
loc_FFF3BB7E:
  ; XREF IN: 0xFFF3BB6C(Code_Near_Jump)
  FFF3BB7E  FB420DC10000      mov.l   #byte_C10D, r4  ; XREF OUT: 0x0000C10D:byte_C10D
  FFF3BB84  5842              movu.b  [r4], r2
  FFF3BB86  6681              mov.l   #8, r1
  FFF3BB88  04D714FF          bra.a   loc_FFF2D05F  ; XREF OUT: 0xFFF2D05F:loc_FFF2D05F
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
