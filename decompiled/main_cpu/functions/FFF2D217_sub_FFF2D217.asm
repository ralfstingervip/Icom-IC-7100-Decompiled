; ============================================================================
; Function: sub_FFF2D217
; Address:  0xFFF2D217 - 0xFFF2D263 (size=76 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF17B85 (sub_FFF17B85) [Code_Near_Call]
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF2D217:
  ; XREF IN: 0xFFF85C1C(Data_Offset)
  FFF2D217  6E67              pushm   r6-r7
  FFF2D219  FB3252B10000      mov.l   #byte_B152, r3  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D21F  5835              movu.b  [r3], r5
  FFF2D221  FB72585BF8FF      mov.l   #unk_FFF85B58, r7  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D227  751524            mul     #24h, r5 ; '$'
  FFF2D22A  4B57              add     r5, r7
  FFF2D22C  FB5259A80000      mov.l   #byte_A859, r5  ; XREF OUT: 0x0000A859:byte_A859
  FFF2D232  5854              movu.b  [r5], r4
  FFF2D234  6104              cmp     #0, r4
  FFF2D236  17                beq.s   loc_FFF2D23D  ; XREF OUT: 0xFFF2D23D:loc_FFF2D23D
  FFF2D237  6606              mov.l   #0, r6
  FFF2D239  453401            cmp     1[r3], r4
  FFF2D23C  1B                bne.s   loc_FFF2D23F  ; XREF OUT: 0xFFF2D23F:loc_FFF2D23F
loc_FFF2D23D:
  ; XREF IN: 0xFFF2D236(Code_Near_Jump)
  FFF2D23D  6616              mov.l   #1, r6
loc_FFF2D23F:
  ; XREF IN: 0xFFF2D23C(Code_Near_Jump)
  FFF2D23F  B039              movu.b  1[r3], r1
  FFF2D241  7115FF            add     #-1, r1, r5
  FFF2D244  6C15              shll    #1, r5
  FFF2D246  4B56              add     r5, r6
  FFF2D248  053DA9FE          bsr.a   sub_FFF17B85  ; XREF OUT: 0xFFF17B85:sub_FFF17B85
  FFF2D24C  EF13              mov.l   r1, r3
  FFF2D24E  F57A05            push.l  14h[r7]
  FFF2D251  6040              sub     #4, sp
  FFF2D253  C1700D            mov.b   0Dh[r7], 8+var_8[sp]
  FFF2D256  B174              movu.b  4[r7], r4
  FFF2D258  B371              movu.b  0Ch[r7], r1
  FFF2D25A  5B62              movu.b  r6, r2
  FFF2D25C  05BB83FE          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF2D260  3F6704            rtsd    #10h, r6-r7
