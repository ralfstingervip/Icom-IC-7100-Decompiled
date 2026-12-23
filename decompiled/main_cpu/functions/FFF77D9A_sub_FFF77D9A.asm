; ============================================================================
; Function: sub_FFF77D9A
; Address:  0xFFF77D9A - 0xFFF77E01 (size=103 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF78162 (sub_FFF78142) [Code_Near_Call]
;   <- 0xFFF7820A (sub_FFF781EA) [Code_Near_Call]
;   <- 0xFFF782DA (sub_FFF782BC) [Code_Near_Call]
;   <- 0xFFF792AB (sub_FFF61296) [Code_Near_Call]
;   <- 0xFFF79307 (sub_FFF792EB) [Code_Near_Call]
;   <- 0xFFF79389 (sub_FFF79322) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A551 (sub_FFF7A551) [Code_Near_Call]
; ============================================================================

sub_FFF77D9A:
  ; XREF IN: 0xFFF78162(Code_Near_Call), 0xFFF7820A(Code_Near_Call), 0xFFF782DA(Code_Near_Call), 0xFFF792AB(Code_Near_Call), 0xFFF79307(Code_Near_Call), 0xFFF79389(Code_Near_Call)
  FFF77D9A  6E69              pushm   r6-r9
  FFF77D9C  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF77DA2  EF39              mov.l   r3, r9
  FFF77DA4  EF28              mov.l   r2, r8
  FFF77DA6  EC54              mov.l   [r5], r4
  FFF77DA8  F83600            mov.l   #0, [r3]
  FFF77DAB  6101              cmp     #0, r1
  FFF77DAD  294A              blt.b   loc_FFF77DF7  ; XREF OUT: 0xFFF77DF7:loc_FFF77DF7
  FFF77DAF  FB32F87EF8FF      mov.l   #unk_FFF87EF8, r3  ; XREF OUT: 0xFFF87EF8:unk_FFF87EF8
  FFF77DB5  06853107          cmp     1Ch[r3].l, r1
  FFF77DB9  283E              bge.b   loc_FFF77DF7  ; XREF OUT: 0xFFF77DF7:loc_FFF77DF7
  FFF77DBB  AB4F              mov.l   34h[r4], r7
  FFF77DBD  6C41              shll    #4, r1
  FFF77DBF  4B17              add     r1, r7
  FFF77DC1  B87D              movu.w  2[r7], r5
  FFF77DC3  6105              cmp     #0, r5
  FFF77DC5  2032              beq.b   loc_FFF77DF7  ; XREF OUT: 0xFFF77DF7:loc_FFF77DF7
  FFF77DC7  A8FC              mov.l   0Ch[r7], r4
  FFF77DC9  6104              cmp     #0, r4
  FFF77DCB  202C              beq.b   loc_FFF77DF7  ; XREF OUT: 0xFFF77DF7:loc_FFF77DF7
  FFF77DCD  EC46              mov.l   [r4], r6
  FFF77DCF  05822700          bsr.a   sub_FFF7A551  ; XREF OUT: 0xFFF7A551:sub_FFF7A551
  FFF77DD3  4716              cmp     r1, r6
  FFF77DD5  2122              bne.b   loc_FFF77DF7  ; XREF OUT: 0xFFF77DF7:loc_FFF77DF7
  FFF77DD7  B87D              movu.w  2[r7], r5
  FFF77DD9  5385              and     r8, r5
  FFF77DDB  4785              cmp     r8, r5
  FFF77DDD  10                beq.s   loc_FFF77DE5  ; XREF OUT: 0xFFF77DE5:loc_FFF77DE5
  FFF77DDE  FB1AF9B9          mov.l   #-4607h, r1
  FFF77DE2  3F6904            rtsd    #10h, r6-r9
loc_FFF77DE5:
  ; XREF IN: 0xFFF77DDD(Code_Near_Jump)
  FFF77DE5  A87D              mov.l   4[r7], r5
  FFF77DE7  6105              cmp     #0, r5
  FFF77DE9  19                bne.s   loc_FFF77DF2  ; XREF OUT: 0xFFF77DF2:loc_FFF77DF2
  FFF77DEA  FB1AF1B9          mov.l   #-460Fh, r1
  FFF77DEE  6108              cmp     #0, r8
  FFF77DF0  210E              bne.b   loc_FFF77DFE  ; XREF OUT: 0xFFF77DFE:loc_FFF77DFE
loc_FFF77DF2:
  ; XREF IN: 0xFFF77DE9(Code_Near_Jump)
  FFF77DF2  E397              mov.l   r7, [r9]
  FFF77DF4  6601              mov.l   #0, r1
  FFF77DF6  08                bra.s   loc_FFF77DFE  ; XREF OUT: 0xFFF77DFE:loc_FFF77DFE
loc_FFF77DF7:
  ; XREF IN: 0xFFF77DAD(Code_Near_Jump), 0xFFF77DB9(Code_Near_Jump), 0xFFF77DC5(Code_Near_Jump), 0xFFF77DCB(Code_Near_Jump), 0xFFF77DD5(Code_Near_Jump)
  FFF77DF7  FB1AFEB9          mov.l   #-4602h, r1
  FFF77DFB  3F6904            rtsd    #10h, r6-r9
loc_FFF77DFE:
  ; XREF IN: 0xFFF77DF0(Code_Near_Jump), 0xFFF77DF6(Code_Near_Jump)
  FFF77DFE  3F6904            rtsd    #10h, r6-r9
