; ============================================================================
; Function: sub_FFF380FB
; Address:  0xFFF380FB - 0xFFF38107 (size=167 bytes, chunks=2)
; Callees (8):
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF4CB2B (sub_FFF4CB2B) [Code_Near_Call]
;   -> 0xFFF56CAC (sub_FFF56CAC) [Code_Near_Call]
;   -> 0xFFF56CE8 (sub_FFF56CE8) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF380FB..0xFFF38107 ---
sub_FFF380FB:
  ; XREF IN: 0xFFF38107(Data_Offset)
  FFF380FB  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF38101  B0D9              movu.b  3[r5], r1
  FFF38103  04223701          bra.a   loc_FFF4B825  ; XREF OUT: 0xFFF4B825:loc_FFF4B825
; --- Chunk 0xFFF4B825..0xFFF4B8C0 ---
loc_FFF4B825:
  ; XREF IN: 0xFFF38103(Code_Near_Jump)
  FFF4B825  6E67              pushm   r6-r7
  FFF4B827  5B15              movu.b  r1, r5
  FFF4B829  6115              cmp     #1, r5
  FFF4B82B  1A                bne.s   loc_FFF4B835  ; XREF OUT: 0xFFF4B835:loc_FFF4B835
  FFF4B82C  FB72E5390000      mov.l   #byte_39E5, r7  ; XREF OUT: 0x000039E5:byte_39E5
  FFF4B832  6616              mov.l   #1, r6
  FFF4B834  09                bra.s   loc_FFF4B83D  ; XREF OUT: 0xFFF4B83D:loc_FFF4B83D
loc_FFF4B835:
  ; XREF IN: 0xFFF4B82B(Code_Near_Jump)
  FFF4B835  FB72C9390000      mov.l   #byte_39C9, r7  ; XREF OUT: 0x000039C9:byte_39C9
  FFF4B83B  6606              mov.l   #0, r6
loc_FFF4B83D:
  ; XREF IN: 0xFFF4B834(Code_Near_Jump)
  FFF4B83D  054EE9FE          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF4B841  0595B5FE          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF4B845  6101              cmp     #0, r1
  FFF4B847  15                beq.s   loc_FFF4B84C  ; XREF OUT: 0xFFF4B84C:loc_FFF4B84C
  FFF4B848  05C8B4FE          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
loc_FFF4B84C:
  ; XREF IN: 0xFFF4B847(Code_Near_Jump)
  FFF4B84C  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF4B852  5A45B105          movu.b  5B1h[r4], r5
  FFF4B856  6105              cmp     #0, r5
  FFF4B858  201B              beq.b   loc_FFF4B873  ; XREF OUT: 0xFFF4B873:loc_FFF4B873
  FFF4B85A  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF4B860  F456              btst    #6, [r5].b
  FFF4B862  1F                bne.s   loc_FFF4B869  ; XREF OUT: 0xFFF4B869:loc_FFF4B869
  FFF4B863  6611              mov.l   #1, r1
  FFF4B865  05C61200          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
loc_FFF4B869:
  ; XREF IN: 0xFFF4B862(Code_Near_Jump)
  FFF4B869  6602              mov.l   #0, r2
  FFF4B86B  EF71              mov.l   r7, r1
  FFF4B86D  053FB400          bsr.a   sub_FFF56CAC  ; XREF OUT: 0xFFF56CAC:sub_FFF56CAC
  FFF4B871  2E42              bra.b   loc_FFF4B8B3  ; XREF OUT: 0xFFF4B8B3:loc_FFF4B8B3
loc_FFF4B873:
  ; XREF IN: 0xFFF4B858(Code_Near_Jump)
  FFF4B873  FB52C8390000      mov.l   #byte_39C8, r5  ; XREF OUT: 0x000039C8:byte_39C8
  FFF4B879  5854              movu.b  [r5], r4
  FFF4B87B  6602              mov.l   #0, r2
  FFF4B87D  6474              and     #7, r4
  FFF4B87F  F456              btst    #6, [r5].b
  FFF4B881  FCDB32            scgeu.l r3
  FFF4B884  6114              cmp     #1, r4
  FFF4B886  14                beq.s   loc_FFF4B88A  ; XREF OUT: 0xFFF4B88A:loc_FFF4B88A
  FFF4B887  6124              cmp     #2, r4
  FFF4B889  1B                bne.s   loc_FFF4B88C  ; XREF OUT: 0xFFF4B88C:loc_FFF4B88C
loc_FFF4B88A:
  ; XREF IN: 0xFFF4B886(Code_Near_Jump)
  FFF4B88A  6612              mov.l   #1, r2
loc_FFF4B88C:
  ; XREF IN: 0xFFF4B889(Code_Near_Jump)
  FFF4B88C  6040              sub     #4, sp
  FFF4B88E  FB52C8390000      mov.l   #byte_39C8, r5  ; XREF OUT: 0x000039C8:byte_39C8
  FFF4B894  BE54              movu.w  30h[r5], r4
  FFF4B896  3C0300            mov.b   #0, 0Ch+var_9[sp]
  FFF4B899  8082              mov.b   r2, 0Ch+var_A[sp]
  FFF4B89B  800B              mov.b   r3, 0Ch+var_B[sp]
  FFF4B89D  C306              mov.b   r6, 0Ch+var_C[sp]
  FFF4B89F  FB32DD390000      mov.l   #byte_39DD, r3  ; XREF OUT: 0x000039DD:byte_39DD
  FFF4B8A5  FB22D5390000      mov.l   #byte_39D5, r2  ; XREF OUT: 0x000039D5:byte_39D5
  FFF4B8AB  EF71              mov.l   r7, r1
  FFF4B8AD  053BB400          bsr.a   sub_FFF56CE8  ; XREF OUT: 0xFFF56CE8:sub_FFF56CE8
  FFF4B8B1  6240              add     #4, sp
loc_FFF4B8B3:
  ; XREF IN: 0xFFF4B871(Code_Near_Jump)
  FFF4B8B3  052BBBFE          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF4B8B7  051F0AFF          bsr.a   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
  FFF4B8BB  6631              mov.l   #3, r1
  FFF4B8BD  3F6702            rtsd    #8, r6-r7
