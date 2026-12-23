; ============================================================================
; Function: sub_FFF77A28
; Address:  0xFFF77A28 - 0xFFF77B49 (size=289 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF72085 (sub_FFF72066) [Code_Near_Call]
;   <- 0xFFF733F0 (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF7702C (sub_FFF7700C) [Code_Near_Call]
;   <- 0xFFF77318 (sub_FFF772ED) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF778DB (sub_FFF778DB) [Code_Near_Call]
;   -> 0xFFF77385 (sub_FFF77385) [Code_Near_Call]
;   -> 0xFFF773A0 (sub_FFF773A0) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF7A5CA (sub_FFF7A5CA) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F980: 'GRP_FS: write failed(dev:0x%x blk:0x%x blk_shift:%d)\n'
; ============================================================================

sub_FFF77A28:
  ; XREF IN: 0xFFF72085(Code_Near_Call), 0xFFF733F0(Code_Near_Call), 0xFFF7702C(Code_Near_Call), 0xFFF77318(Code_Near_Call)
  FFF77A28  6E6D              pushm   r6-r13
  FFF77A2A  6040              sub     #4, sp
  FFF77A2C  EC1B              mov.l   [r1], r11
  FFF77A2E  FB32207FF8FF      mov.l   #byte_FFF87F20, r3; BE32 data -> 0xFFF9F9FC  ; XREF OUT: 0xFFF87F20:byte_FFF87F20
  FFF77A34  ECB5              mov.l   [r11], r5
  FFF77A36  EF1C              mov.l   r1, r12
  FFF77A38  6A85              shar    #8, r5
  FFF77A3A  5B54              movu.b  r5, r4
  FFF77A3C  FDC345            shll    #3, r4, r5
  FFF77A3F  4B53              add     r5, r3
  FFF77A41  6104              cmp     #0, r4
  FFF77A43  2805              bge.b   loc_FFF77A48  ; XREF OUT: 0xFFF77A48:loc_FFF77A48
  FFF77A45  38FD00            bra.w   loc_FFF77B42  ; XREF OUT: 0xFFF77B42:loc_FFF77B42
loc_FFF77A48:
  ; XREF IN: 0xFFF77A43(Code_Near_Jump)
  FFF77A48  FB22307FF8FF      mov.l   #unk_FFF87F30, r2  ; XREF OUT: 0xFFF87F30:unk_FFF87F30
  FFF77A4E  068424            cmp     [r2].l, r4
  FFF77A51  2905              blt.b   loc_FFF77A56  ; XREF OUT: 0xFFF77A56:loc_FFF77A56
  FFF77A53  38EF00            bra.w   loc_FFF77B42  ; XREF OUT: 0xFFF77B42:loc_FFF77B42
loc_FFF77A56:
  ; XREF IN: 0xFFF77A51(Code_Near_Jump)
  FFF77A56  ED3F01            mov.l   4[r3], r15
  FFF77A59  E30F              mov.l   r15, 4+var_4[sp]
  FFF77A5B  610F              cmp     #0, r15
  FFF77A5D  3AE500            beq.w   loc_FFF77B42  ; XREF OUT: 0xFFF77B42:loc_FFF77B42
  FFF77A60  EDB903            mov.l   0Ch[r11], r9
  FFF77A63  5DB504            movu.w  8[r11], r5
  FFF77A66  599344            movu.b  44h[r9], r3
  FFF77A69  7C05              btst    #0, r5
  FFF77A6B  10                beq.s   loc_FFF77A73  ; XREF OUT: 0xFFF77A73:loc_FFF77A73
  FFF77A6C  599A45            movu.b  45h[r9], r10
  FFF77A6F  ED9512            mov.l   48h[r9], r5
  FFF77A72  0F                bra.s   loc_FFF77A79  ; XREF OUT: 0xFFF77A79:loc_FFF77A79
loc_FFF77A73:
  ; XREF IN: 0xFFF77A6B(Code_Near_Jump)
  FFF77A73  599A46            movu.b  46h[r9], r10
  FFF77A76  ED9513            mov.l   4Ch[r9], r5
loc_FFF77A79:
  ; XREF IN: 0xFFF77A72(Code_Near_Jump)
  FFF77A79  EDB604            mov.l   10h[r11], r6
  FFF77A7C  433A              sub     r3, r10
  FFF77A7E  EDC402            mov.l   8[r12], r4
  FFF77A81  6612              mov.l   #1, r2
  FFF77A83  FD62A6            shll    r10, r6
  FFF77A86  FD6035            shlr    r3, r5
  FFF77A89  FD6232            shll    r3, r2
  FFF77A8C  4B56              add     r5, r6
  FFF77A8E  FF2D42            add     r4, r2, r13
  FFF77A91  ED950F            mov.l   3Ch[r9], r5
  FFF77A94  601D              sub     #1, r13
  FFF77A96  FD603D            shlr    r3, r13
  FFF77A99  6105              cmp     #0, r5
  FFF77A9B  15                beq.s   loc_FFF77AA0  ; XREF OUT: 0xFFF77AA0:loc_FFF77AA0
  FFF77A9C  4765              cmp     r6, r5
  FFF77A9E  256F              bleu.b  loc_FFF77B0D  ; XREF OUT: 0xFFF77B0D:loc_FFF77B0D
loc_FFF77AA0:
  ; XREF IN: 0xFFF77A9B(Code_Near_Jump)
  FFF77AA0  06899610          add     40h[r9].l, r6
  FFF77AA4  6624              mov.l   #2, r4
  FFF77AA6  EF91              mov.l   r9, r1
  FFF77AA8  EF62              mov.l   r6, r2
  FFF77AAA  EFD3              mov.l   r13, r3
  FFF77AAC  392FFE            bsr.w   sub_FFF778DB  ; XREF OUT: 0xFFF778DB:sub_FFF778DB
  FFF77AAF  6101              cmp     #0, r1
  FFF77AB1  215C              bne.b   loc_FFF77B0D  ; XREF OUT: 0xFFF77B0D:loc_FFF77B0D
loc_FFF77AB3:
  ; XREF IN: 0xFFF77B0B(Code_Near_Jump)
  FFF77AB3  FBE2EC2B0000      mov.l   #byte_2BEC, r14  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF77AB9  EFC1              mov.l   r12, r1
  FFF77ABB  ECE8              mov.l   [r14], r8
  FFF77ABD  39C8F8            bsr.w   sub_FFF77385  ; XREF OUT: 0xFFF77385:sub_FFF77385
  FFF77AC0  5DB504            movu.w  8[r11], r5
  FFF77AC3  7CA5              btst    #0Ah, r5
  FFF77AC5  1A                bne.s   loc_FFF77ACF  ; XREF OUT: 0xFFF77ACF:loc_FFF77ACF
  FFF77AC6  6602              mov.l   #0, r2
  FFF77AC8  EFC1              mov.l   r12, r1
  FFF77ACA  39D6F8            bsr.w   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
  FFF77ACD  2E6F              bra.b   loc_FFF77B3C  ; XREF OUT: 0xFFF77B3C:loc_FFF77B3C
loc_FFF77ACF:
  ; XREF IN: 0xFFF77AC5(Code_Near_Jump)
  FFF77ACF  EC81              mov.l   [r8], r1
  FFF77AD1  057A2A00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF77AD5  EC0F              mov.l   4+var_4[sp], r15
  FFF77AD7  EDF503            mov.l   0Ch[r15], r5
  FFF77ADA  7EAD              push.l  r13
  FFF77ADC  EDB406            mov.l   18h[r11], r4
  FFF77ADF  ECB2              mov.l   [r11], r2
  FFF77AE1  ED910E            mov.l   38h[r9], r1
  FFF77AE4  EF63              mov.l   r6, r3
  FFF77AE6  7F15              jsr     r5
  FFF77AE8  6240              add     #4, sp
  FFF77AEA  EF17              mov.l   r1, r7
  FFF77AEC  EC81              mov.l   [r8], r1
  FFF77AEE  05472A00          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF77AF2  6602              mov.l   #0, r2
  FFF77AF4  EFC1              mov.l   r12, r1
  FFF77AF6  39AAF8            bsr.w   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
  FFF77AF9  47D7              cmp     r13, r7
  FFF77AFB  2037              beq.b   loc_FFF77B32  ; XREF OUT: 0xFFF77B32:loc_FFF77B32
  FFF77AFD  754412            mov.l   #12h, r4
  FFF77B00  EF91              mov.l   r9, r1
  FFF77B02  EF62              mov.l   r6, r2
  FFF77B04  EFD3              mov.l   r13, r3
  FFF77B06  39D5FD            bsr.w   sub_FFF778DB  ; XREF OUT: 0xFFF778DB:sub_FFF778DB
  FFF77B09  6101              cmp     #0, r1
  FFF77B0B  20A8              beq.b   loc_FFF77AB3  ; XREF OUT: 0xFFF77AB3:loc_FFF77AB3
loc_FFF77B0D:
  ; XREF IN: 0xFFF77A9E(Code_Near_Jump), 0xFFF77AB1(Code_Near_Jump)
  FFF77B0D  599444            movu.b  44h[r9], r4
  FFF77B10  4BA4              add     r10, r4
  FFF77B12  7EA4              push.l  r4
  FFF77B14  F5BA04            push.l  10h[r11]
  FFF77B17  F4BA              push.l  [r11]
  FFF77B19  FB5280F9F9FF      mov.l   #aGrpFsWriteFail, r5; "GRP_FS: write failed(dev:0x%x blk:0x%x "...  ; XREF OUT: 0xFFF9F980:aGrpFsWriteFail
  FFF77B1F  7EA5              push.l  r5
  FFF77B21  05A92A00          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF77B25  710010            add     #10h, sp, sp
  FFF77B28  F1B308            bset    #3, 8[r11].b
  FFF77B2B  FB1AFFB9          mov.l   #-4601h, r1
  FFF77B2F  3F6D09            rtsd    #24h, r6-r13 ; '$'
loc_FFF77B32:
  ; XREF IN: 0xFFF77AFB(Code_Near_Jump)
  FFF77B32  5DB504            movu.w  8[r11], r5
  FFF77B35  7625DFF3          and     #-0C21h, r5
  FFF77B39  D7B504            mov.w   r5, 8[r11]
loc_FFF77B3C:
  ; XREF IN: 0xFFF77ACD(Code_Near_Jump)
  FFF77B3C  EDC102            mov.l   8[r12], r1
  FFF77B3F  3F6D09            rtsd    #24h, r6-r13 ; '$'
loc_FFF77B42:
  ; XREF IN: 0xFFF77A45(Code_Near_Jump), 0xFFF77A53(Code_Near_Jump), 0xFFF77A5D(Code_Near_Jump)
  FFF77B42  FB1AFAB9          mov.l   #-4606h, r1
  FFF77B46  3F6D09            rtsd    #24h, r6-r13
