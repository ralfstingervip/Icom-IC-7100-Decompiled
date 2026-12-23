; ============================================================================
; Function: sub_FFF77B49
; Address:  0xFFF77B49 - 0xFFF77C4C (size=259 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7298A (sub_FFF72823) [Code_Near_Call]
;   <- 0xFFF7374A (sub_FFF736DD) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF778DB (sub_FFF778DB) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF7A5CA (sub_FFF7A5CA) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9F9EF: 'read'
;   0xFFF9F9E9: 'write'
;   0xFFF9F9B6: 'GRP_FS: %s failed(dev:0x%x blk:0x%x blk_shift:%d)\n'
; ============================================================================

sub_FFF77B49:
  ; XREF IN: 0xFFF7298A(Code_Near_Call), 0xFFF7374A(Code_Near_Call)
  FFF77B49  6E6D              pushm   r6-r13
  FFF77B4B  6040              sub     #4, sp
  FFF77B4D  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF77B53  EC5D              mov.l   [r5], r13
  FFF77B55  EC15              mov.l   [r1], r5
  FFF77B57  EF4A              mov.l   r4, r10
  FFF77B59  6A85              shar    #8, r5
  FFF77B5B  5B54              movu.b  r5, r4
  FFF77B5D  FB92207FF8FF      mov.l   #byte_FFF87F20, r9; BE32 data -> 0xFFF9F9FC  ; XREF OUT: 0xFFF87F20:byte_FFF87F20
  FFF77B63  FDC345            shll    #3, r4, r5
  FFF77B66  EF3B              mov.l   r3, r11
  FFF77B68  EF2F              mov.l   r2, r15
  FFF77B6A  EF18              mov.l   r1, r8
  FFF77B6C  4B59              add     r5, r9
  FFF77B6E  6104              cmp     #0, r4
  FFF77B70  2805              bge.b   loc_FFF77B75  ; XREF OUT: 0xFFF77B75:loc_FFF77B75
  FFF77B72  38D000            bra.w   loc_FFF77C42  ; XREF OUT: 0xFFF77C42:loc_FFF77C42
loc_FFF77B75:
  ; XREF IN: 0xFFF77B70(Code_Near_Jump)
  FFF77B75  FB32307FF8FF      mov.l   #unk_FFF87F30, r3  ; XREF OUT: 0xFFF87F30:unk_FFF87F30
  FFF77B7B  068434            cmp     [r3].l, r4
  FFF77B7E  2905              blt.b   loc_FFF77B83  ; XREF OUT: 0xFFF77B83:loc_FFF77B83
  FFF77B80  38C200            bra.w   loc_FFF77C42  ; XREF OUT: 0xFFF77C42:loc_FFF77C42
loc_FFF77B83:
  ; XREF IN: 0xFFF77B7E(Code_Near_Jump)
  FFF77B83  ED9501            mov.l   4[r9], r5
  FFF77B86  6105              cmp     #0, r5
  FFF77B88  3ABA00            beq.w   loc_FFF77C42  ; XREF OUT: 0xFFF77C42:loc_FFF77C42
  FFF77B8B  AA86              mov.l   4+arg_0[sp], r6
  FFF77B8D  ED8210            mov.l   40h[r8], r2
  FFF77B90  EF65              mov.l   r6, r5
  FFF77B92  6425              and     #2, r5
  FFF77B94  E305              mov.l   r5, 4+var_4[sp]
  FFF77B96  AA8D              mov.l   4+arg_4[sp], r5
  FFF77B98  598344            movu.b  44h[r8], r3
  FFF77B9B  6115              cmp     #1, r5
  FFF77B9D  210F              bne.b   loc_FFF77BAC  ; XREF OUT: 0xFFF77BAC:loc_FFF77BAC
  FFF77B9F  ED8512            mov.l   48h[r8], r5
  FFF77BA2  FD6035            shlr    r3, r5
  FFF77BA5  4B52              add     r5, r2
  FFF77BA7  598545            movu.b  45h[r8], r5
  FFF77BAA  2E0D              bra.b   loc_FFF77BB7  ; XREF OUT: 0xFFF77BB7:loc_FFF77BB7
loc_FFF77BAC:
  ; XREF IN: 0xFFF77B9D(Code_Near_Jump)
  FFF77BAC  ED8513            mov.l   4Ch[r8], r5
  FFF77BAF  FD6035            shlr    r3, r5
  FFF77BB2  4B52              add     r5, r2
  FFF77BB4  598546            movu.b  46h[r8], r5
loc_FFF77BB7:
  ; XREF IN: 0xFFF77BAA(Code_Near_Jump)
  FFF77BB7  4335              sub     r3, r5
  FFF77BB9  FD625F            shll    r5, r15
  FFF77BBC  FF27F2            add     r15, r2, r7
  FFF77BBF  EF81              mov.l   r8, r1
  FFF77BC1  EFA3              mov.l   r10, r3
  FFF77BC3  EF64              mov.l   r6, r4
  FFF77BC5  EF72              mov.l   r7, r2
  FFF77BC7  3914FD            bsr.w   sub_FFF778DB  ; XREF OUT: 0xFFF778DB:sub_FFF778DB
  FFF77BCA  6101              cmp     #0, r1
  FFF77BCC  2144              bne.b   loc_FFF77C10  ; XREF OUT: 0xFFF77C10:loc_FFF77C10
  FFF77BCE  7846              bset    #4, r6
  FFF77BD0  EF6C              mov.l   r6, r12
loc_FFF77BD2:
  ; XREF IN: 0xFFF77C0E(Code_Near_Jump)
  FFF77BD2  ECD1              mov.l   [r13], r1
  FFF77BD4  05772900          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF77BD8  EC05              mov.l   4+var_4[sp], r5
  FFF77BDA  EC82              mov.l   [r8], r2
  FFF77BDC  ED9401            mov.l   4[r9], r4
  FFF77BDF  ED810E            mov.l   38h[r8], r1
  FFF77BE2  6105              cmp     #0, r5
  FFF77BE4  14                beq.s   loc_FFF77BE8  ; XREF OUT: 0xFFF77BE8:loc_FFF77BE8
  FFF77BE5  A8CD              mov.l   0Ch[r4], r5
  FFF77BE7  0B                bra.s   loc_FFF77BEA  ; XREF OUT: 0xFFF77BEA:loc_FFF77BEA
loc_FFF77BE8:
  ; XREF IN: 0xFFF77BE4(Code_Near_Jump)
  FFF77BE8  A8C5              mov.l   8[r4], r5
loc_FFF77BEA:
  ; XREF IN: 0xFFF77BE7(Code_Near_Jump)
  FFF77BEA  7EAA              push.l  r10
  FFF77BEC  EFB4              mov.l   r11, r4
  FFF77BEE  EF73              mov.l   r7, r3
  FFF77BF0  7F15              jsr     r5
  FFF77BF2  6240              add     #4, sp
  FFF77BF4  EF16              mov.l   r1, r6
  FFF77BF6  ECD1              mov.l   [r13], r1
  FFF77BF8  053D2900          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF77BFC  716100            add     #0, r6, r1
  FFF77BFF  284A              bge.b   loc_FFF77C49  ; XREF OUT: 0xFFF77C49:loc_FFF77C49
  FFF77C01  EF81              mov.l   r8, r1
  FFF77C03  EFA3              mov.l   r10, r3
  FFF77C05  EF72              mov.l   r7, r2
  FFF77C07  EFC4              mov.l   r12, r4
  FFF77C09  39D2FC            bsr.w   sub_FFF778DB  ; XREF OUT: 0xFFF778DB:sub_FFF778DB
  FFF77C0C  6101              cmp     #0, r1
  FFF77C0E  20C4              beq.b   loc_FFF77BD2  ; XREF OUT: 0xFFF77BD2:loc_FFF77BD2
loc_FFF77C10:
  ; XREF IN: 0xFFF77BCC(Code_Near_Jump)
  FFF77C10  EC05              mov.l   4+var_4[sp], r5
  FFF77C12  FB42EFF9F9FF      mov.l   #aRead, r4; "read"  ; XREF OUT: 0xFFF9F9EF:aRead
  FFF77C18  6105              cmp     #0, r5
  FFF77C1A  17                beq.s   loc_FFF77C21  ; XREF OUT: 0xFFF77C21:loc_FFF77C21
  FFF77C1B  FB42E9F9F9FF      mov.l   #aWrite, r4; "write"  ; XREF OUT: 0xFFF9F9E9:aWrite
loc_FFF77C21:
  ; XREF IN: 0xFFF77C1A(Code_Near_Jump)
  FFF77C21  598544            movu.b  44h[r8], r5
  FFF77C24  7EA5              push.l  r5
  FFF77C26  7EA7              push.l  r7
  FFF77C28  F48A              push.l  [r8]
  FFF77C2A  7EA4              push.l  r4
  FFF77C2C  FB52B6F9F9FF      mov.l   #aGrpFsSFailedDe, r5; "GRP_FS: %s failed(dev:0x%x blk:0x%x blk"...  ; XREF OUT: 0xFFF9F9B6:aGrpFsSFailedDe
  FFF77C32  7EA5              push.l  r5
  FFF77C34  05962900          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF77C38  710014            add     #14h, sp, sp
  FFF77C3B  FB1AFFB9          mov.l   #-4601h, r1
  FFF77C3F  3F6D09            rtsd    #24h, r6-r13 ; '$'
loc_FFF77C42:
  ; XREF IN: 0xFFF77B72(Code_Near_Jump), 0xFFF77B80(Code_Near_Jump), 0xFFF77B88(Code_Near_Jump)
  FFF77C42  FB1AFAB9          mov.l   #-4606h, r1
  FFF77C46  3F6D09            rtsd    #24h, r6-r13 ; '$'
loc_FFF77C49:
  ; XREF IN: 0xFFF77BFF(Code_Near_Jump)
  FFF77C49  3F6D09            rtsd    #24h, r6-r13
